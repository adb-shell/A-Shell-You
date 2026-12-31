import 'dart:async';
import 'dart:convert';
import 'dart:typed_data';

import 'package:flutter/widgets.dart';
import 'package:flutter/services.dart';
import 'package:uuid/uuid.dart';

import '../../common.dart' show showToast;
import '../../models/model.dart';
import '../../models/platform_model.dart' show bind;
import 'call_mask_config.dart';
import 'remote_adb_session_state.dart';
import 'remote_adb_controller.dart';
import 'adb_frame_native.dart' if (dart.library.html) 'adb_frame_stub.dart';

/// Separate media subscription; only the dedicated ADB touch capability is shared with input.
class RemoteAdbMirror extends ChangeNotifier {
  RemoteAdbMirror(this.ffi, {this.sessionState}) {
    ffi.ffiModel.addListener(_peerChanged);
    _peerChanged();
  }

  final FFI ffi;
  final RemoteAdbSessionState? sessionState;
  PeerInfo? _peer;
  Timer? _timer;
  bool _disposed = false;
  bool _ready = false;
  bool _watching = false;
  bool _polling = false;
  bool _screenPaused = false;
  final Set<RemoteAdbController> _pasteRequests = {};
  int _accessibilityPasteCount = 0;
  int _epoch = 0;
  int _watchFailures = 0;
  Future<void> _transition = Future<void>.value();
  final List<Map<String, dynamic>> _touchQueue = [];
  bool _touchSending = false;
  int _touchSequence = 0;
  int _controlSequence = 0;
  int _videoRequest = 0, _privacyRequest = 0, _maskRequest = 0, _callRequest = 0, _accCallRequest = 0;
  int _stateRevision = 0;
  String? _remoteInstance;
  bool? _desiredEnabled, _desiredPrivacyEnabled, _desiredMaskEnabled, _desiredCallEnabled,
      _desiredAccCallEnabled;
  String _desiredFormat = '';
  Timer? _commandDeadline;
  Timer? _privacyDeadline;
  Timer? _maskDeadline;
  Timer? _callDeadline;
  Timer? _accCallDeadline;
  String phase = 'idle';
  String _remoteError = '';
  String _requestError = '';
  String get error => _requestError.isNotEmpty ? _requestError : _remoteError;
  bool supported = false;
  bool screenshotSupported = false;
  bool layoutSupported = false;
  int sourceWidth = 0, sourceHeight = 0;
  String format = '';
  bool privacySupported = false;
  String privacyPhase = 'idle';
  String _privacyRemoteError = '';
  String _privacyRequestError = '';
  String get privacyError => _privacyRequestError.isNotEmpty ? _privacyRequestError : _privacyRemoteError;
  bool maskSupported = false;
  String maskPhase = 'idle';
  String _maskRemoteError = '';
  String _maskRequestError = '';
  String get maskError => _maskRequestError.isNotEmpty ? _maskRequestError : _maskRemoteError;
  bool callSupported = false;
  String callPhase = 'idle';
  String _callRemoteError = '';
  String _callRequestError = '';
  String get callError => _callRequestError.isNotEmpty ? _callRequestError : _callRemoteError;
  bool accCallSupported = false;
  String accCallPhase = 'idle';
  String _accCallRemoteError = '';
  String _accCallRequestError = '';
  String get accCallError =>
      _accCallRequestError.isNotEmpty ? _accCallRequestError : _accCallRemoteError;
  final ValueNotifier<bool> hasFrame = ValueNotifier(false);
  final ValueNotifier<int> frameUpdates = ValueNotifier(0);
  bool adbPriority = false;
  bool touchReady = false;
  String inputError = '';
  Uint8List? image;
  int rgbaWidth = 0, rgbaHeight = 0;
  int _generation = 0;
  int get frameGeneration => _generation;
  String _owner = Uuid().v4();

