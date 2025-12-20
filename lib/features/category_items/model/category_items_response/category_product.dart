import '../../../../core/models/offer.dart';
import 'brand.dart';
import 'item_category.dart';

class CategoryProduct {
  CategoryProduct({
    this.id,
    this.minQuantity,
    this.stock,
    this.createdAt,
    this.updatedAt,
    this.brandId,
    this.name,
    this.desc,
    this.price,
    this.imagePath,
    this.imagesPath,
    this.brand,
    this.categories,
    this.offers,
  });

  factory CategoryProduct.fromJson(Map<String, dynamic> json) =>
      CategoryProduct(
        id: json['id'] as int?,
        minQuantity: json['min_quantity'] as int?,
        stock: json['stock'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        brandId: json['brand_id'] as int?,
        name: json['name'] as String?,
        desc: json['desc'] as String?,
        price: json['price'] as String?,
        imagePath: json['image_path'] as String?,
        imagesPath: (json['images_path'] as List<dynamic>?)
            ?.map((e) => e as String)
            .toList(),
        brand: json['brand'] == null
            ? null
            : Brand.fromJson(json['brand'] as Map<String, dynamic>),
        categories: (json['categories'] as List<dynamic>?)
            ?.map((e) => ItemCategory.fromJson(e as Map<String, dynamic>))
            .toList(),
        offers: (json['offers'] as List<dynamic>?)
            ?.map((e) => Offer.fromJson(e as Map<String, dynamic>))
            .toList(),
      );
  int? id;
  int? minQuantity;
  int? stock;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? brandId;
  String? name;
  String? desc;
  String? price;
  String? imagePath;
  List<String>? imagesPath;
  Brand? brand;
  List<ItemCategory>? categories;
  List<Offer>? offers;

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
  };
}
