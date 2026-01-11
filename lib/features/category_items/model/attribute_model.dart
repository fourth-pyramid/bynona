import 'category_items_response/brand.dart';

class AttributeResponse {
  AttributeResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory AttributeResponse.fromJson(Map<String, dynamic> json) =>
      AttributeResponse(
        success: json['success'] as bool,
        message: json['message'] as String,
        data: AttributeResponseData.fromJson(
          json['data'] as Map<String, dynamic>,
        ),
      );

  final bool success;
  final String message;
  final AttributeResponseData data;

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.toJson(),
  };

  /// Helper to convert list of attributes to a map for the UI
  Map<String, List<String>> toMap() => data.toMap();
}

class AttributeResponseData {
  AttributeResponseData({required this.attributes, required this.brands});

  factory AttributeResponseData.fromJson(Map<String, dynamic> json) =>
      AttributeResponseData(
        attributes: (json['attributes'] as List<dynamic>)
            .map((e) => AttributeData.fromJson(e as Map<String, dynamic>))
            .toList(),
        brands: (json['brands'] as List<dynamic>)
            .map((e) => Brand.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  final List<AttributeData> attributes;
  final List<Brand> brands;

  Map<String, dynamic> toJson() => {
    'attributes': attributes.map((e) => e.toJson()).toList(),
    'brands': brands.map((e) => e.toJson()).toList(),
  };

  Map<String, List<String>> toMap() {
    final Map<String, List<String>> map = {};

    // Convert to map
    for (final attr in attributes) {
      map[attr.key] = attr.value;
    }

    // Return a sorted map by keys (but keeping 'Color' or 'اللون' at the top)
    final sortedKeys = map.keys.toList()
      ..sort((a, b) {
        final aKey = a.trim().toLowerCase();
        final bKey = b.trim().toLowerCase();
        final isAColor = aKey == 'color' || aKey == 'اللون';
        final isBColor = bKey == 'color' || bKey == 'اللون';

        if (isAColor && !isBColor) return -1;
        if (!isAColor && isBColor) return 1;
        return 0; // Maintain original order for others or sort alphabetically
      });

    final Map<String, List<String>> sortedMap = {};
    for (final key in sortedKeys) {
      sortedMap[key] = map[key]!;
    }

    return sortedMap;
  }
}

class AttributeData {
  AttributeData({required this.key, required this.value});

  factory AttributeData.fromJson(Map<String, dynamic> json) => AttributeData(
    key: json['key'] as String,
    value: List<String>.from((json['value'] ?? []) as List),
  );

  final String key;
  final List<String> value;

  Map<String, dynamic> toJson() => {'key': key, 'value': value};
}
