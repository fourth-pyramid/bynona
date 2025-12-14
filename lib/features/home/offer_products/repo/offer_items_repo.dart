import '../../../../core/models/product_list_response.dart';
import '../service/offer_items_service.dart';

class OfferItemsRepo {
  OfferItemsRepo({required this.service});
  final OfferItemsService service;

  Future<ProductListResponse> getOfferItems({int page = 1}) async =>
      await service.getOfferItems(page: page);
}
