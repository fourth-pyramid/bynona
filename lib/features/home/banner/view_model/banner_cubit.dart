import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/banner_repo.dart';
import 'banner_state.dart';

class BannerCubit extends Cubit<BannerState> {
  BannerCubit(this.repo) : super(const BannerState());

  final BannerRepo repo;

  Future<void> fetchBanners() async {
    emit(state.copyWith(status: BannerStatus.loading));
    try {
      final banners = await repo.getBanners();
      emit(state.copyWith(status: BannerStatus.success, banners: banners));
    } catch (e) {
      emit(
        state.copyWith(
          status: BannerStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
