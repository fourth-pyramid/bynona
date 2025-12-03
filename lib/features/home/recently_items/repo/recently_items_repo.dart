import '../model/recently_items_model.dart';
import '../service/recently_items_service.dart';

class RecentlyItemsRepo {
  RecentlyItemsRepo({required this.service});
  final RecentlyItemsService service;

  Future<RecentlyItemsResponse> getRecentlyItems({int page = 1}) async {
    try {
      return await service.getRecentlyItems(page: page);
    } catch (e) {
      rethrow;
    }
  }
}
