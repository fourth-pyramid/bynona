class Properties {
  Properties({this.color});

  factory Properties.fromJson(Map<String, dynamic> json) => Properties(
    color: (json['color'] as List<dynamic>?)?.map((e) => e as String).toList(),
  );
  List<String>? color;

  Map<String, dynamic> toJson() => {'color': color};
}
