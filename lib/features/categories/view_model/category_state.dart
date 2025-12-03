import '../model/category_model.dart';

enum CategoryStatus { initial, loading, success, error }

class CategoryState {
  const CategoryState({
    this.status = CategoryStatus.initial,
    this.categories = const [],
    this.errorMessage,
  });
  final CategoryStatus status;
  final List<CategoryModel> categories;
  final String? errorMessage;

  CategoryState copyWith({
    CategoryStatus? status,
    List<CategoryModel>? categories,
    String? errorMessage,
  }) => CategoryState(
    status: status ?? this.status,
    categories: categories ?? this.categories,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
