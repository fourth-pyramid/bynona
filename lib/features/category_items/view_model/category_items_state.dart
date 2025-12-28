import '../model/category_items_response/category_product.dart';
import '../model/product_models.dart';

enum CategoryItemsStatus { initial, loading, success, failure }

class CategoryItemsState {
  const CategoryItemsState({
    this.status = CategoryItemsStatus.initial,
    this.products = const [],
    this.errorMessage,
    this.currentPage = 1,
    this.lastPage = 1,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
    this.filteredProducts = const [],
    this.activeFilter,
    this.activeSort,
  });
  final CategoryItemsStatus status;
  final List<CategoryProduct> products;
  final List<CategoryProduct> filteredProducts;
  final ProductFilter? activeFilter;
  final ProductSort? activeSort;
  final String? errorMessage;
  final int currentPage;
  final int lastPage;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CategoryItemsState copyWith({
    CategoryItemsStatus? status,
    List<CategoryProduct>? products,
    String? errorMessage,
    int? currentPage,
    int? lastPage,
    bool? hasReachedMax,
    bool? isLoadingMore,
    List<CategoryProduct>? filteredProducts,
    ProductFilter? activeFilter,
    ProductSort? activeSort,
  }) => CategoryItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    filteredProducts: filteredProducts ?? this.filteredProducts,
    activeFilter: activeFilter ?? this.activeFilter,
    activeSort: activeSort ?? this.activeSort,
    errorMessage: errorMessage ?? this.errorMessage,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );
}