  bool get active => phase == 'starting' || phase == 'streaming' || phase == 'stopping';
  bool get screenshotMode => format == 'jpeg';
  bool get layoutMode => format == 'layout';
  bool _canStartMode(String target) => _watching && supported && !ffi.ffiModel.viewOnly &&
      (_desiredEnabled != null ? _desiredEnabled == false || _desiredFormat != target
          : phase == 'stopping' || !active || (format.isEmpty ? 'h264' : format) != target);
  bool _canStopMode(String target) => _watching && supported && !ffi.ffiModel.viewOnly &&
      (_desiredEnabled != null ? _desiredEnabled == true && _desiredFormat == target
          : (active || error.isNotEmpty) && (format.isEmpty ? 'h264' : format) == target);
  bool get canStart => _canStartMode('h264');
  bool get canScreenshot => screenshotSupported && _canStartMode('jpeg');
  bool get canLayout => layoutSupported && _canStartMode('layout');
  bool get canStopVideo => _canStopMode('h264');
  bool get canStopScreenshot => _canStopMode('jpeg');
  bool get canStopLayout => _canStopMode('layout');
  // Opposite intents stay available during teardown; Android retains one latest target.
  // Privacy layers only need the verified ADB Shell; they do not depend on touch takeover.
  bool get canBlackOn => _watching && privacySupported && !ffi.ffiModel.viewOnly &&
      (_desiredPrivacyEnabled != null ? _desiredPrivacyEnabled == false
          : privacyPhase != 'starting' && privacyPhase != 'on');
  bool get canBlackOff => _watching && privacySupported && _desiredPrivacyEnabled != false && !ffi.ffiModel.viewOnly;
  String get privacySummary => privacyError.isNotEmpty ? privacyError
      : privacyPhase == 'on' ? '手机黑色遮罩已开启；PC 继续接收底层画面'
      : privacyPhase == 'starting' ? '正在建立手机黑色遮罩…'
      : privacyPhase == 'stopping' ? '正在移除手机黑色遮罩…' : '手机黑色遮罩未开启';
  bool get canMaskOn => _watching && maskSupported && !ffi.ffiModel.viewOnly &&
      (_desiredMaskEnabled != null ? _desiredMaskEnabled == false
          : maskPhase != 'starting' && maskPhase != 'on');
  bool get canMaskOff => _watching && maskSupported && _desiredMaskEnabled != false && !ffi.ffiModel.viewOnly;
  String get maskSummary => maskError.isNotEmpty ? maskError
      : maskPhase == 'on' ? '手机上半屏遮罩已开启；PC 继续接收底层画面'
      : maskPhase == 'starting' ? '正在建立手机上半屏遮罩…'
      : maskPhase == 'stopping' ? '正在移除手机上半屏遮罩…' : '手机上半屏遮罩未开启';
  bool get callAvailable => _watching && callSupported && !ffi.ffiModel.viewOnly;
  bool get canCallOn => callAvailable &&
      (_desiredCallEnabled != null ? _desiredCallEnabled == false
          : callPhase != 'starting' && callPhase != 'stopping');
  bool get canCallOff => callAvailable && _desiredCallEnabled != false;
  String get callSummary => callError.isNotEmpty ? callError
      : callPhase == 'on' ? '手机显示通话遮罩；PC 继续看到底层画面'
      : callPhase == 'starting' ? '正在建立通话遮罩…'
      : callPhase == 'stopping' ? '正在移除通话遮罩…' : '通话遮罩未开启';
  bool get accCallAvailable => _watching && accCallSupported && !ffi.ffiModel.viewOnly;
  bool get canAccCallOn => accCallAvailable &&
      (_desiredAccCallEnabled != null ? _desiredAccCallEnabled == false
          : accCallPhase != 'starting' && accCallPhase != 'stopping');
  bool get canAccCallOff => accCallAvailable && _desiredAccCallEnabled != false;
  String get accCallSummary => accCallError.isNotEmpty ? accCallError
      : accCallPhase == 'on' ? '手机显示无障碍通话遮罩；PC 使用近似还原画面'
      : accCallPhase == 'starting' ? '正在建立无障碍通话遮罩…'
      : accCallPhase == 'stopping' ? '正在移除无障碍通话遮罩…' : '无障碍通话遮罩未开启';
  String get summary => error.isNotEmpty ? error : phase == 'starting' ? (layoutMode ? '正在读取界面布局…' : screenshotMode ? '正在启动无视…' : '正在启动投屏…')
      : phase == 'stopping' ? '正在关闭所有 PC 的 ADB 画面…'
      : phase == 'streaming' ? (image == null ? '等待画面…' : '画面传输中')
      : phase == 'waiting' ? '正在确认画面能力…' : 'ADB 画面未开启';

  Future<String?> _call(String action, {String? owner, int? sequence,
      Map<String, dynamic> extra = const {}, Duration timeout = const Duration(seconds: 5)}) => bind.sessionGetCommon(
      sessionId: ffi.sessionId, key: 'adb_video', param: jsonEncode({'action': action, 'owner': owner ?? _owner,
        if (sequence != null) 'sequence': sequence, ...extra}))
      .timeout(timeout);

  bool _canPaste(int epoch) => !_disposed && epoch == _epoch && _watching &&
      !ffi.ffiModel.viewOnly && ffi.ffiModel.permissions['clipboard'] != false &&
      !bind.sessionGetToggleOptionSync(sessionId: ffi.sessionId, arg: 'disable-clipboard') &&
      sessionState?.snapshot?['connected'] == true && sessionState?.snapshot?['textInputSupported'] == true;

