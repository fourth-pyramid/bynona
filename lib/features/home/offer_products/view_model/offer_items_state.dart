import 'package:equatable/equatable.dart';
import '../../../product/model/product.dart';

enum OfferItemsStatus { initial, loading, success, failure }

class OfferItemsState extends Equatable {
  const OfferItemsState({
    this.status = OfferItemsStatus.initial,
    this.products = const [],
    this.errorMessage,
    this.currentPage = 1,
    this.lastPage = 1,
    this.hasReachedMax = false,
    this.isLoadingMore = false,
  });
  final OfferItemsStatus status;
  final List<Product> products;
  final String? errorMessage;
  final int currentPage;
  final int lastPage;
  final bool hasReachedMax;
  final bool isLoadingMore;

  OfferItemsState copyWith({
    OfferItemsStatus? status,
    List<Product>? products,
    String? errorMessage,
    int? currentPage,
    int? lastPage,
    bool? hasReachedMax,
    bool? isLoadingMore,
  }) => OfferItemsState(
    status: status ?? this.status,
    products: products ?? this.products,
    errorMessage: errorMessage ?? this.errorMessage,
    currentPage: currentPage ?? this.currentPage,
    lastPage: lastPage ?? this.lastPage,
    hasReachedMax: hasReachedMax ?? this.hasReachedMax,
    isLoadingMore: isLoadingMore ?? this.isLoadingMore,
  );

  @override
  List<Object?> get props => [
    status,
    products,
    errorMessage,
    currentPage,
    lastPage,
    hasReachedMax,
    isLoadingMore,
  ];
}
