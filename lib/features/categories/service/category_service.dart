// ignore_for_file: avoid_dynamic_calls

import 'package:flutter/rendering.dart';

import '../../../core/service/dio_helper.dart';
import '../model/category_model.dart';

class CategoryService {
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await DioHelper.getData(url: 'categories');

      if (response.data['success'] == true) {
        final data = response.data['data'];

        if (data is List) {
          return data.map((e) => CategoryModel.fromJson(e)).toList();
        }
      }

      return [];
    } catch (e) {
      debugPrint('CategoryService Error: $e');
      rethrow;
    }
  }
}
