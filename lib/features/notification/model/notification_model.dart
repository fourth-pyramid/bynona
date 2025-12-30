enum NotificationType {
  orderConfirmed,
  specialOffer,
  orderShipped,
  reward,
  paymentSuccess,
  limitedStock,
  // API Types
  lowStock,
  broadcast,
  cartOffer,
  orderStatus,
  lowStockFavorite,
  favoriteOffer,
}

class NotificationModel {
  const NotificationModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.time,
    required this.type,
    this.data,
    this.readAt,
    this.isHighlighted = false,
  });

  factory NotificationModel.fromJson(Map<String, dynamic> json) {
    NotificationType getNotificationType(String? type) {
      switch (type) {
        case 'low_stock':
          return NotificationType.lowStock;
        case 'low_stock_favorite':
          return NotificationType.lowStockFavorite;
        case 'broadcast':
          return NotificationType.broadcast;
        case 'cart_offer':
          return NotificationType.cartOffer;
        case 'favorite_offer':
          return NotificationType.favoriteOffer;
        case 'order_status':
          return NotificationType.orderStatus;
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
      data: json['data'] as Map<String, dynamic>?,
      readAt: json['read_at'] != null
          ? DateTime.parse(json['read_at'] as String)
          : null,
    );
  }

  final int id;
  final String title;
  final String subtitle;
  final DateTime time;
  final NotificationType type;
  final Map<String, dynamic>? data;
  final DateTime? readAt;
  final bool isHighlighted;

  bool get isRead => readAt != null;
}
