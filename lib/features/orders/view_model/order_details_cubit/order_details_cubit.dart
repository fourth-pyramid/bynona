import 'package:bynona/features/orders/repos/orders_repo.dart';
import 'package:bynona/features/orders/view_model/order_details_cubit/order_details_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OrderDetailsCubit extends Cubit<OrderDetailsState> {
  OrderDetailsCubit(this._ordersRepo) : super(const OrderDetailsState());

  final OrdersRepo _ordersRepo;

  Future<void> getOrderDetails(int orderId) async {
    emit(state.copyWith(status: OrderDetailsStatus.loading));
    try {
      final orderDetails = await _ordersRepo.getOrderDetails(orderId);
      emit(
        state.copyWith(
          status: OrderDetailsStatus.success,
          orderDetails: orderDetails,
        ),
      );
    } on Object catch (e) {
      emit(
        state.copyWith(
          status: OrderDetailsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
