import 'package:flutter/material.dart';

import '../../../l10n/app_localizations.dart';

class SignWithGoogle extends StatelessWidget {
  const SignWithGoogle({
    required this.localizations,
    required this.theme,
    super.key,
  });
  final ThemeData theme;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        localizations.or_sign_in_with_text,
        style: theme.textTheme.titleSmall,
      ),
      const SizedBox(height: 16),
      SizedBox(
        width: 100,
        height: 70,
        child: ElevatedButton(
          onPressed: () {},
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.grey.shade100,
            foregroundColor: Colors.black,
            shadowColor: Colors.transparent,
            side: BorderSide(color: Colors.grey.shade300),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(8),
            ),
          ),
          child: Image.asset(
            'assets/images/google_button.png',
            height: 24,
            width: 24,
          ),
        ),
      ),
    ],
  );
}
