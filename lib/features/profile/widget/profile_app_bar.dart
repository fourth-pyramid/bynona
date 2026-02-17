import 'package:flutter/material.dart';

import '../../../core/di/locator.dart';
import '../../../core/service/auth_service.dart';
import '../../../core/utils/context_extensions.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/widgets/logo.dart';
import '../../auth/auth_view.dart';

class ProfileAppbar extends StatelessWidget {
  const ProfileAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    // Get AuthService from service locator
    final authService = getIt<AuthService>();

    return ListenableBuilder(
      listenable: authService,
      builder: (context, child) {
        final isLoggedIn = authService.isLoggedIn;
        final user = authService.user;
        final userName = user != null
            ? '${user.firstName} ${user.lastName}'
            : '';

        return Row(
          children: [
            const Logo(height: 25),
            const SizedBox(width: 12),
            if (isLoggedIn)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.welcome_text,
                    style: context.theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  if (user != null)
                    Text(
                      userName,
                      style: context.theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                ],
              )
            else
              GestureDetector(
                onTap: () {
                  navigateWithTransition(
                    context,
                    const AuthView(),
                    type: TransitionType.fade,
                    replace: true,
                  );
                },
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.auth_login,
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      context.l10n.login_your_account,
                      style: context.theme.textTheme.bodySmall?.copyWith(
                        color: Colors.white,
                        decoration: TextDecoration.underline,
                        decorationColor: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        );
      },
    );
  }
}
