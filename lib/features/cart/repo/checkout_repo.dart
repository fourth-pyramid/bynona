import '../../../core/service/checkout_service.dart';

class CheckoutRepo {
  CheckoutRepo({required this.service});
  final CheckoutService service;

  Future<void> checkout({
    required String userAddress,
    required String userName,
    required String userPhone,
    int? governorateId,
  }) async {
    await service.postCheckout(
      userAddress: userAddress,
      userName: userName,
      userPhone: userPhone,
      governorateId: governorateId,
    );
  }

  Future<String> getShippingFee({int? governorateId}) async {
    try {
      final response = await service.getShippingFee();
      // ignore: avoid_dynamic_calls
      final Map<String, dynamic> responseData =
          response.data as Map<String, dynamic>;
      final List data = responseData['data'] as List;

      if (governorateId != null) {
        // Try to find matching governorate
        final item =
            data.firstWhere(
                  (e) =>
                      (e as Map<String, dynamic>)['governorate_id'] ==
                      governorateId,
                  orElse: () => null,
                )
                as Map<String, dynamic>?;
        if (item != null) return item['shipping'].toString();
      }

      // Default to 0 if no governorateId provided or data is empty
      return '0';
    } catch (e) {
      rethrow;
    }
  }
}
