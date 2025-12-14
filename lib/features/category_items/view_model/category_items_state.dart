

import '../model/category_items_response/datum.dart';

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
  });
  final CategoryItemsStatus status;
  final List<Datum> products;
  final String? errorMessage;
  final int currentPage;
  final int lastPage;
  final bool hasReachedMax;
  final bool isLoadingMore;

  CategoryItemsState copyWith({
    CategoryItemsStatus? status,
    List<Datum>? products,
    String? errorMessage,
    int? currentPage,
    int? lastPage,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => CategoryItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    errorMessage: errorMessage ?? this.errorMessage,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );
}
