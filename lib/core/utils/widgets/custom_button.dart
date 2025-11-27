import '../../theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    this.onPressed,
    this.textStyle, // جديد: تمرير TextStyle مخصص
    super.key,
    this.backgroundColor = AppColors.primary,
    this.textColor = Colors.white,
    this.borderRadius = 12.0,
    this.height = 52.0,
    this.width = double.infinity,
    this.icon,
    this.controller,
  });

  final String text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double height;
  final double width;
  final Widget? icon;
  final TextEditingController? controller;
  final TextStyle? textStyle; // جديد

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final defaultTextStyle = theme.textTheme.titleLarge?.copyWith(
      color: textColor,
      fontSize: 19,
    );

    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius),
          ),
        ),
        onPressed: onPressed == null
            ? null
            : () {
                if (controller != null) {
                  debugPrint('Controller value: ${controller!.text}');
                }
                onPressed!();
              },
        child: icon == null
            ? Text(
                text,
                style:
                    textStyle ?? defaultTextStyle, // يستخدم الافتراضي أو المخصص
              )
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(text, style: textStyle ?? defaultTextStyle),
                  icon!,
                ],
              ),
      ),
    );
  }
}
