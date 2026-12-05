import 'dart:convert';
import 'dart:async';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import '../models/platform_model.dart';
import '../common.dart' show isDesktop;
import 'server_profile_state.dart';
import 'device_auth.dart';
export 'package:http/http.dart' show Response;

enum HttpMethod { get, post, put, delete }

class HttpService {
  static final Random _requestIds = Random.secure();
  static Future<void> Function(String token)? onUnauthorized;
  static int activeRequests = 0;
  static int pendingProfileWrites = 0;
  static bool suspended = false;

  Future<http.Response> sendRequest(
    Uri url,
    HttpMethod method, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    if (!isDesktop) {
      return _sendRequest(url, method, headers: headers, body: body);
    }
    if (suspended || ServerProfileState.requiresReset) {
      throw StateError('正在切换服务器');
    }
    final profile = ServerProfileState.serverRevision;
    activeRequests++;
    try {
      final response =
          await _sendRequest(url, method, headers: headers, body: body)
              .timeout(const Duration(seconds: 20));
      if (profile != ServerProfileState.serverRevision || suspended) {
        throw StateError('服务器已切换，请重试');
      }
      return response;
    } finally {
      activeRequests--;
    }
  }

  Future<http.Response> _sendRequest(
    Uri url,
    HttpMethod method, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    final requestHeaders = Map<String, String>.from(
        headers ?? {'Content-Type': 'application/json'});
    final authorization = requestHeaders['Authorization'] ?? '';
    final token =
        authorization.startsWith('Bearer ') ? authorization.substring(7) : '';
    if (deviceKeyEnabled &&
        (token.isNotEmpty || url.path.endsWith('/api/login'))) {
      if (url.scheme != 'https')
        throw StateError('请先配置 HTTPS API 地址，设备认证不允许使用 HTTP');
      final apiIndex = url.path.lastIndexOf('/api/');
      if (apiIndex < 0) throw StateError('API 地址无效');
      final root = Uri(
              scheme: url.scheme,
              host: url.host,
              port: url.hasPort ? url.port : null,
              path: url.path.substring(0, apiIndex))
          .toString();
      final challengeResponse = await _transport(
              Uri.parse('$root/api/session/challenge'), HttpMethod.get)
          .timeout(const Duration(seconds: 10));
      if (challengeResponse.statusCode != 200) throw StateError('无法取得设备认证挑战');
      final challenge =
          jsonDecode(challengeResponse.body)['challenge'] as String;
      if (challenge.length != 43) throw StateError('设备认证挑战无效');
      final bytes =
          body is String ? utf8.encode(body) : (body as List<int>? ?? <int>[]);
      final target = url
          .toString()
          .substring('${url.scheme}://${url.authority}'.length)
          .split('#')
          .first;
      final message = [
        'OpenWorld-Device-v1',
        challenge,
        method.name.toUpperCase(),
        target,
        sha256.convert(bytes).toString(),
        sha256.convert(utf8.encode(token)).toString()
      ].join('\n');
      final proof = await signDeviceMessage(root, message);
      proof['challenge'] = challenge;
      requestHeaders['X-OpenWorld-Proof'] =
          base64Url.encode(utf8.encode(jsonEncode(proof))).replaceAll('=', '');
    }
    final response =
        await _transport(url, method, headers: requestHeaders, body: body);
    if (response.statusCode == 401 &&
        token.isNotEmpty &&
        onUnauthorized != null) {
      unawaited(onUnauthorized!(token));
    }
    return response;
  }

