import '../model/notification_model.dart';

abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationSuccess extends NotificationState {
  NotificationSuccess({
    required this.notifications,
    required this.filteredNotifications,
    required this.selectedIndex,
    required this.allCount,
    required this.ordersCount,
    required this.offersCount,
    required this.alertsCount,
  });

  final List<NotificationModel> notifications;
  final List<NotificationModel> filteredNotifications;
  final int selectedIndex;
  final int allCount;
  final int ordersCount;
  final int offersCount;
  final int alertsCount;

  NotificationSuccess copyWith({
    List<NotificationModel>? notifications,
    List<NotificationModel>? filteredNotifications,
    int? selectedIndex,
    int? allCount,
    int? ordersCount,
    int? offersCount,
    int? alertsCount,
  }) => NotificationSuccess(
    notifications: notifications ?? this.notifications,
    filteredNotifications: filteredNotifications ?? this.filteredNotifications,
    selectedIndex: selectedIndex ?? this.selectedIndex,
    allCount: allCount ?? this.allCount,
    ordersCount: ordersCount ?? this.ordersCount,
    offersCount: offersCount ?? this.offersCount,
    alertsCount: alertsCount ?? this.alertsCount,
  );
}

class NotificationError extends NotificationState {
  NotificationError(this.message);
  final String message;
}
