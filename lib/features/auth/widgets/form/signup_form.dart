import 'dart:async';

import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/custom_snack_bar.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_button.dart';
import 'package:bynona/core/widgets/custom_form_field.dart';
import 'package:bynona/features/auth/view_model/signup_cubit/signup_cubit.dart';
import 'package:bynona/features/auth/view_model/signup_cubit/signup_state.dart';
import 'package:bynona/features/auth/widgets/forget_password/otp_view.dart';
import 'package:bynona/features/auth/widgets/sign_with_google.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:phone_text_field/phone_text_field.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({super.key});

  @override
  State<SignupForm> createState() => _SignupFormState();
}

class _SignupFormState extends State<SignupForm> {
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final ValueNotifier<bool> _obscurePasswordNotifier = ValueNotifier<bool>(
    true,
  );
  final ValueNotifier<bool> _obscureConfirmPasswordNotifier =
      ValueNotifier<bool>(true);

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _obscurePasswordNotifier.dispose();
    _obscureConfirmPasswordNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context);

    return BlocConsumer<SignupCubit, SignupState>(
      listener: (context, state) {
        if (state.status == SignupStatus.success) {
          CustomSnackBar.show(
            context,
            state.response?.message ?? context.l10n.success_text,
          );
          unawaited(
            navigateWithTransition<void>(
              type: TransitionType.fade,
              context,
              OtpView(email: _emailController.text.trim()),
            ),
          );
        } else if (state.status == SignupStatus.failure) {
          CustomSnackBar.show(
            context,
            state.errorMessage ?? context.l10n.error_text,
          );
        }
      },
      builder: (context, state) {
        final isLoading = state.status == SignupStatus.loading;

        return Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 24.toW,
              vertical: 16.toH,
            ),
            child: Column(
              children: [
                Text(
                  context.l10n.welcome_start_text,
                  style: context.textTheme.titleLarge,
                ),
                SizedBox(height: 15.toH),
                CustomFormField(
                  controller: _firstNameController,
                  hint: context.l10n.first_name_text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.first_name_validation_error;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.toH),
                CustomFormField(
                  controller: _lastNameController,
                  hint: context.l10n.last_name_text,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.last_name_validation_error;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.toH),
                CustomFormField(
                  controller: _emailController,
                  hint: context.l10n.email_text,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.email_validation_error;
                    }
                    if (!RegExp(
                      r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
                    ).hasMatch(value)) {
                      return context.l10n.email_validation_error;
                    }
                    return null;
                  },
                ),
                SizedBox(height: 16.toH),
                PhoneTextField(
                  invalidNumberMessage:
                      context.l10n.phone_number_validation_error,
                  controller: _phoneController,
                  locale: locale,
                  dialogTitle: '',
                  initialCountryCode: 'EG',
                  decoration: InputDecoration(
                    labelText: context.l10n.phone_number_text,
                    labelStyle: context.textTheme.titleMedium,
                    border: context.theme.inputDecorationTheme.border,
                  ),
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
                        obscurePassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                        color: Colors.grey,
                      ),
                      onPressed: () {
                        _obscurePasswordNotifier.value =
                            !_obscurePasswordNotifier.value;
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
                SizedBox(height: 16.toH),
                ValueListenableBuilder<bool>(
                  valueListenable: _obscureConfirmPasswordNotifier,
                  builder: (context, obscureConfirmPassword, _) =>
                      CustomFormField(
                        controller: _confirmPasswordController,
                        hint: context.l10n.confirm_password_text,
                        obscureText: obscureConfirmPassword,
                        suffixIcon: IconButton(
                          icon: Icon(
                            obscureConfirmPassword
                                ? Icons.visibility_off
                                : Icons.visibility,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            _obscureConfirmPasswordNotifier.value =
                                !_obscureConfirmPasswordNotifier.value;
                          },
                        ),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return context
                                .l10n
                                .confirm_password_validation_error;
                          }
                          if (value != _passwordController.text) {
                            return context
                                .l10n
                                .confirm_password_validation_error;
                          }
                          return null;
                        },
                      ),
                ),
                SizedBox(height: 20.toH),

                CustomButton(
                  isLoading: isLoading,
                  text: Text(context.l10n.auth_register),
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      unawaited(
                        context.read<SignupCubit>().signup(
                          firstName: _firstNameController.text,
                          lastName: _lastNameController.text,
                          email: _emailController.text,
                          phone: _phoneController.text,
                          password: _passwordController.text,
                          passwordConfirmation: _confirmPasswordController.text,
                        ),
                      );
                    }
                  },
                ),
                SizedBox(height: 22.toH),
                const SignWithGoogle(),
              ],
            ),
          ),
        );
      },
    );
  }
}
