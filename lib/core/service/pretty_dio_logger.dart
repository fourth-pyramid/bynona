import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class PrettyDioLogger extends Interceptor {
  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    _print('☁️ REQUEST ☁️');
    _print('URL: ${options.method} ${options.uri}');
    _print('Headers:');
    options.headers.forEach((key, value) => _print(' - $key: $value'));
    if (options.data != null) {
      _print('Body:');
      _printJson(options.data);
    }
    _print('-----------------------------------------');
    super.onRequest(options, handler);
  }

  @override
  void onResponse(Response<dynamic> response, ResponseInterceptorHandler handler) {
    _print('✅ RESPONSE ✅ [${response.statusCode}]');
    _print('URL: ${response.requestOptions.uri}');
    if (response.data != null) {
      _print('Body:');
      _printJson(response.data);
    }
    _print('-----------------------------------------');
    super.onResponse(response, handler);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    _print('❌ ERROR ❌ [${err.response?.statusCode ?? 'Unknown'}]');
    _print('URL: ${err.requestOptions.uri}');
    _print('Message: ${err.message}');
    if (err.response?.data != null) {
      _print('Error Body:');
      _printJson(err.response?.data);
    }
    _print('-----------------------------------------');
    super.onError(err, handler);
  }

  void _print(String text) {
    debugPrint(text);
  }

  // ignore: strict_top_level_inference
  void _printJson(Object? json) {
    if (json is Map || json is List) {
      try {
        const encoder = JsonEncoder.withIndent('  ');
        final prettyString = encoder.convert(json);
        prettyString.split('\n').forEach(_print);
      } on Object catch (_) {
        _print(json.toString());
      }
    } else {
      _print(json.toString());
    }
  }
}
