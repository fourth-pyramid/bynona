import '../../../../core/models/product_list_response.dart';
import '../service/recently_items_service.dart';

class RecentlyItemsRepo {
  RecentlyItemsRepo({required this.service});
  final RecentlyItemsService service;

  Future<ProductListResponse> getRecentlyItems({int page = 1}) async =>
      await service.getRecentlyItems(page: page);
}
