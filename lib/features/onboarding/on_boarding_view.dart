import 'widgets/on_boarding_page.dart';
import '../../l10n/app_localizations.dart';
import 'package:flutter/material.dart';

class OnboardingView extends StatefulWidget {
  const OnboardingView({super.key});

  @override
  State<OnboardingView> createState() => _OnboardingViewState();
}

class _OnboardingViewState extends State<OnboardingView> {
  final PageController _controller = PageController();
  bool isLastPage = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final localization = AppLocalizations.of(context)!;
    return Scaffold(
      body: Directionality(
        textDirection: TextDirection.ltr,
        child: PageView(
          controller: _controller,
          onPageChanged: (index) {
            setState(() => isLastPage = index == 2);
          },
          children: [
            OnboardingPage(
              controller: _controller,
              image: 'assets/on_boarding/on_boarding1.jpg',
              title: localization.onboarding_title_1,
              description: localization.onboarding_desc_1,
              isLastPage: isLastPage,
              theme: theme,
              localization: localization,
            ),

            OnboardingPage(
              controller: _controller,
              image: 'assets/on_boarding/on_boarding2.jpg',
              title: localization.onboarding_title_2,
              description: localization.onboarding_desc_2,
              isLastPage: isLastPage,
              theme: theme,
              localization: localization,
            ),

            OnboardingPage(
              controller: _controller,
              image: 'assets/on_boarding/on_boarding3.jpg',
              title: localization.onboarding_title_3,
              description: localization.onboarding_desc_3,
              isLastPage: isLastPage,
              theme: theme,
              localization: localization,
            ),
          ],
        ),
      ),
    );
  }
}
