import '../../../../core/models/banner_data.dart';
import '../../../../core/service/dio_helper.dart';

class BannerService {
  Future<List<BannerData>> getBanners() async {
    try {
      final response = await DioHelper.getData(url: 'banners');
      final data = response.data as Map<String, dynamic>;
      if (data['success'] == true) {
        final innerData = data['data'] as Map<String, dynamic>;
        final List<dynamic> bannerList = innerData['data'] as List<dynamic>;
        return bannerList
            .map((json) => BannerData.fromJson(json as Map<String, dynamic>))
            .toList();
      } else {
        throw Exception(data['message'] ?? 'Failed to load banners');
      }
    } catch (e) {
      throw Exception(e.toString());
    }
  }
}
