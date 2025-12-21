import 'package:flutter/material.dart';

import '../../features/auth/auth_view.dart';
import '../../l10n/app_localizations.dart';
import 'navigation_helper.dart';
import 'responsive_helper.dart';

void showLoginDialog(BuildContext context) {
  final theme = Theme.of(context);
  final localizations = AppLocalizations.of(context)!;
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(
        localizations.login_alert_title,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.bold,
          color: theme.primaryColor,
        ),
      ),
      content: Text(
        localizations.login_alert_message,
        style: theme.textTheme.bodyMedium,
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            localizations.cancel_text,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ),
        TextButton(
          onPressed: () {
            Navigator.pop(context);
            navigateWithTransition(context, const AuthView());
          },
          child: Text(
            localizations.login_button,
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
