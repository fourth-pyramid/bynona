import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
import 'repo/login_repo.dart';
import 'repo/signup_repo.dart';
import 'service/login_service.dart';
import 'service/signup_service.dart';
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
  late bool isLogin;

  @override
  void initState() {
    super.initState();
    isLogin = widget.startWithLogin;
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: AppColors.white,
      body: Column(
        children: [
          AuthHeader(
            isLogin: isLogin,
            onTabChanged: (value) {
              setState(() {
                isLogin = value;
              });
            },
            localizations: localizations,
          ),
          MultiBlocProvider(
            providers: [
              BlocProvider(
                create: (context) => LoginCubit(
                  loginRepo: LoginRepo(loginService: LoginService()),
                ),
              ),
              BlocProvider(
                create: (context) => SignupCubit(
                  repository: SignupRepo(signupService: SignupService()),
                ),
              ),
            ],
            child: Expanded(
              child: isLogin
                  ? LoginForm(localizations: localizations)
                  : SignupForm(localizations: localizations),
            ),
          ),
        ],
      ),
    );
  }
}
