import 'package:internet_state_manager/internet_state_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/service/service_locator.dart';
import '../notification/service/push_notification_service.dart';
import '../../l10n/app_localizations.dart';
import 'view_model/login_cubit/login_cubit.dart';
import 'view_model/signup_cubit/signup_cubit.dart';
import 'widgets/auth_header.dart';
import 'widgets/form/login_form.dart';
import 'widgets/form/signup_form.dart';

class AuthView extends StatefulWidget {
  const AuthView({super.key, this.startWithLogin = true});
  final bool startWithLogin;

  @override
  State<AuthView> createState() => _AuthViewState();
}

class _AuthViewState extends State<AuthView> {
  late final ValueNotifier<bool> _isLoginNotifier;

  @override
  void initState() {
    super.initState();
    _isLoginNotifier = ValueNotifier<bool>(widget.startWithLogin);

    // Best Practice: Sync FCM token when entering the login/signup view
    PushNotificationService.updateTokenToServer();
  }

  @override
  void dispose() {
    _isLoginNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      body: InternetStateManager(
        onRestoreInternetConnection: () {},
        child: ValueListenableBuilder<bool>(
          valueListenable: _isLoginNotifier,
          builder: (context, isLogin, _) => Column(
            children: [
              AuthHeader(
                isLogin: isLogin,
                onTabChanged: (value) {
                  _isLoginNotifier.value = value;
                },
                localizations: localizations,
              ),
              MultiBlocProvider(
                providers: [
                  BlocProvider(create: (context) => getIt<LoginCubit>()),
                  BlocProvider(create: (context) => getIt<SignupCubit>()),
                ],
                child: Expanded(
                  child: isLogin
                      ? LoginForm(localizations: localizations)
                      : SignupForm(localizations: localizations),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
