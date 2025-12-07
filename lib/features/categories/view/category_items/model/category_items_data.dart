import 'pagination_link.dart';
import 'product.dart';

class CategoryItemsData {
  CategoryItemsData({
    required this.currentPage,
    required this.data,
    required this.firstPageUrl,
    required this.from,
    required this.lastPage,
    required this.lastPageUrl,
    required this.links,
    required this.path,
    required this.perPage,
    required this.to,
    required this.total,
    this.nextPageUrl,
    this.prevPageUrl,
  });

  factory CategoryItemsData.fromMap(Map<String, dynamic> map) =>
      CategoryItemsData(
        currentPage: map['current_page'] as int,
        data: (map['data'] as List<dynamic>)
            .map((e) => Product.fromMap(e as Map<String, dynamic>))
            .toList(),
        firstPageUrl: map['first_page_url'] as String,
        from: map['from'] as int,
        lastPage: map['last_page'] as int,
        lastPageUrl: map['last_page_url'] as String,
        links: (map['links'] as List<dynamic>)
            .map((e) => PaginationLink.fromMap(e as Map<String, dynamic>))
            .toList(),
        nextPageUrl: map['next_page_url'] as String?,
        path: map['path'] as String,
        perPage: map['per_page'] as int,
        prevPageUrl: map['prev_page_url'] as String?,
        to: map['to'] as int,
        total: map['total'] as int,
      );

  final int currentPage;
  final List<Product> data;
  final String firstPageUrl;
  final int from;
  final int lastPage;
  final String lastPageUrl;
  final List<PaginationLink> links;
  final String? nextPageUrl;
  final String path;
  final int perPage;
  final String? prevPageUrl;
  final int to;
  final int total;

  Map<String, dynamic> toMap() => {
    'current_page': currentPage,
    'data': data.map((p) => p.toMap()).toList(),
    'first_page_url': firstPageUrl,
    'from': from,
    'last_page': lastPage,
    'last_page_url': lastPageUrl,
    'links': links.map((l) => l.toMap()).toList(),
    'next_page_url': nextPageUrl,
    'path': path,
    'per_page': perPage,
    'prev_page_url': prevPageUrl,
    'to': to,
    'total': total,
  };
}
