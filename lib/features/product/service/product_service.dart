import 'package:dio/dio.dart';
import '../../../core/service/dio_helper.dart';
import '../model/product_model.dart';

class ProductService {
  /// Get product details by product ID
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

  Future<void> addFavorite({required int productId}) async {
    try {
      await DioHelper.postData(
        url: 'addFavorite',
        data: {'product_id': productId},
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getFavorites() async {
    try {
      return await DioHelper.getData(url: 'favorites');
    } catch (e) {
      rethrow;
    }
  }

  Future<void> removeFavorite({required int productId}) async {
    try {
      await DioHelper.postData(
        url: 'removeFavorite',
        data: {'product_id': productId},
      );
    } catch (e) {
      rethrow;
    }
  }
}
