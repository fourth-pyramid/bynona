import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';

class SettingItem extends StatelessWidget {
  const SettingItem({
    required this.title,
    required this.subtitle,

    super.key,
    this.onTap,
    this.icon,
  });
  final String title;
  final String subtitle;
  final VoidCallback? onTap;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.toR),
      ),
      contentPadding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.toW,
        vertical: 4.toH,
      ),
      leading: Icon(icon, color: Colors.grey.shade500),
      trailing: Icon(Icons.arrow_forward_ios_rounded, size: 20.toW),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleSmall?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 6.toH),
          Text(subtitle, style: theme.textTheme.bodySmall),
        ],
      ),
      onTap: onTap,
    );
  }
}
