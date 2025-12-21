part of 'checkout_cubit.dart';

abstract class CheckoutState {}

class CheckoutInitial extends CheckoutState {}

class CheckoutLoading extends CheckoutState {}

class CheckoutSuccess extends CheckoutState {}

class CheckoutError extends CheckoutState {
  CheckoutError(this.message);
  final String message;
}

class ShippingFeeLoading extends CheckoutState {}

class ShippingFeeSuccess extends CheckoutState {
  ShippingFeeSuccess(this.shippingFee);
  final String shippingFee;
}

class ShippingFeeError extends CheckoutState {
  ShippingFeeError(this.message);
  final String message;
}
