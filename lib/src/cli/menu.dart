import 'dart:io';
import 'package:work_5/work_5.dart';
import 'input_helper.dart';

class Menu {
  late final BakeryDatabase _db;
  late final UserRepository _userRepo;
  late final ProductRepository _productRepo;
  late final IngredientRepository _ingredientRepo;
  late final OrderRepository _orderRepo;
  
  Menu() {
    _db = BakeryDatabase.open();
    _userRepo = UserRepository(_db);
    _productRepo = ProductRepository(_db);
    _ingredientRepo = IngredientRepository(_db);
    _orderRepo = OrderRepository(_db);
  }
  
  void run() {
    print('\nДобро пожаловать в Кондитерский магазин!');
    
    while (true) {
      _showMainMenu();
      stdout.write('\nВыберите действие: ');
      final choice = stdin.readLineSync() ?? '';
      
      switch (choice) {
        case '1': _manageUsers(); break;
        case '2': _manageProducts(); break;
        case '3': _manageIngredients(); break;
        case '4': _manageOrders(); break;
        case '5': _showAll(); break;
        case '0':
          _db.dispose();
          print('До свидания!');
          return;
        default:
          print('[Ошибка] Неверный выбор');
      }
    }
  }
  
  void _showMainMenu() {
    print('\n=== ГЛАВНОЕ МЕНЮ ===');
    print('1. Управление пользователями');
    print('2. Управление продуктами');
    print('3. Управление ингредиентами');
    print('4. Управление заказами');
    print('5. Показать всё из БД');
    print('0. Выход');
  }
  
  void _manageUsers() {
    while (true) {
      print('\n--- ПОЛЬЗОВАТЕЛИ ---');
      print('1. Добавить пользователя');
      print('2. Просмотреть пользователя');
      print('3. Обновить пользователя');
      print('4. Удалить пользователя');
      print('5. Список всех пользователей');
      print('0. Назад');
      
      stdout.write('Выберите: ');
      final choice = stdin.readLineSync() ?? '';
      
      switch (choice) {
        case '1':
          final id = _userRepo.getNextId();
          final name = InputHelper.askString('Имя');
          final email = InputHelper.askEmail('Email');
          final role = InputHelper.askRole();
          
          final user = User(id: id, name: name, email: email, role: role);
          _userRepo.create(user);
          print('[OK] Пользователь добавлен (ID: $id)');
          break;
          
        case '2':
          final id = InputHelper.askString('ID пользователя');
          final user = _userRepo.read(id);
          if (user != null) {
            print('$user');
          } else {
            print('[Ошибка] Пользователь не найден');
          }
          break;
          
        case '3':
          final id = InputHelper.askString('ID пользователя');
          final user = _userRepo.read(id);
          if (user != null) {
            final name = InputHelper.askString('Новое имя (${user.name})', required: false);
            final email = InputHelper.askEmail('Новый email (${user.email})');
            final role = InputHelper.askRole();
            
            final updated = User(
              id: user.id,
              name: name.isEmpty ? user.name : name,
              email: email,
              role: role,
            );
            _userRepo.update(updated);
            print('[OK] Обновлено');
          } else {
            print('[Ошибка] Пользователь не найден');
          }
          break;
          
        case '4':
          final id = InputHelper.askString('ID пользователя');
          _userRepo.delete(id);
          print('[OK] Удалено');
          break;
          
        case '5':
          final users = _userRepo.getAll();
          if (users.isEmpty) {
            print('Нет пользователей');
          } else {
            for (var u in users) {
              print('- $u');
            }
          }
          break;
          
        case '0':
          return;
        default:
          print('[Ошибка] Неверный выбор');
      }
    }
  }
  
