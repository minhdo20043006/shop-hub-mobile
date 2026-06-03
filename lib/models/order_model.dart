class OrderModel {
  final int id;
  final String orderStatus;
  final double totalAmount;
  final String shippingAddress;
  final double shippingFee;
  final DateTime? createdAt;

  OrderModel({
    required this.id,
    required this.orderStatus,
    required this.totalAmount,
    required this.shippingAddress,
    required this.shippingFee,
    this.createdAt,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] ?? 0,
      orderStatus: json['orderStatus'] ?? 'PENDING',
      totalAmount: (json['totalAmount'] as num?)?.toDouble() ?? 0.0,
      shippingAddress: json['shippingAddress'] ?? '',
      shippingFee: (json['shippingFee'] as num?)?.toDouble() ?? 0.0,
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
    );
  }
}