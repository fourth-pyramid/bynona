import '../../../core/theme/app_colors.dart';
import '../../../core/utils/responsive_helper.dart';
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
  Widget build(BuildContext context) => Stack(
    children: [
      // Background image
      SizedBox(
        height: 500.toH,
        width: 500.toW,
        child: Image.asset(image, fit: BoxFit.cover, cacheHeight: 500),
      ),

      // Bottom white container
      Align(
        alignment: Alignment.bottomCenter,
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.symmetric(horizontal: 26.toW, vertical: 26.toH),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16.toR)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Indicator يظهر بس لو مش آخر صفحة
              if (!isLastPage)
                SmoothPageIndicator(
                  controller: controller,
                  count: 2, // خليها 2 indicators بس
                  effect: WormEffect(
                    dotHeight: 4.toH,
                    dotWidth: 48.toW,
                    activeDotColor: AppColors.primary,
                  ),
                ),
              if (!isLastPage) SizedBox(height: 20.toH),

              Text(
                title,
                style: theme.textTheme.titleLarge,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 15.toH),
              Text(
                description,
                textAlign: TextAlign.center,
                style: theme.textTheme.titleSmall?.copyWith(color: Colors.grey),
              ),
              SizedBox(height: 24.toH),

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
                      text: Text(localization.login_button),
                    ),
                    SizedBox(height: 16.toH),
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
                    text: Text(localization.next_button),
                  ),
                ),
              SizedBox(height: 8.toH),
            ],
          ),
        ),
      ),
    ],
  );
}
