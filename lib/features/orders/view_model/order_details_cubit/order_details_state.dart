import '../../../../../core/models/order_details_model.dart';

abstract class OrderDetailsState {}

class OrderDetailsInitial extends OrderDetailsState {}

class OrderDetailsLoading extends OrderDetailsState {}

class OrderDetailsSuccess extends OrderDetailsState {
  OrderDetailsSuccess(this.orderDetails);
  final OrderDetailsData orderDetails;
}

class OrderDetailsError extends OrderDetailsState {
  OrderDetailsError(this.message);
  final String message;
}
