import '../../product/model/product_list_response.dart';
import '../service/search_service.dart';

class SearchRepo {
  SearchRepo(this._searchService);
  final SearchService _searchService;

  Future<ProductListResponse> searchProducts(
    String searchText, {
    int page = 1,
    int perPage = 10,
  }) async {
    final response = await _searchService.getSearchProducts(
      searchText: searchText,
      page: page,
      perPage: perPage,
    );
    return ProductListResponse.fromJson(response.data);
  }
}
