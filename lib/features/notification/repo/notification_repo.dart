import '../model/notification_model.dart';
import '../service/notification_service.dart';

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
      final rawData = response['data'];
      final List<dynamic> data = rawData['data'];

      final notifications = data
          .map((json) => NotificationModel.fromJson(json))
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
