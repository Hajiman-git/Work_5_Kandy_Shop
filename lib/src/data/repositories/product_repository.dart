import 'package:work_5/work_5.dart';

class ProductRepository {
  final BakeryDatabase _db;
  
  ProductRepository(this._db);
  
  void create(Product product) {
    _db.db.execute(
      'INSERT INTO products(id, name, price, description) VALUES(?, ?, ?, ?)',
      [product.id, product.name, product.price, product.description],
    );
  }
  
  Product? read(String id) {
    final result = _db.db.select('SELECT * FROM products WHERE id = ?', [id]);
    if (result.isEmpty) return null;
    return Product.fromMap(result.first);
  }
  
  void update(Product product) {
    _db.db.execute(
      'UPDATE products SET name = ?, price = ?, description = ? WHERE id = ?',
      [product.name, product.price, product.description, product.id],
    );
  }
  
  void delete(String id) {
    _db.db.execute('DELETE FROM products WHERE id = ?', [id]);
  }
  
  List<Product> getAll() {
    final result = _db.db.select('SELECT * FROM products ORDER BY CAST(id AS INTEGER)');
    return result.map((row) => Product.fromMap(row)).toList();
  }
  
  String getNextId() {
    final products = getAll();
    if (products.isEmpty) return '1';
    int maxId = 0;
    for (var product in products) {
      int id = int.tryParse(product.id) ?? 0;
      if (id > maxId) maxId = id;
    }
    return (maxId + 1).toString();
  }
}