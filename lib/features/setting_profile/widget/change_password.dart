import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/custom_snack_bar.dart';
import '../service/profile_service.dart';
import '../view_model/profile_cubit/profile_cubit.dart';

import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../l10n/app_localizations.dart';

class ChangePasswordSetting extends StatefulWidget {
  const ChangePasswordSetting({super.key});

  @override
  State<ChangePasswordSetting> createState() => _ChangePasswordSettingState();
}

class _ChangePasswordSettingState extends State<ChangePasswordSetting> {
  final TextEditingController _oldPasswordController = TextEditingController();
  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final ValueNotifier<bool> _obscureOldNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _obscureNewNotifier = ValueNotifier<bool>(true);
  final ValueNotifier<bool> _obscureConfirmNotifier = ValueNotifier<bool>(true);

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    _obscureOldNotifier.dispose();
    _obscureNewNotifier.dispose();
    _obscureConfirmNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ProfileCubit(ProfileService()),
    child: BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        final localizations = AppLocalizations.of(context)!;
        if (state is ProfileUpdated) {
          CustomSnackBar.show(
            context,
            localizations.password_changed_success_text,
          );
          Navigator.pop(context);
        } else if (state is ProfileError) {
          CustomSnackBar.show(
            context,
            localizations.current_password_incorrect_text,
          );
        }
      },
      builder: (context, state) {
        final localizations = AppLocalizations.of(context)!;
        final theme = Theme.of(context);
        final isLoading = state is ProfileUpdating;

        return Scaffold(
          appBar: AppBar(title: Text(localizations.edit_password_text)),
          body: Form(
            key: _formKey,
            child: SingleChildScrollView(
              padding: EdgeInsets.symmetric(
                horizontal: 16.toW,
                vertical: 10.toH,
              ),
              child: Column(
                children: [
                  Column(
                    children: [
                      /// Old Password
                      ValueListenableBuilder<bool>(
                        valueListenable: _obscureOldNotifier,
                        builder: (context, obscureOld, _) {
                          return CustomFormField(
                            controller: _oldPasswordController,
                            hint: localizations.password_old_text,
                            theme: theme,
                            suffixIcon: IconButton(
                              icon: Icon(
                                obscureOld
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.grey.shade400,
                              ),
                              onPressed: () {
                                _obscureOldNotifier.value =
                                    !_obscureOldNotifier.value;
                              },
                            ),
                            obscureText: obscureOld,
                          );
                        },
                      ),

                      SizedBox(height: 16.toH),

                      /// New Password
                      ValueListenableBuilder<bool>(
                        valueListenable: _obscureNewNotifier,
                        builder: (context, obscureNew, _) {
                          return CustomFormField(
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
                                _obscureNewNotifier.value =
                                    !_obscureNewNotifier.value;
                              },
                            ),
                            obscureText: obscureNew,
                            validator: (value) {
                              if (value == null || value.isEmpty) {
                                return localizations.password_new_text;
                              }
                              if (value.length < 8) {
                                return localizations.password_min_8_chars_text;
                              }
                              return null;
                            },
                          );
                        },
                      ),

                      SizedBox(height: 16.toH),

                      /// Confirm Password
                      ValueListenableBuilder<bool>(
                        valueListenable: _obscureConfirmNotifier,
                        builder: (context, obscureConfirm, _) {
                          return CustomFormField(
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
                                    !_obscureConfirmNotifier.value;
                              },
                            ),
                            obscureText: obscureConfirm,
                            validator: (value) {
                              if (value != _newPasswordController.text) {
                                return localizations
                                    .passwords_do_not_match_text;
                              }
                              return null;
                            },
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: EdgeInsets.only(
                left: 16.toW,
                right: 16.toW,
                bottom: 8.toH,
              ),
              child: CustomButton(
                isLoading: isLoading,
                text: Text(localizations.save_text),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    context.read<ProfileCubit>().changePassword(
                      oldPassword: _oldPasswordController.text,
                      password: _newPasswordController.text,
                      confirmPassword: _confirmPasswordController.text,
                    );
                  }
                },
              ),
            ),
          ),
        );
      },
    ),
  );
}
