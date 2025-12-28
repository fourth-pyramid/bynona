import '../../../../core/service/dio_helper.dart';

class NotificationService {
  Future<Map<String, dynamic>> getNotifications() async {
    try {
      final response = await DioHelper.getData(url: 'notifications');
      return response.data;
    } catch (e) {
      rethrow;
    }
  }
}
