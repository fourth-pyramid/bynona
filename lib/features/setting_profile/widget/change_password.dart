import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_loading_indicator.dart';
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

  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  void dispose() {
    _oldPasswordController.dispose();
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (context) => ProfileCubit(ProfileService()),
    child: BlocConsumer<ProfileCubit, ProfileState>(
      listener: (context, state) {
        if (state is ProfileUpdated) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('تم تغيير كلمة المرور بنجاح')),
          );
          Navigator.pop(context);
        } else if (state is ProfileError) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('كلمة المرور الحاليه غير صحيحه')),
          );
        }
      },
      builder: (context, state) {
        final localizations = AppLocalizations.of(context)!;
        final theme = Theme.of(context);
        final isLoading = state is ProfileUpdating;

        return Scaffold(
          appBar: AppBar(title: Text(localizations.edit_password_text)),
          body: SafeArea(
            child: Form(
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
                        CustomFormField(
                          controller: _oldPasswordController,
                          hint: localizations.password_old_text,
                          theme: theme,
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscureOld
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: Colors.grey.shade400,
                            ),
                            onPressed: () {
                              setState(() => _obscureOld = !_obscureOld);
                            },
                          ),
                          obscureText: _obscureOld,
                        ),

                        SizedBox(height: 16.toH),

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
                              return localizations.password_new_text;
                            }
                            if (value.length < 8) {
                              return 'كلمة المرور يجب أن تكون على الأقل 8 حروف';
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
                            if (value != _newPasswordController.text) {
                              return 'كلمتا المرور غير متطابقة';
                            }
                            return null;
                          },
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          bottomNavigationBar: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.toW),
            child: CustomButton(
              text: isLoading
                  ? const CustomLoadingIndicator()
                  : Text(localizations.save_text),
              onPressed: isLoading
                  ? null
                  : () {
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
        );
      },
    ),
  );
}
