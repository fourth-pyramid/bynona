import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/search_repo.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._searchRepo) : super(SearchInitial());
  final SearchRepo _searchRepo;

  Future<void> search(String query) async {
    if (query.isEmpty) {
      clearSearch();
      return;
    }

    emit(SearchLoading());

    try {
      debugPrint('🔍 SearchCubit: Starting search for "$query"');
      final response = await _searchRepo.searchProducts(query);

      debugPrint(
        '📊 SearchCubit: Response success=${response.success}, message=${response.message}',
      );
      debugPrint('📊 SearchCubit: Data object: ${response.data}');
      debugPrint(
        '📊 SearchCubit: Total products in response: ${response.data?.total}',
      );

      final products = response.data?.data ?? [];
      debugPrint('📊 SearchCubit: Parsed products count: ${products.length}');

      if (products.isEmpty) {
        debugPrint('⚠️ SearchCubit: No products found, emitting SearchEmpty');
        emit(SearchEmpty());
      } else {
        debugPrint(
          '✅ SearchCubit: Found ${products.length} products, emitting SearchSuccess',
        );
        emit(SearchSuccess(products));
      }
    } catch (e) {
      debugPrint('❌ SearchCubit: Error during search: $e');
      emit(SearchFailure(e.toString()));
    }
  }

  void clearSearch() {
    emit(SearchInitial());
  }
}
