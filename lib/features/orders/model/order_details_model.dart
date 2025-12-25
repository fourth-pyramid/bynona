class OrderDetailsResponse {
  OrderDetailsResponse({required this.success, required this.data});

  factory OrderDetailsResponse.fromJson(Map<String, dynamic> json) =>
      OrderDetailsResponse(
        success: json['success'],
        data: OrderDetailsData.fromJson(json['data']),
      );
  final bool success;
  final OrderDetailsData data;
}

class OrderDetailsData {
  OrderDetailsData({required this.order, required this.product});

  factory OrderDetailsData.fromJson(Map<String, dynamic> json) =>
      OrderDetailsData(
        order: OrderDetail.fromJson(json['order']),
        product: (json['product'] as List)
            .map((item) => OrderProduct.fromJson(item))
            .toList(),
      );
  final OrderDetail order;
  final List<OrderProduct> product;
}

class OrderDetail {
  OrderDetail({
    required this.shipping,
    required this.orderNumber,
    required this.userName,
    required this.userPhone,
    required this.userAddress,
    required this.status,
    required this.totalPrice,
    required this.createdAt,
  });

  factory OrderDetail.fromJson(Map<String, dynamic> json) => OrderDetail(
    orderNumber: json['order_number'],
    userName: json['user_name'],
    userPhone: json['user_phone'],
    userAddress: json['user_address'],
    status: json['status'],
    totalPrice: json['total_price'],
    createdAt: DateTime.parse(json['created_at']),
    shipping: json['shipping'],
  );
  final String orderNumber;
  final String userName;
  final String userPhone;
  final String userAddress;
  final String status;
  final String totalPrice;
  final DateTime createdAt;
  final String shipping;
}

class OrderProduct {
  OrderProduct({
    required this.productName,
    required this.quantity,
    required this.price,
    required this.total,
    required this.image,
    this.attributes,
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) {


    if (json['attributes'] is Map) {
      final map = json['attributes'] as Map;
      // ignore: avoid_print
      print('attributes keys: ${map.keys.toList()}');
      // ignore: avoid_print
      print('attributes values: ${map.values.toList()}');
    }

    Map<String, dynamic>? attributes;
    if (json['attributes'] is Map) {
      final rawMap = Map<String, dynamic>.from(json['attributes']);
      attributes = Map<String, dynamic>.fromEntries(
        rawMap.entries.where(
          (entry) =>
              entry.key.toString().trim().isNotEmpty && entry.value != null,
        ),
      );

      if (attributes.isEmpty) {
        attributes = null;
      }
    }

    // ignore: avoid_print
    print('attributes after filtering: $attributes');

    return OrderProduct(
      productName: json['product_name'] ?? '',
      quantity: json['quantity'] ?? 0,
      price: json['price'] ?? '',
      total: (json['total'] as num?)?.toDouble() ?? 0.0,
      image: json['image'] ?? '',
      attributes: attributes,
    );
  }

  final String productName;
  final int quantity;
  final String price;
  final double total;
  final String image;
  final Map<String, dynamic>? attributes;
}
