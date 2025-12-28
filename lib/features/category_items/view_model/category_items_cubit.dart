import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/category_items_response/category_product.dart';
import '../model/product_models.dart';
import '../repo/category_items_repo.dart';
import '../service/category_items_service.dart';
import 'category_items_state.dart';

class CategoryItemsCubit extends Cubit<CategoryItemsState> {
  CategoryItemsCubit({
    required this.repository,
    required this.fetchType,
    this.categoryId,
  }) : super(const CategoryItemsState());

  final CategoryItemsRepo repository;
  final ItemFetchType fetchType;
  final int? categoryId;
  final int perPage = 20;

  void refreshData() => fetchItems();

  Future<void> fetchItems() async {
    emit(
      state.copyWith(
        status: CategoryItemsStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );

    try {
      final response = await repository.getItems(
        fetchType: fetchType,
        categoryId: categoryId,
        perPage: perPage,
      );

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;

      emit(
        state.copyWith(
          status: CategoryItemsStatus.success,
          products: products,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
        ),
      );
      _applyCurrentFilterAndSort();
    } catch (e) {
      emit(
        state.copyWith(
          status: CategoryItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }

  Future<void> loadMoreItems() async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await repository.getItems(
        fetchType: fetchType,
        categoryId: categoryId,
        page: nextPage,
        perPage: perPage,
      );

      final List<CategoryProduct> newProducts = response.data?.data ?? [];
      final updatedProducts = List<CategoryProduct>.from(state.products)
        ..addAll(newProducts);

      final currentPage = response.data?.currentPage ?? nextPage;
      final lastPage = response.data?.lastPage ?? state.lastPage;

      emit(
        state.copyWith(
          products: updatedProducts,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
          isLoadingMore: false,
        ),
      );
      _applyCurrentFilterAndSort();
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
      debugPrint(e.toString());
    }
  }

  void applyFilter(ProductFilter filter) {
    emit(state.copyWith(activeFilter: filter));
    _applyCurrentFilterAndSort();
  }

  void applySort(ProductSort sort) {
    emit(state.copyWith(activeSort: sort));
    _applyCurrentFilterAndSort();
  }

  void resetFilter() {
    emit(state.copyWith());
    _applyCurrentFilterAndSort();
  }

  void _applyCurrentFilterAndSort() {
    List<CategoryProduct> filtered = List.from(state.products);

    // Filter
    final filter = state.activeFilter;
    if (filter != null && !filter.isEmpty) {
      filtered = filtered.where((product) {
        final matchesBrand =
            filter.brandIndex == null || product.brandId == filter.brandIndex;
        // Note: Color filtering skipped for now as CategoryProduct doesn't have colorIndex directly.
        // Assuming price filtering uses product.displayPrice
        final price = double.tryParse(product.displayPrice) ?? 0.0;
        final matchesPrice =
            filter.priceRange == null ||
            (price >= filter.priceRange!.start &&
                price <= filter.priceRange!.end);

        return matchesBrand && matchesPrice;
      }).toList();
    }

    // Sort
    final sort = state.activeSort;
    if (sort != null) {
      switch (sort) {
        case ProductSort.mostPopular:
          // CategoryProduct doesn't have popularity, using id as fallback or skipping
          break;
        case ProductSort.nameAZ:
          filtered.sort(
            (a, b) => (a.name ?? '').toLowerCase().compareTo(
              (b.name ?? '').toLowerCase(),
            ),
          );
          break;
        case ProductSort.nameZA:
          filtered.sort(
            (a, b) => (b.name ?? '').toLowerCase().compareTo(
              (a.name ?? '').toLowerCase(),
            ),
          );
          break;
        case ProductSort.priceLowHigh:
          filtered.sort(
            (a, b) => (double.tryParse(a.displayPrice) ?? 0.0).compareTo(
              double.tryParse(b.displayPrice) ?? 0.0,
            ),
          );
          break;
        case ProductSort.priceHighLow:
          filtered.sort(
            (a, b) => (double.tryParse(b.displayPrice) ?? 0.0).compareTo(
              double.tryParse(a.displayPrice) ?? 0.0,
            ),
          );
          break;
        case ProductSort.latest:
          filtered.sort(
            (a, b) => (b.createdAt ?? DateTime.now()).compareTo(
              a.createdAt ?? DateTime.now(),
            ),
          );
          break;
        case ProductSort.featuredDiscounts:
          filtered.sort((a, b) {
            final discountA = a.offers?.isNotEmpty == true
                ? (a.offers!.first.discountPrice)
                : 0.0;
            final discountB = b.offers?.isNotEmpty == true
                ? (b.offers!.first.discountPrice)
                : 0.0;
            return discountB.compareTo(discountA);
          });
          break;
      }
    }

    emit(state.copyWith(filteredProducts: filtered));
  }
}
