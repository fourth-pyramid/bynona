import 'package:equatable/equatable.dart';
import '../../model/banner_data.dart';

enum BannerStatus { initial, loading, success, failure }

class BannerState extends Equatable {
  const BannerState({
    this.status = BannerStatus.initial,
    this.banners = const [],
    this.errorMessage,
  });

  final BannerStatus status;
  final List<BannerData> banners;
  final String? errorMessage;

  BannerState copyWith({
    BannerStatus? status,
    List<BannerData>? banners,
    String? errorMessage,
  }) => BannerState(
    status: status ?? this.status,
    banners: banners ?? this.banners,
    errorMessage: errorMessage ?? this.errorMessage,
  );

  @override
  List<Object?> get props => [status, banners, errorMessage];
}
