import '../../theme/app_colors.dart';
import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    required this.text,
    this.onPressed,
    super.key,
    this.backgroundColor = AppColors.primary,
    this.textColor = Colors.white,
    this.borderRadius = 12.0,
    this.height = 52.0,
    this.width = double.infinity,
    this.icon,
    this.controller,
  });

  final Widget text;
  final VoidCallback? onPressed;
  final Color backgroundColor;
  final Color textColor;
  final double borderRadius;
  final double height;
  final double width;
  final Widget? icon;
  final TextEditingController? controller;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: width.toW,
    height: height.toH,
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius.toR),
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
          ? text
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [text, icon!],
            ),
    ),
  );
}
