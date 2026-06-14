import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/logo.dart';
import 'package:bynona/features/auth/widgets/triangel_printer.dart';
import 'package:flutter/material.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    required this.isLogin,
    required this.onTabChanged,
    super.key,
  });
  final bool isLogin;
  // ignore: avoid_positional_boolean_parameters
  final void Function(bool) onTabChanged;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Container(
        width: double.infinity,
        decoration: BoxDecoration(color: context.colorScheme.primary),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: EdgeInsetsDirectional.only(top: 70.toH, bottom: 25.toH),
            child: Column(
              children: [
                const Logo(height: 60),
                SizedBox(height: 60.toH),
                Row(
                  children: [
                    Expanded(
                      child: InkWell(
                        onTap: () => onTabChanged(false),
                        child: Text(
                          context.l10n.auth_register,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: !isLogin ? Colors.black : Colors.white,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: InkWell(
                        onTap: () => onTabChanged(true),
                        child: Text(
                          context.l10n.auth_login,
                          textAlign: TextAlign.center,
                          style: context.textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: !isLogin ? Colors.white : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      Positioned(
        bottom: 0,
        left: 0,
        right: 0,
        child: Row(
          children: [
            Expanded(
              child: Center(
                child: AnimatedOpacity(
                  opacity: !isLogin ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: CustomPaint(
                    size: Size(24.toW, 14.toH),
                    painter: TrianglePainter(color: context.theme.cardColor),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Center(
                child: AnimatedOpacity(
                  opacity: isLogin ? 1.0 : 0.0,
                  duration: const Duration(milliseconds: 200),
                  child: CustomPaint(
                    size: Size(24.toW, 14.toH),
                    painter: TrianglePainter(color: context.theme.cardColor),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    ],
  );
}
