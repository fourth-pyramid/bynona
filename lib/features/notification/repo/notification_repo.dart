import 'package:bynona/features/notification/model/notification_model.dart';
import 'package:bynona/features/notification/service/notification_service.dart';

class NotificationRepo {
  NotificationRepo(this._service);
  final NotificationService _service;

  Future<
    ({
      List<NotificationModel> notifications,
      int currentPage,
      int lastPage,
      int total,
    })
  >
  getNotifications({int page = 1}) async {
    try {
      final response = await _service.getNotifications(page: page);
      final rawData = response['data'] as Map<String, dynamic>;
      final data = rawData['data'] as List<dynamic>;

      final notifications = data
          .map(
            (json) => NotificationModel.fromJson(json as Map<String, dynamic>),
          )
          .toList();

      return (
        notifications: notifications,
        currentPage: rawData['current_page'] as int,
        lastPage: rawData['last_page'] as int,
        total: rawData['total'] as int,
      );
    } catch (e) {
      rethrow;
    }
  }

  // Future<void> markAsRead(int notificationId) async {
  //   await _service.markAsRead(notificationId);
  // }
}
