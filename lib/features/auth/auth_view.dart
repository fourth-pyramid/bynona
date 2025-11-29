import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../l10n/app_localizations.dart';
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
          Expanded(
            child: isLogin
                ? LoginForm(localizations: localizations)
                : SignupForm(localizations: localizations),
          ),
        ],
      ),
    );
  }
}
