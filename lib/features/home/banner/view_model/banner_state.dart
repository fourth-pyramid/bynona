import '../../../../core/models/banner_data.dart';

abstract class BannerState {}

class BannerInitial extends BannerState {}

class BannerLoading extends BannerState {}

class BannerLoaded extends BannerState {
  BannerLoaded(this.banners);
  final List<BannerData> banners;
}

class BannerError extends BannerState {
  BannerError(this.message);
  final String message;
}
