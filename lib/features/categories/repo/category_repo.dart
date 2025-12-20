import '../model/category.dart';
import '../service/category_service.dart';

class CategoryRepo {
  CategoryRepo({required this.service});
  final CategoryService service;

  Future<List<Category>> fetchCategories() async =>
      await service.getCategories();
}
