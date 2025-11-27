import '../../theme/app_colors.dart';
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

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          foregroundColor: textColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
            side: BorderSide(
              color: textColor.withAlpha((0.2 * 255).toInt()),
              width: 2,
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
                style: theme.textTheme.titleLarge?.copyWith(
                  color: textColor,
                  fontSize: 19,
                ),
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  icon!,
                  const SizedBox(width: 8),
                  Text(
                    text,
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: textColor,
                      fontSize: 19,
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
