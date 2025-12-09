class Brand {
  Brand({this.id, this.createdAt, this.updatedAt, this.name, this.imagePath});

  factory Brand.fromJson(Map<String, dynamic> json) => Brand(
    id: json['id'] as int?,
    createdAt: json['created_at'] == null
        ? null
        : DateTime.parse(json['created_at'] as String),
    updatedAt: json['updated_at'] == null
        ? null
        : DateTime.parse(json['updated_at'] as String),
    name: json['name'] as String?,
    imagePath: json['image_path'] as String?,
  );
  int? id;
  DateTime? createdAt;
  DateTime? updatedAt;
  String? name;
  String? imagePath;

  Map<String, dynamic> toJson() => {
    'id': id,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'name': name,
    'image_path': imagePath,
  };
}
