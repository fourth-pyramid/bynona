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

  Color _getColorFromName(String colorName) {
    final name = colorName.toLowerCase().trim();
    switch (name) {
      case 'red':
      case 'أحمر':
        return Colors.red;
      case 'blue':
      case 'أزرق':
        return Colors.blue;
      case 'green':
      case 'أخضر':
        return Colors.green;
      case 'yellow':
      case 'أصفر':
        return Colors.yellow;
      case 'orange':
      case 'برتقالي':
        return Colors.orange;
      case 'purple':
      case 'بنفسجي':
        return Colors.purple;
      case 'pink':
      case 'وردي':
        return Colors.pink;
      case 'black':
      case 'أسود':
        return Colors.black;
      case 'white':
      case 'أبيض':
        return Colors.white;
      case 'grey':
      case 'gray':
      case 'رمادي':
        return Colors.grey;
      case 'brown':
      case 'بني':
        return Colors.brown;
      case 'gold':
      case 'ذهبي':
        return const Color(0xFFFFD700);
      case 'silver':
      case 'فضي':
        return const Color(0xFFC0C0C0);
      case 'rose gold':
      case 'روز جولد':
        return const Color(0xFFB76E79);
      case 'navy':
      case 'كحلي':
        return const Color(0xFF000080);
      case 'teal':
      case 'تركواز':
        return Colors.teal;
      case 'cyan':
      case 'سماوي':
        return Colors.cyan;
      case 'lime':
      case 'ليموني':
        return Colors.lime;
      case 'indigo':
      case 'نيلي':
        return Colors.indigo;
      case 'amber':
      case 'عنبري':
        return Colors.amber;
      default:
        return Colors.grey;
    }
  }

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
      height: 80.toH,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: colors.length,
        itemBuilder: (context, index) {
          final colorName = colors[index];
          final color = _getColorFromName(colorName);
          final isSelected = selectedColor == colorName;
          final displayName = _getColorDisplayName(colorName);

          return GestureDetector(
            onTap: () => onColorSelected(colorName),
            child: Container(
              margin: EdgeInsets.only(right: 12.toW),
              child: Column(
                children: [
                  Container(
                    width: 50.toW,
                    height: 50.toH,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected
                            ? theme.primaryColor
                            : Colors.grey.shade300,
                        width: isSelected ? 3 : 1.5,
                      ),
                      boxShadow: [
                        if (isSelected)
                          BoxShadow(
                            color: theme.primaryColor.withOpacity(0.3),
                            blurRadius: 8,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: isSelected
                        ? Icon(
                            Icons.check,
                            color: color.computeLuminance() > 0.5
                                ? Colors.black
                                : Colors.white,
                            size: 24.toW,
                          )
                        : null,
                  ),
                  SizedBox(height: 4.toH),
                  Text(
                    displayName,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontWeight: isSelected
                          ? FontWeight.bold
                          : FontWeight.normal,
                      color: isSelected ? theme.primaryColor : Colors.grey[700],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
