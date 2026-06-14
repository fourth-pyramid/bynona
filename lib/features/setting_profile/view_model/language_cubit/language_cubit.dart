import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/service/dio_helper.dart';
import 'package:bynona/features/cart/viewmodels/cart_cubit.dart';
import 'package:bynona/features/favorites/viewmodels/favorite_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LanguageState {
  const LanguageState(this.locale);
  final Locale locale;
}

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(const LanguageState(Locale('ar'))) {
    unawaited(_loadLocale());
  }

  static const _key = 'appLanguage';

  Future<void> _loadLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString(_key) ?? 'ar';
    DioHelper.setLanguage(langCode);
    emit(LanguageState(Locale(langCode)));
  }

  /// تحميل اللغة المخزنة (Static method kept if needed elsewhere, but internal logic is now in constructor)
  static Future<Locale> getSavedLocale() async {
    final prefs = await SharedPreferences.getInstance();
    final langCode = prefs.getString(_key) ?? 'ar';
    DioHelper.setLanguage(langCode);
    return Locale(langCode);
  }

  /// تغيير اللغة وتخزينها
  Future<void> changeLanguage(Locale newLocale) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_key, newLocale.languageCode);
    DioHelper.setLanguage(newLocale.languageCode);

    // Refresh Favorites and Cart data to reflect new language translations
    unawaited(getIt<FavoriteCubit>().getFavorites());
    unawaited(getIt<CartCubit>().getCart());

    emit(LanguageState(newLocale));
  }
}
