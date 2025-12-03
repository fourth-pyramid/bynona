import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../l10n/app_localizations.dart';



class ChangeAcount extends StatelessWidget {
  const ChangeAcount({super.key});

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
              localizations.chang_mail_account_one_text,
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
                    CustomFormField(hint: localizations.mail_account_text, theme: theme),
                    const SizedBox(height: 16),
                  ],
                ),
              ),
            ),

            // الزرار ثابت في أسفل الشاشة
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
              child: CustomButton(text: Text(localizations.save_text), onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
