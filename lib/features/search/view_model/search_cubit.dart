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
      final response = await _searchRepo.searchProducts(query);

      final products = response.data?.data ?? [];

      if (products.isEmpty) {
        emit(SearchEmpty());
      } else {
        emit(SearchSuccess(products));
      }
    } catch (e) {
      emit(SearchFailure(e.toString()));
    }
  }

  void clearSearch() {
    emit(SearchInitial());
  }
}
