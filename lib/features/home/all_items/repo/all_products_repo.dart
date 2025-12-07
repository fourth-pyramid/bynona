import '../model/all_products_model.dart';
import '../service/all_products_service.dart';

class AllProductsRepo {
  AllProductsRepo({required this.service});
  final AllProductsService service;

  Future<AllProductsResponse> getProducts({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      return await service.getProducts(page: page, perPage: perPage);
    } catch (e) {
      rethrow;
    }
  }
}