  void _manageProducts() {
    while (true) {
      print('\n--- ПРОДУКТЫ ---');
      print('1. Добавить продукт');
      print('2. Просмотреть продукт');
      print('3. Обновить продукт');
      print('4. Удалить продукт');
      print('5. Список всех продуктов');
      print('0. Назад');
      
      stdout.write('Выберите: ');
      final choice = stdin.readLineSync() ?? '';
      
      switch (choice) {
        case '1':
          final id = _productRepo.getNextId();
          final name = InputHelper.askString('Название продукта');
          final price = InputHelper.askDouble('Цена');
          final description = InputHelper.askString('Описание', required: false);
          
          final product = Product(
            id: id,
            name: name,
            price: price,
            description: description,
          );
          _productRepo.create(product);
          print('[OK] Продукт добавлен (ID: $id)');
          break;
          
        case '2':
          final id = InputHelper.askString('ID продукта');
          final product = _productRepo.read(id);
          if (product != null) {
            print('$product');
            print('   Описание: ${product.description}');
          } else {
            print('[Ошибка] Продукт не найден');
          }
          break;
          
        case '3':
          final id = InputHelper.askString('ID продукта');
          final product = _productRepo.read(id);
          if (product != null) {
            final name = InputHelper.askString('Новое название (${product.name})', required: false);
            final price = InputHelper.askDouble('Новая цена (${product.price})');
            final description = InputHelper.askString('Новое описание', required: false);
            
            final updated = Product(
              id: product.id,
              name: name.isEmpty ? product.name : name,
              price: price,
              description: description.isEmpty ? product.description : description,
            );
            _productRepo.update(updated);
            print('[OK] Обновлено');
          } else {
            print('[Ошибка] Продукт не найден');
          }
          break;
          
        case '4':
          final id = InputHelper.askString('ID продукта');
          _productRepo.delete(id);
          print('[OK] Удалено');
          break;
          
        case '5':
          final products = _productRepo.getAll();
          if (products.isEmpty) {
            print('Нет продуктов');
          } else {
            for (var p in products) {
              print('- $p');
            }
          }
          break;
          
        case '0':
          return;
        default:
          print('[Ошибка] Неверный выбор');
      }
    }
  }
  
  void _manageIngredients() {
    while (true) {
      print('\n--- ИНГРЕДИЕНТЫ ---');
      print('1. Добавить ингредиент');
      print('2. Просмотреть ингредиент');
      print('3. Обновить ингредиент');
      print('4. Удалить ингредиент');
      print('5. Список всех ингредиентов');
      print('0. Назад');
      
      stdout.write('Выберите: ');
      final choice = stdin.readLineSync() ?? '';
      
      switch (choice) {
        case '1':
          final productId = InputHelper.askString('ID продукта');
          final product = _productRepo.read(productId);
          if (product == null) {
            print('[Ошибка] Продукт не найден');
            break;
          }
          
          final id = _ingredientRepo.getNextId();
          final name = InputHelper.askString('Название ингредиента');
          final quantity = InputHelper.askDouble('Количество (кг)');
          
          final ingredient = Ingredient(
            id: id,
            productId: productId,
            name: name,
            quantity: quantity,
          );
          _ingredientRepo.create(ingredient);
          print('[OK] Ингредиент добавлен (ID: $id)');
          break;
          
        case '2':
          final id = InputHelper.askString('ID ингредиента');
          final ingredient = _ingredientRepo.read(id);
          if (ingredient != null) {
            print('$ingredient');
          } else {
            print('[Ошибка] Ингредиент не найден');
          }
          break;
          
        case '3':
          final id = InputHelper.askString('ID ингредиента');
          final ingredient = _ingredientRepo.read(id);
          if (ingredient != null) {
            final name = InputHelper.askString('Новое название (${ingredient.name})', required: false);
            final quantity = InputHelper.askDouble('Новое количество (${ingredient.quantity}) кг');
            
            final updated = Ingredient(
              id: ingredient.id,
              productId: ingredient.productId,
              name: name.isEmpty ? ingredient.name : name,
              quantity: quantity,
            );
            _ingredientRepo.update(updated);
            print('[OK] Обновлено');
          } else {
            print('[Ошибка] Ингредиент не найден');
          }
          break;
          
        case '4':
          final id = InputHelper.askString('ID ингредиента');
          _ingredientRepo.delete(id);
          print('[OK] Удалено');
          break;
          
        case '5':
          final ingredients = _ingredientRepo.getAll();
          if (ingredients.isEmpty) {
            print('Нет ингредиентов');
          } else {
            for (var i in ingredients) {
              print('- $i');
            }
          }
          break;
          
        case '0':
          return;
        default:
          print('[Ошибка] Неверный выбор');
      }
    }
  }
  
