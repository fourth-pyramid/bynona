import 'package:flutter_bloc/flutter_bloc.dart';

import '../model/recently_items_model.dart';
import '../repo/recently_items_repo.dart';
import 'recently_items_state.dart';

class RecentlyItemsCubit extends Cubit<RecentlyItemsState> {
  RecentlyItemsCubit({required this.repository})
    : super(const RecentlyItemsState());

  final RecentlyItemsRepo repository;

  Future<void> fetchRecentlyItems() async {
    emit(
      state.copyWith(
        status: RecentlyItemsStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );

    try {
      final response = await repository.getRecentlyItems();
      emit(
        state.copyWith(
          status: RecentlyItemsStatus.success,
          products: response.data,
          currentPage: response.currentPage,
          lastPage: response.lastPage,
          hasReachedMax: response.currentPage >= response.lastPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RecentlyItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      print(e);
    }
  }

  Future<void> loadMoreRecentlyItems() async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;
      final response = await repository.getRecentlyItems(page: nextPage);

      final updatedProducts = List<RecentlyItem>.from(state.products)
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
      print(e);
    }
  }
}
