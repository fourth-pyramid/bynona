import 'package:flutter/material.dart';

import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../../l10n/app_localizations.dart';

// ignore: avoid_classes_with_only_static_members
class LanguageBottomSheet {
  
  static void show(BuildContext context) {
     final localizations = AppLocalizations.of(context)!;
    
    showCustomModalBottomSheet(
      context: context,
   
      builder: (context) => Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
         
              const SizedBox(height: 16),
             Text(
              localizations.cheack_language_text,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              ListTile(
                leading: const Icon(Icons.language_outlined),
                title: Text(localizations.english_text),
                onTap: () {
                  // TODO: change language
                  
                },
              ),
               Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.only(left: 16, right: 16),
              child: Divider(thickness: 1, color: Colors.grey.shade300),
            ),
          ),

              ListTile(
                leading:  Image.asset('assets/icons/arabic.png', width: 24, height: 24),
                title: Text(localizations.arabic_text),
                onTap: () {
                  // TODO: change language
                  
                },
              ),
            ],
          ),
        ),
    );
  }
}
