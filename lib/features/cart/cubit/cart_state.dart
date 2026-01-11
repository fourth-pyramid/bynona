part of 'cart_cubit.dart';

sealed class CartState extends Equatable {}

final class CartInitial extends CartState {
  @override
  List<Object?> get props => [];
}

final class CartLoading extends CartState {
  @override
  List<Object?> get props => [];
}

final class CartLoaded extends CartState {
  CartLoaded(this.cart);
  final Cart? cart;

  @override
  List<Object?> get props => [cart];
}

final class CartError extends CartState {
  CartError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

enum CartSuccessType { added, removed, updated }

final class CartSuccess extends CartState {
  CartSuccess(this.type, this.cart);
  final CartSuccessType type;
  final Cart? cart;

  @override
  List<Object?> get props => [type, cart];
}
