import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/networking/connectivity_mixin.dart';
import '../../../../core/networking/network_info.dart';
import '../../recently_items/model/recently_item_response/datum.dart';
import '../repo/offer_items_repo.dart';
import 'offer_items_state.dart';

class OfferItemsCubit extends Cubit<OfferItemsState>
    with ConnectivityMixin<OfferItemsState> {
  OfferItemsCubit({required this.repository, required this.networkInfo})
    : super(const OfferItemsState()) {
    initConnectivityMonitoring();
  }

  final OfferItemsRepo repository;
  @override
  final NetworkInfo networkInfo;

  @override
  void refreshData() => fetchOfferItems();

  Future<void> fetchOfferItems() async {
    emit(
      state.copyWith(
        status: OfferItemsStatus.loading,
        currentPage: 1,
        hasReachedMax: false,
      ),
    );

    try {
      final response = await repository.getOfferItems();

      final products = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;
      emit(
        state.copyWith(
          status: OfferItemsStatus.success,
          products: products,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: OfferItemsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
      debugPrint(e.toString());
    }
  }

  Future<void> loadMoreOfferItems() async {
    if (state.hasReachedMax || state.isLoadingMore) return;

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final response = await repository.getOfferItems(page: nextPage);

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
