// ignore_for_file: avoid_dynamic_calls

import 'package:flutter/material.dart';
import '../../core/service/auth_service.dart';
import '../../core/service/service_locator.dart';
import '../../core/utils/navigation_helper.dart';
import '../../core/utils/responsive_helper.dart';
import '../../core/utils/widgets/custom_modal_sheet.dart';
import '../auth/auth_view.dart';
import '../setting_profile/setting_profile_view.dart';
import '../setting_profile/widget/language_selection_sheet.dart';
import '../setting_profile/widget/theme_selection_sheet.dart';
import 'widget/profile_app_bar.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key, this.goToFavourte});
  final VoidCallback? goToFavourte;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final authService = getIt<AuthService>();
    final isLoggedIn = authService.isLoggedIn;

    final sections = [
      {
        'title': 'الحساب',
        'items': [
          {
            'title': 'المعلومات الشخصية',
            'subtitle': 'تغيير المعلومات الشخصية',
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
            'title': 'المفضلة',
            'subtitle': 'الطلبات المفضلة',
            'image': 'assets/icons/favourite.png',
            'onTap': goToFavourte,
          },
          {
            'title': 'الطلبات',
            'subtitle': 'سجل الطلبات',
            'image': 'assets/icons/more.png',
          },
        ],
      },
      {
        'title': 'الإعدادات',
        'items': [
          {
            'title': 'الإشعارات',
            'subtitle': 'إعدادات الإشعارات',
            'image': 'assets/icons/notification.png',
          },
          {
            'title': 'اللغة',
            'subtitle': 'تغيير اللغة',
            'image': 'assets/icons/tran.png',
            'onTap': () => showCustomModalBottomSheet(
              context: context,
              builder: (context) => const LanguageSelectionSheet(),
            ),
          },
          {
            'title': 'الوضع الليلي',
            'subtitle': 'تمكين الوضع الليلي',
            'icon': Icons.brightness_6,
            'onTap': () => showCustomModalBottomSheet(
              context: context,
              builder: (context) => const ThemeSelectionSheet(),
            ),
          },
        ],
      },
    ];

    if (isLoggedIn) {
      sections.add({
        'title': 'الخصوصية',
        'items': [
          {
            'title': 'تسجيل الخروج',
            'image': 'assets/icons/logout.png',
            'onTap': () => _showLogoutDialog(context, authService),
          },
        ],
      });
    }

    return Scaffold(
      appBar: AppBar(title: const ProfileAppbar()),
      body: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 6.toW, vertical: 12.toH),
        itemCount: sections.length,
        separatorBuilder: (_, _) => SizedBox(height: 20.toH),
        itemBuilder: (context, sectionIndex) {
          final section = sections[sectionIndex];
          final items = section['items'] as List<dynamic>;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.0.toH),
                child: Text(
                  section['title'] as String,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              SizedBox(height: 12.toH),
              ...items.map(
                (item) => Card(
                  margin: EdgeInsets.symmetric(vertical: 6.toH),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(12.toR),
                    onTap: item['onTap'] as VoidCallback?,
                    child: Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.toW,
                        vertical: 14.toH,
                      ),
                      child: Row(
                        children: [
                          CircleAvatar(
                            radius: 22.toR,
                            backgroundColor: const Color(0xffD9D9D9),
                            child: item['icon'] != null
                                ? Icon(
                                    item['icon'],
                                    color: Colors.grey.shade700,
                                  )
                                : (item['image'] != null
                                      ? Image.asset(
                                          item['image'],
                                          width: 24.toW,
                                          height: 24.toH,
                                        )
                                      : null),
                          ),
                          SizedBox(width: 16.toH),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  item['title'] as String,
                                  style: theme.textTheme.bodyLarge?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                if (item['subtitle'] != null)
                                  Text(
                                    item['subtitle'] as String,
                                    style: theme.textTheme.bodyMedium?.copyWith(
                                      color: Colors.grey[600],
                                    ),
                                  ),
                              ],
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios_rounded, size: 20.toW),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthService authService) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('تأكيد تسجيل الخروج'),
        content: const Text('هل أنت متأكد أنك تريد تسجيل الخروج؟'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('إلغاء'),
          ),
          TextButton(
            style: TextButton.styleFrom(foregroundColor: Colors.red),
            onPressed: () async {
              await authService.logout();

              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const AuthView()),
                (route) => false,
              );
            },
            child: const Text('تسجيل الخروج'),
          ),
        ],
      ),
    );
  }
}
