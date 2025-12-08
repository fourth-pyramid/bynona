// import 'dart:convert';

// class RecentlyItemsResponse {
//   RecentlyItemsResponse({
//     required this.status,
//     required this.message,
//     required this.data,
//     required this.currentPage,
//     required this.lastPage,
//     required this.perPage,
//     required this.total,
//   });

//   factory RecentlyItemsResponse.fromJson(String source) =>
//       RecentlyItemsResponse.fromMap(
//         json.decode(source) as Map<String, dynamic>,
//       );

//   factory RecentlyItemsResponse.fromMap(Map<String, dynamic> map) {
//     final dataMap = map['data'] as Map<String, dynamic>;
//     return RecentlyItemsResponse(
//       status: map['status'] as bool,
//       message: map['message'] as String,
//       data: (dataMap['data'] as List<dynamic>)
//           .map((e) => RecentlyItem.fromMap(e as Map<String, dynamic>))
//           .toList(),
//       currentPage: dataMap['current_page'] as int,
//       lastPage: dataMap['last_page'] as int,
//       perPage: dataMap['per_page'] as int,
//       total: dataMap['total'] as int,
//     );
//   }

//   final bool status;
//   final String message;
//   final List<RecentlyItem> data;
//   final int currentPage;
//   final int lastPage;
//   final int perPage;
//   final int total;

//   Map<String, dynamic> toMap() => {
//     'status': status,
//     'message': message,
//     'data': {
//       'current_page': currentPage,
//       'data': data.map((p) => p.toMap()).toList(),
//       'last_page': lastPage,
//       'per_page': perPage,
//       'total': total,
//     },
//   };

//   String toJson() => json.encode(toMap());
// }

// class RecentlyItem {
//   RecentlyItem({
//     required this.id,
//     required this.minQuantity,
//     required this.stock,
//     required this.brandId,
//     required this.name,
//     required this.desc,
//     required this.price,
//     required this.imagePath,
//     required this.imagesPath,
//     required this.offers,
//     this.createdAt,
//     this.updatedAt,
//   });

//   factory RecentlyItem.fromMap(Map<String, dynamic> map) {
//     DateTime? tryParseDate(String? s) {
//       if (s == null) return null;
//       try {
//         return DateTime.parse(s);
//       } catch (_) {
//         return null;
//       }
//     }

//     return RecentlyItem(
//       id: map['id'] as int,
//       minQuantity: map['min_quantity'] as int,
//       stock: map['stock'] as int,
//       createdAt: tryParseDate(map['created_at'] as String?),
//       updatedAt: tryParseDate(map['updated_at'] as String?),
//       brandId: map['brand_id'] as int,
//       name: map['name'] as String,
//       desc: map['desc'] as String,
//       price: map['price'].toString(),
//       imagePath: map['image_path'] as String,
//       imagesPath: (map['images_path'] as List<dynamic>)
//           .map((e) => e.toString())
//           .toList(),
//       offers: map['offers'] != null
//           ? (map['offers'] as List<dynamic>)
//                 .map((e) => Offer.fromMap(e as Map<String, dynamic>))
//                 .toList()
//           : [],
//     );
//   }

//   final int id;
//   final int minQuantity;
//   final int stock;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final int brandId;
//   final String name;
//   final String desc;
//   final String price;
//   final String imagePath;
//   final List<String> imagesPath;
//   final List<Offer> offers;

//   Map<String, dynamic> toMap() => {
//     'id': id,
//     'min_quantity': minQuantity,
//     'stock': stock,
//     'created_at': createdAt?.toIso8601String(),
//     'updated_at': updatedAt?.toIso8601String(),
//     'brand_id': brandId,
//     'name': name,
//     'desc': desc,
//     'price': price,
//     'image_path': imagePath,
//     'images_path': imagesPath,
//     'offers': offers.map((x) => x.toMap()).toList(),
//   };

//   String toJson() => json.encode(toMap());

//   RecentlyItem copyWith({
//     int? id,
//     int? minQuantity,
//     int? stock,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     int? brandId,
//     String? name,
//     String? desc,
//     String? price,
//     String? imagePath,
//     List<String>? imagesPath,
//     List<Offer>? offers,
//   }) => RecentlyItem(
//     id: id ?? this.id,
//     minQuantity: minQuantity ?? this.minQuantity,
//     stock: stock ?? this.stock,
//     createdAt: createdAt ?? this.createdAt,
//     updatedAt: updatedAt ?? this.updatedAt,
//     brandId: brandId ?? this.brandId,
//     name: name ?? this.name,
//     desc: desc ?? this.desc,
//     price: price ?? this.price,
//     imagePath: imagePath ?? this.imagePath,
//     imagesPath: imagesPath ?? this.imagesPath,
//     offers: offers ?? this.offers,
//   );
// }

// class Offer {
//   Offer({
//     required this.id,
//     required this.start,
//     required this.end,
//     required this.productId,
//     required this.createdAt,
//     required this.title,
//     required this.desc,
//     required this.discountPrice,
//     this.updatedAt,
//   });

//   factory Offer.fromMap(Map<String, dynamic> map) {
//     DateTime? tryParseDate(String? s) {
//       if (s == null) return null;
//       try {
//         return DateTime.parse(s);
//       } catch (_) {
//         return null;
//       }
//     }

//     return Offer(
//       id: map['id'] as int,
//       start: map['start'] as String,
//       end: map['end'] as String,
//       productId: map['product_id'] as int,
//       createdAt: tryParseDate(map['created_at'] as String?),
//       updatedAt: tryParseDate(map['updated_at'] as String?),
//       title: map['title'] as String,
//       desc: map['desc'] as String,
//       discountPrice: map['disscount_price'] as int,
//     );
//   }

//   final int id;
//   final String start;
//   final String end;
//   final int productId;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final String title;
//   final String desc;
//   final int discountPrice;

//   Map<String, dynamic> toMap() => {
//     'id': id,
//     'start': start,
//     'end': end,
//     'product_id': productId,
//     'created_at': createdAt?.toIso8601String(),
//     'updated_at': updatedAt?.toIso8601String(),
//     'title': title,
//     'desc': desc,
//     'disscount_price': discountPrice,
//   };

//   String toJson() => json.encode(toMap());
// }
