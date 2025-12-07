import 'dart:convert';

import 'brand.dart';
import 'offer.dart';
import 'product_category.dart';

class Product {
  Product({
    required this.id,
    required this.minQuantity,
    required this.stock,
    required this.brandId,
    required this.name,
    required this.desc,
    required this.price,
    required this.imagePath,
    required this.imagesPath,
    required this.brand,
    required this.categories,
    required this.offers,
    this.createdAt,
    this.updatedAt,
  });

  factory Product.fromMap(Map<String, dynamic> map) {
    DateTime? tryParseDate(String? s) {
      if (s == null) return null;
      try {
        return DateTime.parse(s);
      } catch (_) {
        return null;
      }
    }

    return Product(
      id: map['id'] as int,
      minQuantity: map['min_quantity'] as int,
      stock: map['stock'] as int,
      createdAt: tryParseDate(map['created_at'] as String?),
      updatedAt: tryParseDate(map['updated_at'] as String?),
      brandId: map['brand_id'] as int,
      name: map['name'] as String,
      desc: map['desc'] as String,
      price: map['price'].toString(),
      imagePath: map['image_path'] as String,
      imagesPath: (map['images_path'] as List<dynamic>)
          .map((e) => e.toString())
          .toList(),
      brand: Brand.fromMap(map['brand'] as Map<String, dynamic>),
      categories: (map['categories'] as List<dynamic>)
          .map((e) => ProductCategory.fromMap(e as Map<String, dynamic>))
          .toList(),
      offers: (map['offers'] as List<dynamic>)
          .map((e) => Offer.fromMap(e as Map<String, dynamic>))
          .toList(),
    );
  }

  final int id;
  final int minQuantity;
  final int stock;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int brandId;
  final String name;
  final String desc;
  final String price;
  final String imagePath;
  final List<String> imagesPath;
  final Brand brand;
  final List<ProductCategory> categories;
  final List<Offer> offers;

  Map<String, dynamic> toMap() => {
    'id': id,
    'min_quantity': minQuantity,
    'stock': stock,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'brand_id': brandId,
    'name': name,
    'desc': desc,
    'price': price,
    'image_path': imagePath,
    'images_path': imagesPath,
    'brand': brand.toMap(),
    'categories': categories.map((c) => c.toMap()).toList(),
    'offers': offers.map((o) => o.toMap()).toList(),
  };

  String toJson() => json.encode(toMap());

  Product copyWith({
    int? id,
    int? minQuantity,
    int? stock,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? brandId,
    String? name,
    String? desc,
    String? price,
    String? imagePath,
    List<String>? imagesPath,
    Brand? brand,
    List<ProductCategory>? categories,
    List<Offer>? offers,
  }) => Product(
    id: id ?? this.id,
    minQuantity: minQuantity ?? this.minQuantity,
    stock: stock ?? this.stock,
    createdAt: createdAt ?? this.createdAt,
    updatedAt: updatedAt ?? this.updatedAt,
    brandId: brandId ?? this.brandId,
    name: name ?? this.name,
    desc: desc ?? this.desc,
    price: price ?? this.price,
    imagePath: imagePath ?? this.imagePath,
    imagesPath: imagesPath ?? this.imagesPath,
    brand: brand ?? this.brand,
    categories: categories ?? this.categories,
    offers: offers ?? this.offers,
  );
}
