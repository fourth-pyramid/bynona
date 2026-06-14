import 'package:bynona/features/product/model/product.dart';
import 'package:bynona/features/search/repo/search_repo.dart';
import 'package:bynona/features/search/view_model/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._searchRepo) : super(const SearchState());
  final SearchRepo _searchRepo;
  final int perPage = 10;
  String lastQuery = '';

  Future<void> search(String query) async {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    lastQuery = query;
    emit(
      state.copyWith(
        status: SearchStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );

    try {
      final response = await _searchRepo.searchProducts(
        query,
        perPage: perPage,
      );

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;

      if (products.isEmpty) {
        emit(state.copyWith(status: SearchStatus.empty));
      } else {
        emit(
          state.copyWith(
            status: SearchStatus.success,
            products: products,
            currentPage: currentPage,
            lastPage: lastPage,
            hasReachedMax: currentPage >= lastPage,
          ),
        );
      }
    } on Object catch (e) {
      emit(
        state.copyWith(
          status: SearchStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadMoreProducts() async {
    if (state.hasReachedMax || state.isLoadingMore || lastQuery.isEmpty) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await _searchRepo.searchProducts(
        lastQuery,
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
    } on Object catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
    }
  }

  void clearSearch() {
    lastQuery = '';
    emit(const SearchState());
  }
}