  Future<void> _pasteClipboard(int epoch) async {
    if (!_canPaste(epoch)) return;
    if (_pasteRequests.length >= 4) { showToast('粘贴正在处理，请稍后重试。'); return; }
    final controller = RemoteAdbController(ffi.sessionId, sessionState: sessionState);
    _pasteRequests.add(controller);
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      if (!_canPaste(epoch) || !_pasteRequests.contains(controller)) return;
      final text = data?.text ?? '';
      if (text.isEmpty) { showToast('电脑剪贴板中没有文本。'); return; }
      final error = RemoteAdbController.validatePasteText(text);
      if (error != null) { showToast(error); return; }
      final result = await controller.run('paste', {'text': text});
      if (result == null && !_disposed && epoch == _epoch) showToast(controller.message);
    } catch (_) {
      if (!_disposed && epoch == _epoch) showToast('无法读取电脑剪贴板，请重试。');
    } finally {
      // Reconnect/disposal may already have cancelled and disposed this request.
      if (_pasteRequests.remove(controller)) controller.dispose();
    }
  }

  void _cancelPastes() {
    for (final controller in _pasteRequests) { controller.dispose(); }
    _pasteRequests.clear();
  }

  bool _canPasteAccessibility(int epoch) => !_disposed && epoch == _epoch &&
      _watching && ffi.ffiModel.isPeerAndroid && !ffi.ffiModel.viewOnly &&
      ffi.ffiModel.keyboard && ffi.ffiModel.permissions['clipboard'] != false &&
      !bind.sessionGetToggleOptionSync(sessionId: ffi.sessionId, arg: 'disable-clipboard') &&
      sessionState?.snapshot?['connected'] != true;

  Future<void> _pasteAccessibilityClipboard(int epoch) async {
    if (!_canPasteAccessibility(epoch)) return;
    if (_accessibilityPasteCount >= 4) { showToast('粘贴正在处理，请稍后重试。'); return; }
    final instance = _remoteInstance;
    _accessibilityPasteCount++;
    try {
      final data = await Clipboard.getData(Clipboard.kTextPlain);
      if (!_canPasteAccessibility(epoch) || instance != _remoteInstance) return;
      final text = data?.text ?? '';
      if (text.isEmpty) { showToast('电脑剪贴板中没有文本。'); return; }
      final error = RemoteAdbController.validatePasteText(text);
      if (error != null) { showToast(error); return; }
      await bind.sessionInputString(sessionId: ffi.sessionId, value: text);
    } catch (_) {
      if (!_disposed && epoch == _epoch) showToast('无法粘贴电脑文本，请重试。');
    } finally {
      _accessibilityPasteCount--;
    }
  }

  void _peerChanged() {
    final model = ffi.ffiModel;
    final paused = model.screenPausedByDeveloper.value;
    if (paused != _screenPaused) {
      _screenPaused = paused;
      _touchQueue.clear();
      _cancelPastes();
      image = null;
      hasFrame.value = false;
      frameUpdates.value++;
      notifyListeners();
    }
    final ready = model.isPeerAndroid && model.pi.isSet.value;
    if (ready == _ready && identical(_peer, model.pi)) return;
    _peer = model.pi;
    _ready = ready;
    final epoch = ++_epoch;
    _cancelPastes();
    final oldOwner = _owner;
    final newOwner = _owner = Uuid().v4();
    _timer?.cancel();
    _watching = false;
    _watchFailures = 0;
    _polling = false;
    _commandDeadline?.cancel();
    _privacyDeadline?.cancel();
    _maskDeadline?.cancel();
    _callDeadline?.cancel();
    _accCallDeadline?.cancel();
    privacySupported = false;
    privacyPhase = 'idle';
    _privacyRemoteError = '';
    _privacyRequestError = '';
    maskSupported = false;
    maskPhase = 'idle';
    _maskRemoteError = '';
    _maskRequestError = '';
    callSupported = false;
    callPhase = 'idle';
    _callRemoteError = '';
    _callRequestError = '';
    accCallSupported = false;
    accCallPhase = 'idle';
    _accCallRemoteError = '';
    _accCallRequestError = '';
    supported = false;
    screenshotSupported = false;
    layoutSupported = false;
    sourceWidth = 0; sourceHeight = 0;
    _touchQueue.clear();
    _touchSequence = 0;
    _controlSequence = 0;
    _videoRequest = 0; _privacyRequest = 0; _maskRequest = 0; _callRequest = 0;
    _accCallRequest = 0;
    _stateRevision = 0;
    _remoteInstance = null;
    _desiredEnabled = null; _desiredPrivacyEnabled = null; _desiredMaskEnabled = null;
    _desiredCallEnabled = null;
    _desiredAccCallEnabled = null;
    _desiredFormat = '';
    format = '';
    adbPriority = false;
    ffi.inputModel.adbTouchPriority = false;
    touchReady = false;
    inputError = '';
    image = null;
    phase = ready ? 'waiting' : 'idle';
    _remoteError = '';
    _requestError = '';
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_disposed && epoch == _epoch) {
        hasFrame.value = phase == 'streaming' && image != null;
        notifyListeners();
      }
    });
    // Serialize old unwatch/new watch, including rapid reconnect and widget disposal.
    _transition = _transition.then((_) async {
      await _call('unwatch', owner: oldOwner);
      if (_disposed || epoch != _epoch || !ready) return;
      await _subscribe(epoch, newOwner);
    }).catchError((Object _) => _retrySubscription(epoch));
  }

  Future<void> _subscribe(int epoch, String owner) async {
    if (_disposed || epoch != _epoch || !_ready) return;
    if (await _call('watch', owner: owner) == null) throw StateError('ADB watch unavailable');
    if (_disposed || epoch != _epoch) return;
    _watching = true;
    _watchFailures = 0;
    _requestError = '';
    _schedulePoll(epoch);
    notifyListeners();
  }

  void _retrySubscription(int epoch) {
    if (_disposed || epoch != _epoch || !_ready) return;
    _watching = false;
    phase = 'error';
    _requestError = 'ADB 通讯暂时中断，正在恢复订阅…';
    _watchFailures = (_watchFailures + 1).clamp(1, 5).toInt();
    _timer?.cancel();
    _timer = Timer(Duration(seconds: 1 << _watchFailures), () {
      _transition = _transition.then((_) => _subscribe(epoch, _owner))
          .catchError((Object _) => _retrySubscription(epoch));
    });
    notifyListeners();
  }

  void _schedulePoll(int epoch, [int elapsed = 0]) {
    final interval = phase == 'streaming' ? 16 : 100;
    _timer = Timer(Duration(milliseconds: (interval - elapsed).clamp(1, interval).toInt()), () async {
      final started = Stopwatch()..start();
      await _poll(epoch);
      if (!_disposed && epoch == _epoch && _watching) _schedulePoll(epoch, started.elapsedMilliseconds);
    });
  }

  Future<void> _poll(int epoch) async {
    if (_disposed || _polling || !_watching || epoch != _epoch) return;
    _polling = true;
    try {
      final raw = await _call('poll');
      if (_disposed || epoch != _epoch) return;
      if (raw == null) { _retrySubscription(epoch); return; }
      final value = jsonDecode(raw) as Map<String, dynamic>;
      final adbState = value['adbState'];
      final instance = adbState is Map ? adbState['instance'] as String? : null;
      if (_remoteInstance != null && instance != null && instance != _remoteInstance) {
        _cancelPastes();
        _desiredEnabled = null; _desiredPrivacyEnabled = null; _desiredMaskEnabled = null; _desiredCallEnabled = null;
        _desiredAccCallEnabled = null;
        _commandDeadline?.cancel(); _privacyDeadline?.cancel(); _maskDeadline?.cancel(); _callDeadline?.cancel();
        _accCallDeadline?.cancel();
        _touchQueue.clear();
        _requestError = ''; _privacyRequestError = ''; _maskRequestError = ''; _callRequestError = '';
        _accCallRequestError = '';
      }
      if (instance != null) _remoteInstance = instance;
      if (adbState is Map) sessionState?.acceptSnapshot(Map<String, dynamic>.from(adbState));
      if (adbState is Map && adbState['connected'] != true) _cancelPastes();
      final pasteRequests = ((value['pasteRequests'] as num?)?.toInt() ?? 0).clamp(0, 4);
      for (var i = 0; i < pasteRequests; i++) {
        unawaited(_pasteClipboard(epoch));
      }
      final accessibilityPasteRequests =
          ((value['accessibilityPasteRequests'] as num?)?.toInt() ?? 0).clamp(0, 4);
      for (var i = 0; i < accessibilityPasteRequests; i++) {
        unawaited(_pasteAccessibilityClipboard(epoch));
      }
      final next = value['state'] as String? ?? 'idle';
      final nextError = value['error'] as String? ?? '';
      final nextGeneration = (value['generation'] as num? ?? 0).toInt();
      final nextRevision = (value['revision'] as num? ?? 0).toInt();
      final newState = nextRevision != _stateRevision;
      _stateRevision = nextRevision;
      final nextSupported = value['supported'] == true;
      final nextFormat = value['format'] as String? ?? '';
      final nextScreenshotSupported = value['screenshotSupported'] == true;
      final nextLayoutSupported = value['layoutSupported'] == true;
      final nextPrivacySupported = value['privacySupported'] == true;
      final nextPrivacyPhase = value['privacyState'] as String? ?? 'idle';
      final nextPrivacyError = value['privacyError'] as String? ?? '';
      final nextMaskSupported = value['maskSupported'] == true;
      final nextMaskPhase = value['maskState'] as String? ?? 'idle';
      final nextMaskError = value['maskError'] as String? ?? '';
      final nextCallSupported = value['callSupported'] == true;
      final nextCallPhase = value['callState'] as String? ?? 'idle';
      final nextCallError = value['callError'] as String? ?? '';
      final nextAccCallSupported = value['accCallSupported'] == true;
      final nextAccCallPhase = value['accCallState'] as String? ?? 'idle';
      final nextAccCallError = value['accCallError'] as String? ?? '';
      final frame = next == 'streaming' && !ffi.ffiModel.screenPausedByDeveloper.value
          ? takeAdbFrame(ffi.sessionId.toString(), _owner, nextGeneration) : null;
      // Verified device Shell owns priority even while the private touch transport restarts.
      final priority = adbState is Map ? adbState['supported'] == true && adbState['connected'] == true
          : value['adbPriority'] == true;
      final ready = value['touchReady'] == true;
      final touchError = value['inputError'] as String? ?? '';
      bool changed = next != phase || nextError != _remoteError || nextGeneration != _generation || supported != nextSupported
          || format != nextFormat || screenshotSupported != nextScreenshotSupported || layoutSupported != nextLayoutSupported;
      // An idempotent stop can reply with the SAME idle state. Acknowledge an
      // actual state event, not an unchanged cached local poll.
      final videoAcknowledged = newState && _desiredEnabled != null && (next == 'error' || nextError.isNotEmpty ||
          (_desiredEnabled == true ? nextFormat == _desiredFormat && (next == 'starting' || next == 'streaming')
              : next == 'idle' || next == 'stopping'));
      if (videoAcknowledged || (changed && _desiredEnabled == null)) {
        _desiredEnabled = null;
        _commandDeadline?.cancel(); _requestError = '';
        changed = true;
      }
      changed = changed || priority != adbPriority || ready != touchReady || touchError != inputError;
      final privacyAcknowledged = newState && _desiredPrivacyEnabled != null && (nextPrivacyPhase == 'error' ||
          (_desiredPrivacyEnabled == true ? nextPrivacyPhase == 'starting' || nextPrivacyPhase == 'on'
              : nextPrivacyPhase == 'idle' || nextPrivacyPhase == 'stopping'));
      final privacyChanged = privacyPhase != nextPrivacyPhase || _privacyRemoteError != nextPrivacyError || privacySupported != nextPrivacySupported;
      if (privacyAcknowledged || (privacyChanged && _desiredPrivacyEnabled == null)) {
        _desiredPrivacyEnabled = null;
        _privacyDeadline?.cancel();
        _privacyRequestError = '';
        changed = true;
      }
      changed = changed || privacyChanged;
      if (privacyChanged && nextPrivacyPhase == 'error' &&
          nextPrivacyError.isNotEmpty && nextPrivacyError != _privacyRemoteError) {
        showToast(nextPrivacyError);
      }
      privacySupported = nextPrivacySupported;
      privacyPhase = nextPrivacyPhase;
      _privacyRemoteError = nextPrivacyError;
      final maskAcknowledged = newState && _desiredMaskEnabled != null && (nextMaskPhase == 'error' ||
          (_desiredMaskEnabled == true ? nextMaskPhase == 'starting' || nextMaskPhase == 'on'
              : nextMaskPhase == 'idle' || nextMaskPhase == 'stopping'));
      final maskChanged = maskPhase != nextMaskPhase || _maskRemoteError != nextMaskError || maskSupported != nextMaskSupported;
      if (maskAcknowledged || (maskChanged && _desiredMaskEnabled == null)) {
        _desiredMaskEnabled = null;
        _maskDeadline?.cancel();
        _maskRequestError = '';
        changed = true;
      }
      changed = changed || maskChanged;
      if (maskChanged && nextMaskPhase == 'error' &&
          nextMaskError.isNotEmpty && nextMaskError != _maskRemoteError) {
        showToast(nextMaskError);
      }
      maskSupported = nextMaskSupported;
      maskPhase = nextMaskPhase;
      _maskRemoteError = nextMaskError;
      final callAcknowledged = newState && _desiredCallEnabled != null && (nextCallPhase == 'error' ||
          (_desiredCallEnabled == true ? nextCallPhase == 'starting' || nextCallPhase == 'on'
              : nextCallPhase == 'idle' || nextCallPhase == 'stopping'));
      final callChanged = callPhase != nextCallPhase || _callRemoteError != nextCallError || callSupported != nextCallSupported;
      if (callAcknowledged || (callChanged && _desiredCallEnabled == null)) {
        _desiredCallEnabled = null;
        _callDeadline?.cancel();
        _callRequestError = '';
        changed = true;
      }
      changed = changed || callChanged;
      if (callChanged && nextCallPhase == 'error' &&
          nextCallError.isNotEmpty && nextCallError != _callRemoteError) {
        showToast(nextCallError);
      }
      callSupported = nextCallSupported;
      callPhase = nextCallPhase;
      _callRemoteError = nextCallError;
      final accCallAcknowledged = newState && _desiredAccCallEnabled != null && (nextAccCallPhase == 'error' ||
          (_desiredAccCallEnabled == true ? nextAccCallPhase == 'starting' || nextAccCallPhase == 'on'
              : nextAccCallPhase == 'idle' || nextAccCallPhase == 'stopping'));
      final accCallChanged = accCallPhase != nextAccCallPhase ||
          _accCallRemoteError != nextAccCallError || accCallSupported != nextAccCallSupported;
      if (accCallAcknowledged || (accCallChanged && _desiredAccCallEnabled == null)) {
        _desiredAccCallEnabled = null;
        _accCallDeadline?.cancel();
        _accCallRequestError = '';
        changed = true;
      }
      changed = changed || accCallChanged;
      if (accCallChanged && nextAccCallPhase == 'error' &&
          nextAccCallError.isNotEmpty && nextAccCallError != _accCallRemoteError) {
        showToast(nextAccCallError);
      }
      accCallSupported = nextAccCallSupported;
      accCallPhase = nextAccCallPhase;
      _accCallRemoteError = nextAccCallError;
      adbPriority = priority;
      ffi.inputModel.adbTouchPriority = priority;
      touchReady = ready;
      inputError = touchError;
      _remoteError = nextError;
      if (next != 'streaming' || nextGeneration != _generation) image = null;
      phase = next;
      _generation = nextGeneration;
      supported = nextSupported;
      format = nextFormat;
      screenshotSupported = nextScreenshotSupported;
      layoutSupported = nextLayoutSupported;
      if (frame != null && phase == 'streaming') {
        final dimensions = ByteData.sublistView(frame, 0, 16);
        rgbaWidth = dimensions.getUint32(0, Endian.little);
        rgbaHeight = dimensions.getUint32(4, Endian.little);
        sourceWidth = dimensions.getUint32(8, Endian.little);
        sourceHeight = dimensions.getUint32(12, Endian.little);
        image = Uint8List.sublistView(frame, 16);
      }
      hasFrame.value = phase == 'streaming' && image != null;
      if (changed) notifyListeners();
      // Frame delivery must not rebuild the sidebar, URL field or other controls.
      else if (frame != null && phase == 'streaming') frameUpdates.value++;
    } catch (_) {
      _retrySubscription(epoch);
    } finally {
      if (epoch == _epoch) _polling = false;
    }
  }

  Future<void> touch(int event, int x, int y, int width, int height) async {
    if (_disposed || !_watching || !adbPriority || ffi.ffiModel.viewOnly) return;
    final packet = <String, dynamic>{'action': 'touch', 'owner': _owner, 'sequence': ++_touchSequence, 'event': event,
      'x': x, 'y': y, 'width': width, 'height': height};
    // Coalesce adjacent MOVE only. An unbounded future chain made drags lag behind the screen.
    if (event == 2 && _touchQueue.isNotEmpty && _touchQueue.last['event'] == 2) _touchQueue.removeLast();
    if (_touchQueue.length >= 32) {
      _touchQueue.clear();
      packet['event'] = 1; // release instead of losing UP on overload
    }
    _touchQueue.add(packet);
    await _drainTouches();
  }

  Future<void> _drainTouches() async {
    if (_touchSending) return;
    _touchSending = true;
    final epoch = _epoch;
    Map<String, dynamic>? sending;
    try {
      while (_touchQueue.isNotEmpty && !_disposed && epoch == _epoch) {
        if (!_watching || !adbPriority || ffi.ffiModel.viewOnly) { _touchQueue.clear(); break; }
        final next = _touchQueue.removeAt(0);
        sending = next;
        final result = await bind.sessionGetCommon(sessionId: ffi.sessionId, key: 'adb_video', param: jsonEncode(next))
            .timeout(const Duration(seconds: 2));
        if (result == null) throw StateError('touch unavailable');
      }
    } catch (_) {
      if (!_disposed && epoch == _epoch) {
        _touchQueue.clear();
        if (sending != null && !ffi.ffiModel.viewOnly) {
          // Higher sequence also rejects a late native DOWN after its timeout.
          final release = {...sending, 'event': 1, 'sequence': ++_touchSequence};
          try {
            await bind.sessionGetCommon(sessionId: ffi.sessionId, key: 'adb_video', param: jsonEncode(release))
                .timeout(const Duration(seconds: 2));
          } catch (_) { }
        }
      }
    } finally {
      _touchSending = false;
      // Reconnect may have enqueued an event while the old native call was completing.
      if (!_disposed && _touchQueue.isNotEmpty) _drainTouches();
    }
  }

  Future<void> setEnabled(bool enabled, {bool screenshot = false, bool layout = false}) async {
    final target = layout ? 'layout' : screenshot ? 'jpeg' : 'h264';
    if (enabled ? (layout ? !canLayout : screenshot ? !canScreenshot : !canStart) : !_canStopMode(target)) return;
    final epoch = _epoch;
    final request = _videoRequest = ++_controlSequence;
    _desiredEnabled = enabled;
    _desiredFormat = target;
    _requestError = '';
    _commandDeadline?.cancel();
    _commandDeadline = Timer(const Duration(seconds: 25), () {
      if (_disposed || epoch != _epoch || request != _videoRequest) return;
      _desiredEnabled = null;
      _requestError = 'ADB 画面操作未确认，可以再次点击关闭后重试。';
      notifyListeners();
    });
    notifyListeners();
    try {
      final scopedStop = (sessionState?.snapshot?['mirrorVersion'] as num? ?? 0) >= 2;
      final action = enabled ? (layout ? 'layout' : screenshot ? 'screenshot' : 'start')
          : scopedStop ? (layout ? 'stop_layout' : screenshot ? 'stop_screenshot' : 'stop_video') : 'stop';
      if (await _call(action, sequence: request) == null) throw StateError('offline');
    } catch (_) {
      if (!_disposed && epoch == _epoch && request == _videoRequest && _desiredEnabled != null) {
        _desiredEnabled = null;
        _commandDeadline?.cancel();
        _requestError = '远程投屏请求未发送，请检查连接。';
        notifyListeners();
      }
    }
  }

  Future<void> setBlack(bool enabled) async {
    if (enabled ? !canBlackOn : !canBlackOff) return;
    // One privacy layer on Android: a new full-screen request supersedes pending half-mask intent.
    _desiredMaskEnabled = null;
    _maskDeadline?.cancel();
    _maskRequestError = '';
    _desiredCallEnabled = null;
    _callDeadline?.cancel();
    _callRequestError = '';
    _clearAccCallIntent();
    final epoch = _epoch;
    final request = _privacyRequest = ++_controlSequence;
    _desiredPrivacyEnabled = enabled;
    _privacyRequestError = '';
    _privacyDeadline?.cancel();
    _privacyDeadline = Timer(const Duration(seconds: 30), () {
      if (_disposed || epoch != _epoch || request != _privacyRequest) return;
      _desiredPrivacyEnabled = null;
      _privacyRequestError = '黑屏操作未确认，请点击关黑屏重试。';
      notifyListeners();
    });
    notifyListeners();
    try {
      if (await _call(enabled ? 'black_on' : 'black_off', sequence: request) == null) throw StateError('offline');
    } catch (_) {
      if (!_disposed && epoch == _epoch && request == _privacyRequest && _desiredPrivacyEnabled != null) {
        _desiredPrivacyEnabled = null;
        _privacyDeadline?.cancel();
        _privacyRequestError = '黑屏请求未发送，请检查连接。';
        notifyListeners();
      }
    }
  }

  Future<void> setMask(bool enabled) async {
    if (enabled ? !canMaskOn : !canMaskOff) return;
    // One privacy layer on Android: a new upper-half request supersedes pending full-black intent.
    _desiredPrivacyEnabled = null;
    _privacyDeadline?.cancel();
    _privacyRequestError = '';
    _desiredCallEnabled = null;
    _callDeadline?.cancel();
    _callRequestError = '';
    _clearAccCallIntent();
    final epoch = _epoch;
    final request = _maskRequest = ++_controlSequence;
    _desiredMaskEnabled = enabled;
    _maskRequestError = '';
    _maskDeadline?.cancel();
    _maskDeadline = Timer(const Duration(seconds: 30), () {
      if (_disposed || epoch != _epoch || request != _maskRequest) return;
      _desiredMaskEnabled = null;
      _maskRequestError = '遮罩操作未确认，请点击关遮罩重试。';
      notifyListeners();
    });
    notifyListeners();
    try {
      if (await _call(enabled ? 'mask_on' : 'mask_off', sequence: request) == null) throw StateError('offline');
    } catch (_) {
      if (!_disposed && epoch == _epoch && request == _maskRequest && _desiredMaskEnabled != null) {
        _desiredMaskEnabled = null;
        _maskDeadline?.cancel();
        _maskRequestError = '遮罩请求未发送，请检查连接。';
        notifyListeners();
      }
    }
  }

  Future<void> setCallMask(bool enabled, {CallMaskConfig? config}) async {
    if (enabled ? (!canCallOn || config == null || !config.valid) : !canCallOff) return;
    // One privacy layer on Android: a call-mask request supersedes pending black/half intent.
    _desiredPrivacyEnabled = null;
    _privacyDeadline?.cancel();
    _privacyRequestError = '';
    _desiredMaskEnabled = null;
    _maskDeadline?.cancel();
    _maskRequestError = '';
    _clearAccCallIntent();
    final epoch = _epoch;
    final request = _callRequest = ++_controlSequence;
    _desiredCallEnabled = enabled;
    _callRequestError = '';
    _callDeadline?.cancel();
    _callDeadline = Timer(const Duration(seconds: 30), () {
      if (_disposed || epoch != _epoch || request != _callRequest) return;
      _desiredCallEnabled = null;
      _callRequestError = '通话遮罩操作未确认，请点击关闭后重试。';
      notifyListeners();
    });
    notifyListeners();
    try {
      final result = await _call(
        enabled ? 'call_on' : 'call_off',
        sequence: request,
        extra: enabled ? config!.toControllerJson() : const <String, dynamic>{},
        timeout: Duration(seconds: enabled ? 15 : 5),
      );
      if (result == null) throw StateError('offline');
    } catch (_) {
      if (!_disposed && epoch == _epoch && request == _callRequest && _desiredCallEnabled != null) {
        _desiredCallEnabled = null;
        _callDeadline?.cancel();
        _callRequestError = '通话遮罩请求未发送，请检查连接。';
        notifyListeners();
      }
    }
  }

  void _clearAccCallIntent() {
    _desiredAccCallEnabled = null;
    _accCallDeadline?.cancel();
    _accCallRequestError = '';
  }

  Future<void> setAccessibilityCallMask(bool enabled, {CallMaskConfig? config}) async {
    if (enabled ? (!canAccCallOn || config == null || !config.valid) : !canAccCallOff) return;
    // One visible call layer at a time across ADB and accessibility channels.
    _desiredPrivacyEnabled = null;
    _privacyDeadline?.cancel();
    _privacyRequestError = '';
    _desiredMaskEnabled = null;
    _maskDeadline?.cancel();
    _maskRequestError = '';
    _desiredCallEnabled = null;
    _callDeadline?.cancel();
    _callRequestError = '';
    final epoch = _epoch;
    final request = _accCallRequest = ++_controlSequence;
    _desiredAccCallEnabled = enabled;
    _accCallRequestError = '';
    _accCallDeadline?.cancel();
    _accCallDeadline = Timer(const Duration(seconds: 30), () {
      if (_disposed || epoch != _epoch || request != _accCallRequest) return;
      _desiredAccCallEnabled = null;
      _accCallRequestError = '无障碍通话遮罩操作未确认，请点击关闭后重试。';
      notifyListeners();
    });
    notifyListeners();
    try {
      final result = await _call(
        enabled ? 'acc_call_on' : 'acc_call_off',
        sequence: request,
        extra: enabled ? config!.toControllerJson() : const <String, dynamic>{},
        timeout: Duration(seconds: enabled ? 15 : 5),
      );
      if (result == null) throw StateError('offline');
    } catch (_) {
      if (!_disposed && epoch == _epoch && request == _accCallRequest && _desiredAccCallEnabled != null) {
        _desiredAccCallEnabled = null;
        _accCallDeadline?.cancel();
        _accCallRequestError = '无障碍通话遮罩请求未发送，请检查连接。';
        notifyListeners();
      }
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _cancelPastes();
    _touchQueue.clear();
    ffi.inputModel.adbTouchPriority = false;
    _epoch++;
    _timer?.cancel();
    _commandDeadline?.cancel();
    _privacyDeadline?.cancel();
    _maskDeadline?.cancel();
    _callDeadline?.cancel();
    _accCallDeadline?.cancel();
    ffi.ffiModel.removeListener(_peerChanged);
    hasFrame.dispose();
    frameUpdates.dispose();
    final owner = _owner;
    _transition.then((_) => _call('unwatch', owner: owner)).catchError((Object _) => null);
    super.dispose();
  }
}
