import 'dart:async';

import 'package:bynona/core/service/cache_helper.dart';
import 'package:bynona/core/theme/app_theme.dart';
import 'package:bynona/features/auth/auth_view.dart';
import 'package:bynona/features/notification/service/push_notification_service.dart';
import 'package:bynona/features/onboarding/on_boarding_view.dart';
import 'package:bynona/features/product/view/product_details_view.dart';
import 'package:bynona/features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'package:bynona/features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'package:bynona/features/wholesale_or_retail/wholesale_or_retail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppContent extends StatefulWidget {
  const AppContent({
    required this.navigatorKey,
    required this.localizationsDelegates,
    required this.supportedLocales,
    required this.initialTokenValid,
    super.key,
  });

  final GlobalKey<NavigatorState> navigatorKey;
  final bool initialTokenValid;
  final Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates;
  final Iterable<Locale> supportedLocales;

  @override
  State<AppContent> createState() => _AppContentState();
}

class _AppContentState extends State<AppContent> {
  @override
  void initState() {
    super.initState();
    unawaited(PushNotificationService.initialize());
  }

  @override
  Widget build(BuildContext context) => ScreenUtilInit(
    designSize: const Size(375, 812),
    minTextAdapt: true,
    splitScreenMode: true,
    builder: (_, _) => BlocBuilder<ThemeCubit, ThemeState>(
      builder: (context, themeState) {
        final themeFactory = AppThemeFactory();
        final lightTheme = themeFactory.lightTheme;
        final darkTheme = themeFactory.darkTheme;

        return BlocBuilder<LanguageCubit, LanguageState>(
          builder: (context, languageState) {
            final isFirst = CacheHelper.isFirstOpen();

            final Widget homeScreen = isFirst
                ? const OnboardingView()
                : (widget.initialTokenValid
                      ? const PurchaseTypeView()
                      : const AuthView());

            final theme = Theme.of(context);
            final isDark = theme.brightness == Brightness.dark;

            WidgetsBinding.instance.addPostFrameCallback((_) {
              SystemChrome.setSystemUIOverlayStyle(
                SystemUiOverlayStyle(
                  systemNavigationBarColor: Colors.transparent,
                  systemNavigationBarDividerColor: Colors.transparent,
                  systemNavigationBarIconBrightness: isDark
                      ? Brightness.light
                      : Brightness.dark,
                  statusBarColor: Colors.transparent,
                  statusBarIconBrightness: isDark
                      ? Brightness.light
                      : Brightness.dark,
                  statusBarBrightness: isDark
                      ? Brightness.dark
                      : Brightness.light,
                  systemNavigationBarContrastEnforced: false,
                  systemStatusBarContrastEnforced: false,
                ),
              );
            });

            return MaterialApp(
              navigatorKey: widget.navigatorKey,
              locale: languageState.locale,
              builder: (context, widget) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.0)),
                child: widget!,
              ),
              themeAnimationStyle: const AnimationStyle(
                curve: Curves.easeIn,
                duration: Duration(milliseconds: 500),
                reverseCurve: Curves.easeOut,
                reverseDuration: Duration(milliseconds: 500),
              ),
              debugShowCheckedModeBanner: false,
              themeMode: themeState.themeMode,
              theme: lightTheme,
              darkTheme: darkTheme,
              localizationsDelegates: widget.localizationsDelegates,
              supportedLocales: widget.supportedLocales,
              home: homeScreen,
              onGenerateRoute: _onGenerateRoute,
            );
          },
        );
      },
    ),
  );

  Route<dynamic>? _onGenerateRoute(RouteSettings settings) {
    if (settings.name == '/product') {
      final productId = settings.arguments as int?;
      if (productId != null) {
        return MaterialPageRoute(
          builder: (_) => ProductDetailsView(productId: productId),
        );
      }
    }
    return null;
  }
}
