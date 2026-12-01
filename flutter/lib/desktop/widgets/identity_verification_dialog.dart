import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import '../../common.dart' show MyTheme;
import '../../models/model.dart' show ConnType, FFI;
import '../../models/platform_model.dart' show bind;

enum IdentityLaunchMode { normal, accessibility, adb }

extension IdentityLaunchLabel on IdentityLaunchMode {
  String get label => const ['普通一键验证', '无障碍身份验证', 'ADB身份验证'][index];
}

/// Owned by RemotePage, independent of toolbar visibility and panel rebuilds.
class IdentityVerificationController extends ChangeNotifier {
  IdentityVerificationController(this.ffi);
  final FFI ffi;
  bool visible = false;
  IdentityLaunchMode mode = IdentityLaunchMode.normal;
  String state = 'closed';
  String code = '';
  String _id = '';
  int _epoch = 0;
  bool _disposed = false;
  bool _polling = false;
  Timer? _timer;
  Future<void> _operations = Future<void>.value();

  static const messages = <String, String>{
    'requesting': '正在向手机发起身份验证…',
    'waiting_app': '等待手机显示验证页面。普通方式未弹出时，请在手机打开开放世界。',
    'presented': '手机已弹出验证页面，等待输入双方约定的6位验证码。',
    'submitted': '已收到验证码，请人工核对。',
    'cancelled': '手机端已取消身份验证。',
    'timeout': '验证已超时，请重新发起。',
    'denied': '当前会话没有控制权限，或控制权限已暂停。',
    'busy': '手机仍在处理验证请求，请稍后重试。',
    'offline': '连接已断开，验证码已清除。请重连后重新发起。',
    'closed': '身份验证已关闭，或验证码展示已到期。',
    'unsupported': '手机未响应此验证方式，请检查连接并更新手机端。',
    'unavailable': '身份验证服务不可用，请检查连接及两端版本。',
    'accessibility_unavailable': '手机无障碍服务未运行，请在手机启用后重试。',
    'adb_unavailable': '手机内置 ADB 未激活或已失效，请先激活。',
    'launch_failed': '验证页面启动失败，请检查手机端组件及系统限制后重试。',
    'launch_blocked': '未确认验证页面显示，可能被系统后台弹出策略限制。请打开手机 App 后重试。',
    'device_locked': '手机已锁屏，请由手机使用者解锁后重新发起。',
  };

  bool get waiting => const {'requesting', 'waiting_app', 'presented'}.contains(state);
  bool get _allowed => ffi.connType == ConnType.defaultConn &&
      ffi.ffiModel.isPeerAndroid && ffi.ffiModel.pi.isSet.value && !ffi.ffiModel.viewOnly;
  bool _current(int epoch) => !_disposed && epoch == _epoch;

  Future<Map<String, dynamic>> _request(String action,
      {String id = '', IdentityLaunchMode? mode}) async {
    final raw = await bind.sessionGetCommon(sessionId: ffi.sessionId,
        key: 'identity_verification', param: jsonEncode({
          'action': action, 'id': id, if (mode != null) 'launchMode': mode.name,
        }));
    if (raw == null || raw.isEmpty || raw.length > 1024) return {'state': 'unavailable'};
    try {
      final value = jsonDecode(raw);
      return value is Map<String, dynamic> ? value : {'state': 'unavailable'};
    } catch (_) {
      return {'state': 'unavailable'};
    }
  }

  void _enqueue(Future<void> Function() operation) {
    _operations = _operations.then((_) => operation()).catchError((Object _) {});
  }

  void start(IdentityLaunchMode launchMode) {
    if (_disposed) return;
    final epoch = ++_epoch;
    _timer?.cancel();
    visible = true;
    mode = launchMode;
    state = 'requesting';
    code = '';
    notifyListeners();
    // Close-before-start and epoch checks prevent rapid mode switches from
    // leaving a phone prompt behind or showing another request's result.
    _enqueue(() async {
      await _closeCurrent();
      if (!_current(epoch)) return;
      if (!_allowed) {
        _apply({'state': ffi.ffiModel.pi.isSet.value ? 'denied' : 'offline'});
        return;
      }
      try {
        final result = await _request('start', mode: launchMode);
        final id = result['id'] is String ? result['id'] as String : '';
        if (!_current(epoch)) { await _close(id); return; }
        _id = id;
        _apply(result);
        if (_id.isNotEmpty && (waiting || state == 'submitted')) {
          _timer = Timer.periodic(const Duration(milliseconds: 500), (_) => _poll());
        }
      } catch (_) {
        if (_current(epoch)) _apply({'state': 'unavailable'});
      }
    });
  }