  void _manageOrders() {
    while (true) {
      print('\n--- ЗАКАЗЫ ---');
      print('1. Создать заказ');
      print('2. Просмотреть заказ');
      print('3. Обновить заказ');
      print('4. Удалить заказ');
      print('5. Список всех заказов');
      print('0. Назад');
      
      stdout.write('Выберите: ');
      final choice = stdin.readLineSync() ?? '';
      
      switch (choice) {
        case '1':
          final userId = InputHelper.askString('ID пользователя');
          final user = _userRepo.read(userId);
          if (user == null) {
            print('[Ошибка] Пользователь не найден');
            break;
          }
          
          final productId = InputHelper.askString('ID продукта');
          final product = _productRepo.read(productId);
          if (product == null) {
            print('[Ошибка] Продукт не найден');
            break;
          }
          
          final quantity = InputHelper.askInt('Количество');
          final id = _orderRepo.getNextId();
          final orderDate = DateTime.now();
          
          final order = Order(
            id: id,
            userId: userId,
            productId: productId,
            quantity: quantity,
            orderDate: orderDate,
            status: OrderStatus.pending,
          );
          _orderRepo.create(order);
          print('[OK] Заказ создан (ID: $id)');
          break;
          
        case '2':
          final id = InputHelper.askString('ID заказа');
          final order = _orderRepo.read(id);
          if (order != null) {
            print('$order');
            print('   Дата: ${order.orderDate}');
          } else {
            print('[Ошибка] Заказ не найден');
          }
          break;
          
        case '3':
          final id = InputHelper.askString('ID заказа');
          final order = _orderRepo.read(id);
          if (order != null) {
            final status = InputHelper.askStatus();
            final updated = Order(
              id: order.id,
              userId: order.userId,
              productId: order.productId,
              quantity: order.quantity,
              orderDate: order.orderDate,
              status: status,
            );
            _orderRepo.update(updated);
            print('[OK] Статус обновлён');
          } else {
            print('[Ошибка] Заказ не найден');
          }
          break;
          
        case '4':
          final id = InputHelper.askString('ID заказа');
          _orderRepo.delete(id);
          print('[OK] Заказ удалён');
          break;
          
        case '5':
          final orders = _orderRepo.getAll();
          if (orders.isEmpty) {
            print('Нет заказов');
          } else {
            for (var o in orders) {
              print('- $o');
            }
          }
          break;
          
        case '0':
          return;
        default:
          print('[Ошибка] Неверный выбор');
      }
    }
  }
  
  void _showAll() {
    print('\n=== ПОЛНЫЙ ОТЧЕТ БАЗЫ ДАННЫХ ===\n');
    
    print('ПОЛЬЗОВАТЕЛИ:');
    final users = _userRepo.getAll();
    if (users.isEmpty) {
      print('  Нет данных');
    } else {
      for (var u in users) {
        print('  - $u');
      }
    }
    
    print('\nПРОДУКТЫ:');
    final products = _productRepo.getAll();
    if (products.isEmpty) {
      print('  Нет данных');
    } else {
      for (var p in products) {
        print('  - $p');
        print('    Описание: ${p.description}');
      }
    }
    
    print('\nИНГРЕДИЕНТЫ:');
    final ingredients = _ingredientRepo.getAll();
    if (ingredients.isEmpty) {
      print('  Нет данных');
    } else {
      for (var i in ingredients) {
        final product = _productRepo.read(i.productId);
        print('  - $i (для продукта: ${product?.name ?? 'неизвестно'})');
      }
    }
    
    print('\nЗАКАЗЫ:');
    final orders = _orderRepo.getAll();
    if (orders.isEmpty) {
      print('  Нет данных');
    } else {
      for (var o in orders) {
        final user = _userRepo.read(o.userId);
        final product = _productRepo.read(o.productId);
        print('  - $o');
        print('    Покупатель: ${user?.name ?? 'неизвестно'}');
        print('    Товар: ${product?.name ?? 'неизвестно'}');
        print('    Дата: ${o.orderDate}');
      }
    }
    
    print('\n' + '=' * 40);
    stdout.write('\nНажмите Enter для продолжения...');
    stdin.readLineSync();
  }
}