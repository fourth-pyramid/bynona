import 'package:flutter/rendering.dart';

import '../../../../../core/service/dio_helper.dart';
import '../model/category_items_response.dart';

class CategoryItemsService {
  Future<CategoryItemsResponse> getCategoryItems({
    int? categoryId,
    int? brandId,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };

      if (categoryId != null) {
        queryParameters['category_id'] = categoryId;
      }
      if (brandId != null) {
        queryParameters['brand_id'] = brandId;
      }

      final response = await DioHelper.getData(
        url: 'filter/product',
        query: queryParameters,
      );

      debugPrint("Response data type: ${response.data.runtimeType}");
      debugPrint("Response data: ${response.data}");

      if (response.data["success"] == true) {
        debugPrint("Data field type: ${response.data['data'].runtimeType}");
        return CategoryItemsResponse.fromMap(response.data);
      }

      throw Exception('Failed to fetch category items');
    } catch (e, stackTrace) {
      debugPrint("CategoryItemsService Error: $e");
      debugPrint("Stack trace: $stackTrace");
      rethrow;
    }
  }
}
