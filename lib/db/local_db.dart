import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/result_model.dart';

class LocalDB {
  static Database? _db;

  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDB();
    return _db!;
  }

  static Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'results.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE results(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            fileName TEXT,
            hpiValue REAL,
            heiValue REAL,
            feedback TEXT,
            latitude REAL,
            longitude REAL
          )
        ''');
      },
    );
  }

  static Future<int> insertResult(ResultModel result) async {
    final db = await database;
    return await db.insert('results', result.toMap());
  }

  static Future<List<ResultModel>> getResults() async {
    final db = await database;
    final data = await db.query('results', orderBy: 'id DESC');
    return data.map((e) => ResultModel.fromMap(e)).toList();
  }
}
