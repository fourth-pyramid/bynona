import 'category_pivot.dart';

class ProductCategory {
  ProductCategory({
    required this.id,
    required this.name,
    required this.imagePath,
    this.pivot,
  });

  factory ProductCategory.fromMap(Map<String, dynamic> map) {
    return ProductCategory(
      id: map['id'] as int,
      name: map['name'] as String,
      imagePath: map['image_path'] as String,
      pivot: map['pivot'] != null
          ? CategoryPivot.fromMap(map['pivot'] as Map<String, dynamic>)
          : null,
    );
  }

  final int id;
  final String name;
  final String imagePath;
  final CategoryPivot? pivot;

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'image_path': imagePath,
    if (pivot != null) 'pivot': pivot!.toMap(),
  };
}
