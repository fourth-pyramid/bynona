import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import 'notification_item.dart';

class NotificationModel {
  const NotificationModel({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    required this.isToday,
    this.isHighlighted = false,
  });
  final String title;
  final String subtitle;
  final String time;
  final NotificationType type;
  final bool isHighlighted;
  final bool isToday;
}

class NotificationList extends StatelessWidget {
  const NotificationList({required this.selectedIndex, super.key});

  final int selectedIndex;

  static const List<NotificationModel> allNotifications = [
    NotificationModel(
      title: 'تم تأكيد الطلب',
      subtitle:
          'تم تأكيد طلبك #2847 وسيتم شحنه قريباً. يمكنك تتبع الشحنة من صفحة الطلبات.',
      time: 'منذ 5 دقائق',
      type: NotificationType.orderConfirmed,
      isHighlighted: true,
      isToday: true,
    ),
    NotificationModel(
      title: 'عرض خاص على منتجاتك المفضلة',
      subtitle:
          'خصم 30% على سماعات Sony WH-1000XM5 من قائمتك المفضلة. العرض ينتهي خلال 24 ساعة!',
      time: 'منذ ساعة واحدة',
      type: NotificationType.specialOffer,
      isHighlighted: true,
      isToday: true,
    ),
    NotificationModel(
      title: 'تم شحن الطلب',
      subtitle: 'طلبك #2845 في الطريق إليك. التسليم المتوقع الأربعاء 20 نوفمبر',
      time: 'منذ 3 ساعات',
      type: NotificationType.orderShipped,
      isHighlighted: true,
      isToday: true,
    ),
    NotificationModel(
      title: 'مكافأة عميل مميز',
      subtitle: 'مبروك! حصلت على 500 نقطة كمكافأة استخدمها في طلبك القادم.',
      time: 'أمس 09:30 ص',
      type: NotificationType.reward,
      isToday: false,
    ),
    NotificationModel(
      title: 'تم الدفع بنجاح',
      subtitle:
          'تم خصم 1,199 ج.م من بطاقتك المنتهية بـ 4532. رقم المعاملة: TXN847392',
      time: 'أمس 07:45 م',
      type: NotificationType.paymentSuccess,
      isToday: false,
    ),
    NotificationModel(
      title: 'تم الدفع بنجاح',
      subtitle:
          'تم خصم 1,199 ج.م من بطاقتك المنتهية بـ 4532. رقم المعاملة: TXN847392',
      time: 'أمس 07:45 م',
      type: NotificationType.paymentSuccess,
      isToday: false,
    ),
    NotificationModel(
      title: 'كمية محدودة متبقية',
      subtitle:
          'المنتج في سلتك "AirPods Pro" لم يتبقى منه سوى 3 قطع. أكمل الطلب الآن!',
      time: 'أمس 07:45 م',
      type: NotificationType.limitedStock,
      isToday: false,
    ),
  ];

  List<NotificationModel> get _filteredNotifications {
    if (selectedIndex == 0) return allNotifications;

    return allNotifications.where((notification) {
      final isOrder =
          notification.type == NotificationType.orderConfirmed ||
          notification.type == NotificationType.orderShipped ||
          notification.type == NotificationType.paymentSuccess;

      final isOffer =
          notification.type == NotificationType.specialOffer ||
          notification.type == NotificationType.reward ||
          notification.type == NotificationType.limitedStock;

      if (selectedIndex == 1) return isOrder;
      if (selectedIndex == 2) return isOffer;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filteredNotifications;
    final todayNotifications = filtered.where((n) => n.isToday).toList();
    final previousNotifications = filtered.where((n) => !n.isToday).toList();
    final localizations = AppLocalizations.of(context)!;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (todayNotifications.isNotEmpty) ...[
          _buildSectionHeader(theme, localizations.today_section_text),
          ...todayNotifications.map(
            (n) => NotificationItem(
              title: n.title,
              subtitle: n.subtitle,
              time: n.time,
              type: n.type,
            ),
          ),
          SizedBox(height: 16.toH),
        ],

        if (previousNotifications.isNotEmpty) ...[
          _buildSectionHeader(theme, localizations.earlier_section_text),
          ...previousNotifications.map(
            (n) => NotificationItem(
              title: n.title,
              subtitle: n.subtitle,
              time: n.time,
              type: n.type,
            ),
          ),
          SizedBox(height: 24.toH),
        ],

        if (filtered.isNotEmpty)
          _buildMarkAllReadButton(context)
        else
          Center(
            child: Padding(
              padding: EdgeInsets.all(32.toW),
              child: Text(
                localizations.no_notifications_message_text,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            ),
          ),

        SizedBox(height: 24.toH),
      ],
    );
  }

  Widget _buildSectionHeader(ThemeData theme, String title) => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 8.toH),
    child: Text(
      title,
      style: theme.textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: theme.textTheme.titleMedium?.color?.withAlpha(180),
      ),
    ),
  );

  Widget _buildMarkAllReadButton(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final localizations = AppLocalizations.of(context)!;

    return Center(
      child: Column(
        children: [
          Container(
            width: 56.toW,
            height: 56.toW,
            decoration: BoxDecoration(
              color: isDark ? theme.cardColor : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: theme.primaryColor,
                  blurRadius: 15,
                  //offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Icon(
              Icons.check,
              color: isDark ? Colors.white : Colors.black87,
              size: 28.toW,
            ),
          ),
          SizedBox(height: 12.toH),
          Text(
            localizations.all_caught_up_message_text,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: theme.textTheme.bodyMedium?.color?.withAlpha(150),
            ),
          ),
        ],
      ),
    );
  }
}
