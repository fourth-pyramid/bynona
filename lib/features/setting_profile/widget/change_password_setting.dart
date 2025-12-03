import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_form_field.dart';
import '../../../l10n/app_localizations.dart';

class ChangePasswordSetting extends StatefulWidget {
  const ChangePasswordSetting({super.key});

  @override
  State<ChangePasswordSetting> createState() => _ChangePasswordSettingState();
}

class _ChangePasswordSettingState extends State<ChangePasswordSetting> {
  bool _obscureOld = true;
  bool _obscureNew = true;
  bool _obscureConfirm = true;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false, // الزرار لا يتحرك مع الكيبورد
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.white,
        title: Row(
          children: [
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back_ios_new_outlined,
                  size: 18, color: Colors.black),
            ),
            Text(
              localizations.edit_password_text,
              style: AppTextStyles()
                  .titleSmall
                  .copyWith(color: Colors.black),
            ),
          ],
        ),
      ),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Old Password
                    CustomFormField(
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

                    const SizedBox(height: 16),

                    /// New Password
                    CustomFormField(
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
                    ),

                    const SizedBox(height: 16),

                    /// Confirm Password
                    CustomFormField(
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
                              () => _obscureConfirm = !_obscureConfirm);
                        },
                      ),
                      obscureText: _obscureConfirm,
                    ),
                  ],
                ),
              ),
            ),

            /// ثابت تحت
            Padding(
              padding:
                  const EdgeInsets.only(left: 16, right: 16, bottom: 24),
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
