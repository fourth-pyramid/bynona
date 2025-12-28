import '../widget/notification_list.dart';

abstract class NotificationState {}

class NotificationInitial extends NotificationState {}

class NotificationLoading extends NotificationState {}

class NotificationSuccess extends NotificationState {
  NotificationSuccess(this.notifications);
  final List<NotificationModel> notifications;
}

class NotificationError extends NotificationState {
  NotificationError(this.message);
  final String message;
}
