import 'package:flutter/material.dart';

import '../../../core/utils/responsive_helper.dart';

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
    final theme = Theme.of(context);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      leading: icon != null ? Icon(icon, color: Colors.grey.shade500) : image,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 20),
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
