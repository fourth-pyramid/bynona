import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../service/auth_service.dart';
import '../service/cache_helper.dart';
import '../service/dio_helper.dart';
import '../service/service_locator.dart';

class InitializationResult {
  InitializationResult({
    required this.tokenValid,
    required this.themeMode,
    required this.locale,
  });
  final bool tokenValid;
  final ThemeMode themeMode;
  final Locale locale;
}

class AppInitializer {
  AppInitializer(this.prefs);

  final SharedPreferences prefs;

  Future<InitializationResult> initialize() async {
    await CacheHelper.init();
    CacheHelper.setFirstOpenDone();
    DioHelper.init();
    final themeMode = getInitialThemeMode();
    final locale = getInitialLanguage();

    // Get AuthService from service locator
    final authService = getIt<AuthService>();

    final accessToken = CacheHelper.getToken();
    final refreshToken = CacheHelper.getRefreshToken();
    bool tokenValid = false;

    if (accessToken != null) {
      DioHelper.setToken(accessToken);
      tokenValid = true;
    } else if (refreshToken != null) {
      tokenValid = await refreshAccessToken();
      if (tokenValid) {
        // Token was refreshed, update AuthService
        final newToken = CacheHelper.getToken();
        if (newToken != null) {
          authService.updateToken(newToken);
        }
      }
    }

    // Ensure AuthService is in sync with current state
    authService.refresh();

    return InitializationResult(
      tokenValid: tokenValid,
      themeMode: themeMode,
      locale: locale,
    );
  }

  ThemeMode getInitialThemeMode() {
    final themeText = prefs.getString('themeMode');
    if (themeText?.contains('dark') ?? false) {
      return ThemeMode.dark;
    } else if (themeText?.contains('light') ?? false) {
      return ThemeMode.light;
    } else {
      return ThemeMode.system;
    }
  }

  Locale getInitialLanguage() {
    final langCode = prefs.getString('appLanguage') ?? 'ar';
    DioHelper.setLanguage(langCode);
    return Locale(langCode);
  }
}
