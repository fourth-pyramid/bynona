import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repos/orders_repo.dart';
import 'order_details_state.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this._ordersRepo) : super(OrderDetailsInitial());

  final OrdersRepo _ordersRepo;

  Future<void> getOrderDetails(int orderId) async {
    emit(OrderDetailsLoading());
    try {
      final orderDetails = await _ordersRepo.getOrderDetails(orderId);
      emit(OrderDetailsSuccess(orderDetails));
    } catch (e) {
      emit(OrderDetailsError(e.toString()));
    }
  }
}
