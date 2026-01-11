import '../../../../../core/service/dio_helper.dart';

import '../model/category_items_response/category_items_response.dart';
import '../model/attribute_model.dart';

enum ItemFetchType { category, recently, offers }

class CategoryItemsService {
  /// Get items based on fetch type with pagination
  Future<CategoryItemsResponse> getItems({
    required ItemFetchType fetchType,
    int? categoryId,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      String url;

      switch (fetchType) {
        case ItemFetchType.category:
          if (categoryId == null) {
            throw ArgumentError(
              'categoryId is required for category fetch type',
            );
          }
          url =
              "filter/product?category_id=$categoryId&page=$page&per_page=$perPage";
          break;
        case ItemFetchType.recently:
          url = "latset-product?page=$page";
          break;
        case ItemFetchType.offers:
          url = "filter/product?sort=offers&page=$page";
          break;
      }

      final response = await DioHelper.getData(url: url);
      return CategoryItemsResponse.fromJson(response.data);
    } catch (e) {
      rethrow;
    }
  }

  /// Get static global attributes for filtering
  Future<AttributeResponse> getGlobalAttributes() async {
    final response = await DioHelper.getData(url: 'attributes');
    return AttributeResponse.fromJson(response.data);
  }
}
