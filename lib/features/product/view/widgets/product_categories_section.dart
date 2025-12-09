import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../model/product_model/category.dart';

class ProductCategoriesSection extends StatelessWidget {
  const ProductCategoriesSection({required this.categories, super.key});

  final List<Category> categories;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'التصنيفات',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.toH),
        Wrap(
          spacing: 8.toW,
          runSpacing: 8.toH,
          children: categories
              .map(
                (category) => Chip(
                  label: Text(category.name ?? ''),
                  backgroundColor: theme.primaryColor.withOpacity(0.1),
                  labelStyle: TextStyle(
                    color: theme.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}
