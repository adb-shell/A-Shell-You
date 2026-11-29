import 'dart:async';
import 'dart:collection';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../common.dart' show isLinux;
import '../../models/model.dart';
import '../../models/platform_model.dart' show bind;
import '../adb/remote_adb_mirror.dart';
import '../adb/remote_adb_mirror_view.dart' show adbImageRect;
import '../adb/remote_adb_session_state.dart';

enum RemoteKeyboardMode { hidden, physical, visual }
enum RemoteKeyboardTarget { ordinary, adb }
enum _KeyPage { letters, numbers, symbols, digitsOnly }

enum _KeyAction { text, backspace, enter, shift, space, numbers, letters, symbols, language, gap }

class _KeyCap {
  const _KeyCap(this.label, {this.action = _KeyAction.text, this.flex = 10, this.icon});
  final String label;
  final _KeyAction action;
  final int flex;
  final IconData? icon;

  bool get isLocal => action == _KeyAction.shift || action == _KeyAction.numbers ||
      action == _KeyAction.letters || action == _KeyAction.symbols;
}

/// RemotePage owns this state. No input history, clipboard or persisted settings.
class RemoteKeyboardController extends ChangeNotifier {
  RemoteKeyboardController(this.ffi, this.mirror, this.adbState) {
    _peer = ffi.ffiModel.pi;
    for (final source in _sources) {
      source.addListener(_environmentChanged);
    }
  }

  final FFI ffi;
  final RemoteAdbMirror mirror;
  final RemoteAdbSessionState adbState;
  late PeerInfo _peer;
  RemoteKeyboardMode _mode = RemoteKeyboardMode.hidden;
  RemoteKeyboardMode get mode => _mode;
  RemoteKeyboardTarget target = RemoteKeyboardTarget.ordinary;
  _KeyPage _page = _KeyPage.letters;
  bool uppercase = false;
  bool locked = false;
  double opacity = 0.55;
  String notice = '';
  bool _disposed = false;
  bool _focused = true;
  bool _notifying = false;
  bool _sending = false;
  bool _targetSelected = false;
  int _epoch = 0;
  final _pending = Queue<_KeyboardStroke>();
  final _placements = <String, Rect>{};

  List<Listenable> get _sources => [ffi.ffiModel, ffi.openworldStatusModel,
    adbState, mirror, mirror.hasFrame];

  bool get available => !_disposed && ffi.connType == ConnType.defaultConn &&
      ffi.ffiModel.isPeerAndroid && ffi.ffiModel.pi.isSet.value;

  bool get _adbOwnsInput => mirror.adbPriority ||
      adbState.snapshot?['connected'] == true;

  String get inputState {
    final model = ffi.ffiModel;
    if (!available) return '连接未就绪';
    if (!_focused) return '窗口未激活';
    if (model.viewOnly || model.screenPausedByDeveloper.value ||
        model.screenResumePending.value) return '当前不可控制';
    if (_adbOwnsInput) {
      return mirror.adbPriority && mirror.touchReady ? 'ADB' : 'ADB 输入恢复中';
    }
    if (model.keyboard && !ffi.openworldStatusModel.isStale &&
        ffi.openworldStatusModel.data.accessibility == true) return '无障碍';
    return '输入通道不可用';
  }

  bool get canSend => mode == RemoteKeyboardMode.physical &&
      (inputState == 'ADB' || inputState == '无障碍') &&
      (target == RemoteKeyboardTarget.adb
          ? mirror.hasFrame.value : !ffi.ffiModel.waitForFirstImage.value);

