import 'package:sqflite/sqflite.dart';
import 'package:path/path.dart';
import '../models/character.dart';

class CharacterRepository {
  static Database? _database;
  
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }
  
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, 'tome.db');
    
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE characters (
            id TEXT PRIMARY KEY,
            data TEXT NOT NULL,
            created_at TEXT NOT NULL,
            updated_at TEXT NOT NULL,
            is_public INTEGER DEFAULT 0,
            owner_id TEXT
          )
        ''');
        
        await db.execute('''
          CREATE TABLE shared_characters (
            id TEXT PRIMARY KEY,
            character_data TEXT NOT NULL,
            original_owner_id TEXT,
            shared_at TEXT NOT NULL
          )
        ''');
      },
    );
  }
  
  // CRUD operations
  Future<List<Character>> getAllCharacters() async {
    final db = await database;
    final maps = await db.query('characters', orderBy: 'updated_at DESC');
    
    return maps.map((map) {
      final data = map['data'] as String;
      return Character.fromJson(
        Map<String, dynamic>.from(
          Uri.splitQueryString(data).map((k, v) => MapEntry(k, v))
        ),
      );
    }).toList();
  }
  
  Future<Character?> getCharacter(String id) async {
    final db = await database;
    final maps = await db.query(
      'characters',
      where: 'id = ?',
      whereArgs: [id],
    );
    
    if (maps.isEmpty) return null;
    
    // Parse JSON from data column
    // For simplicity, using direct JSON storage
    return null; // Implement actual parsing
  }
  
  Future<void> saveCharacter(Character character) async {
    final db = await database;
    
    await db.insert(
      'characters',
      {
        'id': character.id,
        'data': character.toJson().toString(),
        'created_at': character.createdAt.toIso8601String(),
        'updated_at': DateTime.now().toIso8601String(),
        'is_public': character.isPublic ? 1 : 0,
        'owner_id': character.ownerId,
      },
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }
  
  Future<void> deleteCharacter(String id) async {
    final db = await database;
    await db.delete('characters', where: 'id = ?', whereArgs: [id]);
  }
  
  // Sharing
  Future<void> shareCharacter(String characterId, String shareCode) async {
    // Generate shareable link/code
    // Store in shared_characters table
  }
  
  Future<Character?> importCharacter(String shareCode) async {
    // Import from share code
    return null;
  }
  
  // Search/filter
  Future<List<Character>> searchCharacters(String query) async {
    final db = await database;
    final maps = await db.query(
      'characters',
      where: 'data LIKE ?',
      whereArgs: ['%$query%'],
    );
    
    return maps.map((map) {
      // Parse character from data
      return Character.fromJson({});
    }).toList();
  }
}
