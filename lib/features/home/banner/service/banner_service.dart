import '../../../../core/models/banner_data.dart';
import '../../../../core/service/dio_helper.dart';

class BannerService {
  Future<List<BannerData>> getBanners() async {
    try {
      final response = await DioHelper.getData(url: 'banners');
      if (response.data['success']) {
        final List<dynamic> bannerList = response.data['data']['data'];
        return bannerList.map((json) => BannerData.fromJson(json)).toList();
      } else {
        throw Exception(response.data['message'] ?? 'Failed to load banners');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
