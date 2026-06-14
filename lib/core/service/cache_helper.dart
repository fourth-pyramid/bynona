// ignore_for_file: avoid_classes_with_only_static_members

import 'dart:async';
import 'dart:convert';

import 'package:bynona/features/auth/model/user.dart';
import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CacheHelper {
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ======== First Open ========

  static Future<bool> setFirstOpenDone() async {
    if (_prefs == null) return false;
    return _prefs!.setBool('is_first_open', false);
  }

  static bool isFirstOpen() {
    if (_prefs == null) return true;
    return _prefs!.getBool('is_first_open') ?? true;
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

  static Future<void> clearToken() async {
    if (_prefs == null) return;
    await _prefs!.remove('access_token');
  }

  // ======== Refresh Token  ========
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
      unawaited(clearRefreshToken());
      return null;
    }

    return _prefs!.getString('refresh_token');
  }

  static Future<void> clearRefreshToken() async {
    if (_prefs == null) return;
    await _prefs!.remove('refresh_token');
    await _prefs!.remove('refresh_token_expiry');
  }

  static Future<void> clearAll() async {
    if (_prefs == null) return;
    await _prefs!.clear();
  }

  // ======== User Data ========
  static Future<bool> saveUser(User user) async {
    if (_prefs == null) return false;
    final userJson = jsonEncode(user.toJson());
    return _prefs!.setString('user_data', userJson);
  }

  static User? getUser() {
    if (_prefs == null) return null;
    final userString = _prefs!.getString('user_data');
    if (userString == null) return null;
    try {
      final userMap = jsonDecode(userString) as Map<String, dynamic>;
      return User.fromJson(userMap);
    } on Object catch (e) {
      debugPrint('Error decoding user data: $e');
      return null;
    }
  }

  static Future<void> clearUser() async {
    if (_prefs == null) return;
    await _prefs!.remove('user_data');
  }

  // ======== Price Mode ========
  static Future<bool> savePriceMode(String mode) async {
    if (_prefs == null) return false;
    return _prefs!.setString('price_mode', mode);
  }

  static String? getPriceMode() {
    if (_prefs == null) return null;
    return _prefs!.getString('price_mode');
  }
}

// Future<bool> refreshAccessToken() async {
//   final refreshToken = CacheHelper.getRefreshToken();
//   if (refreshToken == null) {
//     debugPrint('Refresh token expired or missing. User must login again.');
//     return false;
//   }

//   try {
//     final response = await DioHelper.postData(
//       url: 'refresh',
//       data: {'refresh_token': refreshToken},
//     );

//     final data = response.data as Map<String, dynamic>? ?? {};

//     if (data['status']?.toString().toLowerCase() == 'success') {
//       final newAccessToken = data['token']?.toString();
//       final newRefreshToken = data['refresh_token']?.toString();

//       if (newAccessToken != null && newRefreshToken != null) {
//         DioHelper.setToken(newAccessToken);
//         await CacheHelper.saveToken(newAccessToken);
//         await CacheHelper.saveRefreshToken(newRefreshToken);
//         return true;
//       }
//     }

//     return false;
//   } catch (e) {
//     debugPrint('Error refreshing token: $e');
//     return false;
//   }
// }