  void _notify() {
    if (_disposed || _notifying) return;
    _notifying = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _notifying = false;
      if (!_disposed) notifyListeners();
    });
    WidgetsBinding.instance.ensureVisualUpdate();
  }

  void _cancelPending() { _epoch++; _pending.clear(); }

  void _environmentChanged() {
    if (!available || !identical(_peer, ffi.ffiModel.pi)) {
      _peer = ffi.ffiModel.pi;
      _mode = RemoteKeyboardMode.hidden;
      _placements.clear();
      _targetSelected = false;
      uppercase = false;
      _cancelPending();
    } else if (!canSend) {
      _cancelPending();
    }
    _notify();
  }

  void setWindowFocused(bool value) {
    _focused = value;
    if (!value) _cancelPending();
    _notify();
  }

  void show(RemoteKeyboardMode value) {
    if (!available) return;
    if (_mode == RemoteKeyboardMode.hidden && !_targetSelected) {
      target = mirror.hasFrame.value
          ? RemoteKeyboardTarget.adb : RemoteKeyboardTarget.ordinary;
    }
    _cancelPending();
    _mode = value;
    notice = '';
    locked = false;
    _notify();
  }

  void close() {
    _mode = RemoteKeyboardMode.hidden;
    uppercase = false;
    _cancelPending();
    _notify();
  }

  void selectTarget(RemoteKeyboardTarget value) {
    _cancelPending();
    _targetSelected = true;
    target = value;
    locked = false;
    _notify();
  }

  void geometryChanged(RemoteKeyboardTarget value) {
    _placements.removeWhere((key, _) => key.startsWith('${value.name}:'));
    if (target == value && mode == RemoteKeyboardMode.visual) {
      close();
      notice = '画面尺寸已变化，请重新打开并对齐';
    }
    _notify();
  }

  String get _placementKey => '${target.name}:${mode.name}:${_page.name}';
  bool get usesDefaultPlacement => !_placements.containsKey(_placementKey);
  Rect get placement => _placements[_placementKey] ??
      const Rect.fromLTWH(0, 0.7, 1, 0.3);

  void place(Rect value) {
    if (locked || _disposed) return;
    _placements[_placementKey] = value;
    _notify();
  }

  void resetPlacement() {
    locked = false;
    _placements.remove(_placementKey);
    _notify();
  }

  void _selectPage(_KeyPage value) { _page = value; _notify(); }
  void toggleCase() { uppercase = !uppercase; _notify(); }
  void toggleLock() { locked = !locked; _notify(); }
  void cycleOpacity() {
    opacity = opacity < 0.5 ? 0.55 : opacity < 0.7 ? 0.8 : opacity < 0.95 ? 1.0 : 0.3;
    _notify();
  }

  void send(String value, {bool control = false, bool adbOnly = false}) {
    if (!canSend) { _cancelPending(); return; }
    if (adbOnly && inputState != 'ADB') return;
    if (_pending.length >= 32) {
      notice = '输入过快，请稍后再试';
      _notify();
      return;
    }
    _pending.add(_KeyboardStroke(value, control, adbOnly, _epoch));
    unawaited(_flush());
  }

  Future<void> _flush() async {
    if (_sending || _disposed) return;
    _sending = true;
    try {
      while (_pending.isNotEmpty && !_disposed) {
        final stroke = _pending.removeFirst();
        if (!canSend || stroke.epoch != _epoch ||
            (stroke.adbOnly && inputState != 'ADB')) { _pending.clear(); break; }
        try {
          // Each event is sent once; never retry/fall back an in-flight stroke.
          final request = stroke.control
              ? bind.sessionInputKey(sessionId: ffi.sessionId, name: stroke.value,
                  down: false, press: true, alt: false, ctrl: false,
                  shift: false, command: false)
              : bind.sessionInputString(sessionId: ffi.sessionId, value: stroke.value);
          await request.timeout(const Duration(seconds: 3));
        } catch (_) {
          if (!_disposed && stroke.epoch == _epoch) {
            _cancelPending();
            notice = '输入发送未完成，请检查连接';
            _notify();
            break;
          }
        }
      }
    } finally {
      _sending = false;
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelPending();
    _placements.clear();
    for (final source in _sources) {
      source.removeListener(_environmentChanged);
    }
    super.dispose();
  }
}

/// Only an unsent, bounded transport item, released after sending/cancellation.
class _KeyboardStroke {
  const _KeyboardStroke(this.value, this.control, this.adbOnly, this.epoch);
  final String value;
  final bool control;
  final bool adbOnly;
  final int epoch;
}