  void _apply(Map<String, dynamic> result) {
    final next = result['state'];
    state = next is String && messages.containsKey(next) ? next : 'unavailable';
    if (state == 'submitted') {
      final value = result['code'];
      if (value is String && RegExp(r'^[0-9]{6}$').hasMatch(value)) code = value;
    } else {
      code = '';
    }
    notifyListeners();
  }

  Future<void> _poll() async {
    if (_disposed || _polling || _id.isEmpty) return;
    final epoch = _epoch;
    final id = _id;
    _polling = true;
    try {
      final result = _allowed ? await _request('poll', id: id)
          : <String, dynamic>{'state': ffi.ffiModel.pi.isSet.value ? 'denied' : 'offline'};
      if (!_current(epoch) || id != _id) return;
      _apply(result);
      // Results remain transient; keep polling to clear on disconnect/expiry.
      if (!waiting && state != 'submitted') {
        _timer?.cancel();
        await _close(id);
      }
    } catch (_) {
      if (_current(epoch)) {
        _apply({'state': 'unavailable'});
        _timer?.cancel();
        await _close(id);
      }
    } finally {
      _polling = false;
    }
  }

  Future<void> _close(String id) async {
    if (id.isEmpty) return;
    try { await _request('close', id: id); } catch (_) {}
  }

  Future<void> _closeCurrent() async {
    final id = _id;
    _id = '';
    await _close(id);
  }

  void close() {
    if (_disposed) return;
    ++_epoch;
    _timer?.cancel();
    visible = false;
    state = 'closed';
    code = '';
    notifyListeners();
    _enqueue(_closeCurrent);
  }

  @override
  void dispose() {
    _disposed = true;
    ++_epoch;
    _timer?.cancel();
    code = '';
    _enqueue(_closeCurrent);
    super.dispose();
  }
}

/// Same translucent canvas and light text as the adjacent runtime monitors.
class IdentityVerificationPanel extends StatelessWidget {
  const IdentityVerificationPanel({super.key, required this.controller});
  final IdentityVerificationController controller;

  @override
  Widget build(BuildContext context) => Material(
    color: MyTheme.canvasColor.withAlpha(150),
    child: SizedBox(width: 244, child: Padding(
      padding: const EdgeInsets.all(10),
      child: DefaultTextStyle(
        style: const TextStyle(color: Color(0xFFD2D2D2), fontSize: 12),
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              const Expanded(child: Text('身份验证 · 验证码收集',
                  style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600))),
              IconButton(onPressed: controller.close, tooltip: '关闭身份验证',
                  padding: EdgeInsets.zero, constraints: const BoxConstraints.tightFor(width: 24, height: 24),
                  icon: const Icon(Icons.close, color: Colors.white70, size: 18)),
            ]),
            Text(controller.mode.label, style: const TextStyle(color: Colors.lightBlueAccent)),
            const SizedBox(height: 8),
            if (controller.waiting) const LinearProgressIndicator(minHeight: 2),
            if (controller.waiting) const SizedBox(height: 8),
            Text(IdentityVerificationController.messages[controller.state] ?? '验证状态不可用'),
            const SizedBox(height: 10),
            Row(children: List.generate(6, (i) => Expanded(child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              padding: const EdgeInsets.symmetric(vertical: 8),
              decoration: BoxDecoration(color: Colors.white.withOpacity(0.10),
                  borderRadius: BorderRadius.circular(4)),
              child: Text(controller.code.length == 6 ? controller.code[i] : '—',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 22, color: Colors.white, fontWeight: FontWeight.w600)),
            )))),
            const SizedBox(height: 10),
            const Text('请与双方事先约定的6位验证码核对，再决定是否继续操作。'),
            const SizedBox(height: 6),
            const Text('2分钟内输入；结果临时展示，关闭或断线即清除。',
                style: TextStyle(fontSize: 11, color: Colors.white54)),
          ]),
      ),
    )),
  );
}
