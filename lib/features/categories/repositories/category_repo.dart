import 'package:bynona/features/categories/models/category.dart';
import 'package:bynona/features/categories/services/category_service.dart';

class CategoryRepo {
  CategoryRepo({required this.service});
  final CategoryService service;

  Future<List<Category>> fetchCategories() async =>
      service.getCategories();
}
