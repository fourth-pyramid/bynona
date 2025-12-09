import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';

class ProductInfoSection extends StatelessWidget {
  const ProductInfoSection({
    required this.name,
    required this.price,
    required this.stock,
    required this.minQuantity,
    this.oldPrice,
    super.key,
  });

  final String name;
  final double price;
  final int stock;
  final int minQuantity;
  final String? oldPrice;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Product Name
        Text(
          name,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.toH),

        // Price Section
        Row(
          children: [
            Text(
              '${price.toStringAsFixed(0)} جنيه',
              style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: theme.primaryColor,
              ),
            ),
            if (oldPrice != null && oldPrice!.isNotEmpty) ...[
              SizedBox(width: 12.toW),
              Text(
                '$oldPrice جنيه',
                style: theme.textTheme.titleMedium?.copyWith(
                  color: Colors.grey,
                  decoration: TextDecoration.lineThrough,
                  decorationThickness: 2,
                  decorationColor: Colors.red,
                ),
              ),
            ],
          ],
        ),
        SizedBox(height: 16.toH),

        // Stock and Min Quantity
        Row(
          children: [
            _InfoChip(
              icon: Icons.inventory_2_outlined,
              label: 'المخزون',
              value: '$stock',
              theme: theme,
            ),
            SizedBox(width: 12.toW),
            _InfoChip(
              icon: Icons.shopping_cart_outlined,
              label: 'الحد الأدنى',
              value: '$minQuantity',
              theme: theme,
            ),
          ],
        ),
      ],
    );
  }
}

class _InfoChip extends StatelessWidget {
  const _InfoChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.theme,
  });

  final IconData icon;
  final String label;
  final String value;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => Container(
    padding: EdgeInsets.symmetric(horizontal: 12.toW, vertical: 8.toH),
    decoration: BoxDecoration(
      color: theme.primaryColor.withOpacity(0.1),
      borderRadius: BorderRadius.circular(8.toR),
    ),
    child: Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 20.toW, color: theme.primaryColor),
        SizedBox(width: 6.toW),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: theme.textTheme.labelSmall?.copyWith(
                color: Colors.grey[600],
              ),
            ),
            Text(
              value,
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ],
    ),
  );
}
