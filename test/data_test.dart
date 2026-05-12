import 'package:test/test.dart';
import 'package:work_5/work_5.dart';

void main() {
  late BakeryDatabase db;
  late UserRepository userRepo;
  late ProductRepository productRepo;
  late IngredientRepository ingredientRepo;
  late OrderRepository orderRepo;
  
  setUp(() {
    // Используем временную БД в памяти для тестов
    db = BakeryDatabase.open(dataDir: 'test_data');
    userRepo = UserRepository(db);
    productRepo = ProductRepository(db);
    ingredientRepo = IngredientRepository(db);
    orderRepo = OrderRepository(db);
  });
  
  tearDown(() {
    db.dispose();
  });
  
  group('UserRepository', () {
    test('create и read пользователя', () {
      final user = User(
        id: '1',
        name: 'Тест',
        email: 'test@example.com',
        role: Role.user,
      );
      
      userRepo.create(user);
      final found = userRepo.read('1');
      
      expect(found, isNotNull);
      expect(found!.name, 'Тест');
      expect(found.email, 'test@example.com');
    });
    
    test('update пользователя', () {
      final user = User(
        id: '1',
        name: 'Старое имя',
        email: 'old@example.com',
        role: Role.user,
      );
      
      userRepo.create(user);
      
      final updated = User(
        id: '1',
        name: 'Новое имя',
        email: 'new@example.com',
        role: Role.admin,
      );
      userRepo.update(updated);
      
      final found = userRepo.read('1');
      expect(found!.name, 'Новое имя');
      expect(found.email, 'new@example.com');
      expect(found.role, Role.admin);
    });
    
    test('delete пользователя', () {
      final user = User(
        id: '1',
        name: 'Тест',
        email: 'test@example.com',
        role: Role.user,
      );
      
      userRepo.create(user);
      userRepo.delete('1');
      
      final found = userRepo.read('1');
      expect(found, isNull);
    });
    
    test('getAll пользователей', () {
      userRepo.create(User(id: '1', name: 'User1', email: 'u1@test.com', role: Role.user));
      userRepo.create(User(id: '2', name: 'User2', email: 'u2@test.com', role: Role.admin));
      
      final all = userRepo.getAll();
      expect(all.length, 2);
    });
  });
  
  group('ProductRepository', () {
    test('create и read продукта', () {
      final product = Product(
        id: '1',
        name: 'Торт',
        price: 500.0,
        description: 'Вкусный',
      );
      
      productRepo.create(product);
      final found = productRepo.read('1');
      
      expect(found, isNotNull);
      expect(found!.name, 'Торт');
      expect(found.price, 500.0);
    });
    
    test('update продукта', () {
      final product = Product(id: '1', name: 'Старое', price: 100.0, description: '');
      productRepo.create(product);
      
      final updated = Product(id: '1', name: 'Новое', price: 200.0, description: 'Описание');
      productRepo.update(updated);
      
      final found = productRepo.read('1');
      expect(found!.name, 'Новое');
      expect(found.price, 200.0);
    });
    
    test('delete продукта', () {
      final product = Product(id: '1', name: 'Торт', price: 500.0, description: '');
      productRepo.create(product);
      productRepo.delete('1');
      
      final found = productRepo.read('1');
      expect(found, isNull);
    });
  });
  
  group('OrderRepository', () {
    test('create и read заказа', () {
      final order = Order(
        id: '1',
        userId: 'user1',
        productId: 'prod1',
        quantity: 2,
        orderDate: DateTime(2024, 1, 1),
        status: OrderStatus.pending,
      );
      
      orderRepo.create(order);
      final found = orderRepo.read('1');
      
      expect(found, isNotNull);
      expect(found!.quantity, 2);
      expect(found.status, OrderStatus.pending);
    });
  });
}