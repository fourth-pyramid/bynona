class ProductModel {
  ProductModel({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) => ProductModel(
    success: json['success'] as bool,
    message: json['message'] as String,
    data: ProductData.fromJson(json['data'] as Map<String, dynamic>),
  );
  final bool success;
  final String message;
  final ProductData data;

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.toJson(),
  };
}

class ProductData {
  ProductData({
    required this.id,
    required this.minQuantity,
    required this.stock,
    required this.createdAt,
    required this.updatedAt,
    required this.brandId,
    required this.name,
    required this.desc,
    required this.price,
    required this.imagePath,
    required this.imagesPath,
    required this.properties,
    required this.brand,
    required this.categories,
    required this.offers,
  });

  factory ProductData.fromJson(Map<String, dynamic> json) => ProductData(
    id: json['id'] as int,
    minQuantity: json['min_quantity'] as int,
    stock: json['stock'] as int,
    createdAt: json['created_at'] as String,
    updatedAt: json['updated_at'] as String,
    brandId: json['brand_id'] as int,
    name: json['name'] as String,
    desc: json['desc'] as String,
    price: json['price'] as String,
    imagePath: json['image_path'] as String,
    imagesPath: List<String>.from(json['images_path'] as List<dynamic>),
    properties: Properties.fromJson(json['properties'] as Map<String, dynamic>),
    brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => Category.fromJson(e as Map<String, dynamic>))
        .toList(),
    offers: (json['offers'] as List<dynamic>)
        .map((e) => Offer.fromJson(e as Map<String, dynamic>))
        .toList(),
  );
  final int id;
  final int minQuantity;
  final int stock;
  final String createdAt;
  final String updatedAt;
  final int brandId;
  final String name;
  final String desc;
  final String price;
  final String imagePath;
  final List<String> imagesPath;
  final Properties properties;
  final Brand brand;
  final List<Category> categories;
  final List<Offer> offers;

  Map<String, dynamic> toJson() => {
    'id': id,
    'min_quantity': minQuantity,
    'stock': stock,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'brand_id': brandId,
    'name': name,
    'desc': desc,
    'price': price,
    'image_path': imagePath,
    'images_path': imagesPath,
    'properties': properties.toJson(),
    'brand': brand.toJson(),
    'categories': categories.map((e) => e.toJson()).toList(),
    'offers': offers.map((e) => e.toJson()).toList(),
  };
}

class Properties {
  Properties({required this.color});

  factory Properties.fromJson(Map<String, dynamic> json) =>
      Properties(color: List<String>.from(json['color'] as List<dynamic>));
  final List<String> color;

  Map<String, dynamic> toJson() => {'color': color};
}

class Brand {
  Brand({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    required this.imagePath,
  });

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json['id'] as int,
    createdAt: json['created_at'] as String,
    updatedAt: json['updated_at'] as String,
    name: json['name'] as String,
    imagePath: json['image_path'] as String,
  );
  final int id;
  final String createdAt;
  final String updatedAt;
  final String name;
  final String imagePath;

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'name': name,
    'image_path': imagePath,
  };
}

class Category {
  Category({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.sortOrder,
    required this.name,
    required this.imagePath,
    // required this.pivot,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int,
    createdAt: json['created_at'] as String,
    updatedAt: json['updated_at'] as String,
    sortOrder: json['sort_order'] as int,
    name: json['name'] as String,
    imagePath: json['image_path'] as String,
    // pivot: CategoryPivot.fromJson(json['pivot'] as Map<String, dynamic>),
  );
  final int id;
  final String createdAt;
  final String updatedAt;
  final int sortOrder;
  final String name;
  final String imagePath;

  // CategoryPivot pivot;

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'sort_order': sortOrder,
    'name': name,
    'image_path': imagePath,
    // 'pivot': pivot.toJson(),
  };
}

// class CategoryPivot {
//   CategoryPivot({required this.productId, required this.categoryId});

//   factory CategoryPivot.fromJson(Map<String, dynamic> json) => CategoryPivot(
//     productId: json['product_id'] as int,
//     categoryId: json['category_id'] as int,
//   );
//   final int productId;
//   final int categoryId;

//   Map<String, dynamic> toJson() => {
//     'product_id': productId,
//     'category_id': categoryId,
//   };
// }

class Offer {
  Offer({
    required this.id,
    required this.start,
    required this.end,
    required this.productId,
    required this.createdAt,
    required this.updatedAt,
    required this.title,
    required this.desc,
    required this.disscountPrice,
  });

  factory Offer.fromJson(Map<String, dynamic> json) => Offer(
    id: json['id'] as int,
    start: json['start'] as String,
    end: json['end'] as String,
    productId: json['product_id'] as int,
    createdAt: json['created_at'] as String,
    updatedAt: json['updated_at'] as String,
    title: json['title'] as String,
    desc: json['desc'] as String,
    disscountPrice: (json['disscount_price'] as num).toDouble(),
  );
  final int id;
  final String start;
  final String end;
  final int productId;
  final String createdAt;
  final String updatedAt;
  final String title;
  final String desc;
  final double disscountPrice;

  Map<String, dynamic> toJson() => {
    'id': id,
    'start': start,
    'end': end,
    'product_id': productId,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'title': title,
    'desc': desc,
    'disscount_price': disscountPrice,
  };
}
