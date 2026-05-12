import 'package:work_5/work_5.dart';

class OrderRepository {
  final BakeryDatabase _db;
  
  OrderRepository(this._db);
  
  void create(Order order) {
    _db.db.execute(
      'INSERT INTO orders(id, user_id, product_id, quantity, order_date, status) VALUES(?, ?, ?, ?, ?, ?)',
      [order.id, order.userId, order.productId, order.quantity, order.orderDate.toIso8601String(), order.status.toString()],
    );
  }
  
  Order? read(String id) {
    final result = _db.db.select('SELECT * FROM orders WHERE id = ?', [id]);
    if (result.isEmpty) return null;
    return Order.fromMap(result.first);
  }
  
  void update(Order order) {
    _db.db.execute(
      'UPDATE orders SET user_id = ?, product_id = ?, quantity = ?, order_date = ?, status = ? WHERE id = ?',
      [order.userId, order.productId, order.quantity, order.orderDate.toIso8601String(), order.status.toString(), order.id],
    );
  }
  
  void delete(String id) {
    _db.db.execute('DELETE FROM orders WHERE id = ?', [id]);
  }
  
  List<Order> getAll() {
    final result = _db.db.select('SELECT * FROM orders ORDER BY CAST(id AS INTEGER)');
    return result.map((row) => Order.fromMap(row)).toList();
  }
  
  List<Order> getByUser(String userId) {
    final result = _db.db.select(
      'SELECT * FROM orders WHERE user_id = ? ORDER BY CAST(id AS INTEGER)',
      [userId],
    );
    return result.map((row) => Order.fromMap(row)).toList();
  }
  
  String getNextId() {
    final orders = getAll();
    if (orders.isEmpty) return '1';
    int maxId = 0;
    for (var order in orders) {
      int id = int.tryParse(order.id) ?? 0;
      if (id > maxId) maxId = id;
    }
    return (maxId + 1).toString();
  }
}