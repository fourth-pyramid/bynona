// ignore_for_file: avoid_classes_with_only_static_members

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dio_helper.dart';

class CacheHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ======== Access Token ========
  static Future<bool> saveToken(String token) async {
    if (_prefs == null) return false;
    return _prefs!.setString('access_token', token);
  }

  static String? getToken() {
    if (_prefs == null) return null;
    return _prefs!.getString('access_token');
  }

  static Future clearToken() async {
    if (_prefs == null) return;
    await _prefs!.remove('access_token');
  }

  // ======== Refresh Token مع صلاحية ========
  static Future<bool> saveRefreshToken(
    String token, {
    int daysValid = 7,
  }) async {
    if (_prefs == null) return false;

    final now = DateTime.now().millisecondsSinceEpoch;
    final expiry = now + daysValid * 24 * 60 * 60 * 1000;

    await _prefs!.setString('refresh_token', token);
    await _prefs!.setInt('refresh_token_expiry', expiry);
    return true;
  }

  static String? getRefreshToken() {
    if (_prefs == null) return null;

    final expiry = _prefs!.getInt('refresh_token_expiry') ?? 0;
    final now = DateTime.now().millisecondsSinceEpoch;

    if (now > expiry) {
      clearRefreshToken();
      return null;
    }

    return _prefs!.getString('refresh_token');
  }

  static Future clearRefreshToken() async {
    if (_prefs == null) return;
    await _prefs!.remove('refresh_token');
    await _prefs!.remove('refresh_token_expiry');
  }

  static Future clearAll() async {
    if (_prefs == null) return;
    await _prefs!.clear();
  }
}

Future<bool> refreshAccessToken() async {
  final refreshToken = CacheHelper.getRefreshToken();
  if (refreshToken == null) {
    debugPrint('Refresh token expired or missing. User must login again.');
    return false;
  }

  try {
    final response = await DioHelper.postData(
      url: 'refresh',
      data: {'refresh_token': refreshToken},
    );

    final data = response.data as Map<String, dynamic>? ?? {};

    if (data['status']?.toString().toLowerCase() == 'success') {
      final newAccessToken = data['token']?.toString();
      final newRefreshToken = data['refresh_token']?.toString();

      if (newAccessToken != null && newRefreshToken != null) {
        DioHelper.setToken(newAccessToken);
        await CacheHelper.saveToken(newAccessToken);
        await CacheHelper.saveRefreshToken(newRefreshToken);
        return true;
      }
    }

    return false;
  } catch (e) {
    debugPrint('Error refreshing token: $e');
    return false;
  }
}
