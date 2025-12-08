import 'pivot.dart';

class Category {
  Category({this.id, this.name, this.imagePath, this.pivot});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int?,
    name: json['name'] as String?,
    imagePath: json['image_path'] as String?,
    pivot: json['pivot'] == null
        ? null
        : Pivot.fromJson(json['pivot'] as Map<String, dynamic>),
  );
  int? id;
  String? name;
  String? imagePath;
  Pivot? pivot;

  Map<String, dynamic> toJson() => {
    'id': id,
    'name': name,
    'image_path': imagePath,
    'pivot': pivot?.toJson(),
  };
}
