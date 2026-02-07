import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/app_models.dart';
import '../models/reference_model.dart';
class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;
  DatabaseHelper._init();
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('student_hub.db');
    return _database!;
  }
  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);
    return await openDatabase(path, version: 1, onCreate: _createDB);
  }
  Future _createDB(Database db, int version) async {
    await db.execute('''CREATE TABLE tasks(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      isCompleted INTEGER NOT NULL
    )''');
    await db.execute('''CREATE TABLE notes(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      content TEXT NOT NULL,
      date TEXT NOT NULL
    )''');
    await db.execute('''CREATE TABLE refs(
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      title TEXT NOT NULL,
      author TEXT NOT NULL,
      link TEXT NOT NULL
    )''');
  }
  Future<int> insert(String table, Map<String, dynamic> data) async => (await database).insert(table, data);
  Future<List<Map<String, dynamic>>> queryAll(String table) async => (await database).query(table, orderBy: 'id DESC');
  Future<int> delete(String table, int id) async => (await database).delete(table, where: 'id = ?', whereArgs: [id]);
  Future<int> updateTask(TaskModel t) async => (await database).update('tasks', t.toMap(), where: 'id = ?', whereArgs: [t.id]);
}