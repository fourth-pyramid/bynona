import 'package:flutter/material.dart';

import '../../core/utils/navigation_helper.dart';
import '../../l10n/app_localizations.dart';
import '../setting_profile/setting_profile_view.dart';
import 'widget/profile_header.dart';
import 'widget/profile_item.dart';
import 'widget/section_title.dart';

class ProfileView extends StatefulWidget {
  const ProfileView({super.key});

  @override
  State<ProfileView> createState() => _ProfileViewState();
}

class _ProfileViewState extends State<ProfileView> {
  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    final divier = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      color: Colors.white,
      child: Divider(thickness: 1, color: Colors.grey.shade300),
    );

    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: ListView(
          padding: const EdgeInsets.symmetric(vertical: 16),
          children: [
            const ProfileHeader(),
            SectionTitle(title: localizations.account_text),
            ProfileItem(
              title: localizations.personal_info_text,
              subtitle: localizations.change_personal_info_text,
              image: Image.asset(
                'assets/icons/personal.png',
                width: 24,
                height: 24,
              ),
              onTap: () {
                navigateWithTransition(
                  context,
                  const SettingProfileView(),
                  type: TransitionType.fade,
                );
              },
            ),
            divier,

            ProfileItem(
              title: localizations.fevorite_text,
              subtitle: localizations.order_fevorite_text,
              image: Image.asset(
                'assets/icons/favourite.png',
                width: 24,
                height: 24,
              ),
              onTap: () {},
            ),
            divier,

            ProfileItem(
              title: localizations.order_text,
              subtitle: localizations.order_history_text,
              image: Image.asset(
                'assets/icons/more.png',
                width: 24,
                height: 24,
              ),
              onTap: () {},
            ),

            const SizedBox(height: 16),
            SectionTitle(title: localizations.settings_text),

            ProfileItem(
              title: localizations.notifications_text,
              subtitle: localizations.notification_settings_text,
              image: Image.asset(
                'assets/icons/notification.png',
                width: 24,
                height: 24,
              ),
              onTap: () {},
            ),
            divier,

            ProfileItem(
              title: localizations.english_text,
              subtitle: localizations.cahnge_language_text,
              image: Image.asset(
                'assets/icons/tran.png',
                width: 24,
                height: 24,
              ),
              onTap: () {},
            ),
            divier,

            ProfileItem(
              title: localizations.dark_mode_text,
              subtitle: localizations.enable_dark_mode_text,
              icon: Icons.brightness_6,

              onTap: () {},
            ),

            const SizedBox(height: 16),
            SectionTitle(title: localizations.call_us_text),
            ProfileItem(
              title: localizations.call_us_text,
              subtitle: localizations.contact_us_text,
              image: Image.asset(
                'assets/icons/call.png',
                width: 24,
                height: 24,
              ),
              onTap: () {},
            ),
          ],
        ),
      ),
    );
  }
}
