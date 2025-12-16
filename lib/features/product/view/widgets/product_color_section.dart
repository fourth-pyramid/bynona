import 'package:flutter/material.dart';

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
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Text('الألوان المتاحة', style: theme.textTheme.titleMedium),
      // const SizedBox(height: 6),
      ColorPicker(
        colors: colors,
        selectedColor: selectedColor,
        onColorSelected: onColorSelected,
      ),
    ],
  );
}
