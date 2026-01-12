import 'package:flutter_bloc/flutter_bloc.dart';
import '../../repos/orders_repo.dart';
import 'order_details_state.dart';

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
    } catch (e) {
      emit(
        state.copyWith(
          status: OrderDetailsStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }
}
