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
    if (data['error'] != null)
      throw StateError('Windows TPM 设备密钥不可用，请检查 TPM 是否启用');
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
