// ignore_for_file: avoid_dynamic_calls

import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/service/auth_service.dart';
import 'package:bynona/core/utils/context_extensions.dart';
import 'package:bynona/core/utils/navigation_helper.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/core/widgets/custom_modal_sheet.dart';
import 'package:bynona/features/auth/auth_view.dart';
import 'package:bynona/features/favorites/viewmodels/favorite_cubit.dart';
import 'package:bynona/features/notification/notification_view.dart';
import 'package:bynona/features/orders/view/order_view.dart';
import 'package:bynona/features/profile/contact_us_view.dart';
import 'package:bynona/features/profile/privacy_policy_view.dart';
import 'package:bynona/features/profile/widget/language_selection_sheet.dart';
import 'package:bynona/features/profile/widget/profile_app_bar.dart';
import 'package:bynona/features/profile/widget/purchase_type_selection_sheet.dart';
import 'package:bynona/features/profile/widget/theme_selection_sheet.dart';
import 'package:bynona/features/setting_profile/setting_profile_view.dart';
import 'package:bynona/features/setting_profile/view_model/language_cubit/language_cubit.dart';
import 'package:bynona/features/setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'package:bynona/features/wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'package:bynona/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, this.goToFavourte});
  final VoidCallback? goToFavourte;

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;
    final authService = getIt<AuthService>();
    final isLoggedIn = authService.isLoggedIn;

    return Scaffold(
      appBar: AppBar(title: const ProfileAppbar()),
      body: BlocBuilder<PriceModeCubit, PriceModeState>(
        builder: (context, priceModeState) =>
            BlocBuilder<ThemeCubit, ThemeState>(
              builder: (context, themeState) =>
                  BlocBuilder<LanguageCubit, LanguageState>(
                    builder: (context, languageState) {
                      // Get current theme mode text
                      String themeText;
                      switch (themeState.themeMode) {
                        case ThemeMode.light:
                          themeText = context.l10n.light_mode_text;
                          break;
                        case ThemeMode.dark:
                          themeText = context.l10n.dark_mode_text;
                          break;
                        case ThemeMode.system:
                          themeText = context.l10n.system_mode_text;
                          break;
                      }

                      // Get current language text
                      final languageText =
                          languageState.locale.languageCode == 'ar'
                          ? context.l10n.arabic_text
                          : context.l10n.english_text;

                      // Get current purchase type text
                      final purchaseTypeText =
                          priceModeState.mode == PriceMode.wholesale
                          ? context.l10n.wholesale_text
                          : context.l10n.retail_text;

                      final sections = [
                        {
                          'title': context.l10n.account_text,
                          'items': [
                            if (isLoggedIn)
                              {
                                'title': context.l10n.personal_information_text,
                                'subtitle': context
                                    .l10n
                                    .change_personal_information_text,
                                'image': 'assets/icons/personal.png',
                                'onTap': () {
                                  unawaited(navigateWithTransition<void>(
                                    context,
                                    const SettingProfileView(),
                                    type: TransitionType.fade,
                                  ));
                                },
                              },
                            {
                              'title': context.l10n.favorite_text,
                              'subtitle': context.l10n.favorite_products_text,
                              'image': 'assets/icons/favourite.png',
                              'onTap': goToFavourte,
                            },
                            if (isLoggedIn)
                              {
                                'title': context.l10n.orders_text,
                                'subtitle': context.l10n.orders_text,
                                'image': 'assets/icons/more.png',
                                'onTap': () {
                                  unawaited(navigateWithTransition<void>(
                                    context,
                                    const OrderView(),
                                    type: TransitionType.fade,
                                  ));
                                },
                              },
                          ],
                        },
                        {
                          'title': context.l10n.settings_text,
                          'items': [
                            if (isLoggedIn)
                              {
                                'title': context.l10n.notifications_text,
                                'subtitle': context.l10n.notifications_text,
                                'image': 'assets/icons/notification.png',
                                'onTap': () {
                                  unawaited(navigateWithTransition<void>(
                                    context,
                                    const NotificationView(),
                                    type: TransitionType.fade,
                                  ));
                                },
                              },
                            {
                              'title': context.l10n.change_language_text,
                              'subtitle': languageText,
                              'image': 'assets/icons/tran.png',
                              'onTap': () => unawaited(showCustomModalBottomSheet<void>(
                                context: context,
                                builder: (context) =>
                                    const LanguageSelectionSheet(),
                              )),
                            },
                            {
                              'title': context.l10n.enable_dark_mode_text,
                              'subtitle': themeText,
                              'icon': Icons.brightness_6,
                              'onTap': () => unawaited(showCustomModalBottomSheet<void>(
                                context: context,
                                builder: (context) =>
                                    const ThemeSelectionSheet(),
                              )),
                            },
                            {
                              'title':
                                  context.l10n.choose_your_type_of_shopping,
                              'subtitle': purchaseTypeText,
                              'icon': Icons.storefront_outlined,
                              'onTap': () => unawaited(showCustomModalBottomSheet<void>(
                                context: context,
                                builder: (context) =>
                                    const PurchaseTypeSelectionSheet(),
                              )),
                            },
                          ],
                        },
                      ];

                      if (isLoggedIn) {
                        sections.add({
                          'title': context.l10n.privacy_text,
                          'items': [
                            {
                              'title': context.l10n.contact_us_text,
                              'icon': Icons.headset_mic_outlined,
                              'onTap': () {
                                unawaited(navigateWithTransition<void>(
                                  context,
                                  const ContactUsView(),
                                  type: TransitionType.fade,
                                ));
                              },
                            },
                            {
                              'title': context.l10n.privacy_policy_text,
                              'icon': Icons.privacy_tip_outlined,
                              'onTap': () {
                                unawaited(navigateWithTransition<void>(
                                  context,
                                  const PrivacyPolicyView(),
                                  type: TransitionType.fade,
                                ));
                              },
                            },
                            {
                              'title': context.l10n.logout_text,
                              'image': 'assets/icons/logout.png',
                              'color': Colors.red,
                              'onTap': () => _showLogoutDialog(
                                context,
                                authService,
                                context.l10n,
                              ),
                            },
                          ],
                        });
                      }

                      return ListView.separated(
                        padding: EdgeInsetsDirectional.symmetric(
                          horizontal: 6.toW,
                          vertical: 12.toH,
                        ),
                        itemCount: sections.length,
                        separatorBuilder: (_, _) => SizedBox(height: 20.toH),
                        itemBuilder: (context, sectionIndex) {
                          final section = sections[sectionIndex];
                          final items = section['items']! as List<dynamic>;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 12.0.toH,
                                ),
                                child: Text(
                                  section['title']! as String,
                                  style: theme.textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              SizedBox(height: 12.toH),
                              ...items.map(
                                (item) => InkWell(
                                  borderRadius: BorderRadius.circular(12.toR),
                                  onTap: item['onTap'] as VoidCallback?,
                                  child: Padding(
                                    padding: EdgeInsetsDirectional.symmetric(
                                      horizontal: 10.toW,
                                      vertical: 14.toH,
                                    ),
                                    child: Row(
                                      children: [
                                        CircleAvatar(
                                          radius: 22.toR,
                                          backgroundColor: theme.cardColor,
                                          child: item['icon'] != null
                                              ? Icon(
                                                  item['icon'] as IconData,
                                                  color:
                                                      item['color'] as Color? ??
                                                      theme.iconTheme.color,
                                                )
                                              : (item['image'] != null
                                                    ? Image.asset(
                                                        item['image'] as String,
                                                        width: 18.toW,
                                                        height: 18.toH,
                                                        color:
                                                            item['color']
                                                                as Color? ??
                                                            theme
                                                                .iconTheme
                                                                .color,
                                                        fit: BoxFit.cover,
                                                      )
                                                    : null),
                                        ),
                                        SizedBox(width: 16.toH),
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                item['title'] as String,
                                                style: theme.textTheme.bodyLarge
                                                    ?.copyWith(
                                                      fontWeight:
                                                          FontWeight.bold,
                                                      color:
                                                          item['color']
                                                              as Color?,
                                                    ),
                                              ),
                                              if (item['subtitle'] != null)
                                                Text(
                                                  item['subtitle'] as String,
                                                  style: theme
                                                      .textTheme
                                                      .bodyMedium
                                                      ?.copyWith(
                                                        color: Colors.grey[600],
                                                      ),
                                                ),
                                            ],
                                          ),
                                        ),
                                        Icon(
                                          Icons.arrow_forward_ios_rounded,
                                          size: 20.toW,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
            ),
      ),
    );
  }

  void _showLogoutDialog(
    BuildContext context,
    AuthService authService,
    AppLocalizations localizations,
  ) {
    unawaited(showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(localizations.logout_confirmation_text),
        content: Text(localizations.logout_confirmation_message_shure_text),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(localizations.cancel_text),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              await authService.logout();
              getIt<FavoriteCubit>().reset();

              if (!context.mounted) return;

              unawaited(Navigator.pushAndRemoveUntil<void>(
                context,
                MaterialPageRoute<void>(builder: (_) => const AuthView()),
                (route) => false,
              ));
            },
            child: Text(localizations.logout_text),
          ),
        ],
      ),
    ));
  }
}
