import 'package:bynona/core/theme/app_colors.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class CustomFadeButton extends StatelessWidget {
  const CustomFadeButton({
    required this.text,
    required this.onPressed,
    super.key,
    this.backgroundColor = Colors.white,
    this.textColor = AppColors.primary,
    this.borderRadius = 12.0,
    this.height = 52.0,
    this.width = double.infinity,
    this.icon,
    this.controller,
  });

  final String text;
  final VoidCallback onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double height;
  final double width;
  final Widget? icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: width.toW,
      height: height.toH,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isDark ? theme.colorScheme.surface : Colors.white,
          foregroundColor: isDark ? Colors.black : Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius.toR),
            side: BorderSide(
              color: textColor.withAlpha((0.2 * 255).toInt()),
              width: 2.toW,
            ),
          ),
        ),
        onPressed: () {
          if (controller != null) {
            debugPrint('Controller value: ${controller!.text}');
          }
          onPressed();
        },
        child: icon == null
            ? Text(
                text,
                style: theme.textTheme.titleMedium?.copyWith(color: textColor),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon!,
                  SizedBox(width: 8.toW),
                  Text(
                    text,
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: textColor,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
