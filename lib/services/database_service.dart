import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/scan_result.dart';

class DatabaseService {
  static Database? _database;
  static const String _tableName = 'scans';

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDB();
    return _database!;
  }

  Future<Database> _initDB() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'partscan.db');

    return await openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE $_tableName (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name_en TEXT NOT NULL,
            name_ar TEXT NOT NULL,
            name_fr TEXT NOT NULL,
            confidence TEXT NOT NULL,
            function_desc TEXT NOT NULL,
            fits_vehicles TEXT NOT NULL,
            estimated_lifespan TEXT NOT NULL,
            image_path TEXT NOT NULL,
            created_at TEXT NOT NULL
          )
        ''');
      },
    );
  }

  /// Insert a scan result
  Future<int> insertScan(ScanResult result) async {
    final db = await database;
    return await db.insert(_tableName, result.toMap());
  }

  /// Get all scans ordered by date (newest first)
  Future<List<ScanResult>> getAllScans() async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      orderBy: 'created_at DESC',
    );
    return maps.map((map) => ScanResult.fromMap(map)).toList();
  }

  /// Get a single scan by ID
  Future<ScanResult?> getScan(int id) async {
    final db = await database;
    final maps = await db.query(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
    if (maps.isEmpty) return null;
    return ScanResult.fromMap(maps.first);
  }

  /// Delete a scan by ID
  Future<int> deleteScan(int id) async {
    final db = await database;
    return await db.delete(
      _tableName,
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  /// Clear all scans
  Future<int> clearAll() async {
    final db = await database;
    return await db.delete(_tableName);
  }

  /// Get total scan count
  Future<int> getCount() async {
    final db = await database;
    final result = await db.rawQuery('SELECT COUNT(*) as count FROM $_tableName');
    return Sqflite.firstIntValue(result) ?? 0;
  }
}
