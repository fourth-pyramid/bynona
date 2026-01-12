import 'category_items_response/brand.dart';

/// Represents a single attribute value with its ID and display value
class AttributeValue {
  AttributeValue({required this.id, required this.value});

  factory AttributeValue.fromJson(Map<String, dynamic> json) =>
      AttributeValue(id: json['id'] as int, value: json['value'] as String);

  final int id;
  final String value;

  Map<String, dynamic> toJson() => {'id': id, 'value': value};

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is AttributeValue &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}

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
}

class AttributeResponseData {
  AttributeResponseData({
    required this.attributes,
    required this.brands,
    required this.minPrice,
    required this.maxPrice,
  });

  factory AttributeResponseData.fromJson(Map<String, dynamic> json) =>
      AttributeResponseData(
        attributes: (json['attributes'] as List<dynamic>)
            .map((e) => AttributeData.fromJson(e as Map<String, dynamic>))
            .toList(),
        brands: (json['brands'] as List<dynamic>)
            .map((e) => Brand.fromJson(e as Map<String, dynamic>))
            .toList(),
        minPrice: json['min_price'] as String,
        maxPrice: json['max_price'] as String,
      );

  final List<AttributeData> attributes;
  final List<Brand> brands;
  final String minPrice;
  final String maxPrice;

  Map<String, dynamic> toJson() => {
    'attributes': attributes.map((e) => e.toJson()).toList(),
    'brands': brands.map((e) => e.toJson()).toList(),
    'min_price': minPrice,
    'max_price': maxPrice,
  };
}

class AttributeData {
  AttributeData({required this.key, required this.values});

  factory AttributeData.fromJson(Map<String, dynamic> json) => AttributeData(
    key: json['key'] as String,
    values: (json['values'] as List<dynamic>)
        .map((e) => AttributeValue.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  final String key;
  final List<AttributeValue> values;

  Map<String, dynamic> toJson() => {
    'key': key,
    'values': values.map((e) => e.toJson()).toList(),
  };
}