/// A sibling ABOVE the surface's pointer listeners, never their descendant.
class RemoteKeyboardLayer extends StatefulWidget {
  const RemoteKeyboardLayer({super.key, required this.controller,
    required this.target, required this.surfaceBounds, this.alignment = Alignment.center});
  final RemoteKeyboardController controller;
  final RemoteKeyboardTarget target;
  final Rect surfaceBounds;
  final Alignment alignment;

  @override
  State<RemoteKeyboardLayer> createState() => _RemoteKeyboardLayerState();
}

class _RemoteKeyboardLayerState extends State<RemoteKeyboardLayer> {
  static const _toolbarHeight = 40.0;
  static const _topInset = _toolbarHeight + 8;
  static const _panelColor = Color(0xffe8ebf0);
  static const _keyColor = Color(0xfffdfefe);
  static const _functionColor = Color(0xffd5dce6);
  static const _inkColor = Color(0xff253246);
  static const _accentColor = Color(0xff3478f6);

  RemoteKeyboardController get c => widget.controller;
  Size? _sourceSize;
  bool _geometryPending = false;
  Rect? _gestureRect;
  Offset? _gesturePosition;
  bool? _resizeInToolbarDuringGesture;
  Rect? _imageGeometry;
  Size? _viewport;
  _KeyPage? _layoutPage;

  void _endGesture() {
    _gestureRect = null;
    _gesturePosition = null;
    _resizeInToolbarDuringGesture = null;
  }

  void _drag(ValueChanged<Offset> action, Offset position) {
    final previous = _gesturePosition;
    _gesturePosition = position;
    if (previous != null) action(position - previous);
  }

  @override
  void initState() {
    super.initState();
    c.mirror.frameUpdates.addListener(_frameChanged);
  }

  void _frameChanged() {
    if (widget.target != RemoteKeyboardTarget.adb) return;
    final next = Size(c.mirror.sourceWidth.toDouble(), c.mirror.sourceHeight.toDouble());
    if (next.isEmpty || next == _sourceSize) return;
    _checkGeometry(next);
    if (mounted) setState(() {});
  }

