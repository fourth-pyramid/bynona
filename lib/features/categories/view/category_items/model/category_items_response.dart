import 'dart:convert';

import 'category_items_data.dart';

class CategoryItemsResponse {
  CategoryItemsResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory CategoryItemsResponse.fromJson(String source) =>
      CategoryItemsResponse.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  factory CategoryItemsResponse.fromMap(Map<String, dynamic> map) {
    // Handle both cases: data as Map (with pagination) or data as List (empty)
    final dataField = map['data'];

    CategoryItemsData data;
    if (dataField is List) {
      // Empty list case - create default pagination data
      data = CategoryItemsData(
        currentPage: 1,
        data: [],
        firstPageUrl: '',
        from: 0,
        lastPage: 1,
        lastPageUrl: '',
        links: [],
        path: '',
        perPage: 20,
        to: 0,
        total: 0,
      );
    } else if (dataField is Map<String, dynamic>) {
      // Normal case with pagination
      data = CategoryItemsData.fromMap(dataField);
    } else {
      throw Exception('Unexpected data type: ${dataField.runtimeType}');
    }

    return CategoryItemsResponse(
      success: map['success'] as bool,
      message: map['message'] as String,
      data: data,
    );
  }

  final bool success;
  final String message;
  final CategoryItemsData data;

  Map<String, dynamic> toMap() => {
    'success': success,
    'message': message,
    'data': data.toMap(),
  };

  String toJson() => json.encode(toMap());
}
