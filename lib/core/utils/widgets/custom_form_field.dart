import 'package:flutter/material.dart';

import '../../theme/app_colors.dart';
import '../responsive_helper.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    required this.theme,
    super.key,
    this.controller,
    this.label,
    this.hint,
    this.prefixIcon,
    this.suffixIcon,
    this.validator,
    this.onChanged,
    this.onTap,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readOnly = false,
  });

  final TextEditingController? controller;
  final String? label;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final Function(String)? onChanged;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final ThemeData theme;

  @override
  Widget build(BuildContext context) => TextFormField(
    onTapOutside: (event) => FocusScope.of(context).unfocus(),
    controller: controller,
    keyboardType: keyboardType,
    obscureText: obscureText,
    readOnly: readOnly,
    onTap: onTap,
    onChanged: onChanged,

    validator:
        validator ??
        ((value) {
          if (value == null || value.trim().isEmpty) {
            return 'هذا الحقل مطلوب';
          }
          return null;
        }),

    style: theme.textTheme.titleMedium?.copyWith(color: AppColors.black54),
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      filled: true,
      // fillColor: Colors.grey.shade100,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      contentPadding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.toW,
        vertical: 14.toH,
      ),
    ),
  );
}
