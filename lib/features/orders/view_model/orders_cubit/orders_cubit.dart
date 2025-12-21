import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/models/order_model.dart';
import '../../repos/orders_repo.dart';
import 'orders_state.dart';

class OrdersCubit extends Cubit<OrdersState> {
  OrdersCubit(this._ordersRepo) : super(OrdersInitial());
  final OrdersRepo _ordersRepo;

  List<OrderModel> _allOrders = [];

  Future<void> getOrders() async {
    emit(OrdersLoading());
    try {
      _allOrders = await _ordersRepo.getOrders();
      emit(OrdersSuccess(_allOrders));
    } catch (e) {
      emit(OrdersError(e.toString()));
    }
  }

  void updateSearchQuery(String query) {
    if (query.isEmpty) {
      emit(OrdersSuccess(_allOrders));
    } else {
      final filteredOrders = _allOrders
          .where(
            (order) =>
                order.orderNumber.toLowerCase().contains(query.toLowerCase()),
          )
          .toList();
      emit(OrdersSuccess(filteredOrders));
    }
  }
}
