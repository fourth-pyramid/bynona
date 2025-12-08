import 'package:flutter/material.dart';

import '../../../../core/service/dio_helper.dart';
import '../model/all_products_model.dart';

class AllProductsService {
  /// Get all products with pagination
  Future<AllProductsResponse> getProducts({
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final response = await DioHelper.getData(
        url: "products?page=$page&per_page=$perPage",
      );

      final allProducts = AllProductsResponse.fromMap(response.data);

      // Print كل IDs
      for (var product in allProducts.data) {
        debugPrint("Product ID: ${product.id}");
      }

      return allProducts;
    } catch (e) {
      rethrow;
    }
  }
}
