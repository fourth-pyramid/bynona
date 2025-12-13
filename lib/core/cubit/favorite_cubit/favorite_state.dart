part of 'favorite_cubit.dart';

abstract class FavoriteState {}

class FavoriteInitial extends FavoriteState {}

class FavoriteLoading extends FavoriteState {}

class FavoriteLoaded extends FavoriteState {
  FavoriteLoaded(this.favoriteIds);
  final Set<int> favoriteIds;
}

class FavoriteSuccess extends FavoriteState {
  FavoriteSuccess(this.message, this.favoriteIds);
  final String message;
  final Set<int> favoriteIds;
}

class FavoriteError extends FavoriteState {
  FavoriteError(this.message);
  final String message;
}
