import 'package:flutter_bloc/flutter_bloc.dart';

import '../repo/category_items_repo.dart';
import 'category_items_state.dart';

class CategoryItemsCubit extends Cubit<CategoryItemsState> {
  CategoryItemsCubit({required this.repository})
    : super(const CategoryItemsState());

  final CategoryItemsRepo repository;
  int? _categoryId;
  int? _brandId;

  Future<void> getCategoryItems({
    int? categoryId,
    int? brandId,
    bool refresh = false,
    bool isRecently = false,
  }) async {
    // Store filter parameters for pagination
    _categoryId = categoryId;
    _brandId = brandId;

    if (refresh) {
      emit(const CategoryItemsState());
    }

    if (state.hasReachedMax && !refresh) return;

    final isFirstFetch = state.status == CategoryItemsStatus.initial;
    emit(
      state.copyWith(
        status: isFirstFetch
            ? CategoryItemsStatus.loading
            : CategoryItemsStatus.loadingMore,
      ),
    );

    try {
      final response = await repository.fetchCategoryItems(
        categoryId: categoryId,
        brandId: brandId,
        page: refresh ? 1 : state.currentPage,
      );

      final products = refresh
          ? response.data.data
          : [...state.products, ...response.data.data];

      emit(
        state.copyWith(
          status: CategoryItemsStatus.success,
          products: products,
          currentPage: response.data.currentPage,
          lastPage: response.data.lastPage,
          total: response.data.total,
          hasReachedMax: response.data.currentPage >= response.data.lastPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CategoryItemsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.hasReachedMax ||
        state.status == CategoryItemsStatus.loadingMore) {
      return;
    }

    try {
      emit(state.copyWith(status: CategoryItemsStatus.loadingMore));

      final response = await repository.fetchCategoryItems(
        categoryId: _categoryId,
        brandId: _brandId,
        page: state.currentPage + 1,
      );

      final products = [...state.products, ...response.data.data];

      emit(
        state.copyWith(
          status: CategoryItemsStatus.success,
          products: products,
          currentPage: response.data.currentPage,
          lastPage: response.data.lastPage,
          total: response.data.total,
          hasReachedMax: response.data.currentPage >= response.data.lastPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: CategoryItemsStatus.error,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void refresh() {
    getCategoryItems(categoryId: _categoryId, brandId: _brandId, refresh: true);
  }
}
