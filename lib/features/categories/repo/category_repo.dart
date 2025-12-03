import '../model/category_model.dart';
import '../service/category_service.dart';

class CategoryRepo {
  CategoryRepo({required this.service});
  final CategoryService service;

  Future<List<CategoryModel>> fetchCategories() async =>
      await service.getCategories();
}
