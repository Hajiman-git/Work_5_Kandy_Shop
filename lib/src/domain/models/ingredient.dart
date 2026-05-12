class Ingredient {
  final String id;
  final String productId;
  final String name;
  final double quantity;

  Ingredient({
    required this.id,
    required this.productId,
    required this.name,
    required this.quantity,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'product_id': productId,
    'name': name,
    'quantity': quantity,
  };

  factory Ingredient.fromMap(Map<String, dynamic> map) {
    return Ingredient(
      id: map['id'] as String,
      productId: map['product_id'] as String,
      name: map['name'] as String,
      quantity: (map['quantity'] as num).toDouble(),
    );
  }

  @override
  String toString() => '$name: ${quantity} кг';
}