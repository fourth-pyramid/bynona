import 'pivot.dart';

class Category {
  Category({
    this.id,
    this.createdAt,
    this.updatedAt,
    this.name,
    this.imagePath,
    this.pivot,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int?,
    createdAt: json['created_at'] == null
        ? null
        : DateTime.parse(json['created_at'] as String),
    updatedAt: json['updated_at'] == null
        ? null
        : DateTime.parse(json['updated_at'] as String),
    name: json['name'] as String?,
    imagePath: json['image_path'] as String?,
    pivot: json['pivot'] == null
        ? null
        : Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
  );
  int? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  String? imagePath;
  Pivot? pivot;

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'name': name,
    'image_path': imagePath,
    'pivot': pivot?.toJson(),
  };
}
