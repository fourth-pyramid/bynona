import 'package:bynona/core/service/dio_helper.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class SearchService {
  Future<Response<dynamic>> getSearchProducts({
    required String searchText,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await DioHelper.getData(
        url: 'search',
        query: {'search': searchText, 'page': page, 'per_page': perPage},
      );

      return response;
    } catch (e) {
      debugPrint('❌ Search Service Error: $e');
      rethrow;
    }
  }
}
