import 'package:flutter/material.dart';

import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../../l10n/app_localizations.dart';

// ignore: avoid_classes_with_only_static_members
class ModeBottomSheet {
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
          
              Text(
                localizations.select_dark_mode_text,
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: Text(localizations.system_mode_text),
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
                leading: const Icon(Icons.dark_mode),
                title: Text(localizations.dark_mode_text),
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
                leading: const Icon(Icons.light_mode_outlined),
                title: Text(localizations.light_mode_text),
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
