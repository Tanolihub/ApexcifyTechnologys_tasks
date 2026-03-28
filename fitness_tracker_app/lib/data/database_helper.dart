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
    String path = join(await getDatabasesPath(), 'fitness_tracker.db');
    return await openDatabase(
      path,
      version: 1,
      onCreate: _onCreate,
    );
  }

  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE activities (
        id TEXT PRIMARY KEY,
        date TEXT,
        steps INTEGER,
        calories REAL,
        water REAL
      )
    ''');
    await db.execute('''
      CREATE TABLE workouts (
        id TEXT PRIMARY KEY,
        type TEXT,
        duration REAL,
        calories_burned REAL,
        timestamp TEXT
      )
    ''');
  }

  // Activity Operations
  Future<int> insertActivity(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert('activities', row, conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Map<String, dynamic>>> queryAllActivities() async {
    Database db = await database;
    return await db.query('activities', orderBy: 'date DESC');
  }

  Future<Map<String, dynamic>?> queryActivityByDate(String date) async {
    Database db = await database;
    List<Map<String, dynamic>> results = await db.query(
      'activities',
      where: 'date = ?',
      whereArgs: [date],
    );
    return results.isNotEmpty ? results.first : null;
  }

  // Workout Operations
  Future<int> insertWorkout(Map<String, dynamic> row) async {
    Database db = await database;
    return await db.insert('workouts', row);
  }

  Future<List<Map<String, dynamic>>> queryAllWorkouts() async {
    Database db = await database;
    return await db.query('workouts', orderBy: 'timestamp DESC');
  }

  Future<List<Map<String, dynamic>>> queryWeeklyActivities() async {
    Database db = await database;
    // Get last 7 days summary
    return await db.query(
      'activities',
      orderBy: 'date DESC',
      limit: 7,
    );
  }
}
