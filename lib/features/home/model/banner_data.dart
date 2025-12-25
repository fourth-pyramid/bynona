class BannerData {
  BannerData({
    required this.id,
    required this.title,
    required this.desc,
    required this.imagePath,
  });

  factory BannerData.fromJson(Map<String, dynamic> json) => BannerData(
    id: json['id'],
    title: json['title'] ?? '',
    desc: json['desc'] ?? '',
    imagePath: json['image_path'],
  );

  final int id;
  final String title;
  final String desc;
  final String imagePath;
}
