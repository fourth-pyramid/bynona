import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../model/all_products_model.dart';
import '../repo/all_products_repo.dart';
import 'all_products_state.dart';

class AllProductsCubit extends Cubit<AllProductsState> {
  AllProductsCubit({required this.repository})
    : super(const AllProductsState());

  final AllProductsRepo repository;
  final int perPage = 10;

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

      emit(
        state.copyWith(
          status: AllProductsStatus.success,
          products: response.data,
          currentPage: response.currentPage,
          lastPage: response.lastPage,
          hasReachedMax: response.currentPage >= response.lastPage,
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

      final updatedProducts = List<AllProducts>.from(state.products)
        ..addAll(response.data);

      emit(
        state.copyWith(
          products: updatedProducts,
          currentPage: response.currentPage,
          lastPage: response.lastPage,
          hasReachedMax: response.currentPage >= response.lastPage,
          isLoadingMore: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
      debugPrint(e.toString());
    }
  }
}
