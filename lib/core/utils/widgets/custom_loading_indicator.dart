import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class CustomLoadingIndicator extends StatelessWidget {
  const CustomLoadingIndicator({super.key});

  @override
  Widget build(BuildContext context) => SizedBox(
    width: 24.toW,
    height: 24.toH,
    child: const CircularProgressIndicator(
      color: Colors.white,
      strokeWidth: 4.5,
    ),
  );
}
