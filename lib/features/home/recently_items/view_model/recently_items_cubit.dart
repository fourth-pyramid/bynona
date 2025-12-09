import 'dart:async';

import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/connectivity_mixin.dart';
import '../../../../core/networking/network_info.dart';
import '../model/recently_item_response/datum.dart';
import '../repo/recently_items_repo.dart';
import 'recently_items_state.dart';

class RecentlyItemsCubit extends Cubit<RecentlyItemsState>
    with ConnectivityMixin<RecentlyItemsState> {
  RecentlyItemsCubit({required this.repository, required this.networkInfo})
    : super(const RecentlyItemsState()) {
    initConnectivityMonitoring();
  }

  final RecentlyItemsRepo repository;
  @override
  final NetworkInfo networkInfo;

  @override
  void refreshData() => fetchRecentlyItems();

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

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;
      emit(
        state.copyWith(
          status: RecentlyItemsStatus.success,
          products: products,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: RecentlyItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }

  Future<void> loadMoreRecentlyItems() async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await repository.getRecentlyItems(page: nextPage);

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
