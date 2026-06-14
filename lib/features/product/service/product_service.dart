import 'package:bynona/core/service/dio_helper.dart';
import 'package:bynona/features/product/model/product_details_response.dart';

class ProductService {
  Future<ProductDetailsResponse> getProduct({required int productId}) async {
    try {
      final response = await DioHelper.getData(
        url: 'product?product_id=$productId',
      );

      final product = ProductDetailsResponse.fromJson(response.data as Map<String, dynamic>);

      return product;
    } catch (e) {
      rethrow;
    }
  }
}
