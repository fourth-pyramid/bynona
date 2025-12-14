import '../../../core/service/dio_helper.dart';
import '../model/product_model.dart';

class ProductService {
  Future<ProductModel> getProduct({required int productId}) async {
    try {
      final response = await DioHelper.getData(
        url: "product?product_id=$productId",
      );

      final product = ProductModel.fromJson(response.data);

      return product;
    } catch (e) {
      rethrow;
    }
  }
}