  Future<http.Response> _transport(
    Uri url,
    HttpMethod method, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    headers ??= {'Content-Type': 'application/json'};

    // Determine if there is currently a proxy setting, and if so, use FFI to call the Rust HTTP method.
    final isProxy = await bind.mainGetProxyStatus();

    if (!isProxy) {
      return await _pollFultterHttp(url, method, headers: headers, body: body);
    }

    // Native polling is keyed by URL. A fragment is not transmitted to HTTP,
    // but gives concurrent isolates independent request/result slots.
    final requestUrl = url
        .replace(
            fragment: 'openworld-request-' +
                base64Url.encode(
                    List<int>.generate(16, (_) => _requestIds.nextInt(256))))
        .toString();
    headers = Map<String, String>.from(headers);
    if (body is List<int>) {
      headers['X-OpenWorld-Body-Base64'] = '1';
      body = base64Encode(body);
    }
    String headersJson = jsonEncode(headers);
    String methodName = method.toString().split('.').last;
    await bind.mainHttpRequest(
        url: requestUrl,
        method: methodName.toLowerCase(),
        body: body,
        header: headersJson);

    var resJson = await _pollForResponse(requestUrl);
    return _parseHttpResponse(resJson);
  }

  Future<http.Response> _pollFultterHttp(
    Uri url,
    HttpMethod method, {
    Map<String, String>? headers,
    dynamic body,
  }) async {
    if (headers?.containsKey('X-OpenWorld-Proof') == true) {
      final request = http.Request(method.name.toUpperCase(), url)
        ..followRedirects = false;
      request.headers.addAll(headers!);
      if (body is String) {
        request.body = body;
      } else if (body is List<int>) {
        request.bodyBytes = body;
      }
      final client = http.Client();
      try {
        return await http.Response.fromStream(await client.send(request));
      } finally {
        client.close();
      }
    }
    var response = http.Response('', 400);

    switch (method) {
      case HttpMethod.get:
        response = await http.get(url, headers: headers);
        break;
      case HttpMethod.post:
        response = await http.post(url, headers: headers, body: body);
        break;
      case HttpMethod.put:
        response = await http.put(url, headers: headers, body: body);
        break;
      case HttpMethod.delete:
        response = await http.delete(url, headers: headers, body: body);
        break;
      default:
        throw Exception('Unsupported HTTP method');
    }

    return response;
  }

  Future<String> _pollForResponse(String url) async {
    String? responseJson = " ";
    final deadline = DateTime.now().add(const Duration(seconds: 20));
    while (responseJson == " ") {
      if (isDesktop && DateTime.now().isAfter(deadline)) {
        throw StateError('请求超时，请重试');
      }
      responseJson = await bind.mainGetHttpStatus(url: url);
      if (responseJson == null) {
        throw Exception('The HTTP request failed');
      }
      if (responseJson == " ") {
        await Future.delayed(const Duration(milliseconds: 100));
      }
    }
    return responseJson!;
  }

  http.Response _parseHttpResponse(String responseJson) {
    try {
      var parsedJson = jsonDecode(responseJson);
      String body = parsedJson['body'];
      Map<String, String> headers = {};
      for (var key in parsedJson['headers'].keys) {
        headers[key] = parsedJson['headers'][key];
      }
      int statusCode = parsedJson['status_code'];
      return http.Response(body, statusCode, headers: headers);
    } catch (e) {
      throw Exception('Failed to parse response: $e');
    }
  }
}

Future<http.Response> get(Uri url, {Map<String, String>? headers}) async {
  return await HttpService().sendRequest(url, HttpMethod.get, headers: headers);
}

Future<http.Response> post(Uri url,
    {Map<String, String>? headers, Object? body, Encoding? encoding}) async {
  return await HttpService()
      .sendRequest(url, HttpMethod.post, body: body, headers: headers);
}

Future<http.Response> put(Uri url,
    {Map<String, String>? headers, Object? body, Encoding? encoding}) async {
  return await HttpService()
      .sendRequest(url, HttpMethod.put, body: body, headers: headers);
}

Future<http.Response> delete(Uri url,
    {Map<String, String>? headers, Object? body, Encoding? encoding}) async {
  return await HttpService()
      .sendRequest(url, HttpMethod.delete, body: body, headers: headers);
}
