import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class CustomDivier extends StatelessWidget {
  const CustomDivier({super.key});

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsetsDirectional.symmetric(horizontal: 4.toW),
    child: Divider(thickness: 1, color: Colors.grey.shade300),
  );
}