  void _checkGeometry(Size next) {
    if (next.isEmpty) return;
    final changed = _sourceSize != null && _sourceSize != next;
    _sourceSize = next;
    if (!changed || _geometryPending) return;
    _geometryPending = true;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _geometryPending = false;
      if (mounted) c.geometryChanged(widget.target);
    });
  }

  Rect _imageRect(Size box) {
    final canvas = c.ffi.canvasModel;
    if (widget.target == RemoteKeyboardTarget.adb) {
      final width = c.mirror.sourceWidth, height = c.mirror.sourceHeight;
      _checkGeometry(Size(width.toDouble(), height.toDouble()));
      return adbImageRect(box, width, height, true, canvas, widget.alignment);
    }
    final width = canvas.getDisplayWidth(), height = canvas.getDisplayHeight();
    _checkGeometry(Size(width.toDouble(), height.toDouble()));
    var x = isLinux ? canvas.x.truncateToDouble() : canvas.x;
    var y = isLinux ? canvas.y.truncateToDouble() : canvas.y;
    if (canvas.imageOverflow.value && canvas.scrollStyle == ScrollStyle.scrollbar) {
      final scaledWidth = width * canvas.scale, scaledHeight = height * canvas.scale;
      x = canvas.size.width < scaledWidth
          ? (canvas.scrollHorizontal.hasClients ? -canvas.scrollHorizontal.offset : 0)
          : canvas.desktopAlignRight ? canvas.size.width - scaledWidth
          : ((canvas.size.width - scaledWidth) ~/ 2).toDouble();
      y = canvas.size.height < scaledHeight
          ? (canvas.scrollVertical.hasClients ? -canvas.scrollVertical.offset : 0)
          : ((canvas.size.height - scaledHeight) ~/ 2).toDouble();
    }
    return Rect.fromLTWH(x, y, width * canvas.scale, height * canvas.scale);
  }

  @override
  void dispose() {
    c.mirror.frameUpdates.removeListener(_frameChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: Listenable.merge([c, c.ffi.canvasModel, c.ffi.ffiModel,
      c.mirror, c.mirror.hasFrame, c.ffi.canvasModel.scrollHorizontal,
      c.ffi.canvasModel.scrollVertical]),
    builder: (context, _) => LayoutBuilder(builder: (context, constraints) => Obx(() {
      // Read Rx values in Obx itself, not inside a deferred LayoutBuilder.
      final peerReady = c.ffi.ffiModel.pi.isSet.value;
      final waiting = c.ffi.ffiModel.waitForFirstImage.value;
      final paused = c.ffi.ffiModel.screenPausedByDeveloper.value;
      final resuming = c.ffi.ffiModel.screenResumePending.value;
      final image = _imageRect(widget.surfaceBounds.size).shift(widget.surfaceBounds.topLeft);
      if (_imageGeometry != image || _viewport != constraints.biggest || _layoutPage != c._page) {
        _endGesture();
        _imageGeometry = image;
        _viewport = constraints.biggest;
        _layoutPage = c._page;
      }
      final hasFrame = widget.target == RemoteKeyboardTarget.adb
          ? c.mirror.hasFrame.value : !waiting;
      if (!peerReady || !c.available || !hasFrame || c.target != widget.target ||
          c.mode == RemoteKeyboardMode.hidden || image.isEmpty ||
          paused || resuming || _geometryPending) {
        return const SizedBox.shrink();
      }
      final box = constraints.biggest;
      if (box.width < 128 || box.height < _topInset + 80) {
        return const SizedBox.shrink();
      }
      final visual = c.mode == RemoteKeyboardMode.visual;
      final initial = c.usesDefaultPlacement;
      final followImage = visual || initial;
      final placement = c.placement;
      final minWidth = math.min(160.0, math.min(image.width, box.width));
      final minHeight = math.min(80.0, image.height * 0.3);
      // Visual hints must follow the image exactly, including zoom/scroll beyond
      // the viewport. Clip the layer instead of moving/scaling its keys off target.
      // First open/reset also follows the image in physical mode, so minimum
      // key sizes or workspace margins cannot pull its sides/bottom off target.
      final width = followImage ? image.width * placement.width
          : (image.width * placement.width).clamp(minWidth, box.width).toDouble();
      final height = followImage ? image.height * placement.height
          : (image.height * placement.height).clamp(minHeight, box.height - _topInset).toDouble();
      final left = followImage ? image.left + image.width * placement.left
          : (image.left + image.width * placement.left).clamp(0.0, box.width - width).toDouble();
      final top = initial ? image.bottom - height
          : visual ? image.top + image.height * placement.top
          : (image.top + image.height * placement.top).clamp(_topInset, box.height - height).toDouble();
      final keys = Rect.fromLTWH(left, top, width, height);
      final chromeWidth = math.min(width, box.width - 16);
      final chromeLeft = (keys.center.dx - chromeWidth / 2)
          .clamp(8.0, box.width - chromeWidth - 8).toDouble();
      // Zoom/scroll may take visual hints offscreen. Keep their handles reachable
      // without moving the aligned key body until the user drags it.
      final chromeTop = (top - _toolbarHeight)
          .clamp(8.0, box.height - _toolbarHeight - 8).toDouble();
      final resizeInToolbar = _resizeInToolbarDuringGesture ??
          (keys.bottom + 24 > box.height || keys.bottom < _topInset);
      Widget chrome(Widget child) => _chrome(FittedBox(fit: BoxFit.fill,
          child: SizedBox(width: math.max(320.0, chromeWidth), height: _toolbarHeight, child: child)));
      void place(Rect rect) => c.place(Rect.fromLTWH(
        (rect.left - image.left) / image.width,
        (rect.top - image.top) / image.height,
        rect.width / image.width, rect.height / image.height,
      ));
      void move(Offset delta) {
        final base = _gestureRect ?? keys;
        final next = Rect.fromLTWH(
          (base.left + delta.dx).clamp(0.0,
              math.max(0.0, box.width - base.width)).toDouble(),
          (base.top + delta.dy).clamp(_topInset,
              math.max(_topInset, box.height - base.height)).toDouble(),
          base.width, base.height,
        );
        _gestureRect = next;
        place(next);
      }
      void resize(Offset delta) {
        final base = _gestureRect ?? keys;
        final next = Rect.fromLTWH(base.left, base.top,
          (base.width + delta.dx).clamp(visual ? math.min(48.0, image.width) : minWidth,
              math.max(visual ? math.min(48.0, image.width) : minWidth,
                  box.width - base.left)).toDouble(),
          (base.height + delta.dy).clamp(visual ? math.min(48.0, image.height) : minHeight,
              math.max(visual ? math.min(48.0, image.height) : minHeight,
                  box.height - base.top)).toDouble(),
        );
        if (_gestureRect != null) _gestureRect = next;
        place(next);
      }
      final resizeHandle = MouseRegion(cursor: SystemMouseCursors.resizeDownRight,
        child: GestureDetector(behavior: HitTestBehavior.opaque,
          onPanStart: (event) {
            // Do not reparent a live recognizer when resizing frees bottom space.
            _resizeInToolbarDuringGesture = resizeInToolbar;
            _gestureRect = keys;
            _gesturePosition = event.globalPosition;
          },
          onPanUpdate: (event) => _drag(resize, event.globalPosition),
          onPanEnd: (_) { _endGesture(); c._notify(); },
          onPanCancel: () { _endGesture(); c._notify(); },
          child: Tooltip(message: '拖动调整键盘大小', child: DecoratedBox(
            decoration: BoxDecoration(color: _panelColor, borderRadius: BorderRadius.circular(6)),
            child: const Icon(Icons.south_east, size: 14, color: _inkColor)))));
      // One opacity layer covers keys, toolbar and handles in both modes.
      // Opacity changes painting only; physical/visual hit testing stays intact.
      return Opacity(opacity: c.opacity, child: Stack(children: [
        Positioned(left: chromeLeft, top: chromeTop, width: chromeWidth, height: _toolbarHeight,
          child: chrome(_header(move, (position) {
            _gestureRect = keys;
            _gesturePosition = position;
          }, resizeInToolbar && !c.locked ? resizeHandle : null))),
        Positioned.fromRect(rect: keys, child: c.mode == RemoteKeyboardMode.visual
          ? ExcludeFocus(child: Stack(children: [
              IgnorePointer(child: _keyBody(false)),
              // Only layout controls intercept. Character/edit/language keys and
              // gaps continue through the original ordinary/ADB touch surface.
              _keyRows(localControlsOnly: true),
            ]))
          : ExcludeFocus(child: Listener(behavior: HitTestBehavior.opaque,
              child: _keyBody(true)))),
        if (!c.locked && !resizeInToolbar)
          Positioned(left: chromeLeft + chromeWidth - 20, top: keys.bottom + 4, width: 20, height: 20,
            child: resizeHandle),
      ]));
    })),
  );

  Widget _chrome(Widget child) => ExcludeFocus(child: Listener(
    behavior: HitTestBehavior.opaque,
    child: Material(color: _panelColor,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
      clipBehavior: Clip.antiAlias, child: child),
  ));

  Widget _tool(IconData icon, String tooltip, VoidCallback action, {bool selected = false}) =>
      SizedBox(width: 28, height: 32, child: Tooltip(message: tooltip, child: TextButton(
        onPressed: action,
        style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero,
          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: selected ? _accentColor : _inkColor,
          backgroundColor: selected ? const Color(0xffd7e5ff) : Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(7))),
        child: Icon(icon, size: 18),
      )));

  Widget _header(ValueChanged<Offset> move, ValueChanged<Offset> beginMove, Widget? resizeHandle) =>
      Padding(padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4), child: Row(children: [
      Expanded(child: SizedBox(height: 32, child: Tooltip(message: c.locked ? '键盘位置已锁定' : '拖动键盘',
        child: MouseRegion(cursor: c.locked ? SystemMouseCursors.basic : SystemMouseCursors.move,
          child: GestureDetector(behavior: HitTestBehavior.opaque,
          onPanStart: c.locked ? null : (event) => beginMove(event.globalPosition),
          onPanUpdate: c.locked ? null : (event) => _drag(move, event.globalPosition),
          onPanEnd: (_) => _endGesture(),
          onPanCancel: _endGesture,
          child: Align(alignment: Alignment.centerLeft,
            child: Icon(Icons.drag_indicator, size: 20,
              color: c.locked ? const Color(0xffa6afbd) : const Color(0xff7c899b))),
        ))))),
      const SizedBox(width: 4),
      if (resizeHandle != null) SizedBox(width: 28, height: 32,
        child: Center(child: SizedBox(width: 20, height: 20, child: resizeHandle))),
      _tool(c._page == _KeyPage.digitsOnly ? Icons.keyboard : Icons.dialpad,
          c._page == _KeyPage.digitsOnly ? '返回字母键盘' : '纯数字键盘',
          () => c._selectPage(c._page == _KeyPage.digitsOnly ? _KeyPage.letters : _KeyPage.digitsOnly),
          selected: c._page == _KeyPage.digitsOnly),
      _tool(c.locked ? Icons.lock : Icons.lock_open, c.locked ? '解锁位置' : '锁定位置',
          c.toggleLock, selected: c.locked),
      _tool(Icons.opacity, '调节透明度（不透明度 ${(c.opacity * 100).round()}%）', c.cycleOpacity),
      _tool(Icons.refresh, '重置位置和大小', c.resetPlacement),
      _tool(Icons.close, '关闭键盘', c.close),
    ]));

  List<_KeyCap> _textRow(String value) => value.split('').map((key) => _KeyCap(key)).toList();

  List<_KeyCap> _bottomRow() => [
    _KeyCap(c._page == _KeyPage.symbols ? 'ABC' : '符号',
      action: c._page == _KeyPage.symbols ? _KeyAction.letters : _KeyAction.symbols, flex: 12),
    _KeyCap(c._page == _KeyPage.numbers ? 'ABC' : '123',
      action: c._page == _KeyPage.numbers ? _KeyAction.letters : _KeyAction.numbers, flex: 12),
    const _KeyCap(',', flex: 8),
    c._page == _KeyPage.numbers ? const _KeyCap('0', flex: 30)
        : const _KeyCap('空格', action: _KeyAction.space, flex: 30),
    const _KeyCap('.', flex: 8),
    const _KeyCap('中/英', action: _KeyAction.language, flex: 14),
    const _KeyCap('确认', action: _KeyAction.enter, flex: 16),
  ];

  List<List<_KeyCap>> _rows() {
    const backspace = _KeyCap('删除', action: _KeyAction.backspace, icon: Icons.backspace_outlined);
    if (c._page == _KeyPage.digitsOnly) {
      return [
        _textRow('123'), _textRow('456'), _textRow('789'),
        [backspace, const _KeyCap('0'), const _KeyCap('确认', action: _KeyAction.enter, icon: Icons.check)],
      ];
    }
    if (c._page == _KeyPage.numbers) {
      return [
        [..._textRow('123'), backspace],
        _textRow('456-'), _textRow('789+'),
        _bottomRow(),
      ];
    }
    if (c._page == _KeyPage.letters) {
      List<_KeyCap> letters(String row) => _textRow(c.uppercase ? row.toUpperCase() : row);
      return [
        letters('qwertyuiop'),
        [const _KeyCap('', action: _KeyAction.gap, flex: 5), ...letters('asdfghjkl'),
          const _KeyCap('', action: _KeyAction.gap, flex: 5)],
        [const _KeyCap('切换大小写', action: _KeyAction.shift, flex: 15, icon: Icons.arrow_upward),
          ...letters('zxcvbnm'),
          const _KeyCap('删除', action: _KeyAction.backspace, flex: 15, icon: Icons.backspace_outlined)],
        _bottomRow(),
      ];
    }
    return [
      _textRow(r'!@#$%^&*()~'), _textRow(r'-_=+[]{}\|`'),
      [const _KeyCap(';'), const _KeyCap(':'), const _KeyCap("'"), const _KeyCap('"'),
        ..._textRow(',./?<>'), backspace],
      _bottomRow(),
    ];
  }

  void _press(_KeyCap key) {
    switch (key.action) {
      case _KeyAction.text:
        // Give the phone IME real letter presses on ADB, not committed text.
        // Accessibility retains its existing direct-text fallback.
        final imeLetter = c.inputState == 'ADB' && RegExp(r'^[a-zA-Z]$').hasMatch(key.label);
        c.send(key.label, control: imeLetter, adbOnly: imeLetter);
        break;
      case _KeyAction.backspace: c.send('VK_BACK', control: true); break;
      case _KeyAction.enter: c.send('VK_ENTER', control: true); break;
      case _KeyAction.space:
        final adb = c.inputState == 'ADB';
        c.send(adb ? 'VK_SPACE' : ' ', control: adb, adbOnly: adb);
        break;
      case _KeyAction.shift: c.toggleCase(); break;
      case _KeyAction.numbers: c._selectPage(_KeyPage.numbers); break;
      case _KeyAction.letters: c._selectPage(_KeyPage.letters); break;
      case _KeyAction.symbols: c._selectPage(_KeyPage.symbols); break;
      case _KeyAction.language: c.send('VK_LANGUAGE_SWITCH', control: true, adbOnly: true); break;
      case _KeyAction.gap: break;
    }
  }

  Widget _key(_KeyCap key, bool interactive) {
    if (key.action == _KeyAction.gap) return const SizedBox.expand();
    final enabled = key.isLocal || (c.canSend &&
        (key.action != _KeyAction.language || c.inputState == 'ADB'));
    final selected = key.action == _KeyAction.shift && c.uppercase;
    final primary = key.action == _KeyAction.enter;
    final background = primary ? _accentColor : selected ? const Color(0xffcfe0ff)
        : key.action == _KeyAction.text || key.action == _KeyAction.space ? _keyColor : _functionColor;
    final foreground = primary ? Colors.white : selected ? _accentColor : _inkColor;
    final labelColor = interactive && !enabled ? foreground.withOpacity(0.4) : foreground;
    final radius = BorderRadius.circular(7);
    final label = FittedBox(fit: BoxFit.scaleDown, child: key.icon != null
        ? Icon(key.icon, size: 22, color: labelColor)
        : Text(key.label, style: TextStyle(color: labelColor,
            fontSize: key.action == _KeyAction.text ? 21 : 13,
            fontWeight: primary ? FontWeight.w600 : FontWeight.w400)));
    return Padding(padding: const EdgeInsets.all(3), child: DecoratedBox(
      decoration: BoxDecoration(borderRadius: radius,
        boxShadow: const [BoxShadow(color: Color(0x1c243247), offset: Offset(0, 1), blurRadius: 1)]),
      child: interactive
          ? Tooltip(message: key.action == _KeyAction.language
              ? c.inputState == 'ADB' ? '切换手机输入语言（需手机输入法支持）'
                  : '仅无障碍时，请点击投屏内手机输入法的中英键'
              : key.label, child: TextButton(
              onPressed: enabled ? () => _press(key) : null,
              style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 2),
                minimumSize: Size.zero, tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                backgroundColor: background, disabledBackgroundColor: background.withOpacity(0.65),
                shape: RoundedRectangleBorder(borderRadius: radius)),
              child: Center(child: label)))
          : DecoratedBox(decoration: BoxDecoration(color: background, borderRadius: radius),
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: 2), child: Center(child: label))),
    ));
  }

  Widget _keyRows({bool interactive = false, bool localControlsOnly = false}) =>
      Padding(padding: const EdgeInsets.fromLTRB(3, 0, 3, 4),
        child: Column(children: _rows().map((row) => Expanded(child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: row.map((key) => Expanded(flex: key.flex,
            child: localControlsOnly
                ? key.isLocal ? Material(type: MaterialType.transparency,
                    child: Listener(behavior: HitTestBehavior.opaque, child: _key(key, true)))
                    : const SizedBox.expand()
                : _key(key, interactive))).toList(),
        ))).toList()),
      );

  Widget _keyBody(bool interactive) => ClipRRect(
    borderRadius: const BorderRadius.vertical(bottom: Radius.circular(12)),
    child: Material(color: _panelColor,
      child: _keyRows(interactive: interactive),
    ),
  );
}
