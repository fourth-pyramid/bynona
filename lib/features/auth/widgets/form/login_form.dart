import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/custom_snack_bar.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/core/widgets/custom_faded_button.dart';
import 'package:bynona/core/widgets/custom_form_field.dart';
import 'package:bynona/features/auth/view_model/login_cubit/login_cubit.dart';
import 'package:bynona/features/auth/view_model/login_cubit/login_state.dart';
import 'package:bynona/features/auth/widgets/forget_password/forget_password_view.dart';
import 'package:bynona/features/auth/widgets/forget_password/otp_view.dart';
import 'package:bynona/features/auth/widgets/sign_with_google.dart';
import 'package:bynona/features/wholesale_or_retail/wholesale_or_retail_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({super.key});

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
  Widget build(BuildContext context) => Form(
    key: _formKey,
    child: SingleChildScrollView(
      padding: EdgeInsetsDirectional.symmetric(
        horizontal: 24.toW,
        vertical: 16.toH,
      ),
      child: BlocConsumer<LoginCubit, LoginState>(
        listener: (context, state) {
          if (state.status == LoginStatus.success) {
            unawaited(
              navigateWithTransition<void>(
                context,
                const PurchaseTypeView(),
                type: TransitionType.fade,
              ),
            );
          } else if (state.status == LoginStatus.emailNotVerified) {
            unawaited(
              navigateWithTransition<void>(
                context,
                OtpView(email: _emailController.text.trim()),
                type: TransitionType.fade,
              ),
            );
          } else if (state.status == LoginStatus.failure) {
            CustomSnackBar.show(
              context,
              state.error ?? context.l10n.login_failed_text,
            );
          }
        },
        builder: (context, state) {
          final isLoading = state.status == LoginStatus.loading;

          return Column(
            children: [
              Text(
                context.l10n.welcome_back_text,
                style: context.textTheme.titleLarge,
              ),
              SizedBox(height: 28.toH),
              CustomFormField(
                controller: _emailController,
                hint: context.l10n.email_text,
                keyboardType: TextInputType.emailAddress,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return context.l10n.email_validation_error;
                  }
                  return null;
                },
              ),
              SizedBox(height: 16.toH),

              ValueListenableBuilder<bool>(
                valueListenable: _obscurePasswordNotifier,
                builder: (context, obscurePassword, _) => CustomFormField(
                  controller: _passwordController,
                  hint: context.l10n.password_text,
                  obscureText: obscurePassword,
                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword ? Icons.visibility_off : Icons.visibility,
                      color: Colors.grey.shade400,
                    ),
                    onPressed: () {
                      _obscurePasswordNotifier.value = !obscurePassword;
                    },
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.password_validation_error;
                    }
                    if (value.length < 8) {
                      return context.l10n.password_validation_error;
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
                    unawaited(
                      navigateWithTransition<void>(
                        context,
                        const ForgetPasswordView(),
                        type: TransitionType.fade,
                      ),
                    );
                  },
                  child: Text(
                    context.l10n.forgot_password_text,
                    style: context.textTheme.titleSmall?.copyWith(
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
                      text: context.l10n.skip_text,
                      onPressed: () {
                        unawaited(
                          navigateWithTransition<void>(
                            context,
                            const PurchaseTypeView(),
                            replace: true,
                          ),
                        );
                      },
                    ),
                  ),
                  SizedBox(width: 12.toW),
                  Expanded(
                    child: CustomButton(
                      isLoading: isLoading,
                      text: Text(context.l10n.auth_login),
                      onPressed: () {
                        if (!_formKey.currentState!.validate()) {
                          return;
                        }
                        unawaited(
                          context.read<LoginCubit>().login(
                            email: _emailController.text.trim(),
                            password: _passwordController.text.trim(),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),

              SizedBox(height: 22.toH),
              const SignWithGoogle(),
            ],
          );
        },
      ),
    ),
  );
}
