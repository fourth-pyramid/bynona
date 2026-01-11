part of 'checkout_cubit.dart';

abstract class CheckoutState extends Equatable {}

class CheckoutInitial extends CheckoutState {
  @override
  List<Object?> get props => [];
}

class CheckoutLoading extends CheckoutState {
  @override
  List<Object?> get props => [];
}

class CheckoutSuccess extends CheckoutState {
  CheckoutSuccess({required this.message});
  final String message;

  @override
  List<Object?> get props => [message];
}

class CheckoutError extends CheckoutState {
  CheckoutError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class ShippingFeeLoading extends CheckoutState {
  @override
  List<Object?> get props => [];
}

class ShippingFeeSuccess extends CheckoutState {
  ShippingFeeSuccess(this.shippingFee);
  final String shippingFee;

  @override
  List<Object?> get props => [shippingFee];
}

class ShippingFeeError extends CheckoutState {
  ShippingFeeError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}
