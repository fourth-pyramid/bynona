import 'package:flutter/material.dart';

import '../../../core/service/auth_service.dart';
import '../../../core/service/service_locator.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../core/utils/widgets/logo.dart';
import '../../auth/auth_view.dart';
import '../../../l10n/app_localizations.dart';

class ProfileAppbar extends StatelessWidget {
  const ProfileAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localizations = AppLocalizations.of(context)!;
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
                    localizations.welcome_text,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                  if (user != null)
                    Text(
                      userName,
                      style: theme.textTheme.bodySmall?.copyWith(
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
                      localizations.auth_login,
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      localizations.login_your_account,
                      style: theme.textTheme.bodySmall?.copyWith(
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
