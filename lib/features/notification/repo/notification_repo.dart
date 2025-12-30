import '../model/notification_model.dart';
import '../service/notification_service.dart';

class NotificationRepo {
  NotificationRepo(this._service);
  final NotificationService _service;

  Future<List<NotificationModel>> getNotifications() async {
    try {
      final response = await _service.getNotifications();
      final List<dynamic> data = response['data'];
      return data.map((json) => NotificationModel.fromJson(json)).toList();
    } catch (e) {
      rethrow;
    }
  }

  // Future<void> markAsRead(int notificationId) async {
  //   await _service.markAsRead(notificationId);
  // }
}
