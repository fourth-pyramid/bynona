import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key, this.color = Colors.white});

  final Color? color;

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 24.toW,
    height: 24.toH,
    child: CircularProgressIndicator(color: color, strokeWidth: 4.5),
  );
}
