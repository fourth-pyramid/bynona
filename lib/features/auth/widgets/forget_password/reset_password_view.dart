import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../core/utils/widgets/custom_loading_indicator.dart';
import '../../../../l10n/app_localizations.dart';
import '../../repo/reset_password_repo.dart';
import '../../service/reset_password_service.dart';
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
  bool _obscureNew = true;
  bool _obscureConfirm = true;
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return BlocProvider(
      create: (_) => ResetPasswordCubit(
        resetPasswordRepo: ResetPasswordRepo(
          resetPasswordService: ResetPasswordService(),
        ),
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text(localizations.edit_password_text)),
        body: SafeArea(
          child: BlocConsumer<ResetPasswordCubit, ResetPasswordState>(
            listener: (context, state) {
              if (state.status == ResetPasswordStatus.success) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
                // Navigate back to login screen
                Navigator.of(context).popUntil((route) => route.isFirst);
              } else if (state.status == ResetPasswordStatus.failure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              final cubit = context.read<ResetPasswordCubit>();

              return Column(
                children: [
                  SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.toW,
                      vertical: 16.toH,
                    ),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          /// New Password
                          CustomFormField(
                            controller: _newPasswordController,
                            hint: localizations.password_new_text,
                            theme: theme,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureNew
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey.shade400,
                              ),
                              onPressed: () {
                                setState(() => _obscureNew = !_obscureNew);
                              },
                            ),
                            obscureText: _obscureNew,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return localizations.password_validation_error;
                              }
                              if (value.length < 8) {
                                return 'Password must be at least 8 characters';
                              }
                              return null;
                            },
                          ),

                          SizedBox(height: 16.toH),

                          /// Confirm Password
                          CustomFormField(
                            controller: _confirmPasswordController,
                            hint: localizations.password_confirm_text,
                            theme: theme,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _obscureConfirm
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey.shade400,
                              ),
                              onPressed: () {
                                setState(
                                  () => _obscureConfirm = !_obscureConfirm,
                                );
                              },
                            ),
                            obscureText: _obscureConfirm,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return localizations.password_validation_error;
                              }
                              if (value != _newPasswordController.text) {
                                return 'Passwords do not match';
                              }
                              return null;
                            },
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Save Button
                  Padding(
                    padding: EdgeInsets.only(
                      left: 16.toW,
                      right: 16.toW,
                      top: 18.toH,
                    ),
                    child: CustomButton(
                      text: state.status == ResetPasswordStatus.loading
                          ? const CustomLoadingIndicator()
                          : Text(localizations.save_text),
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
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
