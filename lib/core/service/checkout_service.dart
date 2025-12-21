import 'package:dio/dio.dart';
import 'dio_helper.dart';

class CheckoutService {
  Future<Response> postCheckout({
    required String userAddress,
    required String userName,
    required String userPhone,
  }) async {
    try {
      return await DioHelper.postData(
        url: 'checkouts',
        data: {
          'user_address': userAddress,
          'user_name': userName,
          'user_phone': userPhone,
        },
      );
    } catch (e) {
      rethrow;
    }
  }

  Future<Response> getShippingFee() async {
    try {
      return await DioHelper.getData(url: 'shippings');
    } catch (e) {
      rethrow;
    }
  }
}
