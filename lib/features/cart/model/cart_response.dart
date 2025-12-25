import '../../product/model/product.dart';
import '../../../core/models/brand.dart';
import '../../../core/models/category.dart';
import '../../../core/models/offer.dart';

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
    this.status,
    required this.total,
    this.type,
    required this.items,
    this.createdAt,
    this.updatedAt,
  });

  Cart copyWith({
    int? id,
    int? userId,
    String? status,
    double? total,
    String? type,
    DateTime? createdAt,
    DateTime? updatedAt,
    List<CartItem>? items,
  }) {
    return Cart(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      status: status ?? this.status,
      total: total ?? this.total,
      type: type ?? this.type,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      items: items ?? this.items,
    );
  }

  factory Cart.fromJson(Map<String, dynamic> json) => Cart(
    id: json['id'] as int,
    userId: json['user_id'] as int,
    status: json['status'] as String?,
    total: (json['total'] as num?)?.toDouble() ?? 0.0,
    type: json['type'] as String?,
    createdAt: json['created_at'] == null
        ? null
        : DateTime.tryParse(json['created_at'] as String),
    updatedAt: json['updated_at'] == null
        ? null
        : DateTime.tryParse(json['updated_at'] as String),
    items:
        (json['items'] as List<dynamic>?)
            ?.map((e) => CartItem.fromJson(e as Map<String, dynamic>))
            .toList() ??
        [],
  );

  final int id;
  final int userId;
  final String? status;
  final double total;
  final String? type;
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
    this.productId,
    required super.name,
    required super.desc,
    required super.price,
    required super.imagePath,
    required super.imagesPath,
    required this.quantity,
    this.lineTotal,
    super.minQuantity,
    super.stock,
    super.createdAt,
    super.updatedAt,
    super.brandId,
    super.brand,
    super.categories,
    super.offers,
    super.properties,
    this.itemAttributes,
  });

  final int? productId;
  final int quantity;
  final double? lineTotal;
  final Map<String, String>? itemAttributes;

  CartItem copyWith({
    int? id,
    int? productId,
    String? name,
    String? desc,
    String? price,
    String? imagePath,
    List<String>? imagesPath,
    int? quantity,
    double? lineTotal,
    int? minQuantity,
    int? stock,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? brandId,
    Brand? brand,
    List<Category>? categories,
    List<Offer>? offers,
    Properties? properties,
    Map<String, String>? itemAttributes,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      name: name ?? this.name,
      desc: desc ?? this.desc,
      price: price ?? this.price,
      imagePath: imagePath ?? this.imagePath,
      imagesPath: imagesPath ?? this.imagesPath,
      quantity: quantity ?? this.quantity,
      lineTotal: lineTotal ?? this.lineTotal,
      minQuantity: minQuantity ?? this.minQuantity,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      brandId: brandId ?? this.brandId,
      brand: brand ?? this.brand,
      categories: categories ?? this.categories,
      offers: offers ?? this.offers,
      properties: properties ?? this.properties,
      itemAttributes: itemAttributes ?? this.itemAttributes,
    );
  }

  factory CartItem.fromJson(Map<String, dynamic> json) {
    final product = Product.fromJson(json);
    return CartItem(
      id: product.id,
      productId: json['product_id'] as int?,
      name: product.name,
      desc: product.desc,
      price: product.price,
      imagePath: product.imagePath,
      imagesPath: product.imagesPath,
      quantity: json['quantity'] as int? ?? 1,
      lineTotal: (json['line_total'] as num?)?.toDouble(),
      minQuantity: product.minQuantity,
      stock: product.stock,
      createdAt: product.createdAt,
      updatedAt: product.updatedAt,
      brandId: product.brandId,
      brand: product.brand,
      categories: product.categories,
      offers: product.offers,
      properties: product.properties,
      itemAttributes: json['attributes'] is Map<String, dynamic>
          ? Map<String, String>.from(
              (json['attributes'] as Map<String, dynamic>).map(
                (k, v) => MapEntry(k, v.toString()),
              ),
            )
          : null,
    );
  }

  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson();
    json['product_id'] = productId;
    json['quantity'] = quantity;
    json['line_total'] = lineTotal;
    json['attributes'] = itemAttributes;
    return json;
  }
}
