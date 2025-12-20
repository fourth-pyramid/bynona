import 'package:flutter/material.dart';
import '../../../../core/utils/responsive_helper.dart';

enum NotificationType {
  orderConfirmed,
  specialOffer,
  orderShipped,
  reward,
  paymentSuccess,
  limitedStock,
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
  final String time;
  final NotificationType type;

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
                Text(time, style: theme.textTheme.bodySmall?.copyWith()),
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
        return _iconContainer(
          icon: Icons.check_circle_outline,
          backgroundColor: const Color(0xFFE8F5E9),
          iconColor: Colors.green,
        );
      case NotificationType.specialOffer:
        return _iconContainer(
          icon: Icons.favorite,
          backgroundColor: const Color(0xFFFFECB3),
          iconColor: Colors.orange,
        );
      case NotificationType.orderShipped:
        return _iconContainer(
          icon: Icons.local_shipping_outlined,
          backgroundColor: const Color(0xFFE3F2FD),
          iconColor: Colors.blue,
        );
      case NotificationType.reward:
        return _iconContainer(
          icon: Icons.card_giftcard,
          backgroundColor: const Color(0xFFFFE0B2),
          iconColor: Colors.deepOrange,
        );
      case NotificationType.paymentSuccess:
        return _iconContainer(
          icon: Icons.credit_card,
          backgroundColor: const Color(0xFFE8F5E9),
          iconColor: Colors.green,
        );
      case NotificationType.limitedStock:
        return _iconContainer(
          icon: Icons.access_time,
          backgroundColor: const Color(0xFFFFCDD2),
          iconColor: Colors.red,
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
