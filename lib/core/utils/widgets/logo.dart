import 'package:flutter/material.dart';

import '../responsive_helper.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha((0.1 * 255).toInt()),
            blurRadius: 20.toR,
            offset: Offset(0, 4.toH),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.toW,
              vertical: 10.toH,
            ),
            decoration: BoxDecoration(
              color: Colors.black,
              borderRadius: BorderRadius.horizontal(
                right: Radius.circular(12.toR),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha((0.15 * 255).toInt()),
                  blurRadius: 4.toR,
                  offset: Offset(-2.toW, 0),
                ),
              ],
            ),
            child: Text(
              'ynona',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1,
                fontSize: 36.5.toW,
              ),
            ),
          ),
          Container(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: 16.toW,
              vertical: 10.toH,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.horizontal(
                left: Radius.circular(12.toR),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withAlpha((0.05 * 255).toInt()),
                  blurRadius: 4.toR,
                  offset: Offset(2.toW, 0),
                ),
              ],
            ),
            child: Text(
              'B',
              style: theme.textTheme.headlineLarge?.copyWith(
                fontWeight: FontWeight.w900,
                color: Colors.black,
                letterSpacing: 1,
                fontSize: 36.5.toW,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
