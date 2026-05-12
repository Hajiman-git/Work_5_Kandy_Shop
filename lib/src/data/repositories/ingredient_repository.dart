import 'package:work_5/work_5.dart';

class IngredientRepository {
  final BakeryDatabase _db;
  
  IngredientRepository(this._db);
  
  void create(Ingredient ingredient) {
    _db.db.execute(
      'INSERT INTO ingredients(id, product_id, name, quantity) VALUES(?, ?, ?, ?)',
      [ingredient.id, ingredient.productId, ingredient.name, ingredient.quantity],
    );
  }
  
  Ingredient? read(String id) {
    final result = _db.db.select('SELECT * FROM ingredients WHERE id = ?', [id]);
    if (result.isEmpty) return null;
    return Ingredient.fromMap(result.first);
  }
  
  void update(Ingredient ingredient) {
    _db.db.execute(
      'UPDATE ingredients SET product_id = ?, name = ?, quantity = ? WHERE id = ?',
      [ingredient.productId, ingredient.name, ingredient.quantity, ingredient.id],
    );
  }
  
  void delete(String id) {
    _db.db.execute('DELETE FROM ingredients WHERE id = ?', [id]);
  }
  
  List<Ingredient> getAll() {
    final result = _db.db.select('SELECT * FROM ingredients ORDER BY CAST(id AS INTEGER)');
    return result.map((row) => Ingredient.fromMap(row)).toList();
  }
  
  List<Ingredient> getByProduct(String productId) {
    final result = _db.db.select(
      'SELECT * FROM ingredients WHERE product_id = ? ORDER BY CAST(id AS INTEGER)',
      [productId],
    );
    return result.map((row) => Ingredient.fromMap(row)).toList();
  }
  
  String getNextId() {
    final ingredients = getAll();
    if (ingredients.isEmpty) return '1';
    int maxId = 0;
    for (var ingredient in ingredients) {
      int id = int.tryParse(ingredient.id) ?? 0;
      if (id > maxId) maxId = id;
    }
    return (maxId + 1).toString();
  }
}