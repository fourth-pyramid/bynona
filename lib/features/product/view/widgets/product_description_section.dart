import 'package:flutter/material.dart';

class ProductDescriptionSection extends StatelessWidget {
  const ProductDescriptionSection({required this.description, super.key});

  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Text(
      description,
      style: theme.textTheme.bodyLarge?.copyWith(
        color: Colors.grey[500],
        height: 1.5,
      ),
    );
  }
}
