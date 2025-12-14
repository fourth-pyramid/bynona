part of 'favorite_cubit.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  FavoriteLoaded(this.favoriteIds, {this.favoriteProducts = const []});
  final Set<int> favoriteIds;
  final List<Product> favoriteProducts;
}

class FavoriteSuccess extends FavoriteState {
  FavoriteSuccess(
    this.message,
    this.favoriteIds, {
    this.favoriteProducts = const [],
  });
  final String message;
  final Set<int> favoriteIds;
  final List<Product> favoriteProducts;
}

class FavoriteError extends FavoriteState {
  FavoriteError(this.message);
  final String message;
}
