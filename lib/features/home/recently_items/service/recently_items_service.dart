import '../../../../core/service/dio_helper.dart';
import '../model/recently_item_response/recently_item_response.dart';

class RecentlyItemsService {
  /// Get recently items (latest products) with pagination
  Future<RecentlyItemResponse> getRecentlyItems({int page = 1}) async {
    try {
      final response = await DioHelper.getData(
        url: "latset-product?page=$page",
      );

      return RecentlyItemResponse.fromMap(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
