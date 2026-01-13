import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';

class DatabaseHelper {
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  static Database? _database;

  factory DatabaseHelper() => _instance;

  DatabaseHelper._internal();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    String path = join(await getDatabasesPath(), 'avocadiary.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    // Diaries 테이블 생성
    await db.execute('''
      CREATE TABLE diaries (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        weather TEXT NOT NULL,
        bedtime TEXT,
        wakeup TEXT,
        content TEXT,
        image_path TEXT
      )
    ''');

    // Todos 테이블 생성
    await db.execute('''
      CREATE TABLE todos (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        diary_id INTEGER NOT NULL,
        task TEXT NOT NULL,
        is_done INTEGER DEFAULT 0,
        FOREIGN KEY (diary_id) REFERENCES diaries (id) ON DELETE CASCADE
      )
    ''');
  }

  Future<int> insertDiary(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert('diaries', row);
  }

  Future<List<Map<String, dynamic>>> getDiariesByDate(String date) async {
    Database db = await database;
    return await db.query('diaries', where: 'date = ?', whereArgs: [date]);
  }
}