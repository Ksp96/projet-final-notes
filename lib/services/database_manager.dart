import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
import '../modele/note.dart';

/// Gère toutes les opérations sur la base de données locale SQLite.
class DatabaseManager {
  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await initialisation();
    return _database!;
  }

  /// Initialise la base et crée la table "notes".
  Future<Database> initialisation() async {
    final chemin = join(await getDatabasesPath(), 'notes.db');
    return openDatabase(
      chemin,
      version: 1,
      onCreate: (db, version) async {
        await db.execute('''
          CREATE TABLE notes(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            contenu TEXT
          )
        ''');
      },
    );
  }

  /// Récupère toutes les notes.
  Future<List<Note>> getAllNotes() async {
    final db = await database;
    final resultats = await db.query('notes');
    return resultats.map((ligne) => Note.fromMap(ligne)).toList();
  }

  /// Insère une nouvelle note.
  Future<int> insertNote(Note note) async {
    final db = await database;
    return db.insert(
      'notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  /// Met à jour une note existante.
  Future<int> updateNote(Note note) async {
    final db = await database;
    return db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  /// Supprime une note par son id.
  Future<int> deleteNote(int id) async {
    final db = await database;
    return db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }
}
