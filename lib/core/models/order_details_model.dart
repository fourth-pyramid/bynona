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
  });

  factory OrderProduct.fromJson(Map<String, dynamic> json) => OrderProduct(
    productName: json['product_name'],
    quantity: json['quantity'],
    price: json['price'],
    total: (json['total'] as num).toDouble(),
    image: json['image'],
  );
  final String productName;
  final int quantity;
  final String price;
  final double total;
  final String image;
}
