import 'package:flutter/material.dart';

import '../../../../core/utils/responsive_helper.dart';

class ColorPicker extends StatelessWidget {
  const ColorPicker({
    required this.colors,
    required this.selectedColor,
    required this.onColorSelected,
    super.key,
  });

  final List<String> colors;
  final String? selectedColor;
  final ValueChanged<String> onColorSelected;

  String _getColorDisplayName(String colorName) {
    final name = colorName.toLowerCase().trim();
    switch (name) {
      case 'red':
        return 'أحمر';
      case 'blue':
        return 'أزرق';
      case 'green':
        return 'أخضر';
      case 'yellow':
        return 'أصفر';
      case 'orange':
        return 'برتقالي';
      case 'purple':
        return 'بنفسجي';
      case 'pink':
        return 'وردي';
      case 'black':
        return 'أسود';
      case 'white':
        return 'أبيض';
      case 'grey':
      case 'gray':
        return 'رمادي';
      case 'brown':
        return 'بني';
      case 'gold':
        return 'ذهبي';
      case 'silver':
        return 'فضي';
      case 'rose gold':
        return 'روز جولد';
      case 'navy':
        return 'كحلي';
      case 'teal':
        return 'تركواز';
      case 'cyan':
        return 'سماوي';
      case 'lime':
        return 'ليموني';
      case 'indigo':
        return 'نيلي';
      case 'amber':
        return 'عنبري';
      default:
        return colorName;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 50.toH,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: colors.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.toW),
        itemBuilder: (context, index) {
          final colorName = colors[index];
          final isSelected = selectedColor == colorName;
          final displayName = _getColorDisplayName(colorName);

          return GestureDetector(
            onTap: () => onColorSelected(colorName),
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20.toW,
                vertical: 4.toH,
              ),
              decoration: BoxDecoration(
                color: isSelected ? theme.primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(12.toR),
                border: Border.all(
                  color: isSelected ? theme.primaryColor : Colors.grey.shade400,
                  width: 0.5.toW,
                ),
              ),
              child: Center(
                child: Text(
                  displayName,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                    color: isSelected
                        ? Colors.white
                        : theme.textTheme.bodyMedium?.color,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
