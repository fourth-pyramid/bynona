class Category {
  Category({
    required this.id,
    required this.name,
    required this.imagePath,
    this.createdAt,
    this.updatedAt,
    this.sortOrder,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int,
    createdAt: json['created_at'] as String?,
    updatedAt: json['updated_at'] as String?,
    sortOrder: json['sort_order'] as int?,
    name: json['name'] as String,
    imagePath: json['image_path'] as String,
  );

  final int id;
  final String? createdAt;
  final String? updatedAt;
  final int? sortOrder;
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
