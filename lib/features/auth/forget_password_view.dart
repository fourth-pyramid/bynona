import 'package:flutter/material.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_form_field.dart';
import '../../l10n/app_localizations.dart';

class ForgetPasswordView extends StatefulWidget {
  const ForgetPasswordView({required this.localizations, super.key});
  final AppLocalizations localizations;

  @override
  State<ForgetPasswordView> createState() => _ForgetPasswordViewState();
}

class _ForgetPasswordViewState extends State<ForgetPasswordView> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context);
    final localizations = widget.localizations;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.reset_password_text)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            children: [
              const SizedBox(height: 40),
              CustomFormField(
                controller: _emailController,
                hint: localizations.email_text,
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
              const Spacer(),
              CustomButton(
                text: localizations.send_button,
                onPressed: () {
                  // Handle send action
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
