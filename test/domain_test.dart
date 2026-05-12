import 'package:test/test.dart';
import 'package:work_5/work_5.dart';

void main() {
  group('Модель User', () {
    test('toMap и fromMap работают корректно', () {
      final user = User(
        id: '1',
        name: 'Иван',
        email: 'ivan@example.com',
        role: Role.admin,
      );
      
      final map = user.toMap();
      final restored = User.fromMap(map);
      
      expect(restored.id, user.id);
      expect(restored.name, user.name);
      expect(restored.email, user.email);
      expect(restored.role, user.role);
    });
  });
  
  group('Модель Product', () {
    test('toMap и fromMap работают корректно', () {
      final product = Product(
        id: '1',
        name: 'Торт',
        price: 500.0,
        description: 'Вкусный торт',
      );
      
      final map = product.toMap();
      final restored = Product.fromMap(map);
      
      expect(restored.id, product.id);
      expect(restored.name, product.name);
      expect(restored.price, product.price);
      expect(restored.description, product.description);
    });
  });
  
  group('Модель Ingredient', () {
    test('toMap и fromMap работают корректно', () {
      final ingredient = Ingredient(
        id: '1',
        productId: 'prod1',
        name: 'Мука',
        quantity: 0.5,
      );
      
      final map = ingredient.toMap();
      final restored = Ingredient.fromMap(map);
      
      expect(restored.id, ingredient.id);
      expect(restored.productId, ingredient.productId);
      expect(restored.name, ingredient.name);
      expect(restored.quantity, ingredient.quantity);
    });
  });
  
  group('Модель Order', () {
    test('toMap и fromMap работают корректно', () {
      final order = Order(
        id: '1',
        userId: 'user1',
        productId: 'prod1',
        quantity: 2,
        orderDate: DateTime(2024, 1, 1),
        status: OrderStatus.pending,
      );
      
      final map = order.toMap();
      final restored = Order.fromMap(map);
      
      expect(restored.id, order.id);
      expect(restored.userId, order.userId);
      expect(restored.productId, order.productId);
      expect(restored.quantity, order.quantity);
      expect(restored.status, order.status);
    });
  });
}