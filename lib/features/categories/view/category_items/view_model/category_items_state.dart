import '../model/product.dart';

enum CategoryItemsStatus { initial, loading, success, error, loadingMore }

class CategoryItemsState {
  const CategoryItemsState({
    this.status = CategoryItemsStatus.initial,
    this.products = const [],
    this.currentPage = 1,
    this.lastPage = 1,
    this.total = 0,
    this.hasReachedMax = false,
    this.errorMessage,
  });

  final CategoryItemsStatus status;
  final List<Product> products;
  final int currentPage;
  final int lastPage;
  final int total;
  final bool hasReachedMax;
  final String? errorMessage;

  CategoryItemsState copyWith({
    CategoryItemsStatus? status,
    List<Product>? products,
    int? currentPage,
    int? lastPage,
    int? total,
    bool? hasReachedMax,
    String? errorMessage,
  }) => CategoryItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    total: total ?? this.total,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    errorMessage: errorMessage ?? this.errorMessage,
  );
}
