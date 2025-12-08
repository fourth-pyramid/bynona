import 'package:flutter/material.dart';
import 'package:phone_text_field/phone_text_field.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/custom_button.dart';

import '../../../l10n/app_localizations.dart';

class ChangePhoneNumber extends StatelessWidget {
  const ChangePhoneNumber({super.key});

  @override
  // ignore: prefer_expression_function_bodies
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false, // مهم: الزرار مش يتحرك مع الكيبورد
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        title: Row(
          children: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.arrow_back_ios_new_outlined,
                size: 18,
                color: Colors.black,
              ),
            ),
            Text(
              localizations.edit_phone_text,

              style: AppTextStyles().titleSmall.copyWith(color: Colors.black),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            // المحتوى اللي ممكن يعمل scroll
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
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

            // الزرار ثابت في أسفل الشاشة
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
