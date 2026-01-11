import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../model/notification_model.dart';
import '../repo/notification_repo.dart';
import 'notification_state.dart';

class NotificationCubit extends Cubit<NotificationState> {
  NotificationCubit(this._repo) : super(const NotificationState()) {
    _loadReadNotifications();
  }
  final NotificationRepo _repo;
  bool _isFetching = false;
  final Set<int> _readNotificationIds = {};
  static const String _readNotificationsKey = 'read_notifications';

  Future<void> _loadReadNotifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final readIds = prefs.getStringList(_readNotificationsKey) ?? [];
      _readNotificationIds.addAll(readIds.map((id) => int.parse(id)));
    } catch (e) {
      // Ignore errors loading preferences
    }
  }

  Future<void> _saveReadNotifications() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final readIds = _readNotificationIds.map((id) => id.toString()).toList();
      await prefs.setStringList(_readNotificationsKey, readIds);
    } catch (e) {
      // Ignore errors saving preferences
    }
  }

  Future<void> getNotifications() async {
    if (_isFetching) return;
    _isFetching = true;

    final currentIndex = state.selectedIndex;

    if (state.status != NotificationStatus.success) {
      emit(state.copyWith(status: NotificationStatus.loading));
    }

    try {
      final notifications = await _repo.getNotifications();
      emit(_createSuccessState(notifications, currentIndex));
    } catch (e) {
      if (state.status != NotificationStatus.success) {
        emit(
          state.copyWith(
            status: NotificationStatus.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    } finally {
      _isFetching = false;
    }
  }

  void setSelectedIndex(int index) {
    emit(_createSuccessState(state.notifications, index));
  }

  NotificationState _createSuccessState(
    List<NotificationModel> notifications,
    int index,
  ) {
    final filtered = _filterNotifications(notifications, index);
    return NotificationState(
      status: NotificationStatus.success,
      notifications: notifications,
      filteredNotifications: filtered,
      selectedIndex: index,
      allCount: notifications.length,
      ordersCount: notifications
          .where((n) => n.type == NotificationType.orderStatus)
          .length,
      offersCount: notifications
          .where(
            (n) =>
                n.type == NotificationType.cartOffer ||
                n.type == NotificationType.favoriteOffer ||
                n.type == NotificationType.specialOffer,
          )
          .length,
      alertsCount: notifications
          .where(
            (n) =>
                n.type == NotificationType.lowStock ||
                n.type == NotificationType.lowStockFavorite ||
                n.type == NotificationType.limitedStock,
          )
          .length,
    );
  }

  List<NotificationModel> _filterNotifications(
    List<NotificationModel> notifications,
    int index,
  ) {
    if (index == 0) return notifications;
    return notifications.where((notification) {
      if (index == 1) {
        return notification.type == NotificationType.orderStatus;
      }
      if (index == 2) {
        return notification.type == NotificationType.cartOffer ||
            notification.type == NotificationType.favoriteOffer ||
            notification.type == NotificationType.specialOffer;
      }
      if (index == 3) {
        return notification.type == NotificationType.lowStock ||
            notification.type == NotificationType.lowStockFavorite ||
            notification.type == NotificationType.limitedStock;
      }
      return true;
    }).toList();
  }

  void markAsReadLocally(int notificationId) {
    _readNotificationIds.add(notificationId);
    _saveReadNotifications();

    emit(
      state.copyWith(
        notifications: List.from(state.notifications),
        filteredNotifications: List.from(state.filteredNotifications),
      ),
    ); // Trigger UI update by providing new list instances
  }

  bool isNotificationRead(int notificationId) =>
      _readNotificationIds.contains(notificationId);
}
