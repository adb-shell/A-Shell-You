import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'package:ffi/ffi.dart';
import 'package:flutter/foundation.dart';

typedef _AuthNative = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>);
typedef _Auth = Pointer<Utf8> Function(Pointer<Utf8>, Pointer<Utf8>);
typedef _FreeNative = Void Function(Pointer<Utf8>);
typedef _Free = void Function(Pointer<Utf8>);

bool get deviceKeyEnabled => Platform.isWindows;

void setDeviceActivationCode(String code) {
  if (!deviceKeyEnabled) return;
  final call = DynamicLibrary.open('openworld.dll').lookupFunction<
      Void Function(Pointer<Utf8>),
      void Function(Pointer<Utf8>)>('openworld_device_activation');
  final value = code.toNativeUtf8();
  try {
    call(value);
  } finally {
    calloc.free(value);
  }
}

void updateAccountLease(String token) {
  if (!deviceKeyEnabled) return;
  final call = DynamicLibrary.open('openworld.dll').lookupFunction<
      Void Function(Pointer<Utf8>),
      void Function(Pointer<Utf8>)>('openworld_account_lease');
  final value = token.toNativeUtf8();
  try {
    call(value);
  } finally {
    calloc.free(value);
  }
}

Map<String, dynamic> _callDeviceKey(Map<String, String> request) {
  final library = DynamicLibrary.open('openworld.dll');
  final auth =
      library.lookupFunction<_AuthNative, _Auth>('openworld_device_auth');
  final free =
      library.lookupFunction<_FreeNative, _Free>('openworld_device_auth_free');
  final server = request['server']!.toNativeUtf8();
  final message = request['message']?.toNativeUtf8() ?? nullptr;
  Pointer<Utf8> result = nullptr;
  try {
    result = auth(server, message);
    if (result == nullptr) throw StateError('无法读取 Windows 设备密钥');
    final data = jsonDecode(result.toDartString()) as Map<String, dynamic>;
    if (data['error'] == 'HTTPS_API_REQUIRED')
      throw StateError('请先配置 HTTPS API 地址，再激活此电脑');
    final error = data['error'];
    if (error != null) {
      if (error == 'DEVICE_KEY_BUSY') {
        throw StateError('另一进程正在准备设备密钥，请稍后重试');
      }
      if (error == 'DEVICE_KEY_STORAGE_UNAVAILABLE') {
        throw StateError('无法保存设备身份，请检查当前 Windows 用户配置目录权限');
      }
      if (error == 'DEVICE_KEY_MISSING' ||
          error == 'DEVICE_KEY_CHANGED' ||
          error == 'DEVICE_KEY_PIN_INVALID') {
        throw StateError('原设备密钥或身份记录不可用，请恢复原 Windows 用户环境，或联系管理员重新激活');
      }
      final code = RegExp(r'\([0-9a-fA-F]{8}\)').firstMatch('$error')?.group(0);
      throw StateError(
          'Windows 设备密钥操作失败${code == null ? '' : ' $code'}，请检查当前用户密钥存储；原 TPM 密钥需保持 TPM 可用');
    }
    return data;
  } finally {
    if (result != nullptr) free(result);
    calloc.free(server);
    if (message != nullptr) calloc.free(message);
  }
}

Future<Map<String, dynamic>> deviceIdentity(String server) =>
    compute(_callDeviceKey, {'server': server});
Future<Map<String, dynamic>> signDeviceMessage(String server, String message) =>
    compute(_callDeviceKey, {'server': server, 'message': message});
