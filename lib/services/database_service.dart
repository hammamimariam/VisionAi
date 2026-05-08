import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'auth_service.dart';
import '../models/result_model.dart';

class DatabaseService {
  static Database? _database;
  static const String _tableName = 'results';

  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  static Future<Database> _initDB() async {
    final path = join(await getDatabasesPath(), 'visionai.db');
    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            uid TEXT NOT NULL,
            type TEXT NOT NULL,
            title TEXT NOT NULL,
            content TEXT NOT NULL,
            imagePath TEXT,
            createdAt TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          try {
            await db.execute('ALTER TABLE $_tableName ADD COLUMN uid TEXT');
          } catch (_) {
            // Column may already exist or other error; ignore for now
          }
        }
      },
    );
  }

  // ── CRUD operations ────────────────────────────────────────────────────────

  static Future<int> insertResult(ResultModel result) async {
    final db = await database;
    final authService = AuthService();
    final uid = authService.currentUser?.uid ?? 'unknown';

    final map = result.toMap();
    map['uid'] = uid;
    return db.insert(_tableName, map);
  }

  static Future<List<ResultModel>> getResults() async {
    final db = await database;
    final authService = AuthService();
    final uid = authService.currentUser?.uid ?? 'unknown';

    final maps = await db.query(
      _tableName,
      where: 'uid = ?',
      whereArgs: [uid],
      orderBy: 'createdAt DESC',
    );
    return maps.map((e) => ResultModel.fromMap(e)).toList();
  }

  static Future<int> deleteResult(int id) async {
    final db = await database;
    final authService = AuthService();
    final uid = authService.currentUser?.uid ?? 'unknown';

    return db.delete(
      _tableName,
      where: 'id = ? AND uid = ?',
      whereArgs: [id, uid],
    );
  }

  static Future<void> clearAll() async {
    final db = await database;
    final authService = AuthService();
    final uid = authService.currentUser?.uid ?? 'unknown';

    await db.delete(_tableName, where: 'uid = ?', whereArgs: [uid]);
  }
}
