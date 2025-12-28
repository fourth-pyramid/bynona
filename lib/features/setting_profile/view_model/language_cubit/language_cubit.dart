import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../core/service/dio_helper.dart';

import '../../../../core/service/service_locator.dart';
import '../../../favorites/cubit/favorite_cubit.dart';
import '../../../cart/cubit/cart_cubit.dart';

class LanguageState {
  const LanguageState(this.locale);
  final Locale locale;
}

class LanguageCubit extends Cubit<LanguageState> {
  LanguageCubit() : super(const LanguageState(Locale('ar'))) {
    _loadLocale();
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
    getIt<FavoriteCubit>().getFavorites();
    getIt<CartCubit>().getCart();

    emit(LanguageState(newLocale));
  }
}
