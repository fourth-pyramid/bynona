import '../model/product_details_response.dart';
import '../service/product_service.dart';

class ProductRepo {
  ProductRepo({required this.service});
  final ProductService service;

  Future<ProductDetailsResponse> getProduct({required int productId}) async =>
      await service.getProduct(productId: productId);
}
