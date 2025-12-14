import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../../../core/utils/widgets/custom_button.dart';
import '../../../../core/utils/widgets/custom_form_field.dart';
import '../../../../l10n/app_localizations.dart';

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
      appBar: AppBar(title: Text(localizations.edit_password_text)),

      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsetsDirectional.all(16.toW),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    /// Old Password
                    CustomFormField(
                      hint: localizations.password_old_text,
                      theme: theme,
                      suffixIcon: IconButton(
                        icon: Icon(
                          _obscureOld ? Icons.visibility_off : Icons.visibility,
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
                          _obscureNew ? Icons.visibility_off : Icons.visibility,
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
                          setState(() => _obscureConfirm = !_obscureConfirm);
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
              padding: EdgeInsetsDirectional.only(end: 16.toW, start: 16.toW),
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
