import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/fitness_activity.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._init();
  static Database? _database;

  DatabaseHelper._init();

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB('fitness.db');
    return _database!;
  }

  Future<Database> _initDB(String filePath) async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, filePath);

    return await openDatabase(
      path,
      version: 1,
      onCreate: _createDB,
    );
  }

  Future _createDB(Database db, int version) async {
    await db.execute('''
      CREATE TABLE activities (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        date TEXT NOT NULL,
        steps INTEGER NOT NULL,
        workoutType TEXT NOT NULL,
        workoutMinutes INTEGER NOT NULL,
        caloriesBurned INTEGER NOT NULL
      )
    ''');
  }

  Future<int> insertActivity(FitnessActivity activity) async {
    final db = await database;
    return await db.insert('activities', activity.toMap());
  }

  Future<List<FitnessActivity>> getAllActivities() async {
    final db = await database;
    final result = await db.query('activities', orderBy: 'date DESC');
    return result.map((map) => FitnessActivity.fromMap(map)).toList();
  }

  Future<List<FitnessActivity>> getActivitiesByDateRange(
      DateTime start, DateTime end) async {
    final db = await database;
    final result = await db.query(
      'activities',
      where: 'date BETWEEN ? AND ?',
      whereArgs: [start.toIso8601String(), end.toIso8601String()],
      orderBy: 'date DESC',
    );
    return result.map((map) => FitnessActivity.fromMap(map)).toList();
  }

  Future<int> deleteActivity(int id) async {
    final db = await database;
    return await db.delete('activities', where: 'id = ?', whereArgs: [id]);
  }

  Future close() async {
    final db = await database;
    db.close();
  }
}
