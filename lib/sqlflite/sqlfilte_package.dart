import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'model.dart';

class DatabaseHelper {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'quotes.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE quotes (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT,
        text TEXT,
        author TEXT,
        dateTime TEXT,
        isFavorite INTEGER
      )
    ''');
  }

  /// ✅ Insert
  Future<int> insertQuote(Quote quote) async {
    final db = await database;
    return await db.insert('quotes', quote.toMap());
  }

  /// ✅ Get All
  Future<List<Quote>> getQuotes() async {
    final db = await database;
    final maps = await db.query('quotes', orderBy: 'id DESC');

    return List.generate(maps.length, (i) {
      return Quote(
        id: maps[i]['id'] as int,
        title: maps[i]['title'] as String,
        text: maps[i]['text'] as String,
        author: maps[i]['author'] as String,
        dateTime: maps[i]['dateTime'] as String,
        isFavorite: maps[i]['isFavorite'] == 1,
      );
    });
  }

  Future<void> toggleFavorite(int id, int isFavoriteValue) async {
    Database db = await database;
    await db.update(
      'quotes',
      {'isFavorite': isFavoriteValue},
      where: 'id = ?',
      whereArgs: [id],
    );
  }


  Future<List<Quote>> getFavoriteQuotes() async {
    Database db = await database;
    final List<Map<String, dynamic>> maps = await db.query(
      'quotes',
      where: 'isFavorite = ?',
      whereArgs: [1],
      orderBy: "id DESC",
    );
    return List.generate(maps.length, (i) => Quote.fromMap(maps[i]));
  }
  /// 🗑 Delete
  Future<int> deleteQuote(int id) async {
    final db = await database;
    return await db.delete(
      'quotes',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
