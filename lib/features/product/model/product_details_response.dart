class ProductDetailsResponse {
  ProductDetailsResponse({
    required this.success,
    required this.message,
    required this.data,
  });

  factory ProductDetailsResponse.fromJson(Map<String, dynamic> json) =>
      ProductDetailsResponse(
        success: json['success'] as bool,
        message: json['message'] as String,
        data: ProductDetail.fromJson(json['data'] as Map<String, dynamic>),
      );

  final bool success;
  final String message;
  final ProductDetail data;

  Map<String, dynamic> toJson() => {
    'success': success,
    'message': message,
    'data': data.toJson(),
  };
}

class ProductDetail {
  ProductDetail({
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
    required this.reviews,
  });

  factory ProductDetail.fromJson(Map<String, dynamic> json) => ProductDetail(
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
    imagesPath: List<String>.from((json['images_path'] ?? const []) as List),
    properties: ProductAttributes.fromJson(
      json['properties'] as Map<String, dynamic>,
    ),
    brand: Brand.fromJson(json['brand'] as Map<String, dynamic>),
    categories: (json['categories'] as List<dynamic>)
        .map((e) => ProductCategory.fromJson(e as Map<String, dynamic>))
        .toList(),
    offers: (json['offers'] as List<dynamic>)
        .map((e) => ProductOffer.fromJson(e as Map<String, dynamic>))
        .toList(),
    reviews: (json['reviews'] as List<dynamic>? ?? [])
        .map((e) => ProductReview.fromJson(e as Map<String, dynamic>))
        .toList(),
  );

  double get averageRating {
    if (reviews.isEmpty) return 0.0;

    final total = reviews.fold<double>(0, (sum, review) => sum + review.rate);

    return total / reviews.length;
  }

  int get reviewsCount => reviews.length;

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
  final ProductAttributes properties;
  final Brand brand;
  final List<ProductCategory> categories;
  final List<ProductOffer> offers;
  final List<ProductReview> reviews;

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
    'reviews': reviews.map((e) => e.toJson()).toList(),
  };
}

class ProductAttributes {
  ProductAttributes({required this.color});

  factory ProductAttributes.fromJson(Map<String, dynamic> json) =>
      ProductAttributes(color: List<String>.from(json['color'] ?? const []));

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

class ProductCategory {
  ProductCategory({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.sortOrder,
    required this.name,
    required this.imagePath,
  });

  factory ProductCategory.fromJson(Map<String, dynamic> json) =>
      ProductCategory(
        id: json['id'] as int,
        createdAt: json['created_at'] as String,
        updatedAt: json['updated_at'] as String,
        sortOrder: json['sort_order'] as int,
        name: json['name'] as String,
        imagePath: json['image_path'] as String,
      );

  final int id;
  final String createdAt;
  final String updatedAt;
  final int sortOrder;
  final String name;
  final String imagePath;

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt,
    'updated_at': updatedAt,
    'sort_order': sortOrder,
    'name': name,
    'image_path': imagePath,
  };
}

class ProductOffer {
  ProductOffer({
    required this.id,
    required this.start,
    required this.end,
    required this.productId,
    required this.createdAt,
    required this.updatedAt,
    // required this.title,
    // required this.desc,
    required this.disscountPrice,
  });

  factory ProductOffer.fromJson(Map<String, dynamic> json) => ProductOffer(
    id: json['id'] as int,
    start: json['start'] as String,
    end: json['end'] as String,
    productId: json['product_id'] as int,
    createdAt: json['created_at'] as String,
    updatedAt: json['updated_at'] as String,
    // title: json['title'] as String,
    // desc: json['desc'] as String,
    disscountPrice: (json['disscount_price'] as num?)?.toDouble() ?? 0.0,
  );

  final int id;
  final String start;
  final String end;
  final int productId;
  final String createdAt;
  final String updatedAt;
  // final String title;
  // final String desc;
  final double disscountPrice;

  Map<String, dynamic> toJson() => {
    'id': id,
    'start': start,
    'end': end,
    'product_id': productId,
    'created_at': createdAt,
    'updated_at': updatedAt,
    // 'title': title,
    // 'desc': desc,
    'disscount_price': disscountPrice,
  };
}

class ProductReview {
  ProductReview({
    required this.id,
    required this.productId,
    required this.userId,
    required this.comment,
    required this.rate,
    required this.createdAt,
    required this.user,
  });

  factory ProductReview.fromJson(Map<String, dynamic> json) => ProductReview(
    id: json['id'] as int,
    productId: json['product_id'] as int,
    userId: json['user_id'] as int,
    comment: json['comment'] as String,
    rate: double.parse(json['rate'].toString()),
    createdAt: json['created_at'] as String,
    user: ReviewAuthor.fromJson(json['user'] as Map<String, dynamic>),
  );

  final int id;
  final int productId;
  final int userId;
  final String comment;
  final double rate;
  final String createdAt;
  final ReviewAuthor user;

  Map<String, dynamic> toJson() => {
    'id': id,
    'product_id': productId,
    'user_id': userId,
    'comment': comment,
    'rate': rate,
    'created_at': createdAt,
    'user': user.toJson(),
  };
}

class ReviewAuthor {
  ReviewAuthor({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
  });

  factory ReviewAuthor.fromJson(Map<String, dynamic> json) => ReviewAuthor(
    id: json['id'] as int,
    firstName: json['first_name'] as String,
    lastName: json['last_name'] as String,
    email: json['email'] as String,
  );

  final int id;
  final String firstName;
  final String lastName;
  final String email;

  Map<String, dynamic> toJson() => {
    'id': id,
    'first_name': firstName,
    'last_name': lastName,
    'email': email,
  };
}
