import 'dart:io';
import 'package:path/path.dart' as p;
import 'package:sqlite3/sqlite3.dart';

class BakeryDatabase {
  final Database _db;
  
  BakeryDatabase._(this._db) {
    _db.execute('PRAGMA foreign_keys = ON;');
    _createTables();
  }
  
  static BakeryDatabase open({String dataDir = 'data'}) {
    Directory(dataDir).createSync(recursive: true);
    final dbPath = p.join(dataDir, 'bakery.db');
    return BakeryDatabase._(sqlite3.open(dbPath));
  }
  
  Database get db => _db;
  
  void _createTables() {
    // Таблица пользователей
    _db.execute('''
      CREATE TABLE IF NOT EXISTS users(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        email TEXT NOT NULL UNIQUE,
        role TEXT NOT NULL
      )
    ''');
    
    // Таблица продуктов
    _db.execute('''
      CREATE TABLE IF NOT EXISTS products(
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT
      )
    ''');
    
    // Таблица ингредиентов
    _db.execute('''
      CREATE TABLE IF NOT EXISTS ingredients(
        id TEXT PRIMARY KEY,
        product_id TEXT NOT NULL,
        name TEXT NOT NULL,
        quantity REAL NOT NULL,
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
      )
    ''');
    
    // Таблица заказов
    _db.execute('''
      CREATE TABLE IF NOT EXISTS orders(
        id TEXT PRIMARY KEY,
        user_id TEXT NOT NULL,
        product_id TEXT NOT NULL,
        quantity INTEGER NOT NULL,
        order_date TEXT NOT NULL,
        status TEXT NOT NULL,
        FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
        FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
      )
    ''');
  }
  
  void dispose() {
    _db.dispose();
  }
}