import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/banner_repo.dart';
import 'banner_state.dart';

class BannerCubit extends Cubit<BannerState> {
  BannerCubit(this.repo) : super(BannerInitial());

  final BannerRepo repo;

  Future<void> fetchBanners() async {
    emit(BannerLoading());
    try {
      final banners = await repo.getBanners();
      emit(BannerLoaded(banners));
    } catch (e) {
      emit(BannerError(e.toString()));
    }
  }
}
