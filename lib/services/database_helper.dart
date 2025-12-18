import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/book.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() {
    return _instance;
  }

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final databasePath = await getDatabasesPath();
    final path = join(databasePath, 'book_store.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Create books table for basket
    await db.execute('''
      CREATE TABLE basket_books (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        imageAsset TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT NOT NULL
      )
    ''');

    // Create purchased books table
    await db.execute('''
      CREATE TABLE purchased_books (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        imageAsset TEXT NOT NULL,
        price REAL NOT NULL,
        description TEXT NOT NULL,
        purchaseDate TEXT NOT NULL
      )
    ''');
  }

  // Basket Operations
  Future<int> insertBasketBook(Book book) async {
    final db = await database;
    return await db.insert('basket_books', book.toMap());
  }

  Future<List<Book>> getBasketBooks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('basket_books');
    return List.generate(maps.length, (i) => Book.fromMap(maps[i]));
  }

  Future<int> deleteBasketBook(String bookName) async {
    final db = await database;
    return await db.delete(
      'basket_books',
      where: 'name = ?',
      whereArgs: [bookName],
    );
  }

  Future<int> clearBasket() async {
    final db = await database;
    return await db.delete('basket_books');
  }

  Future<bool> isInBasket(String bookName) async {
    final db = await database;
    final result = await db.query(
      'basket_books',
      where: 'name = ?',
      whereArgs: [bookName],
    );
    return result.isNotEmpty;
  }

  // Purchased Books Operations
  Future<int> addPurchasedBook(Book book) async {
    final db = await database;
    final bookData = book.toMap();
    bookData['purchaseDate'] = DateTime.now().toIso8601String();
    return await db.insert('purchased_books', bookData);
  }

  Future<List<Book>> getPurchasedBooks() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('purchased_books');
    return List.generate(maps.length, (i) => Book.fromMap(maps[i]));
  }

  Future<int> deletePurchasedBook(int id) async {
    final db = await database;
    return await db.delete(
      'purchased_books',
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  // Close database
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}
