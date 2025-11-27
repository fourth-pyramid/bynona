import 'package:flutter/material.dart';

import '../../core/utils/widgets/custom_modal_sheet.dart';

// ignore: avoid_classes_with_only_static_members
class ModeBottomSheet {
  static void show(BuildContext context) {
    showCustomModalBottomSheet(
      context: context,
    
      builder: (context) => Padding(
          padding: const EdgeInsets.fromLTRB(16.0, 0, 16.0, 8),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
          
              const Text(
                'اختر الوضع',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),

              ListTile(
                leading: const Icon(Icons.dark_mode_outlined),
                title: const Text('وضع النظام'),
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
                title: const Text("داكن"),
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
                title: const Text('فاتح'),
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
