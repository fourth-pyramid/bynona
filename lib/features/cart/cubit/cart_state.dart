part of 'cart_cubit.dart';

sealed class CartState {}

final class CartInitial extends CartState {}

final class CartLoading extends CartState {}

final class CartLoaded extends CartState {
  CartLoaded(this.cart);
  final Cart? cart;
}

final class CartError extends CartState {
  CartError(this.message);
  final String message;
}

enum CartSuccessType { added, removed, updated }

final class CartSuccess extends CartState {
  CartSuccess(this.type, this.cart);
  final CartSuccessType type;
  final Cart? cart;
}
