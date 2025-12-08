import '../../recently_items/model/recently_item_response/recently_item_response.dart';
import '../service/offer_items_service.dart';

class OfferItemsRepo {
  OfferItemsRepo({required this.service});
  final OfferItemsService service;

  Future<RecentlyItemResponse> getOfferItems({int page = 1}) async {
    try {
      return await service.getOfferItems(page: page);
    } catch (e) {
      rethrow;
    }
  }
}
