import 'order_status.dart';

class Order {
  final String id;
  final String userId;
  final String productId;
  final int quantity;
  final DateTime orderDate;
  OrderStatus status;

  Order({
    required this.id,
    required this.userId,
    required this.productId,
    required this.quantity,
    required this.orderDate,
    required this.status,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'user_id': userId,
    'product_id': productId,
    'quantity': quantity,
    'order_date': orderDate.toIso8601String(),
    'status': status.toString(),
  };

  factory Order.fromMap(Map<String, dynamic> map) {
    return Order(
      id: map['id'] as String,
      userId: map['user_id'] as String,
      productId: map['product_id'] as String,
      quantity: (map['quantity'] as num).toInt(),
      orderDate: DateTime.parse(map['order_date'] as String),
      status: OrderStatus.fromString(map['status'] as String),
    );
  }

  @override
  String toString() => 'Заказ #$id - ${quantity} шт. - Статус: ${status}';
}