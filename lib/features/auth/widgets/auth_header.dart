import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
import '../../../core/utils/widgets/logo.dart';
import '../../../l10n/app_localizations.dart';
import 'triangel_printer.dart';

class AuthHeader extends StatelessWidget {
  const AuthHeader({
    required this.localizations,
    required this.isLogin,
    required this.onTabChanged,
    super.key,
  });
  final bool isLogin;
  final Function(bool) onTabChanged;
  final AppLocalizations localizations;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(color: AppColors.primary),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: 70.toH, bottom: 24.toH),
              child: Column(
                children: [
                  const Logo(),
                  SizedBox(height: 60.toH),
                  Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          onTap: () => onTabChanged(false),
                          child: Text(
                            localizations.auth_register,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleSmall?.copyWith(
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
                            localizations.auth_login,
                            textAlign: TextAlign.center,
                            style: theme.textTheme.titleSmall?.copyWith(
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
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 40.toW),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(left: 40.toW),
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: !isLogin ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: CustomPaint(
                          size: Size(24.toW, 14.toH),
                          painter: TrianglePainter(),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(right: 40.toW),
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: isLogin ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: CustomPaint(
                          size: Size(24.toW, 14.toH),
                          painter: TrianglePainter(),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
