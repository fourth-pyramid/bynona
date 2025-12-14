import '../../../../core/models/product_list_response.dart';
import '../../../../core/service/dio_helper.dart';

class RecentlyItemsService {
  /// Get recently items (latest products) with pagination
  Future<ProductListResponse> getRecentlyItems({int page = 1}) async {
    try {
      final response = await DioHelper.getData(
        url: "latset-product?page=$page",
      );

      return ProductListResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
