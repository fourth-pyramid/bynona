import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class SettingItem extends StatelessWidget {
  const SettingItem({
    required this.title,
    required this.subtitle,
    this.image,

    super.key,
    this.onTap,
    this.icon,
  });
  final String title;
  final String subtitle;
  final Image? image;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 12.toW, vertical: 4.toH),
      leading: icon != null ? Icon(icon, color: Colors.grey.shade500) : image,
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 16.toW),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: theme.textTheme.titleMedium),
          SizedBox(height: 4.toH),
          Text(subtitle, style: theme.textTheme.bodyMedium),
        ],
      ),

      onTap: onTap,
    );
  }
}
