import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../features/product/repo/product_repo.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.productRepo) : super(FavoriteInitial()) {
    getFavorites();
  }
  final ProductRepo productRepo;
  Set<int> favoriteIds = {};

  Future<void> getFavorites() async {
    debugPrint('🌟 Getting Favorites...');
    // Add Loading state if first load or needed
    // emit(FavoriteLoading());
    try {
      final response = await productRepo.getFavorites();
      debugPrint('🌟 Favorites Response: $response');
      if (response != null && response['data'] != null) {
        final List data = response['data'];
        favoriteIds = data
            .map((e) {
              // Handle case where product might be null or structure is different
              if (e['product'] != null && e['product']['id'] != null) {
                return e['product']['id'] as int;
              } else if (e['product_id'] != null) {
                return e['product_id'] as int;
              } else if (e['id'] != null) {
                // Fallback, though likely incorrect if it's the record ID
                return e['id'] as int;
              }
              return 0;
            })
            .where((id) => id != 0)
            .toSet();
        debugPrint('🌟 Parsed Favorite IDs: $favoriteIds');
      }
      emit(FavoriteLoaded(favoriteIds));
    } catch (e) {
      debugPrint('🌟 Error Getting Favorites: $e');
      // Even if error, emit loaded with what we have or empty to show UI
      emit(FavoriteLoaded(favoriteIds));
      // Optionally emit error for toast
    }
  }

  Future<void> addFavorite({required int productId}) async {
    // Optimistic update
    final isFav = favoriteIds.contains(productId);
    if (isFav) {
      favoriteIds.remove(productId);
    } else {
      favoriteIds.add(productId);
    }
    emit(FavoriteLoaded(favoriteIds));

    debugPrint(
      '🌟 Toggling Favorite for Product: $productId. Current status: $isFav',
    );

    try {
      if (isFav) {
        debugPrint('🌟 Calling removeFavorite API...');
        await productRepo.removeFavorite(productId: productId);
        debugPrint('🌟 removeFavorite API Success');
      } else {
        debugPrint('🌟 Calling addFavorite API...');
        await productRepo.addFavorite(productId: productId);
        debugPrint('🌟 addFavorite API Success');
      }
      // Success message if needed, but UI is already updated
      emit(FavoriteSuccess("Updated favorites successfully", favoriteIds));
    } catch (e) {
      debugPrint('🌟 Error Toggling Favorite: $e');
      // Revert on failure
      if (isFav) {
        favoriteIds.add(productId);
      } else {
        favoriteIds.remove(productId);
      }
      emit(FavoriteLoaded(favoriteIds));
      emit(FavoriteError(e.toString()));
    }
  }

  bool isFavorite(int productId) => favoriteIds.contains(productId);
}
