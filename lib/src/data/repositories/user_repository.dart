import 'package:work_5/work_5.dart';

class UserRepository {
  final BakeryDatabase _db;
  
  UserRepository(this._db);
  
  void create(User user) {
    _db.db.execute(
      'INSERT INTO users(id, name, email, role) VALUES(?, ?, ?, ?)',
      [user.id, user.name, user.email, user.role.toString()],
    );
  }
  
  User? read(String id) {
    final result = _db.db.select('SELECT * FROM users WHERE id = ?', [id]);
    if (result.isEmpty) return null;
    return User.fromMap(result.first);
  }
  
  void update(User user) {
    _db.db.execute(
      'UPDATE users SET name = ?, email = ?, role = ? WHERE id = ?',
      [user.name, user.email, user.role.toString(), user.id],
    );
  }
  
  void delete(String id) {
    _db.db.execute('DELETE FROM users WHERE id = ?', [id]);
  }
  
  List<User> getAll() {
    final result = _db.db.select('SELECT * FROM users ORDER BY CAST(id AS INTEGER)');
    return result.map((row) => User.fromMap(row)).toList();
  }
  
  String getNextId() {
    final users = getAll();
    if (users.isEmpty) return '1';
    int maxId = 0;
    for (var user in users) {
      int id = int.tryParse(user.id) ?? 0;
      if (id > maxId) maxId = id;
    }
    return (maxId + 1).toString();
  }
}