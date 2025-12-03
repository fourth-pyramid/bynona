class CategoryModel {
  CategoryModel({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    this.imagePath,
    this.parentId,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) => CategoryModel(
    id: json['id'],
    parentId: json['parent_id'],
    createdAt: DateTime.parse(json['created_at']),
    updatedAt: DateTime.parse(json['updated_at']),
    name: json['name'],
    imagePath: json['image_path'],
  );
  final int id;
  final int? parentId;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String name;
  final String? imagePath;

  Map<String, dynamic> toJson() => {
    'id': id,
    'parent_id': parentId,
    'created_at': createdAt.toIso8601String(),
    'updated_at': updatedAt.toIso8601String(),
    'name': name,
    'image_path': imagePath,
  };
}
