import 'package:flutter/material.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';

import '../../../../l10n/app_localizations.dart';

class ChangePhoneNumber extends StatelessWidget {
  const ChangePhoneNumber({super.key});

  @override
  // ignore: prefer_expression_function_bodies
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(localizations.edit_phone_text)),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.all(16.toW),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    PhoneTextField(
                      invalidNumberMessage:
                          localizations.phone_number_validation_error,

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
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsetsDirectional.symmetric(horizontal: 16.toW),
              child: CustomButton(
                text: Text(localizations.save_text),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
