class Brand {
  Brand({required this.id, required this.name, required this.imagePath});

  factory Brand.fromMap(Map<String, dynamic> map) {
    return Brand(
      id: map['id'] as int,
      name: map['name'] as String,
      imagePath: map['image_path'] as String,
    );
  }

  final int id;
  final String name;
  final String imagePath;

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'image_path': imagePath,
  };
}
