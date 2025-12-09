import '../../recently_items/model/recently_item_response/recently_item_response.dart';
import '../service/offer_items_service.dart';

class OfferItemsRepo {
  OfferItemsRepo({required this.service});
  final OfferItemsService service;

  Future<RecentlyItemResponse> getOfferItems({int page = 1}) async =>
      await service.getOfferItems(page: page);
}
