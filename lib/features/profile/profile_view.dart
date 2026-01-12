// ignore_for_file: avoid_dynamic_calls

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../core/service/auth_service.dart';
import '../../core/service/service_locator.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../../l10n/app_localizations.dart';
import '../auth/auth_view.dart';

import '../favorites/cubit/favorite_cubit.dart';
import '../notification/notification_view.dart';
import '../orders/view/order_view.dart';
import '../setting_profile/setting_profile_view.dart';
import '../setting_profile/view_model/language_cubit/language_cubit.dart';
import '../setting_profile/view_model/theme_cubit/theme_cubit.dart';
import 'widget/language_selection_sheet.dart';
import 'widget/theme_selection_sheet.dart';
import 'widget/purchase_type_selection_sheet.dart';
import '../wholesale_or_retail/view_model/price_mode_cubit.dart';
import 'widget/profile_app_bar.dart';
import 'privacy_policy_view.dart';
import 'contact_us_view.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, this.goToFavourte});
  final VoidCallback? goToFavourte;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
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
                      final localizations = AppLocalizations.of(context)!;

                      // Get current theme mode text
                      String themeText;
                      switch (themeState.themeMode) {
                        case ThemeMode.light:
                          themeText = localizations.light_mode_text;
                          break;
                        case ThemeMode.dark:
                          themeText = localizations.dark_mode_text;
                          break;
                        case ThemeMode.system:
                          themeText = localizations.system_mode_text;
                          break;
                      }

                      // Get current language text
                      final languageText =
                          languageState.locale.languageCode == 'ar'
                          ? localizations.arabic_text
                          : localizations.english_text;

                      // Get current purchase type text
                      final purchaseTypeText =
                          priceModeState.mode == PriceMode.wholesale
                          ? localizations.wholesale_text
                          : localizations.retail_text;

                      final sections = [
                        {
                          'title': localizations.account_text,
                          'items': [
                            if (isLoggedIn)
                              {
                                'title':
                                    localizations.personal_information_text,
                                'subtitle': localizations
                                    .change_personal_information_text,
                                'image': 'assets/icons/personal.png',
                                'onTap': () {
                                  navigateWithTransition(
                                    context,
                                    const SettingProfileView(),
                                    type: TransitionType.fade,
                                  );
                                },
                              },
                            {
                              'title': localizations.favorite_text,
                              'subtitle': localizations.favorite_products_text,
                              'image': 'assets/icons/favourite.png',
                              'onTap': goToFavourte,
                            },
                            if (isLoggedIn)
                              {
                                'title': localizations.orders_text,
                                'subtitle': localizations.orders_text,
                                'image': 'assets/icons/more.png',
                                'onTap': () {
                                  navigateWithTransition(
                                    context,
                                    const OrderView(),
                                    type: TransitionType.fade,
                                  );
                                },
                              },
                          ],
                        },
                        {
                          'title': localizations.settings_text,
                          'items': [
                            if (isLoggedIn)
                              {
                                'title': localizations.notifications_text,
                                'subtitle': localizations.notifications_text,
                                'image': 'assets/icons/notification.png',
                                'onTap': () {
                                  navigateWithTransition(
                                    context,
                                    const NotificationView(),
                                    type: TransitionType.fade,
                                  );
                                },
                              },
                            {
                              'title': localizations.change_language_text,
                              'subtitle': languageText,
                              'image': 'assets/icons/tran.png',
                              'onTap': () => showCustomModalBottomSheet(
                                context: context,
                                builder: (context) =>
                                    const LanguageSelectionSheet(),
                              ),
                            },
                            {
                              'title': localizations.enable_dark_mode_text,
                              'subtitle': themeText,
                              'icon': Icons.brightness_6,
                              'onTap': () => showCustomModalBottomSheet(
                                context: context,
                                builder: (context) =>
                                    const ThemeSelectionSheet(),
                              ),
                            },
                            {
                              'title':
                                  localizations.choose_your_type_of_shopping,
                              'subtitle': purchaseTypeText,
                              'icon': Icons.storefront_outlined,
                              'onTap': () => showCustomModalBottomSheet(
                                context: context,
                                builder: (context) =>
                                    const PurchaseTypeSelectionSheet(),
                              ),
                            },
                          ],
                        },
                      ];

                      if (isLoggedIn) {
                        sections.add({
                          'title': localizations.privacy_text,
                          'items': [
                            {
                              'title': localizations.contact_us_text,
                              'icon': Icons.headset_mic_outlined,
                              'onTap': () {
                                navigateWithTransition(
                                  context,
                                  const ContactUsView(),
                                  type: TransitionType.fade,
                                );
                              },
                            },
                            {
                              'title': localizations.privacy_policy_text,
                              'icon': Icons.privacy_tip_outlined,
                              'onTap': () {
                                navigateWithTransition(
                                  context,
                                  const PrivacyPolicyView(),
                                  type: TransitionType.fade,
                                );
                              },
                            },
                            {
                              'title': localizations.logout_text,
                              'image': 'assets/icons/logout.png',
                              'color': Colors.red,
                              'onTap': () => _showLogoutDialog(
                                context,
                                authService,
                                localizations,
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
                          final items = section['items'] as List<dynamic>;

                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsetsDirectional.symmetric(
                                  horizontal: 12.0.toH,
                                ),
                                child: Text(
                                  section['title'] as String,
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
                                                  item['icon'],
                                                  color:
                                                      item['color'] as Color? ??
                                                      theme.iconTheme.color,
                                                )
                                              : (item['image'] != null
                                                    ? Image.asset(
                                                        item['image'],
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
    showDialog(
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

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const AuthView()),
                (route) => false,
              );
            },
            child: Text(localizations.logout_text),
          ),
        ],
      ),
    );
  }
}
