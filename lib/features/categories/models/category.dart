import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class Category extends Equatable {
  const Category({
    required this.id,
    required this.createdAt,
    required this.updatedAt,
    required this.name,
    this.imagePath,
    this.parentId,
  });

  factory Category.fromJson(Map<String, dynamic> json) => Category(
    id: json['id'] as int? ?? 0,
    parentId: json['parent_id'] as int?,
    createdAt:
        DateTime.tryParse(json['created_at'] as String? ?? '') ??
        DateTime.now(),
    updatedAt:
        DateTime.tryParse(json['updated_at'] as String? ?? '') ??
        DateTime.now(),
    name: json['name'] as String? ?? '',
    imagePath: json['image_path'] as String?,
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

  @override
  List<Object?> get props => [
    id,
    parentId,
    createdAt,
    updatedAt,
    name,
    imagePath,
  ];
}
