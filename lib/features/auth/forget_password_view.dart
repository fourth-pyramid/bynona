import 'package:flutter/material.dart';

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
  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = widget.localizations;
    return Scaffold(
      appBar: AppBar(title: Text(localizations.reset_password_text)),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 35.0, 16.0, 25),
          child: Column(
            children: [
              CustomFormField(
                keyboardType: TextInputType.emailAddress,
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
              const Spacer(),
              CustomButton(
                text: localizations.send_button,
                onPressed: () {
                  // Handle send action
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
