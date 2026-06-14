import 'package:bynona/core/utils/context_extensions.dart';
import 'package:flutter/material.dart';

class SignWithGoogle extends StatelessWidget {
  const SignWithGoogle({super.key});

  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(
        context.l10n.or_sign_in_with_text,
        style: context.textTheme.titleSmall,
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
