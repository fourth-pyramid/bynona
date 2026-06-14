import 'package:bynona/core/theme/app_colors.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_loading_indicator.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatefulWidget {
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
    this.isLoading = false,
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
  final bool isLoading;

  @override
  State<CustomButton> createState() => _CustomButtonState();
}

class _CustomButtonState extends State<CustomButton> {
  late final ValueNotifier<bool> _isLoadingNotifier;

  @override
  void initState() {
    super.initState();
    _isLoadingNotifier = ValueNotifier<bool>(widget.isLoading);
  }

  @override
  void didUpdateWidget(CustomButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isLoading != widget.isLoading) {
      _isLoadingNotifier.value = widget.isLoading;
    }
  }

  @override
  void dispose() {
    _isLoadingNotifier.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<bool>(
    valueListenable: _isLoadingNotifier,
    builder: (context, isLoading, _) => SizedBox(
      width: widget.width.toW,
      height: widget.height.toH,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: widget.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(widget.borderRadius.toR),
          ),
        ),
        onPressed: isLoading || widget.onPressed == null
            ? null
            : () async {
                if (widget.controller != null) {
                  debugPrint('Controller value: ${widget.controller!.text}');
                }

                _isLoadingNotifier.value = true;

                try {
                  final dynamic result = (widget.onPressed as dynamic)?.call();
                  if (result is Future) {
                    await result;
                  }
                } finally {
                  if (mounted) {
                    _isLoadingNotifier.value = false;
                  }
                }
              },
        child: isLoading
            ? const CustomLoadingIndicator()
            : widget.icon == null
            ? widget.text
            : Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [widget.text, widget.icon!],
              ),
      ),
    ),
  );
}
