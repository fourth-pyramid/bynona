import '../model/category_items_response.dart';
import '../service/category_items_service.dart';

class CategoryItemsRepo {
  CategoryItemsRepo({required this.service});
  final CategoryItemsService service;

  Future<CategoryItemsResponse> fetchCategoryItems({
    int? categoryId,
    int? brandId,
    int page = 1,
    int perPage = 20,
  }) async => await service.getCategoryItems(
    categoryId: categoryId,
    brandId: brandId,
    page: page,
    perPage: perPage,
  );
}
