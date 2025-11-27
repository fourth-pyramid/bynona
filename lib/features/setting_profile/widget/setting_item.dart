import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class SettingItem extends StatelessWidget {
  const SettingItem({
    required this.title, required this.subtitle, this.image,
    
    super.key,
    this.onTap, this.icon,
  });
  final String title;
  final String subtitle;
  final Image? image;
  final VoidCallback? onTap;
  final IconData? icon; 

  @override
  Widget build(BuildContext context) => ListTileTheme(
    tileColor: Colors.white,
    child: ListTile(
      
     
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        leading: icon != null ? Icon(icon , color: Colors.grey.shade500,) : image,
        trailing: const Icon(Icons.arrow_forward_ios_rounded , size: 20,),
        title: Text(
          title,
          textAlign: TextAlign.right,
          style:  AppTextStyles().titleSmall.copyWith(
                        fontWeight: FontWeight.bold,
                        color: Colors.black
                      ),
        ),
        subtitle: Text(
          subtitle,
          textAlign: TextAlign.right,
          style: AppTextStyles().bodySmall.copyWith(
                        color: Colors.grey.shade600
        )),
        onTap: onTap,
      ),
  );
}
