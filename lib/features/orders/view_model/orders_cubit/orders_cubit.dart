import 'package:flutter_bloc/flutter_bloc.dart';
import '../../model/order_model.dart';
import '../../repos/orders_repo.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._ordersRepo) : super(const OrdersState());
  final OrdersRepo _ordersRepo;

  List<OrderModel> _allOrders = [];

  Future<void> getOrders() async {
    emit(state.copyWith(status: OrdersStatus.loading));
    try {
      _allOrders = await _ordersRepo.getOrders();
      emit(state.copyWith(status: OrdersStatus.success, orders: _allOrders));
    } catch (e) {
      emit(
        state.copyWith(
          status: OrdersStatus.failure,
          errorMessage: e.toString(),
        ),
      );
    }
  }

  void updateSearchQuery(String query) {
    if (query.isEmpty) {
      emit(state.copyWith(orders: _allOrders));
    } else {
      final filteredOrders = _allOrders
          .where(
            (order) =>
                order.orderNumber.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      emit(state.copyWith(orders: filteredOrders));
    }
  }
}
