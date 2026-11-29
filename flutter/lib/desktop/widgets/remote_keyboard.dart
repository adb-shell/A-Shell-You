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
enum _KeyPage { numbers, letters, symbols }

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
  _KeyPage _page = _KeyPage.numbers;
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

  String get _placementKey => '${target.name}:${mode.name}';
  Rect get placement => _placements[_placementKey] ??
      const Rect.fromLTWH(0.05, 0.65, 0.9, 0.3);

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
    opacity = opacity < 0.5 ? 0.55 : opacity < 0.7 ? 0.8 : 0.3;
    _notify();
  }

  void send(String value, {bool control = false}) {
    if (!canSend) { _cancelPending(); return; }
    if (_pending.length >= 32) {
      notice = '输入过快，请稍后再试';
      _notify();
      return;
    }
    _pending.add(_KeyboardStroke(value, control, _epoch));
    unawaited(_flush());
  }

  Future<void> _flush() async {
    if (_sending || _disposed) return;
    _sending = true;
    try {
      while (_pending.isNotEmpty && !_disposed) {
        final stroke = _pending.removeFirst();
        if (!canSend || stroke.epoch != _epoch) { _pending.clear(); break; }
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
  const _KeyboardStroke(this.value, this.control, this.epoch);
  final String value;
  final bool control;
  final int epoch;
}

/// A sibling ABOVE the surface's pointer listeners, never their descendant.
class RemoteKeyboardLayer extends StatefulWidget {
  const RemoteKeyboardLayer({super.key, required this.controller,
    required this.target, this.alignment = Alignment.center});
  final RemoteKeyboardController controller;
  final RemoteKeyboardTarget target;
  final Alignment alignment;

  @override
  State<RemoteKeyboardLayer> createState() => _RemoteKeyboardLayerState();
}

class _RemoteKeyboardLayerState extends State<RemoteKeyboardLayer> {
  RemoteKeyboardController get c => widget.controller;
  Size? _sourceSize;
  bool _geometryPending = false;
  Rect? _gestureRect;
  Offset? _gesturePosition;
  Rect? _imageGeometry;
  Size? _viewport;

  void _endGesture() { _gestureRect = null; _gesturePosition = null; }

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
      final image = _imageRect(constraints.biggest);
      if (_imageGeometry != image || _viewport != constraints.biggest) {
        _endGesture();
        _imageGeometry = image;
        _viewport = constraints.biggest;
      }
      final hasFrame = widget.target == RemoteKeyboardTarget.adb
          ? c.mirror.hasFrame.value : !waiting;
      if (!peerReady || !c.available || !hasFrame || c.target != widget.target ||
          c.mode == RemoteKeyboardMode.hidden || image.isEmpty ||
          paused || resuming || _geometryPending) {
        return const SizedBox.shrink();
      }
      final box = constraints.biggest;
      if (box.width < 128 || box.height < 192) return const SizedBox.shrink();
      final visual = c.mode == RemoteKeyboardMode.visual;
      final placement = c.placement;
      final minWidth = math.min(160.0, box.width - 16);
      // Visual hints must follow the image exactly, including zoom/scroll beyond
      // the viewport. Clip the layer instead of moving/scaling its keys off target.
      final width = visual ? image.width * placement.width
          : (image.width * placement.width).clamp(minWidth, box.width - 16).toDouble();
      final height = visual ? image.height * placement.height
          : (image.height * placement.height).clamp(80.0, box.height - 112).toDouble();
      final left = visual ? image.left + image.width * placement.left
          : (image.left + image.width * placement.left).clamp(8.0, box.width - width - 8).toDouble();
      final top = visual ? image.top + image.height * placement.top
          : (image.top + image.height * placement.top).clamp(76.0, box.height - height - 36).toDouble();
      final keys = Rect.fromLTWH(left, top, width, height);
      final chromeWidth = math.min(math.max(224.0, width), box.width - 16);
      final chromeLeft = (keys.center.dx - chromeWidth / 2)
          .clamp(8.0, box.width - chromeWidth - 8).toDouble();
      Widget chrome(Widget child, double height) => _chrome(FittedBox(fit: BoxFit.fill,
          child: SizedBox(width: math.max(224.0, chromeWidth), height: height, child: child)));
      void place(Rect rect) => c.place(Rect.fromLTWH(
        (rect.left - image.left) / image.width,
        (rect.top - image.top) / image.height,
        rect.width / image.width, rect.height / image.height,
      ));
      void move(Offset delta) {
        final base = _gestureRect ?? keys;
        final next = Rect.fromLTWH(
          (base.left + delta.dx).clamp(visual ? image.left : 8.0,
              visual ? math.max(image.left, image.right - base.width) : box.width - base.width - 8).toDouble(),
          (base.top + delta.dy).clamp(visual ? image.top : 76.0,
              visual ? math.max(image.top, image.bottom - base.height) : box.height - base.height - 36).toDouble(),
          base.width, base.height,
        );
        _gestureRect = next;
        place(next);
      }
      void resize(Offset delta) {
        final base = _gestureRect ?? keys;
        final next = Rect.fromLTWH(base.left, base.top,
          (base.width + delta.dx).clamp(visual ? math.min(48.0, image.width) : minWidth,
              visual ? math.max(math.min(48.0, image.width), image.right - base.left)
                  : box.width - base.left - 8).toDouble(),
          (base.height + delta.dy).clamp(visual ? math.min(48.0, image.height) : 80.0,
              visual ? math.max(math.min(48.0, image.height), image.bottom - base.top)
                  : box.height - base.top - 36).toDouble(),
        );
        if (_gestureRect != null) _gestureRect = next;
        place(next);
      }
      return Stack(children: [
        Positioned(left: chromeLeft, top: top - 68, width: chromeWidth, height: 68,
          child: chrome(_header(move, (position) {
            _gestureRect = keys;
            _gesturePosition = position;
          }), 68)),
        Positioned.fromRect(rect: keys, child: c.mode == RemoteKeyboardMode.visual
          ? IgnorePointer(child: Opacity(opacity: c.opacity, child: _keyBody(false)))
          : ExcludeFocus(child: Listener(behavior: HitTestBehavior.opaque,
              child: _keyBody(true)))),
        Positioned(left: chromeLeft, top: keys.bottom, width: chromeWidth, height: 28,
          child: chrome(_sizeBar(width, height, resize), 28)),
        if (!c.locked)
          Positioned(left: chromeLeft + chromeWidth - 20, top: keys.bottom + 4, width: 20, height: 20,
            child: MouseRegion(cursor: SystemMouseCursors.resizeDownRight,
              child: GestureDetector(behavior: HitTestBehavior.opaque,
                onPanStart: (event) {
                  _gestureRect = keys;
                  _gesturePosition = event.globalPosition;
                },
                onPanUpdate: (event) => _drag(resize, event.globalPosition),
                onPanEnd: (_) => _endGesture(),
                onPanCancel: _endGesture,
                child: const ColoredBox(color: Color(0xff365b82),
                  child: Icon(Icons.south_east, size: 16, color: Colors.white))))),
      ]);
    })),
  );

  Widget _chrome(Widget child) => ExcludeFocus(child: Listener(
    behavior: HitTestBehavior.opaque,
    child: Material(color: const Color(0xff23364b), child: child),
  ));

  Widget _small(String label, VoidCallback? action, {bool selected = false}) =>
      SizedBox(height: 28, child: TextButton(
        onPressed: action,
        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 5),
          minimumSize: const Size(28, 28), tapTargetSize: MaterialTapTargetSize.shrinkWrap,
          foregroundColor: Colors.white, disabledForegroundColor: Colors.white38,
          backgroundColor: selected ? Colors.white24 : Colors.transparent),
        child: Text(label, style: const TextStyle(fontSize: 11)),
      ));

  Widget _header(ValueChanged<Offset> move, ValueChanged<Offset> beginMove) => Column(children: [
    SizedBox(height: 36, child: Row(children: [
      Expanded(child: MouseRegion(cursor: c.locked ? SystemMouseCursors.basic : SystemMouseCursors.move,
        child: GestureDetector(behavior: HitTestBehavior.opaque,
          onPanStart: c.locked ? null : (event) => beginMove(event.globalPosition),
          onPanUpdate: c.locked ? null : (event) => _drag(move, event.globalPosition),
          onPanEnd: (_) => _endGesture(),
          onPanCancel: _endGesture,
          child: Padding(padding: const EdgeInsets.only(left: 8), child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('OpenWorld', style: TextStyle(color: Colors.white, fontSize: 13,
                  fontWeight: FontWeight.w600)),
              Text(c.mode == RemoteKeyboardMode.visual ? '虚拟模式 · 点击穿透' : '实体模式 · ${c.inputState}',
                maxLines: 1, overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white70, fontSize: 10)),
            ])),
        ))),
      _small(c.locked ? '解锁' : '锁定', c.toggleLock),
      _small('关闭', c.close),
    ])),
    SizedBox(height: 32, child: Row(children: [
      for (final page in _KeyPage.values)
        Expanded(child: _small(page == _KeyPage.numbers ? '123' : page == _KeyPage.letters ? 'ABC' : '#+=',
            () => c._selectPage(page), selected: page == c._page)),
      _small(c.uppercase ? '大写' : '小写', c._page == _KeyPage.letters ? c.toggleCase : null),
      if (c.mode == RemoteKeyboardMode.visual) _small('透明', c.cycleOpacity),
      _small('复位', c.resetPlacement),
    ])),
  ]);

  Widget _sizeBar(double width, double height, ValueChanged<Offset> resize) => Row(children: [
    _small('宽−', c.locked ? null : () => resize(const Offset(-8, 0))),
    _small('宽+', c.locked ? null : () => resize(const Offset(8, 0))),
    _small('高−', c.locked ? null : () => resize(const Offset(0, -8))),
    _small('高+', c.locked ? null : () => resize(const Offset(0, 8))),
    Expanded(child: Tooltip(message: c.notice.isEmpty ? '拖动右下角自由调整尺寸' : c.notice,
      child: Text('${width.round()} × ${height.round()}', textAlign: TextAlign.center,
        maxLines: 1, style: const TextStyle(color: Colors.white70, fontSize: 10)))),
    const SizedBox(width: 20),
  ]);

  List<List<String>> _rows() {
    if (c._page == _KeyPage.numbers) {
      return [['1', '2', '3'], ['4', '5', '6'], ['7', '8', '9'], ['回车', '0', '删除']];
    }
    final rows = c._page == _KeyPage.letters
        ? ['1234567890', 'qwertyuiop', 'asdfghjkl', 'zxcvbnm']
            .map((row) => (c.uppercase ? row.toUpperCase() : row).split('')).toList()
        : <List<String>>[
            ['!', '@', '#', r'$', '%', '^', '&', '*', '(', ')'],
            ['-', '_', '=', '+', '[', ']', '{', '}', '\\', '|'],
            [';', ':', "'", '"', ',', '.', '/', '?', '<', '>'],
            ['~', '`'],
          ];
    return [...rows, ['空格', '删除', '回车']];
  }

  void _press(String key) {
    if (key == '删除') c.send('VK_BACK', control: true);
    else if (key == '回车') c.send('VK_ENTER', control: true);
    else c.send(key == '空格' ? ' ' : key);
  }

  Widget _keyBody(bool interactive) => Material(
    color: const Color(0xffedf1f5),
    child: Column(children: _rows().map((row) => Expanded(child: Row(
      children: row.map((key) => Expanded(child: Padding(
        padding: const EdgeInsets.all(2),
        child: interactive
          ? SizedBox.expand(child: TextButton(
              onPressed: c.canSend ? () => _press(key) : null,
              style: TextButton.styleFrom(padding: EdgeInsets.zero, minimumSize: Size.zero,
                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                foregroundColor: const Color(0xff142c42), backgroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))),
              child: FittedBox(fit: BoxFit.scaleDown, child: Text(key, style: const TextStyle(fontSize: 16)))))
          : DecoratedBox(decoration: BoxDecoration(color: Colors.white,
              border: Border.all(color: const Color(0xff526d86)), borderRadius: BorderRadius.circular(4)),
              child: Center(child: FittedBox(fit: BoxFit.scaleDown,
                child: Text(key, style: const TextStyle(color: Color(0xff142c42), fontSize: 16))))),
      ))).toList(),
    ))).toList()),
  );
}
