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
  bool _obscurePassword = true;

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
            Text(localizations.edit_password_text,
            
        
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
                    CustomFormField(hint: localizations.password_old_text, theme: theme,
                      suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                obscureText: _obscurePassword,
                    
                    
                    ),
                    const SizedBox(height: 16),
                        CustomFormField(hint: localizations.password_new_text, theme: theme,
                      suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                obscureText: _obscurePassword,
                    
                    
                    ),
                   const SizedBox(height: 16,),
                       CustomFormField(hint: localizations.password_confirm_text, theme: theme,
                      suffixIcon: IconButton(
                  icon: Icon(
                    _obscurePassword ? Icons.visibility_off : Icons.visibility,
                    color: Colors.grey.shade400,
                  ),
                  onPressed: () {
                    setState(() {
                      _obscurePassword = !_obscurePassword;
                    });
                  },
                ),
                obscureText: _obscurePassword,
                    
                    
                    ),
                  ],
                ),
              ),
            ),

            // الزرار ثابت في أسفل الشاشة
            Padding(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 24),
              child: CustomButton(text: localizations.save_text, onPressed: () {}),
            ),
          ],
        ),
      ),
    );
  }
}
