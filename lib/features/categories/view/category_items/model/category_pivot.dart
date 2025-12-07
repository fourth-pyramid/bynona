class CategoryPivot {
  CategoryPivot({required this.productId, required this.categoryId});

  factory CategoryPivot.fromMap(Map<String, dynamic> map) {
    return CategoryPivot(
      productId: map['product_id'] as int,
      categoryId: map['category_id'] as int,
    );
  }

  final int productId;
  final int categoryId;

  Map<String, dynamic> toMap() => {
    'product_id': productId,
    'category_id': categoryId,
  };
}
