import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';

class ProductDescriptionSection extends StatelessWidget {
  const ProductDescriptionSection({required this.description, super.key});

  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'الوصف',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.toH),
        Text(
          description,
          style: theme.textTheme.bodyLarge?.copyWith(
            color: Colors.grey[700],
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
