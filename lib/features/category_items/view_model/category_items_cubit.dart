import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/networking/connectivity_mixin.dart';
import '../../../../../core/networking/network_info.dart';
import '../model/category_items_response/datum.dart';
import '../repo/category_items_repo.dart';
import '../service/category_items_service.dart';
import 'category_items_state.dart';

class CategoryItemsCubit extends Cubit<CategoryItemsState>
    with ConnectivityMixin<CategoryItemsState> {
  CategoryItemsCubit({
    required this.repository,
    required this.networkInfo,
    required this.fetchType,
    this.categoryId,
  }) : super(const CategoryItemsState()) {
    initConnectivityMonitoring();
  }

  final CategoryItemsRepo repository;
  @override
  final NetworkInfo networkInfo;
  final ItemFetchType fetchType;
  final int? categoryId;
  final int perPage = 20;

  @override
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

      final newProducts = response.data?.data ?? [];
      final updatedProducts = List<Datum>.from(state.products)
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
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
      debugPrint(e.toString());
    }
  }

  @override
  Future<void> close() {
    disposeConnectivityMonitoring();
    return super.close();
  }
}
