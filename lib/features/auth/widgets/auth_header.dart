import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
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
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final theme = Theme.of(context);
    return Stack(
      children: [
        Container(
          width: double.infinity,
          decoration: const BoxDecoration(color: AppColors.primary),
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: EdgeInsets.only(top: height * 0.1, bottom: 20),
              child: Column(
                children: [
                  const Logo(),
                  SizedBox(height: height * 0.1),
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
            padding: const EdgeInsets.symmetric(horizontal: 40),
            child: Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 40.0),
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: !isLogin ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: CustomPaint(
                          size: const Size(24, 14),
                          painter: TrianglePainter(),
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(right: 40.0),
                    child: Center(
                      child: AnimatedOpacity(
                        opacity: isLogin ? 1.0 : 0.0,
                        duration: const Duration(milliseconds: 200),
                        child: CustomPaint(
                          size: const Size(24, 14),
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
