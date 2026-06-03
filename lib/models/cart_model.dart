class CartModel {
  final int? id;
  final int? accountId;
  final int? productId;
  final String? productName;
  final String? productPhoto;  // FIXED: Đổi tên field thành productPhoto để khớp backend
  int? quantity;
  final double? price;
  double? totalPrice;
  final double? discount;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  CartModel({
    this.id,
    this.accountId,
    this.productId,
    this.productName,
    this.productPhoto,  // FIXED
    this.quantity,
    this.price,
    this.totalPrice,
    this.discount,
    this.createdAt,
    this.updatedAt,
  });

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as int?,
      accountId: json['accountId'] as int?,
      productId: json['productId'] as int?,
      productName: json['productName'] as String?,
      productPhoto: json['productPhoto'] as String?,  // FIXED: Lấy đúng field từ backend
      quantity: json['quantityCart'] as int?,
      price: (json['price'] as num?)?.toDouble(),
      totalPrice: (json['totalPrice'] as num?)?.toDouble(),
      discount: (json['discount'] as num?)?.toDouble(),
      createdAt: json['createdAt'] != null ? DateTime.tryParse(json['createdAt']) : null,
      updatedAt: json['updatedAt'] != null ? DateTime.tryParse(json['updatedAt']) : null,
    );
  }
}