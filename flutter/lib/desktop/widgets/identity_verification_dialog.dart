import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';

import '../../common.dart' show SessionID, showToast;
import '../../models/platform_model.dart' show bind;

final _openIdentityDialogs = <SessionID>{};

Future<Map<String, dynamic>> _requestIdentity(
    SessionID sessionId, String action, [String id = '']) async {
  final raw = await bind.sessionGetCommon(sessionId: sessionId,
      key: 'identity_verification', param: jsonEncode({'action': action, 'id': id}));
  if (raw == null || raw.isEmpty || raw.length > 1024) {
    return {'state': 'unavailable'};
  }
  try {
    final value = jsonDecode(raw);
    return value is Map<String, dynamic> ? value : {'state': 'unavailable'};
  } catch (_) {
    return {'state': 'unavailable'};
  }
}

Future<void> closeIdentityVerification(SessionID sessionId) async {
  try {
    await _requestIdentity(sessionId, 'close_current');
    showToast('已清除本会话验证码并发出关闭请求。');
  } catch (_) {
    showToast('连接不可用；手机验证请求会在超时后关闭。');
  }
}

/// The route, rather than the auto-hiding toolbar, owns the polling timer and code.
Future<void> showIdentityVerification(BuildContext context, SessionID sessionId) async {
  if (!_openIdentityDialogs.add(sessionId)) return;
  try {
    await showDialog<void>(context: context, barrierDismissible: false,
        builder: (_) => _IdentityVerificationDialog(sessionId: sessionId));
  } finally {
    _openIdentityDialogs.remove(sessionId);
  }
}

class _IdentityVerificationDialog extends StatefulWidget {
  final SessionID sessionId;
  const _IdentityVerificationDialog({required this.sessionId});

  @override State<_IdentityVerificationDialog> createState() => _IdentityVerificationDialogState();
}

class _IdentityVerificationDialogState extends State<_IdentityVerificationDialog> {
  String _id = '';
  String _state = 'requesting';
  String _code = '';
  Timer? _timer;
  bool _polling = false;

  static const _messages = <String, String>{
    'requesting': '正在向手机发起身份验证…',
    'waiting_app': '等待手机显示验证页面。若未弹出，请在手机打开开放世界。',
    'presented': '手机已显示验证页面，等待输入双方约定的6位验证码。',
    'submitted': '已收到验证码，待人工核对。',
    'cancelled': '手机端已取消身份验证。',
    'timeout': '验证已超时，请关闭后重新发起。',
    'denied': '当前会话没有控制权限，或控制权限已暂停。',
    'busy': '手机正在处理另一个验证请求，请稍后重试。',
    'offline': '远程连接已断开，验证码已清除。请重连后重新发起。',
    'closed': '身份验证已关闭，或验证码展示已到期。',
    'unsupported': '手机未响应身份验证，请检查连接并更新手机端。',
    'unavailable': '身份验证服务不可用，请检查连接及两端版本。',
  };

  @override void initState() {
    super.initState();
    _start();
  }

  Future<void> _start() async {
    try {
      final result = await _requestIdentity(widget.sessionId, 'start');
      final id = result['id'];
      if (!mounted) {
        if (id is String && id.isNotEmpty) _close(id);
        return;
      }
      _id = id is String ? id : '';
      _apply(result);
      if (_id.isNotEmpty) {
        _timer = Timer.periodic(const Duration(milliseconds: 500), (_) => _poll());
      }
    } catch (_) {
      if (mounted) setState(() => _state = 'unavailable');
    }
  }

  void _apply(Map<String, dynamic> result) {
    final next = result['state'];
    final code = result['code'];
    setState(() {
      _state = next is String && _messages.containsKey(next) ? next : 'unavailable';
      if (_state == 'submitted') {
        if (code is String && RegExp(r'^[0-9]{6}$').hasMatch(code)) _code = code;
      } else {
        _code = '';
      }
    });
  }

  Future<void> _poll() async {
    if (_polling || !mounted) return;
    _polling = true;
    try {
      final result = await _requestIdentity(widget.sessionId, 'poll', _id);
      if (!mounted) return;
      _apply(result);
      // Continue polling a received result so disconnect/expiry clears it. No code
      // is written to settings, chat history, clipboard, diagnostics or logs.
      if (!{'requesting', 'waiting_app', 'presented', 'submitted'}.contains(_state)) {
        _timer?.cancel();
      }
    } catch (_) {
      if (mounted) setState(() { _state = 'unavailable'; _code = ''; });
      _timer?.cancel();
      _close(_id);
    } finally {
      _polling = false;
    }
  }

  Future<void> _close(String id) async {
    if (id.isEmpty) return;
    try { await _requestIdentity(widget.sessionId, 'close', id); } catch (_) { }
  }

  @override void dispose() {
    _timer?.cancel();
    _code = '';
    _close(_id);
    super.dispose();
  }

  @override Widget build(BuildContext context) {
    final waiting = {'requesting', 'waiting_app', 'presented'}.contains(_state);
    return AlertDialog(
      title: const Text('验证码收集 · 验证身份'),
      content: SizedBox(width: 400, child: SingleChildScrollView(child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('请让对方在手机输入双方提前约定的6位验证码。'),
          const SizedBox(height: 20),
          if (waiting) const LinearProgressIndicator(),
          if (waiting) const SizedBox(height: 16),
          Text(_messages[_state] ?? _messages['unavailable']!),
          const SizedBox(height: 20),
          Row(children: List.generate(6, (i) => Expanded(child: Container(
            margin: const EdgeInsets.symmetric(horizontal: 3),
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.onSurface.withOpacity(0.06),
                borderRadius: BorderRadius.circular(6)),
            child: Text(_code.length == 6 ? _code[i] : '—', textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w600)),
          )))),
          const SizedBox(height: 20),
          const Text('请自行核对是否与事先约定的一致，再决定是否继续操作。'
              '收到验证码不会自动通过认证或执行其他操作。'),
          const SizedBox(height: 10),
          Text('请求有效期2分钟；结果仅临时显示，关闭窗口或断线即清除。',
              style: Theme.of(context).textTheme.bodySmall),
        ],
      ))),
      actions: [TextButton(onPressed: () => Navigator.of(context).pop(),
          child: const Text('关闭身份验证'))],
    );
  }
}
