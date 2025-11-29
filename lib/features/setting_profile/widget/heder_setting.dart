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
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(Icons.arrow_back_ios_new_outlined, size: 18),
          ),
          const SizedBox(width: 100),
          Expanded(
            child: Center(
              child: Text(
                localizations.edit_profile_text,
                textAlign: TextAlign.center,
                style: AppTextStyles().titleSmall.copyWith(color: Colors.black),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
