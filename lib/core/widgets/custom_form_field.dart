import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class CustomFormField extends StatelessWidget {
  const CustomFormField({
    super.key,
    this.controller,
    this.focusNode,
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
    this.inputFormatters,
    @Deprecated('Use context.theme instead') this.theme,
  });

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String? label;
  final String? hint;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final VoidCallback? onTap;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final ThemeData? theme; // Made optional to support migration
  final List<TextInputFormatter>? inputFormatters;

  @override
  Widget build(BuildContext context) => TextFormField(
    focusNode: focusNode,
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
            return context.l10n.required_field_text;
          }
          return null;
        }),

    style: context.textTheme.titleMedium,
    decoration: InputDecoration(
      labelText: hint,
      filled: true,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      contentPadding: EdgeInsetsDirectional.symmetric(
        horizontal: 16.toW,
        vertical: 14.toH,
      ),
    ),
  );
}
