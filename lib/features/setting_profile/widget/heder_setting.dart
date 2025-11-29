import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../l10n/app_localizations.dart';

class HederSetting extends StatefulWidget {
  const HederSetting({super.key});

  @override
  State<HederSetting> createState() => _HederSettingState();
}

class _HederSettingState extends State<HederSetting> {
  @override
<<<<<<< HEAD
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 16),
    child: Row(
=======
  // ignore: prefer_expression_function_bodies
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    return  Container(
     //  color: Colors.white,
     padding: const EdgeInsets.symmetric(horizontal: 16),
     child: Row(
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584
      children: [
        GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },

          child: const Icon(Icons.arrow_back_ios_new_outlined, size: 18),
        ),
        const SizedBox(width: 100),
        Center(
          child: Text(
<<<<<<< HEAD
            textAlign: TextAlign.center,
            'تعديل الملف الشخصي',
            style: AppTextStyles().titleSmall.copyWith(color: Colors.black),
          ),
=======
            textAlign: TextAlign.center
            ,localizations.edit_profile_text , style: AppTextStyles().titleSmall.copyWith(
            color: Colors.black
          ),),
>>>>>>> 3ee2648a08a06e308be4e0a8c51a50be9aad6584
        ),
      ],
    ),
  );
}
