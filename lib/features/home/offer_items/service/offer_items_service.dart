import '../../../../core/service/dio_helper.dart';
import '../../recently_items/model/recently_item_response/recently_item_response.dart';

class OfferItemsService {
  /// Get offer items (products with active offers) with pagination
  Future<RecentlyItemResponse> getOfferItems({int page = 1}) async {
    try {
      final response = await DioHelper.getData(
        url: "filter/product?sort=offers&page=$page",
      );

      return RecentlyItemResponse.fromMap(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
