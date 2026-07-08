class OrderItem {
  final String productId;
  final String productName;
  final int quantity;
  final String? customization;

  const OrderItem({
    required this.productId,
    required this.productName,
    required this.quantity,
    this.customization,
  });

  factory OrderItem.fromJson(Map<String, dynamic> json) {
    return OrderItem(
      productId: json['productId'] as String,
      productName: json['productName'] as String,
      quantity: json['quantity'] as int,
      customization: json['customization'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productName': productName,
      'quantity': quantity,
      'customization': customization,
    };
  }

  OrderItem copyWith({
    String? productId,
    String? productName,
    int? quantity,
    String? customization,
  }) {
    return OrderItem(
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      quantity: quantity ?? this.quantity,
      customization: customization ?? this.customization,
    );
  }
}

class Order {
  final String id;
  final String userId;
  final List<OrderItem> items;
  final List<String> addOns;
  final String deliverySlot;
  final String deliveryType;
  final String addressId;
  final String status;
  final double totalAmount;
  final String currency;
  final bool isLuxOrder;
  final DateTime createdAt;

  const Order({
    required this.id,
    required this.userId,
    required this.items,
    required this.addOns,
    required this.deliverySlot,
    required this.deliveryType,
    required this.addressId,
    required this.status,
    required this.totalAmount,
    required this.currency,
    required this.isLuxOrder,
    required this.createdAt,
  });

  factory Order.fromJson(Map<String, dynamic> json) {
    return Order(
      id: json['id'] as String,
      userId: json['userId'] as String,
      items: (json['items'] as List? ?? const [])
          .map(
            (item) =>
                OrderItem.fromJson(Map<String, dynamic>.from(item as Map)),
          )
          .toList(),
      addOns: List<String>.from(json['addOns'] as List? ?? const []),
      deliverySlot: json['deliverySlot'] as String,
      deliveryType: json['deliveryType'] as String,
      addressId: json['addressId'] as String,
      status: json['status'] as String,
      totalAmount: (json['totalAmount'] as num).toDouble(),
      currency: json['currency'] as String,
      isLuxOrder: json['isLuxOrder'] as bool,
      createdAt: DateTime.parse(json['createdAt'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'items': items.map((item) => item.toJson()).toList(),
      'addOns': addOns,
      'deliverySlot': deliverySlot,
      'deliveryType': deliveryType,
      'addressId': addressId,
      'status': status,
      'totalAmount': totalAmount,
      'currency': currency,
      'isLuxOrder': isLuxOrder,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  Order copyWith({
    String? id,
    String? userId,
    List<OrderItem>? items,
    List<String>? addOns,
    String? deliverySlot,
    String? deliveryType,
    String? addressId,
    String? status,
    double? totalAmount,
    String? currency,
    bool? isLuxOrder,
    DateTime? createdAt,
  }) {
    return Order(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      items: items ?? this.items,
      addOns: addOns ?? this.addOns,
      deliverySlot: deliverySlot ?? this.deliverySlot,
      deliveryType: deliveryType ?? this.deliveryType,
      addressId: addressId ?? this.addressId,
      status: status ?? this.status,
      totalAmount: totalAmount ?? this.totalAmount,
      currency: currency ?? this.currency,
      isLuxOrder: isLuxOrder ?? this.isLuxOrder,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
