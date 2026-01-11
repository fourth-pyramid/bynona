import '../model/category_items_response/category_items_response.dart';
import '../model/attribute_model.dart';
import '../service/category_items_service.dart';

class CategoryItemsRepo {
  CategoryItemsRepo({required this.service});
  final CategoryItemsService service;

  Future<CategoryItemsResponse> getItems({
    required ItemFetchType fetchType,
    int? categoryId,
    int page = 1,
    int perPage = 20,
  }) async => await service.getItems(
    fetchType: fetchType,
    categoryId: categoryId,
    page: page,
    perPage: perPage,
  );

  Future<AttributeResponse> getGlobalAttributes() async =>
      await service.getGlobalAttributes();
}
