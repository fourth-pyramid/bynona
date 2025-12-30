import 'package:flutter/foundation.dart';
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
    this.availableBrands = const [],
    this.availableAttributes = const {},
    this.minPrice = 0,
    this.maxPrice = 100000,
  });
  final CategoryItemsStatus status;
  final List<CategoryProduct> products;
  final List<CategoryProduct> filteredProducts;
  final List<String> availableBrands;
  final Map<String, List<String>> availableAttributes;
  final double minPrice;
  final double maxPrice;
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
    List<String>? availableBrands,
    Map<String, List<String>>? availableAttributes,
    ValueGetter<ProductFilter?>? activeFilter,
    ValueGetter<ProductSort?>? activeSort,
    double? minPrice,
    double? maxPrice,
  }) => CategoryItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    filteredProducts: filteredProducts ?? this.filteredProducts,
    availableBrands: availableBrands ?? this.availableBrands,
    availableAttributes: availableAttributes ?? this.availableAttributes,
    minPrice: minPrice ?? this.minPrice,
    maxPrice: maxPrice ?? this.maxPrice,
    activeFilter: activeFilter != null ? activeFilter() : this.activeFilter,
    activeSort: activeSort != null ? activeSort() : this.activeSort,
    errorMessage: errorMessage ?? this.errorMessage,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );
}
