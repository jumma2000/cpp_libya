import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:path/path.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'progress_notifier.dart';

class LocalDb {
  static Database? _db;

  // ================== الويب: SharedPreferences ==================
  static const String _webProgressKey = 'web_lesson_progress';
  static const String _webStateKey = 'web_app_state';

  static Future<Map<String, String>> _getWebMap(String key) async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(key);
    if (raw == null) return {};
    return Map<String, String>.from(jsonDecode(raw) as Map);
  }

  static Future<void> _setWebMap(String key, Map<String, String> map) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(key, jsonEncode(map));
  }

  // ================== الأندرويد/الكمبيوتر: SQLite ==================
  static Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb();
    return _db!;
  }

  static Future<Database> _initDb() async {
    if (Platform.isWindows || Platform.isLinux || Platform.isMacOS) {
      sqfliteFfiInit();
      databaseFactory = databaseFactoryFfi;
    }
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'cpp_libya.db');

    return openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE lesson_progress (
            lesson_id INTEGER PRIMARY KEY,
            score INTEGER NOT NULL,
            total INTEGER NOT NULL,
            grade TEXT NOT NULL,
            updated_at TEXT NOT NULL
          )
        ''');
        await db.execute('''
          CREATE TABLE app_state (
            key TEXT PRIMARY KEY,
            value TEXT NOT NULL
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute('''
            CREATE TABLE app_state (
              key TEXT PRIMARY KEY,
              value TEXT NOT NULL
            )
          ''');
        }
      },
    );
  }

  // ================== saveProgress ==================
  static Future<void> saveProgress({
    required int lessonId,
    required int score,
    required int total,
    required String grade,
  }) async {
    if (kIsWeb) {
      final map = await _getWebMap(_webProgressKey);
      map['$lessonId'] = jsonEncode({
        'lesson_id': lessonId,
        'score': score,
        'total': total,
        'grade': grade,
        'updated_at': DateTime.now().toIso8601String(),
      });
      await _setWebMap(_webProgressKey, map);
      ProgressNotifier.notify();
      return;
    }
    final db = await database;
    await db.insert(
      'lesson_progress',
      {
        'lesson_id': lessonId,
        'score': score,
        'total': total,
        'grade': grade,
        'updated_at': DateTime.now().toIso8601String(),
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
    ProgressNotifier.notify();
  }

  // ================== getAllProgress ==================
  static Future<Map<int, Map<String, dynamic>>> getAllProgress() async {
    if (kIsWeb) {
      final map = await _getWebMap(_webProgressKey);
      final result = <int, Map<String, dynamic>>{};
      for (final entry in map.entries) {
        final id = int.tryParse(entry.key);
        if (id != null) {
          result[id] = Map<String, dynamic>.from(jsonDecode(entry.value) as Map);
        }
      }
      return result;
    }
    final db = await database;
    final rows = await db.query('lesson_progress');
    return {for (final row in rows) row['lesson_id'] as int: row};
  }

  // ================== saveLastLesson ==================
  static Future<void> saveLastLesson(int lessonId) async {
    if (kIsWeb) {
      final map = await _getWebMap(_webStateKey);
      map['last_lesson_id'] = '$lessonId';
      await _setWebMap(_webStateKey, map);
      return;
    }
    final db = await database;
    await db.insert(
      'app_state',
      {'key': 'last_lesson_id', 'value': lessonId.toString()},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ================== getLastLessonId ==================
  static Future<int?> getLastLessonId() async {
    if (kIsWeb) {
      final map = await _getWebMap(_webStateKey);
      final v = map['last_lesson_id'];
      return v == null ? null : int.tryParse(v);
    }
    final db = await database;
    final rows = await db.query(
      'app_state',
      where: 'key = ?',
      whereArgs: ['last_lesson_id'],
    );
    if (rows.isEmpty) return null;
    return int.tryParse(rows.first['value'] as String);
  }

  // ================== resetAllProgress ==================
  static Future<void> resetAllProgress() async {
    if (kIsWeb) {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove(_webProgressKey);
      await prefs.remove(_webStateKey);
      ProgressNotifier.notify();
      return;
    }
    final db = await database;
    await db.delete('lesson_progress');
    await db.delete('app_state');
    ProgressNotifier.notify();
  }
}
