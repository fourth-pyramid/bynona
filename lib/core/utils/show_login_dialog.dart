import 'package:flutter/material.dart';

import '../../features/auth/auth_view.dart';
import 'context_extensions.dart';
import 'navigation_helper.dart';
import 'responsive_helper.dart';

void showLoginDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        context.l10n.login_alert_title,
        style: context.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: context.colorScheme.primary,
        ),
      ),
      content: Text(
        context.l10n.login_alert_message,
        style: context.textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            context.l10n.cancel_text,
            style: context.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            navigateWithTransition(context, const AuthView());
          },
          child: Text(
            context.l10n.login_button,
            style: context.textTheme.bodyMedium?.copyWith(
              color: context.colorScheme.primary,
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
