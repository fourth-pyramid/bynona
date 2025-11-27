import 'package:flutter/material.dart';

import '../../../core/theme/app_text_style.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({required this.title, super.key});
  final String title;

  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Text(
        title,
        textAlign: TextAlign.right,
        style:  AppTextStyles().bodyLarge.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black
                    )
      ),
    );
}
