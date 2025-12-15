import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../../../../core/service/dio_helper.dart';

class SearchService {
  Future<Response> getSearchProducts({required String searchText}) async {
    try {
      final response = await DioHelper.getData(
        url: 'search',
        query: {'search': searchText},
      );

      return response;
    } catch (e) {
      debugPrint('❌ Search Service Error: $e');
      rethrow;
    }
  }
}
