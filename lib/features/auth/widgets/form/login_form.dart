import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/custom_snack_bar.dart';
import '../../../../core/utils/widgets/custom_faded_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/navigation_helper.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../wholesale_or_retail/wholesale_or_retail_view.dart';
import '../forget_password/forget_password_view.dart';
import '../../view_model/login_cubit/login_cubit.dart';
import '../../view_model/login_cubit/login_state.dart';
import '../forget_password/otp_view.dart';
import '../sign_with_google.dart';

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
  final ValueNotifier<bool> _obscurePasswordNotifier = ValueNotifier<bool>(
    true,
  );

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _obscurePasswordNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = widget.localizations;

    return Form(
      key: _formKey,
      child: SingleChildScrollView(
        padding: EdgeInsetsDirectional.symmetric(
          horizontal: 24.toW,
          vertical: 16.toH,
        ),
        child: BlocConsumer<LoginCubit, LoginState>(
          listener: (context, state) {
            if (state.status == LoginStatus.success) {
              navigateWithTransition(
                context,
                const PurchaseTypeView(),
                type: TransitionType.fade,
              );
            } else if (state.status == LoginStatus.emailNotVerified) {
              navigateWithTransition(
                context,
                OtpView(email: _emailController.text.trim()),
                type: TransitionType.fade,
              );
            } else if (state.status == LoginStatus.failure) {
              CustomSnackBar.show(
                context,
                state.error ?? localizations.login_failed_text,
              );
            }
          },
          builder: (context, state) {
            final isLoading = state.status == LoginStatus.loading;

            return Column(
              children: [
                Text(
                  localizations.welcome_back_text,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 28.toH),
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
                SizedBox(height: 16.toH),

                ValueListenableBuilder<bool>(
                  valueListenable: _obscurePasswordNotifier,
                  builder: (context, obscurePassword, _) => CustomFormField(
                    controller: _passwordController,
                    hint: localizations.password_text,
                    obscureText: obscurePassword,
                    suffixIcon: IconButton(
                      icon: Icon(
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey.shade400,
                      ),
                      onPressed: () {
                        _obscurePasswordNotifier.value = !obscurePassword;
                      },
                    ),
                    theme: theme,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return localizations.password_validation_error;
                      }
                      if (value.length < 8) {
                        return localizations.password_validation_error;
                      }
                      return null;
                    },
                  ),
                ),

                SizedBox(height: 8.toH),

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

                SizedBox(height: 8.toH),

                Row(
                  children: [
                    Expanded(
                      child: CustomFadeButton(
                        text: localizations.skip_text,
                        onPressed: () {
                          navigateWithTransition(
                            context,
                            const PurchaseTypeView(),
                            replace: true,
                          );
                        },
                      ),
                    ),
                    SizedBox(width: 12.toW),
                    Expanded(
                      child: CustomButton(
                        isLoading: isLoading,
                        text: Text(localizations.auth_login),

                        onPressed: () {
                          if (!_formKey.currentState!.validate()) {
                            return;
                          }
                          context.read<LoginCubit>().login(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          );
                        },
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 22.toH),
                SignWithGoogle(
                  theme: theme,
                  localizations: widget.localizations,
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}
