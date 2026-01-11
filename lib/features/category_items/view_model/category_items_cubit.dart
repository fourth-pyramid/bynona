import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/category_items_response/brand.dart';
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
      // Fetch products
      final response = await repository.getItems(
        fetchType: fetchType,
        categoryId: categoryId,
        perPage: perPage,
      );

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;

      // Extract attributes from products (for price range and fallback)
      final extraction = _extractAttributes(products);

      // Fetch global attributes and brands only once if empty
      Map<String, List<String>> globalAttrs = state.globalAttributes;
      List<Brand> globalBrnds = state.globalBrands;
      if (globalAttrs.isEmpty) {
        try {
          final attrResponse = await repository.getGlobalAttributes();
          globalAttrs = attrResponse.toMap();
          globalBrnds = attrResponse.data.brands;
        } catch (e) {
          debugPrint('Error fetching global attributes: $e');
          // Fallback to extracted attributes if global fetch fails
          globalAttrs = extraction.attributes;
        }
      }

      emit(
        state.copyWith(
          status: CategoryItemsStatus.success,
          products: products,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
          availableBrands: _extractBrands(products),
          availableAttributes: extraction.attributes,
          globalAttributes: globalAttrs,
          globalBrands: globalBrnds,
          minPrice: extraction.minPrice,
          maxPrice: extraction.maxPrice,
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

      final extraction = _extractAttributes(updatedProducts);

      emit(
        state.copyWith(
          products: updatedProducts,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
          isLoadingMore: false,
          availableBrands: _extractBrands(updatedProducts),
          availableAttributes: extraction.attributes,
          minPrice: extraction.minPrice,
          maxPrice: extraction.maxPrice,
        ),
      );
      _applyCurrentFilterAndSort();
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
      debugPrint(e.toString());
    }
  }

  void applyFilter(ProductFilter filter) {
    emit(state.copyWith(activeFilter: () => filter));
    _applyCurrentFilterAndSort();
  }

  void applySort(ProductSort sort) {
    emit(state.copyWith(activeSort: () => sort));
    _applyCurrentFilterAndSort();
  }

  void resetFilter() {
    emit(state.copyWith(activeFilter: () => null));
    _applyCurrentFilterAndSort();
  }

  void _applyCurrentFilterAndSort() {
    List<CategoryProduct> filtered = List.from(state.products);

    // Filter
    // Filter
    final filter = state.activeFilter;
    if (filter != null && !filter.isEmpty) {
      filtered = filtered.where((product) {
        // Brand Filtering
        bool matchesBrand = true;
        if (filter.brandName != null) {
          matchesBrand =
              product.brand?.name?.trim().toLowerCase() ==
              filter.brandName!.trim().toLowerCase();
        }

        // Price Filtering
        final price = double.tryParse(product.displayPrice) ?? 0.0;
        final matchesPrice =
            filter.priceRange == null ||
            (price >= filter.priceRange!.start &&
                price <= filter.priceRange!.end);

        // Attributes Filtering (Internal to Product)
        bool matchesAttributes = true;
        if (filter.selectedAttributes != null &&
            filter.selectedAttributes!.isNotEmpty) {
          for (final entry in filter.selectedAttributes!.entries) {
            final key = entry.key;
            final value = entry.value;
            final productValue = product.attributes?[key];
            if (productValue is List) {
              if (!productValue.any(
                (v) =>
                    v.toString().trim().toLowerCase() ==
                    value.trim().toLowerCase(),
              )) {
                matchesAttributes = false;
                break;
              }
            } else if (productValue == null ||
                productValue.toString().trim().toLowerCase() !=
                    value.trim().toLowerCase()) {
              matchesAttributes = false;
              break;
            }
          }
        }

        return matchesBrand && matchesPrice && matchesAttributes;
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

  List<String> _extractBrands(List<CategoryProduct> products) =>
      products.map((p) => p.brand?.name).whereType<String>().toSet().toList()
        ..sort();

  ({Map<String, List<String>> attributes, double minPrice, double maxPrice})
  _extractAttributes(List<CategoryProduct> products) {
    final Map<String, Set<String>> attributesMap = {};
    double minPrice = double.infinity;
    double maxPrice = -double.infinity;

    for (final product in products) {
      // Calculate price bounds
      final double price = double.tryParse(product.displayPrice) ?? 0.0;
      if (price < minPrice) minPrice = price;
      if (price > maxPrice) maxPrice = price;

      if (product.attributes != null) {
        product.attributes!.forEach((key, value) {
          if (value != null) {
            final targetSet = attributesMap.putIfAbsent(key, () => {});
            if (value is List) {
              for (final v in value) {
                targetSet.add(v.toString().trim());
              }
            } else {
              targetSet.add(value.toString().trim());
            }
          }
        });
      }
    }

    // Fallback if no products or infinite values
    if (products.isEmpty || minPrice == double.infinity) {
      minPrice = 0;
      maxPrice = 100000;
    }

    final attributes = attributesMap.map((key, values) {
      final sortedValues = values.toList()..sort();
      return MapEntry(key, sortedValues);
    });

    return (attributes: attributes, minPrice: minPrice, maxPrice: maxPrice);
  }
}
