import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../l10n/app_localizations.dart';
import 'notification_item.dart';

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    this.isHighlighted = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    NotificationType getNotificationType(String? type) {
      switch (type) {
        case 'low_stock':
          return NotificationType.low_stock;
        case 'low_stock_favorite':
          return NotificationType.low_stock_favorite;
        case 'broadcast':
          return NotificationType.broadcast;
        case 'cart_offer':
          return NotificationType.cart_offer;
        case 'favorite_offer':
          return NotificationType.favorite_offer;
        case 'order_status':
          return NotificationType.order_status;
        default:
          return NotificationType.broadcast;
      }
    }

    return NotificationModel(
      id: json['id'] as int,
      title: json['title'] as String,
      subtitle: json['body'] as String,
      time: DateTime.parse(json['created_at'] as String),
      type: getNotificationType(json['type'] as String?),
    );
  }

  final int id;
  final String title;
  final String subtitle;
  final DateTime time;
  final NotificationType type;
  final bool isHighlighted;
}

class NotificationList extends StatelessWidget {
  const NotificationList({
    required this.selectedIndex,
    required this.notifications,
    super.key,
  });

  final int selectedIndex;
  final List<NotificationModel> notifications;

  List<NotificationModel> get _filteredNotifications {
    if (selectedIndex == 0) return notifications;

    return notifications.where((notification) {
      if (selectedIndex == 1) {
        return notification.type == NotificationType.order_status;
      }
      if (selectedIndex == 2) {
        return notification.type == NotificationType.cart_offer ||
            notification.type == NotificationType.favorite_offer ||
            notification.type == NotificationType.specialOffer;
      }
      if (selectedIndex == 3) {
        return notification.type == NotificationType.low_stock ||
            notification.type == NotificationType.low_stock_favorite ||
            notification.type == NotificationType.limitedStock;
      }
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final filtered = _filteredNotifications;
    final localizations = AppLocalizations.of(context)!;

    if (filtered.isEmpty) {
      return Center(
        child: Padding(
          padding: EdgeInsets.all(32.toW),
          child: Text(
            localizations.no_notifications_message_text,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
          ),
        ),
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ...filtered.map(
          (n) => NotificationItem(
            title: n.title,
            subtitle: n.subtitle,
            time: n.time,
            type: n.type,
          ),
        ),
        SizedBox(height: 16.toH),
        _buildMarkAllReadButton(context),
        SizedBox(height: 24.toH),
      ],
    );
  }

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
              boxShadow: [BoxShadow(color: theme.primaryColor, blurRadius: 15)],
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
