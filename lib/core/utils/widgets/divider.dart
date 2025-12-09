import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class CustomDivier extends StatelessWidget {
  const CustomDivier({super.key});

  @override
  Widget build(BuildContext context) => Container(
    color: Colors.white,
    child: Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: 16.toW),
      child: Divider(thickness: 1, color: Colors.grey.shade300),
    ),
  );
}
