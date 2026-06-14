import 'dart:async';

import 'package:bynona/core/di/locator.dart';
import 'package:bynona/core/utils/custom_snack_bar.dart';
import 'package:bynona/core/utils/responsive_helper.dart';
import 'package:bynona/features/cart/models/cart_response.dart';
import 'package:bynona/features/cart/repositories/cart_repo.dart';
import 'package:bynona/features/favorites/repositories/favorite_repo.dart';
import 'package:bynona/features/notification/model/notification_model.dart';
import 'package:bynona/features/notification/view_model/notification_cubit.dart';
import 'package:bynona/features/orders/view/widgets/order_details_view.dart';
import 'package:bynona/features/product/view/product_details_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class NotificationItem extends StatelessWidget {
  const NotificationItem({required this.notification, super.key});

  final NotificationModel notification;

  String _formatDateTime(BuildContext context) =>
      DateFormat('dd/MM/yyyy hh:mm a').format(notification.time);

  Future<void> _handleNotificationTap(BuildContext context) async {
    // Clear any active SnackBars for a cleaner experience

    // Mark as read locally for immediate UI update
    final cubit = context.read<NotificationCubit>();
    if (!notification.isRead && !cubit.isNotificationRead(notification.id)) {
      cubit.markAsReadLocally(notification.id);
    }

    // Navigate based on notification type and data
    if (notification.data != null) {
      // Data is already a Map<String, dynamic> from the model
      final productIdRaw = notification.data!['product_id'];
      final orderIdRaw = notification.data!['order_id'];

      final productId = productIdRaw is int
          ? productIdRaw
          : (productIdRaw is String ? int.tryParse(productIdRaw) : null);

      final orderId = orderIdRaw is int
          ? orderIdRaw
          : (orderIdRaw is String ? int.tryParse(orderIdRaw) : null);

      // Check if product exists in Cart or Favorites for product-related notifications
      if (productId != null && _shouldNavigateToProduct(notification.type)) {
        try {
          // Run both checks in parallel for better performance
          final results = await Future.wait([
            getIt<CartRepo>().getCart(),
            getIt<FavoriteRepo>().getFavorites(),
          ]);

          final cartResponse = results[0];
          final favoritesResponse = results[1] as Map<String, dynamic>?;

          var isInCart = false;
          if (cartResponse != null && cartResponse is CartResponse) {
            final cart = cartResponse.cart;
            if (cart != null) {
              isInCart = cart.items.any((item) => item.productId == productId);
            }
          }

          var isInFavorites = false;
          if (favoritesResponse != null &&
              (favoritesResponse['data'] as Map<String, dynamic>?) != null &&
              ((favoritesResponse['data'] as Map<String, dynamic>)['data']
                      as List?) !=
                  null) {
            final data =
                (favoritesResponse['data'] as Map<String, dynamic>)['data']
                    as List;
            for (final e in data) {
              final item = e as Map<String, dynamic>;
              final id = item['id'] is int
                  ? item['id']
                  : (item['id'] is String ? int.tryParse(item['id'] as String) : null);
              if (id == productId) {
                isInFavorites = true;
                break;
              }
            }
          }

          // Case 1: Cart-related alerts
          if ((notification.type == NotificationType.cartOffer ||
                  notification.type == NotificationType.lowStock) &&
              !isInCart) {
            if (context.mounted) {
              _showErrorMessage(
                context,
                customMessage: 'هذا المنتج غير موجود في السلة حالياً',
              );
            }
            return;
          }

          // Case 2: Favorite-related alerts
          if ((notification.type == NotificationType.favoriteOffer ||
                  notification.type == NotificationType.lowStockFavorite) &&
              !isInFavorites) {
            if (context.mounted) {
              _showErrorMessage(
                context,
                customMessage: 'هذا المنتج غير موجود في المفضلة حالياً',
              );
            }
            return;
          }

          // Case 3: General stock alerts (checking both)
          if (notification.type == NotificationType.limitedStock &&
              !isInCart &&
              !isInFavorites) {
            if (context.mounted) {
              _showErrorMessage(
                context,
                customMessage:
                    'هذا المنتج غير موجود في السلة أو المفضلة حالياً',
              );
            }
            return;
          }
        } on Exception {
          // If error fetching, assume it might not be available or show error
          if (context.mounted) _showErrorMessage(context);
          return;
        }
      }

      if (!context.mounted) return;

      // Navigate to product details for product-related notifications
      if (productId != null && _shouldNavigateToProduct(notification.type)) {
        unawaited(Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (context) => ProductDetailsView(productId: productId),
          ),
        ));
      }
      // Navigate to order details for order-related notifications
      else if (orderId != null &&
          notification.type == NotificationType.orderStatus) {
        unawaited(Navigator.push<void>(
          context,
          MaterialPageRoute<void>(
            builder: (context) => OrderDetailsView(orderId: orderId),
          ),
        ));
      }
      // Show error message if no valid data
      else {
        _showErrorMessage(context);
      }
    } else {
      // No data in notification
      _showErrorMessage(context);
    }
  }

  void _showErrorMessage(BuildContext context, {String? customMessage}) {
    final message =
        customMessage ??
        (notification.type == NotificationType.favoriteOffer ||
                notification.type == NotificationType.cartOffer
            ? 'عذراً، هذا العرض لم يعد متاحاً'
            : notification.type == NotificationType.orderStatus
            ? 'عذراً، لا يمكن عرض تفاصيل هذا الطلب'
            : 'عذراً، هذا المحتوى غير متاح حالياً');

    CustomSnackBar.show(context, message);
  }

  bool _shouldNavigateToProduct(NotificationType type) =>
      type == NotificationType.favoriteOffer ||
      type == NotificationType.cartOffer ||
      type == NotificationType.lowStock ||
      type == NotificationType.lowStockFavorite ||
      type == NotificationType.limitedStock ||
      type == NotificationType.specialOffer;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cubit = context.read<NotificationCubit>();
    final isUnread =
        !notification.isRead && !cubit.isNotificationRead(notification.id);

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.toW, vertical: 6.toH),
      child: Material(
        color: isUnread
            ? theme.primaryColor.withAlpha((0.5 * 255).toInt())
            : Colors.transparent,
        borderRadius: BorderRadius.circular(16.toR),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () => _handleNotificationTap(context),
          child: Padding(
            padding: EdgeInsets.all(14.toW),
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
                        notification.title,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4.toH),
                      Text(
                        notification.subtitle,
                        style: theme.textTheme.bodySmall?.copyWith(),
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                      ),
                      SizedBox(height: 8.toH),
                      Text(
                        _formatDateTime(context),
                        style: theme.textTheme.bodySmall?.copyWith(
                          color: theme.textTheme.bodySmall?.color?.withAlpha(
                            150,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIcon(BuildContext context) {
    switch (notification.type) {
      case NotificationType.orderConfirmed:
      case NotificationType.orderShipped:
      case NotificationType.paymentSuccess:
      case NotificationType.orderStatus:
        final isCancelled =
            notification.subtitle.contains('إلغاء') ||
            notification.title.contains('إلغاء') ||
            (notification.data != null &&
                notification.data!['status'] == 'cancelled');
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
      case NotificationType.cartOffer:
      case NotificationType.favoriteOffer:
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
      case NotificationType.lowStock:
      case NotificationType.lowStockFavorite:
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
