import '../../../../core/models/product_list_response.dart';
import '../service/search_service.dart';

class SearchRepo {
  SearchRepo(this._searchService);
  final SearchService _searchService;

  Future<ProductListResponse> searchProducts(String searchText) async {
    final response = await _searchService.getSearchProducts(
      searchText: searchText,
    );
    return ProductListResponse.fromJson(response.data);
  }
}
