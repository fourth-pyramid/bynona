import '../model/product_model/product_model.dart';
import '../service/product_service.dart';

class ProductRepo {
  ProductRepo({required this.service});
  final ProductService service;

  Future<ProductModel> getProduct({required int productId}) async =>
      await service.getProduct(productId: productId);
}
