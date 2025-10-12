import 'package:flutter/services.dart';
import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import 'package:myapp/src/shared/models/player_model.dart';
import 'package:csv/csv.dart';

class DatabaseService {
  // Singleton pattern
  static final DatabaseService _instance = DatabaseService._internal();
  factory DatabaseService() => _instance;
  DatabaseService._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'squad_organizer.db');

    return await openDatabase(
      path,
      version: 2,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE players(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            name TEXT NOT NULL,
            jerseyNumber INTEGER,
            position TEXT,
            photoPath TEXT,
            ticket TEXT
          )
        ''');
      },
      onUpgrade: (db, oldVersion, newVersion) async {
        if (oldVersion < 2) {
          await db.execute("ALTER TABLE players ADD COLUMN ticket TEXT");
        }
      },
    );
  }

  Future<void> importPlayersFromCsv() async {
    final db = await database;
    final String csvData = await rootBundle.loadString('assets/players.csv');
    final List<List<dynamic>> csvTable = const CsvToListConverter().convert(csvData, eol: '\n');

    // Skip header row
    for (var i = 1; i < csvTable.length; i++) {
      final row = csvTable[i];
      final player = Player(
        jerseyNumber: row[0] != null ? int.tryParse(row[0].toString()) : null,
        name: row[1] ?? '',
        ticket: row[2] ?? '',
        position: row[3] ?? '',
      );
      await insertPlayer(player);
    }
  }

  Future<void> insertPlayer(Player player) async {
    final db = await database;
    await db.insert('players', player.toMap(), conflictAlgorithm: ConflictAlgorithm.replace);
  }

  Future<List<Player>> getPlayers() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('players');

    return List.generate(maps.length, (i) {
      return Player.fromMap(maps[i]);
    });
  }

  Future<void> updatePlayer(Player player) async {
    final db = await database;
    await db.update(
      'players',
      player.toMap(),
      where: 'id = ?',
      whereArgs: [player.id],
    );
  }

  Future<void> deletePlayer(int id) async {
    final db = await database;
    await db.delete(
      'players',
      where: 'id = ?',
      whereArgs: [id],
    );
  }
}
