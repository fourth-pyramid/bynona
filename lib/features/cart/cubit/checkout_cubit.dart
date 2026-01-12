import 'package:equatable/equatable.dart';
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
    int? governorateId,
  }) async {
    emit(CheckoutLoading());
    try {
      final message = await checkoutRepo.checkout(
        userAddress: userAddress,
        userName: userName,
        userPhone: userPhone,
        governorateId: governorateId,
      );
      emit(CheckoutSuccess(message: message));
    } catch (e) {
      emit(CheckoutError(e.toString().replaceAll('Exception: ', '')));
    }
  }

  Future<void> getShippingFee({int? governorateId}) async {
    emit(ShippingFeeLoading());
    try {
      final result = await checkoutRepo.getShippingFee(
        governorateId: governorateId,
      );
      emit(ShippingFeeSuccess(result));
    } catch (e) {
      emit(ShippingFeeError(e.toString()));
    }
  }
}
