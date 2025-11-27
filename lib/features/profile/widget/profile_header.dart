
import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';
import '../../../l10n/app_localizations.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;

    return Container(
   // width: double.infinity,
    
    color: Colors.white,
    
      padding: const EdgeInsets.symmetric(horizontal: 16),
    
      child: Row(
        children: [
           Image.asset('assets/images/logo.jpg', width: 70, height: 60),
           const SizedBox(width: 12),
          Column(
           
            children: [
              
              Text(
                localizations.auth_login,
                style: AppTextStyles().bodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    ) ),
              
              const SizedBox(height: 4),
              Text(
                localizations.login_your_account,
                style:const TextStyle(color: Colors.grey),
              ),
            ],
          ),
          const SizedBox(width: 12),
     
        ],
      ),
    );
  }
}
