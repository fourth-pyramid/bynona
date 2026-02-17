import '../models/category.dart';
import '../services/category_service.dart';

class CategoryRepo {
  CategoryRepo({required this.service});
  final CategoryService service;

  Future<List<Category>> fetchCategories() async =>
      await service.getCategories();
}
