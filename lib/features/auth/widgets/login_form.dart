import 'package:flutter/material.dart';

import '../../../core/utils/widgets/custom_faded_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../l10n/app_localizations.dart';
import '../../wholesale_or_retail/wholesale_or_retail_view.dart';
import '../forget_password_view.dart';
import 'sign_with_google.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({required this.localizations, super.key});
  final AppLocalizations localizations;

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _formKey.currentState?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = widget.localizations;
    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Padding(
          padding: const EdgeInsets.only(top: 30),
          child: Column(
            children: [
              Text(
                localizations.welcome_back_text,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 28),
              CustomFormField(
                controller: _emailController,
                hint: localizations.email_text,
                keyboardType: TextInputType.emailAddress,
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.email_validation_error;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              CustomFormField(
                controller: _passwordController,
                hint: localizations.password_text,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                obscureText: _obscurePassword,
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.password_validation_error;
                  }

                  // أقل من 8 أحرف
                  if (value.length < 8) {
                    return localizations.password_validation_error;
                  }

                  return null;
                },
              ),
              const SizedBox(height: 8),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    navigateWithTransition(
                      context,
                      ForgetPasswordView(localizations: localizations),
                      type: TransitionType.fade,
                    );
                  },

                  child: Text(
                    localizations.forgot_password_text,
                    style: theme.textTheme.titleSmall?.copyWith(
                      decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: CustomFadeButton(
                      text: localizations.skip_text,
                      onPressed: () {},
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      text: localizations.auth_login,
                      onPressed: () {
                        // if (_formKey.currentState!.validate()) {}
                        navigateWithTransition(
                          context,
                          const PurchaseTypeView(),
                          replace: true,
                          type: TransitionType.fade,
                        );
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 22),
              SignWithGoogle(theme: theme, localizations: widget.localizations),
            ],
          ),
        ),
      ),
    );
  }
}
