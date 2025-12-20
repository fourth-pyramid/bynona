import '../../../../core/models/banner_data.dart';
import '../service/banner_service.dart';

class BannerRepo {
  const BannerRepo(this.service);
  final BannerService service;

  Future<List<BannerData>> getBanners() async => service.getBanners();
}
