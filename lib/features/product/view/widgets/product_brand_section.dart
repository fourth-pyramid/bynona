import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../../model/product_model/brand.dart';

class ProductBrandSection extends StatelessWidget {
  const ProductBrandSection({required this.brand, super.key});

  final Brand brand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'العلامة التجارية',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 8.toH),
        Container(
          padding: EdgeInsets.all(12.toW),
          decoration: BoxDecoration(
            color: theme.primaryColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12.toR),
          ),
          child: Row(
            children: [
              Icon(Icons.business, color: theme.primaryColor),
              SizedBox(width: 12.toW),
              Text(
                brand.name ?? 'غير محدد',
                style: theme.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
