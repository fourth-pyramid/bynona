import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

import '../cubit/internet_cubit/internet_connection_cubit.dart';
import '../../features/auth/auth_view.dart';
import '../../features/onboarding/on_boarding_view.dart';
import '../../features/setting_profile/view_model/language_cubit/language_cubit.dart';
import '../../features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import '../../features/wholesale_or_retail/wholesale_or_retail_view.dart';
import '../service/cache_helper.dart';
import '../theme/app_theme.dart';

class AppContent extends StatelessWidget {
  const AppContent({
    required this.localizationsDelegates,
    required this.supportedLocales,
    required this.initialTokenValid,
    super.key,
  });

  final bool initialTokenValid;
  final Iterable<LocalizationsDelegate<dynamic>> localizationsDelegates;
  final Iterable<Locale> supportedLocales;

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
                : (initialTokenValid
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
              locale: languageState.locale,
              builder: (context, widget) => MediaQuery(
                data: MediaQuery.of(
                  context,
                ).copyWith(textScaler: const TextScaler.linear(1.0)),
                child:
                    BlocListener<
                      InternetConnectionCubit,
                      InternetConnectionState
                    >(
                      listener: (context, state) {
                        if (state is InternetDisconnected) {
                          Fluttertoast.showToast(
                            msg: "No Internet Connection",
                            toastLength: Toast.LENGTH_LONG,
                            gravity: ToastGravity.BOTTOM,
                            backgroundColor: Colors.red,
                            textColor: Colors.white,
                            fontSize: 16.0,
                          );
                        } else if (state is InternetConnected) {
                          Fluttertoast.showToast(
                            msg: "Back Online",
                            toastLength: Toast.LENGTH_SHORT,
                            gravity: ToastGravity.BOTTOM,
                            backgroundColor: Colors.green,
                            textColor: Colors.white,
                            fontSize: 16.0,
                          );
                        }
                      },
                      child: widget,
                    ),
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
              localizationsDelegates: localizationsDelegates,
              supportedLocales: supportedLocales,
              home: homeScreen,
            );
          },
        );
      },
    ),
  );
}
