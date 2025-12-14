import 'brand.dart';
import 'category.dart';
import 'offer.dart';

class Product {
  Product({
    required this.id,
    required this.name,
    required this.desc,
    required this.price,
    required this.imagePath,
    required this.imagesPath,
    this.minQuantity,
    this.stock,
    this.createdAt,
    this.updatedAt,
    this.brandId,
    this.brand,
    this.categories,
    this.offers,
    this.properties,
  });

  factory Product.fromJson(Map<String, dynamic> json) => Product(
    id: json['id'] as int,
    minQuantity: json['min_quantity'] as int?,
    stock: json['stock'] as int?,
    createdAt: json['created_at'] == null
        ? null
        : DateTime.parse(json['created_at'] as String),
    updatedAt: json['updated_at'] == null
        ? null
        : DateTime.parse(json['updated_at'] as String),
    brandId: json['brand_id'] as int?,
    name: json['name'] as String? ?? '',
    desc: json['desc'] as String? ?? '',
    price: json['price']?.toString() ?? '0',
    imagePath: json['image_path'] as String? ?? '',
    imagesPath:
        (json['images_path'] as List<dynamic>?)
            ?.map((e) => e.toString())
            .toList() ??
        [],
    brand: json['brand'] == null
        ? null
        : Brand.fromJson(json['brand'] as Map<String, dynamic>),
    categories: (json['categories'] as List<dynamic>?)
        ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList(),
    offers: (json['offers'] as List<dynamic>?)
        ?.map((e) => Offer.fromJson(e as Map<String, dynamic>))
        .toList(),
    properties: json['properties'] == null
        ? null
        : Properties.fromJson(json['properties'] as Map<String, dynamic>),
  );

  final int id;
  final int? minQuantity;
  final int? stock;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? brandId;
  final String name;
  final String desc;
  final String price;
  final String imagePath;
  final List<String> imagesPath;
  final Brand? brand;
  final List<Category>? categories;
  final List<Offer>? offers;
  final Properties? properties;

  Map<String, dynamic> toJson() => {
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
    'brand': brand?.toJson(),
    'categories': categories?.map((e) => e.toJson()).toList(),
    'offers': offers?.map((e) => e.toJson()).toList(),
    'properties': properties?.toJson(),
  };
}

class Properties {
  Properties({required this.color});

  factory Properties.fromJson(Map<String, dynamic> json) => Properties(
    color:
        (json['color'] as List<dynamic>?)?.map((e) => e.toString()).toList() ??
        [],
  );
  final List<String> color;

  Map<String, dynamic> toJson() => {'color': color};
}
