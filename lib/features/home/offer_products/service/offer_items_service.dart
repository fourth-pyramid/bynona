import '../../../../core/models/product_list_response.dart';
import '../../../../core/service/dio_helper.dart';

class OfferItemsService {
  /// Get offer items (products with active offers) with pagination
  Future<ProductListResponse> getOfferItems({int page = 1}) async {
    try {
      final response = await DioHelper.getData(
        url: "filter/product?sort=offers&page=$page",
      );

      return ProductListResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
