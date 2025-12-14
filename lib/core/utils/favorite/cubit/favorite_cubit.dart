// ignore_for_file: avoid_dynamic_calls

import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/favorite_repo.dart';
import '../../../models/product.dart';

part 'favorite_state.dart';

class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit(this.favoriteRepo) : super(FavoriteInitial()) {
    // getFavorites();
  }
  final FavoriteRepo favoriteRepo;
  Set<int> favoriteIds = {};
  List<Product> favoriteProducts = [];
  String successMessage = "";

  Future<void> getFavorites() async {
    try {
      final response = await favoriteRepo.getFavorites();
      if (response != null && response['data'] != null) {
        final List data = response['data'];
        favoriteIds.clear();
        favoriteProducts.clear();

        for (var e in data) {
          Map<String, dynamic>? productData;
          int? id;

          if (e['product'] != null && e['product']['id'] != null) {
            productData = e['product'];
            id = e['product']['id'];
          } else if (e['product_id'] != null) {
            id = e['product_id'];
            if (e['product'] != null) {
              productData = e['product'];
            } else {}
          } else if (e['id'] != null) {
            id = e['id'];
            productData = e;
          }

          if (id != null && id != 0) {
            favoriteIds.add(id);
          }

          if (productData != null) {
            try {
              favoriteProducts.add(Product.fromJson(productData));
            } catch (e) {
              // Handle parsing error for individual item if needed
            }
          }
        }
      }
      emit(FavoriteLoaded(favoriteIds, favoriteProducts: favoriteProducts));
    } catch (e) {
      emit(FavoriteLoaded(favoriteIds, favoriteProducts: favoriteProducts));
    }
  }

  Future<void> addFavorite({required int productId, Product? product}) async {
    final isFav = favoriteIds.contains(productId);

    if (isFav) {
      favoriteIds.remove(productId);
      favoriteProducts.removeWhere((p) => p.id == productId);
      successMessage = 'تم إزالة المنتج من المفضلة';
    } else {
      favoriteIds.add(productId);
      if (product != null) {
        favoriteProducts.add(product);
      }
      successMessage = 'تم إضافة المنتج إلى المفضلة';
    }

    emit(FavoriteLoaded(favoriteIds, favoriteProducts: favoriteProducts));

    try {
      if (isFav) {
        await favoriteRepo.removeFavorite(productId: productId);
      } else {
        await favoriteRepo.addFavorite(productId: productId);
      }
      emit(
        FavoriteSuccess(
          successMessage,
          favoriteIds,
          favoriteProducts: favoriteProducts,
        ),
      );
    } catch (e) {
      if (isFav) {
        favoriteIds.add(productId);
        if (product != null) {
          favoriteProducts.add(product);
        }
      } else {
        favoriteIds.remove(productId);
        favoriteProducts.removeWhere((p) => p.id == productId);
      }
      emit(FavoriteLoaded(favoriteIds, favoriteProducts: favoriteProducts));
      emit(FavoriteError(e.toString()));
    }
  }

  bool isFavorite(int productId) => favoriteIds.contains(productId);

  void reset() {
    favoriteIds.clear();
    favoriteProducts.clear();
    emit(FavoriteInitial());
  }
}
