class OrdersResponse {
  OrdersResponse({required this.success, required this.data});

  factory OrdersResponse.fromJson(Map<String, dynamic> json) => OrdersResponse(
    success: json['success'],
    data: List<OrderModel>.from(
      (json['data'] as List).map((x) => OrderModel.fromJson(x)),
    ),
  );

  final bool success;
  final List<OrderModel> data;
}

class OrderModel {
  OrderModel({
    required this.type,
    required this.id,
    required this.orderNumber,
    required this.createdAt,
    required this.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) => OrderModel(
    id: json['id'],
    orderNumber: json['orderNumber'] ?? json['order_number'],
    createdAt: DateTime.parse(json['createdAt'] ?? json['created_at']),
    status: json['status'],
    type: json['sale_type'],
  );

  final int id;
  final String orderNumber;
  final DateTime createdAt;
  final String status;
  final String type;
}
