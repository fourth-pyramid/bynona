import 'package:flutter/material.dart';

import '../../core/utils/navigation_helper.dart';

import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_form_field.dart';
import '../../l10n/app_localizations.dart';
import 'widget/change_acount.dart';
import 'widget/change_password_setting.dart';
import 'widget/change_phone_number.dart';
import 'widget/setting_item.dart';

class SettingProfileView extends StatelessWidget {
  const SettingProfileView({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      resizeToAvoidBottomInset: false,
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
              localizations.edit_profile_text,
              style: const TextStyle(color: Colors.black, fontSize: 18),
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
                    CustomFormField(
                      hint: localizations.first_name_text,
                      theme: theme,
                    ),
                    const SizedBox(height: 16),
                    CustomFormField(
                      hint: localizations.last_name_text,
                      theme: theme,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      localizations.settings_text,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(height: 16),
                    SettingItem(
                      title: localizations.change_account_mill_text,
                      subtitle: localizations.chang_mail_account_one_text,
                      icon: Icons.mail_outline,
                      onTap: () {
                        navigateWithTransition(
                          context,
                          const ChangeAcount(),
                          type: TransitionType.fade,
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SettingItem(
                      title: localizations.change_phone_number_text,
                      subtitle: localizations.change_phone_persnol_text,
                      image: Image.asset(
                        'assets/icons/call2.png',
                        width: 24,
                        height: 24,
                      ),
                      onTap: () {
                        navigateWithTransition(
                          context,
                          const ChangePhoneNumber(),
                          type: TransitionType.fade,
                        );
                      },
                    ),
                    const SizedBox(height: 16),
                    SettingItem(
                      title: localizations.change_password_text,
                      subtitle: localizations.change_your_password_text,
                      icon: Icons.lock,
                      onTap: () {
                        navigateWithTransition(
                          context,
                          const ChangePasswordSetting(),
                          type: TransitionType.fade,
                        );
                      },
                    ),
                    const SizedBox(height: 20), // مساحة افتراضية أسفل المحتوى
                  ],
                ),
              ),
            ),

            // الزرار ثابت في أسفل الشاشة
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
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
