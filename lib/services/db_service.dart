import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/todo_model.dart';

/// File ini mendemonstrasikan implementasi SQLite lokal (Sesi 8).
/// Kini diubah untuk menyimpan tabel 'todos' sebagai contoh sinkronisasi offline.

class DbService {
  static Database? _database;
  static const String tableName = 'todos';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDb();
    return _database!;
  }

  Future<Database> _initDb() async {
    String dbPath = await getDatabasesPath();
    String path = join(dbPath, 'todo_database.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE $tableName (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        title TEXT NOT NULL,
        description TEXT,
        is_completed INTEGER DEFAULT 0,
        created_at TEXT
      )
    ''');
  }

  // CREATE
  Future<int> insertTodo(TodoModel todo) async {
    final db = await database;
    return await db.insert(tableName, todo.toJson());
  }

  // READ
  Future<List<TodoModel>> getTodos() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query(tableName);

    return List.generate(maps.length, (i) {
      return TodoModel.fromJson(maps[i]);
    });
  }

  // UPDATE
  Future<int> updateTodo(TodoModel todo) async {
    final db = await database;
    return await db.update(
      tableName,
      todo.toJson(),
      where: 'id = ?',
      whereArgs: [todo.id],
    );
  }

  // DELETE
  Future<int> deleteTodo(int id) async {
    final db = await database;
    return await db.delete(
      tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
