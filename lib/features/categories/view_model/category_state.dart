import 'package:equatable/equatable.dart';
import '../model/category.dart';

enum CategoryStatus { initial, loading, success, error }

class CategoryState extends Equatable {
  const CategoryState({
    this.status = CategoryStatus.initial,
    this.categories = const [],
    this.errorMessage,
  });
  final CategoryStatus status;
  final List<Category> categories;
  final String? errorMessage;

  CategoryState copyWith({
    CategoryStatus? status,
    List<Category>? categories,
    String? errorMessage,
  }) => CategoryState(
    status: status ?? this.status,
    categories: categories ?? this.categories,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  @override
  List<Object?> get props => [status, categories, errorMessage];
}
