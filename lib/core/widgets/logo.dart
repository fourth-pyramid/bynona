import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:flutter/material.dart';

class Logo extends StatelessWidget {
  const Logo({this.height, this.width, super.key});
  final double? height;
  final double? width;

  @override
  Widget build(BuildContext context) => Container(
    height: height?.toH,
    width: width?.toW,
    decoration: BoxDecoration(
      border: Border.all(width: 2),
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(12.toR),
        bottomRight: Radius.circular(12.toR),
      ),
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.toR),
        bottomRight: Radius.circular(10.toR),
      ),
      child: Image.asset(
        'assets/images/logs.png',
        cacheHeight: 100,
        cacheWidth: 300,
      ),
    ),
  );
}
