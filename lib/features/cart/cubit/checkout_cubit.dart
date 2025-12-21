import 'package:flutter_bloc/flutter_bloc.dart';
import '../repo/checkout_repo.dart';

part 'checkout_state.dart';

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this.checkoutRepo) : super(CheckoutInitial());

  final CheckoutRepo checkoutRepo;

  Future<void> checkout({
    required String userAddress,
    required String userName,
    required String userPhone,
  }) async {
    emit(CheckoutLoading());
    try {
      await checkoutRepo.checkout(
        userAddress: userAddress,
        userName: userName,
        userPhone: userPhone,
      );
      emit(CheckoutSuccess());
    } catch (e) {
      emit(CheckoutError(e.toString()));
    }
  }

  Future<void> getShippingFee() async {
    emit(ShippingFeeLoading());
    try {
      final shippingFee = await checkoutRepo.getShippingFee();
      emit(ShippingFeeSuccess(shippingFee));
    } catch (e) {
      emit(ShippingFeeError(e.toString()));
    }
  }
}
