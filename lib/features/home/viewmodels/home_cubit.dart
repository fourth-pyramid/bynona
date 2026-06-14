import 'package:bynona/features/home/repositories/home_repository.dart';
import 'package:bynona/features/home/viewmodels/home_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit({required this.repository}) : super(const HomeState());

  final HomeRepository repository;

  Future<void> fetchAllData() async {
    await Future.wait([
      fetchBanners(),
      fetchOfferItems(),
      fetchRecentlyItems(),
      fetchProducts(),
    ]);
  }

  Future<void> fetchBanners() async {
    emit(state.copyWith(bannerStatus: RequestStatus.loading));
    try {
      final banners = await repository.getBanners();
      emit(
        state.copyWith(bannerStatus: RequestStatus.success, banners: banners),
      );
    } on Object catch (e) {
      emit(
        state.copyWith(
          bannerStatus: RequestStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> fetchOfferItems() async {
    emit(state.copyWith(offersStatus: RequestStatus.loading));
    try {
      final response = await repository.getOfferItems();
      emit(
        state.copyWith(
          offersStatus: RequestStatus.success,
          offerProducts: response.data?.data ?? [],
        ),
      );
    } on Object catch (e) {
      emit(
        state.copyWith(
          offersStatus: RequestStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> fetchRecentlyItems() async {
    emit(state.copyWith(recentlyStatus: RequestStatus.loading));
    try {
      final response = await repository.getRecentlyItems();
      emit(
        state.copyWith(
          recentlyStatus: RequestStatus.success,
          recentlyProducts: response.data?.data ?? [],
        ),
      );
    } on Object catch (e) {
      emit(
        state.copyWith(
          recentlyStatus: RequestStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> fetchProducts({int page = 1}) async {
    if (page == 1) {
      emit(state.copyWith(allProductsStatus: RequestStatus.loading));
    } else {
      emit(state.copyWith(allProductsPaginationStatus: RequestStatus.loading));
    }

    try {
      final response = await repository.getProducts(page: page);
      final newProducts = response.data?.data ?? [];
      final currentPage = response.data?.currentPage ?? 1;
      final lastPage = response.data?.lastPage ?? 1;

      final updatedProducts = page == 1
          ? newProducts
          : [...state.allProducts, ...newProducts];

      emit(
        state.copyWith(
          allProductsStatus: RequestStatus.success,
          allProductsPaginationStatus: RequestStatus.success,
          allProducts: updatedProducts,
          currentPage: currentPage,
          lastPage: lastPage,
          hasReachedMax: currentPage >= lastPage,
        ),
      );
    } on Object catch (e) {
      emit(
        state.copyWith(
          allProductsStatus: RequestStatus.failure,
          allProductsPaginationStatus: RequestStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  Future<void> loadMoreProducts() async {
    if (state.hasReachedMax ||
        state.allProductsStatus == RequestStatus.loading ||
        state.allProductsPaginationStatus == RequestStatus.loading) {
      return;
    }
    await fetchProducts(page: state.currentPage + 1);
  }
}
