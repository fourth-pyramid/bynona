import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/utils/responsive_helper.dart';

enum NotificationType {
  orderConfirmed,
  specialOffer,
  orderShipped,
  reward,
  paymentSuccess,
  limitedStock,
  // API Types
  low_stock,
  broadcast,
  cart_offer,
  order_status,
  low_stock_favorite,
  favorite_offer,
}

class NotificationItem extends StatelessWidget {
  const NotificationItem({
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,

    super.key,
  });

  final String title;
  final String subtitle;
  final DateTime time;
  final NotificationType type;

  String _formatDateTime(BuildContext context) {
    // Example: "28/12/2025 10:30 AM"
    return DateFormat('dd/MM/yyyy hh:mm a').format(time);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 6.toH),
      padding: EdgeInsets.all(14.toW),
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.toR)),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildIcon(context),
          SizedBox(width: 12.toW),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4.toH),
                Text(
                  subtitle,
                  style: theme.textTheme.bodySmall?.copyWith(),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: 8.toH),
                Text(
                  _formatDateTime(context),
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.textTheme.bodySmall?.color?.withAlpha(150),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    switch (type) {
      case NotificationType.orderConfirmed:
      case NotificationType.orderShipped:
      case NotificationType.paymentSuccess:
      case NotificationType.order_status:
        final bool isCancelled =
            subtitle.contains('إلغاء') || title.contains('إلغاء');
        if (isCancelled) {
          return _iconContainer(
            icon: Icons.cancel_outlined,
            backgroundColor: const Color(0xFFFFEBEE),
            iconColor: Colors.red,
          );
        }
        return _iconContainer(
          icon: Icons.local_shipping_outlined,
          backgroundColor: const Color(0xFFE3F2FD),
          iconColor: Colors.blue,
        );
      case NotificationType.specialOffer:
      case NotificationType.cart_offer:
      case NotificationType.favorite_offer:
        return _iconContainer(
          icon: Icons.local_offer_outlined,
          backgroundColor: const Color(0xFFFFECB3),
          iconColor: Colors.orange,
        );
      case NotificationType.reward:
        return _iconContainer(
          icon: Icons.card_giftcard,
          backgroundColor: const Color(0xFFFFE0B2),
          iconColor: Colors.deepOrange,
        );
      case NotificationType.limitedStock:
      case NotificationType.low_stock:
      case NotificationType.low_stock_favorite:
        return _iconContainer(
          icon: Icons.warning_amber_rounded,
          backgroundColor: const Color(0xFFFFF3E0),
          iconColor: Colors.amber[800]!,
        );
      case NotificationType.broadcast:
        return _iconContainer(
          icon: Icons.campaign_outlined,
          backgroundColor: const Color(0xFFF3E5F5),
          iconColor: Colors.purple,
        );
    }
  }

  Widget _iconContainer({
    required IconData icon,
    required Color backgroundColor,
    required Color iconColor,
  }) => Container(
    width: 48.toW,
    height: 48.toW,
    decoration: BoxDecoration(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12.toR),
    ),
    child: Icon(icon, color: iconColor, size: 24.toW),
  );
}
