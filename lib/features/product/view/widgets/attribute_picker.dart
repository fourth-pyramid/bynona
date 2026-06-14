import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class AttributePicker extends StatelessWidget {
  const AttributePicker({
    required this.values,
    required this.selectedValue,
    required this.onValueSelected,
    this.availableValues = const [],
    super.key,
  });

  final List<String> values;
  final List<String> availableValues;
  final String? selectedValue;
  final ValueChanged<String> onValueSelected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SizedBox(
      height: 50.toH,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: values.length,
        separatorBuilder: (context, index) => SizedBox(width: 12.toW),
        itemBuilder: (context, index) {
          final value = values[index];
          final isSelected = selectedValue == value;
          final isAvailable = availableValues.contains(value);
          final displayName = value;

          return GestureDetector(
            onTap: isAvailable ? () => onValueSelected(value) : null,
            child: Container(
              padding: EdgeInsets.symmetric(
                horizontal: 20.toW,
                vertical: 4.toH,
              ),
              decoration: BoxDecoration(
                color: isSelected ? theme.primaryColor : Colors.transparent,
                borderRadius: BorderRadius.circular(12.toR),
                border: Border.all(
                  color: isSelected
                      ? theme.primaryColor
                      : (isAvailable
                            ? Colors.grey.shade400
                            : Colors.grey.shade200),
                  width: 0.5.toW,
                ),
              ),
              child: Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Text(
                      displayName,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                        color: isSelected
                            ? Colors.white
                            : (isAvailable
                                  ? theme.textTheme.bodyMedium?.color
                                  : Colors.grey.shade400),
                      ),
                    ),
                    if (!isAvailable)
                      Transform.rotate(
                        angle: -0.5,
                        child: Container(
                          width: 30.toW,
                          height: 1.5.toH,
                          color: Colors.grey.shade400,
                        ),
                      ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
