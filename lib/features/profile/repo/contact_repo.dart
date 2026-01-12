// ignore_for_file: avoid_dynamic_calls

import 'package:dartz/dartz.dart';
import '../../../core/service/dio_helper.dart';
import '../model/contact_model.dart';

class ContactRepo {
  Future<Either<String, ContactModel>> getContactInfo() async {
    try {
      final response = await DioHelper.getData(url: 'contacts');

      if (response.data['success'] == true) {
        final List data = response.data['data'];
        if (data.isNotEmpty) {
          return Right(ContactModel.fromJson(data.first));
        } else {
          return const Left('No contact information found');
        }
      } else {
        return Left(response.data['message'] ?? 'Unknown error');
      }
    } catch (e) {
      if (e is CustomDioError) {
        return Left(e.message);
      }
      return Left(e.toString());
    }
  }
}
