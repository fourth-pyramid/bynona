import '../../../core/theme/app_colors.dart';
import '../../../core/utils/widgets/custom_button.dart';
import '../../../core/utils/widgets/custom_faded_button.dart';
import '../../../core/utils/navigation_helper.dart';
import '../../../l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

import '../../auth/auth_view.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({
    required this.controller,
    required this.image,
    required this.title,
    required this.description,
    required this.isLastPage,
    required this.theme,
    required this.localization,
    super.key,
  });
  final PageController controller;
  final String image;
  final String title;
  final String description;
  final bool isLastPage;
  final ThemeData theme;
  final AppLocalizations localization;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Stack(
      children: [
        // Background image
        SizedBox(
          height: size.height,
          width: size.width,
          child: Image.asset(
            image,
            fit: BoxFit.cover,
            cacheHeight: size.height.toInt(),
          ),
        ),

        // Bottom white container
        Align(
          alignment: Alignment.bottomCenter,
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(30),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Indicator يظهر بس لو مش آخر صفحة
                if (!isLastPage)
                  SmoothPageIndicator(
                    controller: controller,
                    count: 2, // خليها 2 indicators بس
                    effect: const WormEffect(
                      dotHeight: 4,
                      dotWidth: 48,
                      activeDotColor: AppColors.primary,
                    ),
                  ),
                if (!isLastPage) const SizedBox(height: 24),

                Text(
                  title,
                  style: theme.textTheme.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 15),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: Colors.grey,
                  ),
                ),
                const SizedBox(height: 24),

                if (isLastPage)
                  Column(
                    children: [
                      CustomButton(
                        onPressed: () {
                          navigateWithTransition(
                            context,
                            const AuthView(),
                            replace: true,
                          );
                        },
                        text: localization.login_button,
                      ),
                      const SizedBox(height: 16),
                      CustomFadeButton(
                        onPressed: () {
                          navigateWithTransition(
                            context,
                            const AuthView(startWithLogin: false),
                            replace: true,
                          );
                        },
                        text: localization.sign_up_button,
                      ),
                    ],
                  )
                else
                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      onPressed: () {
                        controller.nextPage(
                          duration: const Duration(milliseconds: 400),
                          curve: Curves.easeOut,
                        );
                      },
                      text: localization.next_button,
                    ),
                  ),
                const SizedBox(height: 8),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
