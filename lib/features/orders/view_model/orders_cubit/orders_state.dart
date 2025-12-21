import '../../../../../core/models/order_model.dart';

abstract class OrdersState {}

class OrdersInitial extends OrdersState {}

class OrdersLoading extends OrdersState {}

class OrdersSuccess extends OrdersState {
  OrdersSuccess(this.orders);
  final List<OrderModel> orders;
}

class OrdersError extends OrdersState {
  OrdersError(this.message);
  final String message;
}
