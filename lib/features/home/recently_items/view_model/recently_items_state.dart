import '../model/recently_items_model.dart';

enum RecentlyItemsStatus { initial, loading, success, failure }

class RecentlyItemsState {
  const RecentlyItemsState({
    this.status = RecentlyItemsStatus.initial,
    this.products = const [],
    this.errorMessage,
    this.currentPage = 1,
    this.lastPage = 1,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });
  final RecentlyItemsStatus status;
  final List<RecentlyItem> products;
  final String? errorMessage;
  final int currentPage;
  final int lastPage;
  final bool hasReachedMax;
  final bool isLoadingMore;

  RecentlyItemsState copyWith({
    RecentlyItemsStatus? status,
    List<RecentlyItem>? products,
    String? errorMessage,
    int? currentPage,
    int? lastPage,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => RecentlyItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    errorMessage: errorMessage ?? this.errorMessage,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );
}
