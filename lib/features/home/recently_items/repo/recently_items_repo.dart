import '../model/recently_item_response/recently_item_response.dart';
import '../service/recently_items_service.dart';

class RecentlyItemsRepo {
  RecentlyItemsRepo({required this.service});
  final RecentlyItemsService service;

  Future<RecentlyItemResponse> getRecentlyItems({int page = 1}) async {
    try {
      return await service.getRecentlyItems(page: page);
    } catch (e) {
      rethrow;
    }
  }
}
