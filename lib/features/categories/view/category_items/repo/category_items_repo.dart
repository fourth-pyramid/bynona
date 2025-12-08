import '../model/category_items_response/category_items_response.dart';
import '../service/category_items_service.dart';

class CategoryItemsRepo {
  CategoryItemsRepo({required this.service});
  final CategoryItemsService service;

  Future<CategoryItemsResponse> getItems({
    required ItemFetchType fetchType,
    int? categoryId,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      return await service.getItems(
        fetchType: fetchType,
        categoryId: categoryId,
        page: page,
        perPage: perPage,
      );
    } catch (e) {
      rethrow;
    }
  }
}
