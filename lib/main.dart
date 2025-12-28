import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:shared_preferences/shared_preferences.dart';
// import 'package:splash_master/core/splash_master.dart';

import 'core/main/app_content.dart';
import 'core/main/app_initializer.dart';
import 'core/main/restart_widget.dart';
import 'core/service/service_locator.dart';

import 'features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'firebase_options.dart';
import 'features/wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await InternetStateManagerInitializer.initialize();
  final prefs = await SharedPreferences.getInstance();
  final initializer = AppInitializer(prefs);
  final result = await initializer.initialize();

  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (context) => getIt<ThemeCubit>()),
        BlocProvider(create: (context) => getIt<LanguageCubit>()),
        BlocProvider(create: (context) => getIt<PriceModeCubit>()),
      ],
      child: InternetStateManagerInitializer(
        options: InternetStateOptions(
          checkConnectionPeriodic: const Duration(seconds: 3),
          labels: InternetStateLabels(
            noInternetTitle: () => lookupAppLocalizations(
              getIt<LanguageCubit>().state.locale,
            ).no_internet_title,
            descriptionText: () => lookupAppLocalizations(
              getIt<LanguageCubit>().state.locale,
            ).no_internet_description,
            tryAgainText: () => lookupAppLocalizations(
              getIt<LanguageCubit>().state.locale,
            ).try_again_text,
          ),
        ),
        child: RestartWidget(
          child: AppContent(
            initialTokenValid: result.tokenValid,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
          ),
        ),
      ),
    ),
  );
}
