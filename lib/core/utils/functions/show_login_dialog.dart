import 'package:flutter/material.dart';

import '../../../features/auth/auth_view.dart';
import '../navigation_helper.dart';
import '../responsive_helper.dart';

void showLoginDialog(BuildContext context) {
  final theme = Theme.of(context);
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        'تنبيه',
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.primaryColor,
        ),
      ),
      content: Text(
        'يرجى تسجيل الدخول اولاً للمتابعه',
        style: theme.textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            'إلغاء',
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            navigateWithTransition(context, const AuthView());
          },
          child: Text(
            'تسجيل الدخول',
            style: theme.textTheme.bodyMedium?.copyWith(
              color: theme.primaryColor,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ],
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.toR),
      ),
    ),
  );
}
