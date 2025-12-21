import '../../../core/service/checkout_service.dart';

class CheckoutRepo {
  CheckoutRepo({required this.service});
  final CheckoutService service;

  Future<void> checkout({
    required String userAddress,
    required String userName,
    required String userPhone,
  }) async {
    await service.postCheckout(
      userAddress: userAddress,
      userName: userName,
      userPhone: userPhone,
    );
  }

  Future<String> getShippingFee() async {
    try {
      final response = await service.getShippingFee();
      // ignore: avoid_dynamic_calls
      return response.data['data'][0]['shipping'];
    } catch (e) {
      rethrow;
    }
  }
}
