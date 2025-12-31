import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/service/service_locator.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/custom_snack_bar.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../l10n/app_localizations.dart';
import '../../view_model/reset_password_cubit/reset_password_cubit.dart';
import '../../view_model/reset_password_cubit/reset_password_state.dart';

class ResetPasswordView extends StatefulWidget {
  const ResetPasswordView({
    required this.resetToken,
    required this.email,
    super.key,
  });
  final String email;
  final String resetToken;

  @override
  State<ResetPasswordView> createState() => _ResetPasswordViewState();
}

class _ResetPasswordViewState extends State<ResetPasswordView> {
  final ValueNotifier<bool> _obscureNewNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _obscureConfirmNotifier = ValueNotifier<bool>(true);
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _obscureNewNotifier.dispose();
    _obscureConfirmNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => getIt<ResetPasswordCubit>(),
      child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
        listener: (context, state) {
          if (state.status == ResetPasswordStatus.success) {
            CustomSnackBar.show(context, state.message);
            // Navigate back to login screen
            Navigator.of(context).popUntil((route) => route.isFirst);
          } else if (state.status == ResetPasswordStatus.failure) {
            CustomSnackBar.show(context, state.message);
          }
        },
        builder: (context, state) {
          final cubit = context.read<ResetPasswordCubit>();

          return Scaffold(
            appBar: AppBar(title: Text(localizations.edit_password_text)),
            body: SafeArea(
              child: Column(
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: 16.toW,
                      vertical: 16.toH,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// New Password
                          ValueListenableBuilder<bool>(
                            valueListenable: _obscureNewNotifier,
                            builder: (context, obscureNew, _) => CustomFormField(
                              controller: _newPasswordController,
                              hint: localizations.password_new_text,
                              theme: theme,
                              suffixIcon: IconButton(
                                icon: Icon(
                                  obscureNew
                                      ? Icons.visibility_off
                                      : Icons.visibility,
                                  color: Colors.grey.shade400,
                                ),
                                onPressed: () {
                                  _obscureNewNotifier.value = !obscureNew;
                                },
                              ),
                              obscureText: obscureNew,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return localizations
                                      .password_validation_error;
                                }
                                if (value.length < 8) {
                                  return 'Password must be at least 8 characters';
                                }
                                return null;
                              },
                            ),
                          ),

                          SizedBox(height: 16.toH),

                          /// Confirm Password
                          ValueListenableBuilder<bool>(
                            valueListenable: _obscureConfirmNotifier,
                            builder: (context, obscureConfirm, _) =>
                                CustomFormField(
                                  controller: _confirmPasswordController,
                                  hint: localizations.password_confirm_text,
                                  theme: theme,
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      obscureConfirm
                                          ? Icons.visibility_off
                                          : Icons.visibility,
                                      color: Colors.grey.shade400,
                                    ),
                                    onPressed: () {
                                      _obscureConfirmNotifier.value =
                                          !obscureConfirm;
                                    },
                                  ),
                                  obscureText: obscureConfirm,
                                  validator: (value) {
                                    if (value == null || value.isEmpty) {
                                      return localizations
                                          .password_validation_error;
                                    }
                                    if (value != _newPasswordController.text) {
                                      return 'Passwords do not match';
                                    }
                                    return null;
                                  },
                                ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Save Button
                ],
              ),
            ),
            bottomNavigationBar: Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 16.toW),
              child: CustomButton(
                isLoading: state.status == ResetPasswordStatus.loading,
                text: Text(localizations.save_text),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    cubit.resetPassword(
                      email: widget.email,
                      newPassword: _newPasswordController.text,
                      confirmPassword: _confirmPasswordController.text,
                      resetToken: widget.resetToken,
                    );
                  }
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
