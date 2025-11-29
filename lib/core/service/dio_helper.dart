// ignore_for_file: avoid_classes_with_only_static_members, avoid_dynamic_calls

import 'package:dio/dio.dart';
import 'package:flutter/cupertino.dart';
import 'cache_helper.dart';

class DioHelper {
  static late Dio dio;

  static void init() {
    dio = Dio(
      BaseOptions(
        baseUrl: 'https://bynona.store/api/v1/',
        receiveDataWhenStatusError: true,
        headers: {'Accept': 'application/json', 'Accept-Language': 'ar'},
      ),
    );

    dio.interceptors.add(
      InterceptorsWrapper(
        onError: (DioException e, handler) async {
          if (e.response?.statusCode == 401 &&
              !e.requestOptions.path.contains('refresh')) {
            debugPrint('🔄 401 Unauthorized: Attempting to refresh token...');

            final isRefreshed = await refreshAccessToken();

            if (isRefreshed) {
              final newToken = CacheHelper.getToken();
              if (newToken != null) {
                debugPrint(
                  '✅ Token refreshed successfully. Retrying request...',
                );

                // Update the token in the failed request headers
                e.requestOptions.headers['Authorization'] = 'Bearer $newToken';

                try {
                  // Retry the request with the new token
                  final response = await dio.fetch(e.requestOptions);
                  return handler.resolve(response);
                } on DioException catch (retryError) {
                  return handler.next(retryError);
                }
              }
            } else {
              debugPrint('❌ Failed to refresh token.');
            }
          }
          return handler.next(e);
        },
      ),
    );
  }

  static void setToken(String token) {
    dio.options.headers['Authorization'] = 'Bearer $token';
  }

  static void setLanguage(String language) {
    dio.options.headers['Accept-Language'] = language;
  }

  static void setPriceMode(String priceMode) {
    dio.options.headers['Price-Mode'] = priceMode;
  }

  // GET request
  static Future<Response> getData({
    required String url,
    Map<String, dynamic>? query,
    String? token,
    String? language,
    String? priceMode,
  }) async {
    try {
      if (token != null) setToken(token);
      if (language != null) setLanguage(language);
      if (priceMode != null) setPriceMode(priceMode);

      return await dio.get(url, queryParameters: query);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // POST request
  static Future<Response> postData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String? token,
    String? language,
    String? priceMode,
  }) async {
    try {
      if (token != null) setToken(token);
      if (language != null) setLanguage(language);
      if (priceMode != null) setPriceMode(priceMode);

      return await dio.post(url, data: data, queryParameters: query);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // PUT request
  static Future<Response> putData({
    required String url,
    required Map<String, dynamic> data,
    Map<String, dynamic>? query,
    String? token,
    String? language,
    String? priceMode,
  }) async {
    try {
      if (token != null) setToken(token);
      if (language != null) setLanguage(language);
      if (priceMode != null) setPriceMode(priceMode);

      return await dio.put(url, data: data, queryParameters: query);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // DELETE request
  static Future<Response> deleteData({
    required String url,
    Map<String, dynamic>? data,
    Map<String, dynamic>? query,
    String? token,
    String? language,
    String? priceMode,
  }) async {
    try {
      if (token != null) setToken(token);
      if (language != null) setLanguage(language);
      if (priceMode != null) setPriceMode(priceMode);

      return await dio.delete(url, data: data, queryParameters: query);
    } on DioException catch (e) {
      throw _handleError(e);
    }
  }

  // 🔥 Custom error handler — أفضل نسخة
  static CustomDioError _handleError(DioException e) {
    String errorMessage = 'حدث خطأ، حاول مرة أخرى';

    if (e.response != null && e.response?.data is Map) {
      final data = e.response!.data;

      // 1) لو فيه رسالة مباشرة
      if (data['message'] != null) {
        errorMessage = data['message'];
      }
      // 2) لو فيه errors على صورة Map
      else if (data['errors'] != null) {
        final errors = data['errors'] as Map;
        final firstKey = errors.keys.first;
        final firstErrorList = errors[firstKey] as List;
        if (firstErrorList.isNotEmpty) {
          errorMessage = firstErrorList.first;
        }
      }
    }

    // Debug log فقط للمطور
    debugPrint('🔴 Dio Error (${e.response?.statusCode}): $errorMessage');

    return CustomDioError(
      message: errorMessage,
      statusCode: e.response?.statusCode,
      originalException: e,
    );
  }
}

class CustomDioError implements Exception {
  CustomDioError({
    required this.message,
    required this.originalException,
    this.statusCode,
  });
  final String message;
  final int? statusCode;
  final DioException originalException;

  @override
  String toString() => 'CustomDioError: $message (status: $statusCode)';
}
