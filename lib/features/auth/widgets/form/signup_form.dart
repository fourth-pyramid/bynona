import 'package:flutter/material.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../../../core/service/dio_helper.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../l10n/app_localizations.dart';
import '../sign_with_google.dart';

class SignupForm extends StatefulWidget {
  const SignupForm({required this.localizations, super.key});
  final AppLocalizations localizations;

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
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  bool isLoading = false;

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _formKey.currentState?.dispose();
    isLoading = false;
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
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
                localizations.welcome_start_text,
                style: theme.textTheme.titleLarge,
              ),
              const SizedBox(height: 15),
              CustomFormField(
                controller: _firstNameController,
                hint: localizations.first_name_text,
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.first_name_validation_error;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomFormField(
                controller: _lastNameController,
                hint: localizations.last_name_text,
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.last_name_validation_error;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),

              CustomFormField(
                controller: _emailController,
                hint: localizations.email_text,
                keyboardType: TextInputType.emailAddress,
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.email_validation_error;
                  }

                  if (!RegExp(
                    r'^[a-zA-Z0-9._%+-]+@gmail\.com$',
                  ).hasMatch(value)) {
                    return localizations.email_validation_error;
                  }

                  return null;
                },
              ),
              const SizedBox(height: 16),

              PhoneTextField(
                invalidNumberMessage:
                    localizations.phone_number_validation_error,
                controller: _phoneController,
                locale: locale,
                dialogTitle: '',
                initialCountryCode: 'EG',
                searchTextStyle: theme.textTheme.titleMedium,
                decoration: InputDecoration(
                  labelText: localizations.phone_number_text,
                  labelStyle: theme.textTheme.titleMedium,
                  border: theme.inputDecorationTheme.border,
                ),
                searchFieldInputDecoration: InputDecoration(
                  hintText: localizations.search_country_text,
                  border: theme.inputDecorationTheme.border,
                  suffixIcon: const Icon(Icons.search),
                ),
                onChanged: (phoneNumber) {
                  debugPrint(phoneNumber.completeNumber);
                },
              ),
              const SizedBox(height: 16),

              CustomFormField(
                controller: _passwordController,
                hint: localizations.password_text,
                obscureText: _obscurePassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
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
              const SizedBox(height: 16),
              CustomFormField(
                controller: _confirmPasswordController,
                hint: localizations.confirm_password_text,
                obscureText: _obscureConfirmPassword,
                suffixIcon: IconButton(
                  icon: Icon(
                    _obscureConfirmPassword
                        ? Icons.visibility_off
                        : Icons.visibility,
                    color: Colors.grey,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscureConfirmPassword = !_obscureConfirmPassword;
                    });
                  },
                ),
                theme: theme,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return localizations.confirm_password_validation_error;
                  }
                  if (value != _passwordController.text) {
                    return localizations.confirm_password_validation_error;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              isLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      text: localizations.auth_register,
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          setState(() {
                            isLoading = true;
                          });
                          try {
                            await DioHelper.postData(
                              url: 'register',
                              data: {
                                'first_name': _firstNameController.text,
                                'last_name': _lastNameController.text,
                                'email': _emailController.text,
                                'phone': _phoneController.text,
                                'password': _passwordController.text,
                                'password_confirmation':
                                    _confirmPasswordController.text,
                              },
                            );
                            setState(() {
                              isLoading = false;
                            });
                          } catch (e) {
                            if (e is CustomDioError && context.mounted) {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text(e.message)),
                              );
                            }
                            setState(() {
                              isLoading = false;
                            });
                          }
                        }
                      },
                    ),
              const SizedBox(height: 22),
              SignWithGoogle(theme: theme, localizations: localizations),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}
