import '../model/product_model.dart';
import '../service/product_service.dart';

class ProductRepo {
  ProductRepo({required this.service});
  final ProductService service;

  Future<ProductModel> getProduct({required int productId}) async =>
      await service.getProduct(productId: productId);

  Future<void> addFavorite({required int productId}) async =>
      await service.addFavorite(productId: productId);

  Future<dynamic> getFavorites() async {
    final response = await service.getFavorites();
    return response.data;
  }

  Future<void> removeFavorite({required int productId}) async =>
      await service.removeFavorite(productId: productId);
}
