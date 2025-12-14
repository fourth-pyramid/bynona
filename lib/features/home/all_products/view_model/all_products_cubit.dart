import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/models/product.dart';
import '../../../../core/networking/connectivity_mixin.dart';
import '../../../../core/networking/network_info.dart';
import '../repo/all_products_repo.dart';
import 'all_products_state.dart';

class AllProductsCubit extends Cubit<AllProductsState>
    with ConnectivityMixin<AllProductsState> {
  AllProductsCubit({required this.repository, required this.networkInfo})
    : super(const AllProductsState()) {
    initConnectivityMonitoring();
  }

  final AllProductsRepo repository;
  @override
  final NetworkInfo networkInfo;
  final int perPage = 10;

  @override
  void refreshData() => fetchProducts();

  Future<void> fetchProducts() async {
    emit(
      state.copyWith(
        status: AllProductsStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );

    try {
      final response = await repository.getProducts(perPage: perPage);

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;

      emit(
        state.copyWith(
          status: AllProductsStatus.success,
          products: products,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
        ),
      );
      // debugPrint(response.data);
    } catch (e) {
      emit(
        state.copyWith(
          status: AllProductsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }

  Future<void> loadMoreProducts() async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await repository.getProducts(
        page: nextPage,
        perPage: perPage,
      );

      final newProducts = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? state.currentPage;
      final lastPage = response.data?.lastPage ?? state.lastPage;

      final updatedProducts = List<Product>.from(state.products)
        ..addAll(newProducts);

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
