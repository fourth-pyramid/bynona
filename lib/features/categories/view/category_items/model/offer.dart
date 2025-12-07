class Offer {
  Offer({
    required this.id,
    required this.productId,
    required this.title,
    required this.desc,
    required this.disscountPrice,
    this.start,
    this.end,
    this.createdAt,
    this.updatedAt,
  });

  factory Offer.fromMap(Map<String, dynamic> map) {
    DateTime? tryParseDate(String? s) {
      if (s == null) return null;
      try {
        return DateTime.parse(s);
      } catch (_) {
        return null;
      }
    }

    return Offer(
      id: map['id'] as int,
      start: tryParseDate(map['start'] as String?),
      end: tryParseDate(map['end'] as String?),
      productId: map['product_id'] as int,
      createdAt: tryParseDate(map['created_at'] as String?),
      updatedAt: tryParseDate(map['updated_at'] as String?),
      title: map['title'] as String,
      desc: map['desc'] as String,
      disscountPrice: map['disscount_price'] as int,
    );
  }

  final int id;
  final DateTime? start;
  final DateTime? end;
  final int productId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String title;
  final String desc;
  final int disscountPrice;

  Map<String, dynamic> toMap() => {
    'id': id,
    'start': start?.toIso8601String(),
    'end': end?.toIso8601String(),
    'product_id': productId,
    'created_at': createdAt?.toIso8601String(),
    'updated_at': updatedAt?.toIso8601String(),
    'title': title,
    'desc': desc,
    'disscount_price': disscountPrice,
  };
}
