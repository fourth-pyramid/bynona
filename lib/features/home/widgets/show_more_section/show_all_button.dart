import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/widgets/custom_button.dart';

class ShowAllButton extends StatelessWidget {
  const ShowAllButton({required this.size, super.key, this.onPressed});

  final Size size;
  final void Function()? onPressed;

  @override
  Widget build(BuildContext context) => CustomButton(
    textColor: AppColors.black87,
    onPressed: onPressed,
    width: size.width * 0.38,
    text: 'عرض الكل',
    height: 30,
    icon: const Icon(Icons.arrow_forward_ios, color: AppColors.black87),
  );
}
