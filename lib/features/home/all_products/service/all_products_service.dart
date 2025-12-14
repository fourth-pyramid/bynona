import '../../../../core/models/product_list_response.dart';
import '../../../../core/service/dio_helper.dart';

class AllProductsService {
  /// Get all products with pagination
  Future<ProductListResponse> getProducts({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await DioHelper.getData(
        url: "products?page=$page&per_page=$perPage",
      );

      final allProducts = ProductListResponse.fromJson(response.data);

      return allProducts;
    } catch (e) {
      rethrow;
    }
  }
}
