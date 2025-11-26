import 'core/theme/app_theme.dart';
import 'features/onboarding/on_boarding_view.dart';
import 'l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeFactory = AppThemeFactory();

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
      home: const OnboardingView(),
    );
  }
}
