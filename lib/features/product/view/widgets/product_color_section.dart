import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';
import 'color_picker.dart';

class ProductColorSection extends StatelessWidget {
  const ProductColorSection({
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
    super.key,
  });

  final List<String> colors;
  final String? selectedColor;
  final ValueChanged<String> onColorSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'اختر اللون',
          style: theme.textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 12.toH),
        ColorPicker(
          colors: colors,
          selectedColor: selectedColor,
          onColorSelected: onColorSelected,
        ),
      ],
    );
  }
}
