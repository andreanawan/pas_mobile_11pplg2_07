import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DBHelper {
  static final DBHelper _instance = DBHelper._internal();
  factory DBHelper() => _instance;

  DBHelper._internal();

  static Database? _db;

  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, "tvshow.db");

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future<void> _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE bookmark (
        id INTEGER PRIMARY KEY,
        name TEXT,
        genres TEXT,
        image_medium TEXT,
        image_original TEXT
      )
    ''');
  }

  Future<int> markProduct(Map<String, dynamic> data) async {
    final db = await database;

    return await db.insert(
      "bookmark",
      data,
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<List<Map<String, dynamic>>> getMarkProduct() async {
    final db = await database;

    return await db.query(
      "bookmark",
      orderBy: "id DESC",
    );
  }

  Future<int> deleteProduct(int id) async {
    final db = await database;

    return await db.delete(
      "bookmark",
      where: "id = ?",
      whereArgs: [id],
    );
  }
}
