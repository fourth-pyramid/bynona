import 'product.dart';

class CartResponse {
  CartResponse({required this.success, this.message, this.cart});

  factory CartResponse.fromJson(Map<String, dynamic> json) {
    // Handle empty cart response where data is an empty array
    if (json['data'] != null &&
        json['data'] is List &&
        (json['data'] as List).isEmpty) {
      return CartResponse(
        success: json['success'] as bool? ?? false,
        message: json['message'] as String?,
      );
    }

    return CartResponse(
      success: json['success'] as bool? ?? false,
      message: json['message'] as String?,
      cart: json['cart'] != null
          ? Cart.fromJson(json['cart'] as Map<String, dynamic>)
          : null,
    );
  }

  final bool success;
  final String? message;
  final Cart? cart;

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'cart': cart?.toJson(),
  };
}

class Cart {
  Cart({
    required this.id,
    required this.userId,
    required this.status,
    required this.total,
    required this.type,
    required this.items,
    this.createdAt,
    this.updatedAt,
  });

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
    id: json['id'] as int,
    userId: json['user_id'] as int,
    status: json['status'] as String? ?? 'active',
    total: (json['total'] as num?)?.toDouble() ?? 0.0,
    type: json['type'] as String? ?? 'retail',
    createdAt: json['created_at'] == null
        ? null
        : DateTime.parse(json['created_at'] as String),
    updatedAt: json['updated_at'] == null
        ? null
        : DateTime.parse(json['updated_at'] as String),
    items:
        (json['items'] as List<dynamic>?)
            ?.map((e) => CartItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
  );

  final int id;
  final int userId;
  final String status;
  final double total;
  final String type;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final List<CartItem> items;

  Map<String, dynamic> toJson() => {
    'id': id,
    'user_id': userId,
    'status': status,
    'total': total,
    'type': type,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'items': items.map((e) => e.toJson()).toList(),
  };
}

class CartItem extends Product {
  CartItem({
    required super.id,
    required super.name,
    required super.desc,
    required super.price,
    required super.imagePath,
    required super.imagesPath,
    required this.quantity,
    super.minQuantity,
    super.stock,
    super.createdAt,
    super.updatedAt,
    super.brandId,
    super.brand,
    super.categories,
    super.offers,
    super.properties,
  });

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final product = Product.fromJson(json);
    return CartItem(
      id: product.id,
      name: product.name,
      desc: product.desc,
      price: product.price,
      imagePath: product.imagePath,
      imagesPath: product.imagesPath,
      quantity: json['quantity'] as int? ?? 1,
      minQuantity: product.minQuantity,
      stock: product.stock,
      createdAt: product.createdAt,
      updatedAt: product.updatedAt,
      brandId: product.brandId,
      brand: product.brand,
      categories: product.categories,
      offers: product.offers,
      properties: product.properties,
    );
  }

  final int quantity;

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json['quantity'] = quantity;
    return json;
  }
}
