// ignore_for_file: avoid_dynamic_calls

import 'package:bynona/core/service/dio_helper.dart';
import 'package:bynona/features/profile/model/contact_model.dart';
import 'package:dartz/dartz.dart';

class ContactRepo {
  Future<Either<String, ContactModel>> getContactInfo() async {
    try {
      final response = await DioHelper.getData(url: 'contacts');

      if (response.data['success'] == true) {
        final data = response.data['data'] as List<dynamic>;
        if (data.isNotEmpty) {
          return Right(ContactModel.fromJson(data.first as Map<String, dynamic>));
        } else {
          return const Left('No contact information found');
        }
      } else {
        return Left((response.data['message'] ?? 'Unknown error').toString());
      }
    } on Exception catch (e) {
      if (e is CustomDioError) {
        return Left(e.message);
      }
      return Left(e.toString());
    }
  }
}
