import 'package:flutter/material.dart';
import 'core/service/dio_helper.dart';
import 'core/service/cache_helper.dart';
import 'core/theme/app_theme.dart';
import 'features/onboarding/on_boarding_view.dart';
import 'features/wholesale_or_retail/wholesale_or_retail_view.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  DioHelper.init();
  await CacheHelper.init();

  final accessToken = CacheHelper.getToken();
  final refreshToken = CacheHelper.getRefreshToken();
  bool tokenValid = false;

  if (accessToken != null) {
    DioHelper.setToken(accessToken);
    tokenValid = true;
  } else if (refreshToken != null) {
    tokenValid = await refreshAccessToken();
  }

  runApp(MyApp(initialTokenValid: tokenValid));
}

class MyApp extends StatelessWidget {
  const MyApp({required this.initialTokenValid, super.key});
  final bool initialTokenValid;

  @override
  Widget build(BuildContext context) {
    final themeFactory = AppThemeFactory();

    final Widget homeScreen = initialTokenValid
        ? const PurchaseTypeView()
        : const OnboardingView();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: themeFactory.lightTheme,
      darkTheme: themeFactory.darkTheme,
      themeMode: ThemeMode.light,
      locale: const Locale('ar'),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: homeScreen,
    );
  }
}
