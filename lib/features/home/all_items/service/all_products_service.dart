import '../../../../core/service/dio_helper.dart';
import '../model/all_products_model.dart';

class AllProductsService {
  /// Get all products with pagination
  Future<AllProductsResponse> getProducts({int page = 1}) async {
    try {
      final response = await DioHelper.getData(url: "products?page=$page");

      return AllProductsResponse.fromMap(response.data);
    } catch (e) {
      rethrow;
    }
  }
}
