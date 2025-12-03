import '../../../../core/service/dio_helper.dart';
import '../model/recently_items_model.dart';

class RecentlyItemsService {
  /// Get recently items (latest products) with pagination
  Future<RecentlyItemsResponse> getRecentlyItems({int page = 1}) async {
    try {
      final response = await DioHelper.getData(
        url: "latset-product?page=$page",
      );

      return RecentlyItemsResponse.fromMap(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
