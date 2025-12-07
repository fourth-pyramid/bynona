class PaginationLink {
  PaginationLink({required this.label, required this.active, this.url});

  factory PaginationLink.fromMap(Map<String, dynamic> map) => PaginationLink(
    url: map['url'] as String?,
    label: map['label'] as String,
    active: map['active'] as bool,
  );

  final String? url;
  final String label;
  final bool active;

  Map<String, dynamic> toMap() => {
    'url': url,
    'label': label,
    'active': active,
  };
}
