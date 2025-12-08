import 'package:flutter/material.dart';

import '../../core/utils/navigation_helper.dart';

import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_button.dart';
import '../../core/utils/widgets/custom_form_field.dart';
import '../../l10n/app_localizations.dart';
import 'widget/change_account.dart';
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
      appBar: AppBar(title: Text(localizations.edit_profile_text)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.all(12.toH),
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
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0.toW),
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
