import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'core/main/app_content.dart';
import 'core/main/app_initializer.dart';
import 'core/service/service_locator.dart';
import 'features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
    overlays: [SystemUiOverlay.top],
  );

  // Setup service locator
  await setupServiceLocator();

  final prefs = await SharedPreferences.getInstance();
  final initializer = AppInitializer(prefs);
  final result = await initializer.initialize();

  runApp(
    DevicePreview(
      builder: (context) => MultiBlocProvider(
        providers: [
          BlocProvider(create: (context) => ThemeCubit(result.themeMode)),
          BlocProvider(create: (context) => LanguageCubit(result.locale)),
        ],
        child: AppContent(
          initialTokenValid: result.tokenValid,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          supportedLocales: AppLocalizations.supportedLocales,
        ),
      ),
    ),
  );
}
