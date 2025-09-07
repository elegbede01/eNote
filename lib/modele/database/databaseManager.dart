import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';
//import 'package:enote/modele/Redacteur.dart';
import 'package:enote/modele/note.dart';
import 'package:enote/modele/utilisateur.dart';

class DatabaseManager {
  // référence de la base
  static Database? _database;

  // Getter : initialise si la base n'existe pas
  static Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initialisation();
    return _database!;
  }

  // Initialisation de la base
  static Future<Database> _initialisation() async {
    return await openDatabase(
      join(await getDatabasesPath(), 'enote_database.db'),
      version: 1,
      onCreate: (db, version) async {
        //Creation de la table Utilisateurs

        await db.execute(''' 
          CREATE TABLE utilisateurs(
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            nomUtilisateur TEXT NOT NULL UNIQUE,
            nom TEXT NOT NULL,
            prenom TEXT NOT NULL,
            email TEXT NOT NULL UNIQUE,
            motdePasse TEXT NOT NULL,
            confirmeMotdePasse TEXT NOT NULL
          )
        ''');
        // Creation de la table note
        await db.execute(''' 
          CREATE TABLE notes (
            id INTEGER PRIMARY KEY AUTOINCREMENT,
            titre TEXT NOT NULL,
            date TEXT,
            noteTexte TEXT NOT NULL
            )
        ''');
      },
    );
  }

  // CRUD POUR UTILISATEURS
  //Verifions si l'utilisateur existe déjà dqns lq base
  static Future<bool> existeUtilisateur(String email) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'utilisateurs',
      where: 'email = ?',
      whereArgs: [email],
    );
    return result.isNotEmpty;
  }

  //pour authentification avec nomUtilisateur et motdePasse
  static Future<Utilisateur?> authentifierUtilisateur(
    String nomUtilisateur,
    String motdePasse,
  ) async {
    final db = await database;
    final List<Map<String, dynamic>> result = await db.query(
      'utilisateurs',
      where: 'nomUtilisateur = ? AND motdePasse = ?',
      whereArgs: [nomUtilisateur, motdePasse],
    );
    if (result.isNotEmpty) {
      return Utilisateur(
        id: result.first['id'],
        nomUtilisateur: result.first['nomUtilisateur'],
        nom: result.first['nom'],
        prenom: result.first['prenom'],
        email: result.first['email'],
        motdePasse: result.first['motdePasse'],
        confirmeMotdePasse: result.first['confirmeMotdePasse'],
      );
    } else {
      return null; //si utilisateur non trouve
    }
  } // fin authentifier

  // Insertion
  static Future<void> insertUtilisateur(Utilisateur utilisateur) async {
    final db = await database;
    await db.insert(
      'utilisateurs',
      utilisateur.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Modification
  static Future<void> updateUtilisateur(Utilisateur utilisateur) async {
    final db = await database;
    await db.update(
      'utilisateurs',
      utilisateur.toMap(),
      where: 'id = ?',
      whereArgs: [utilisateur.id],
    );
  }

  // Suppression
  static Future<void> deleteUtilisateur(int id) async {
    final db = await database;
    await db.delete('utilisateurs', where: 'id = ?', whereArgs: [id]);
  }

  // Lecture
  static Future<List<Utilisateur>> getAllUtilisateurs() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('utilisateurs');
    return List.generate(maps.length, (i) {
      return Utilisateur(
        id: maps[i]['id'],
        nomUtilisateur: maps[i]['nomUtilisateur'],
        nom: maps[i]['nom'],
        prenom: maps[i]['prenom'],
        email: maps[i]['email'],
        motdePasse: maps[i]['motdePasse'],
        confirmeMotdePasse: maps[i]['confirmeMotdePasse'],
      );
    });
  }

  // CRUD POUR NOTE
  // Insertion
  static Future<void> insertNote(Note note) async {
    final db = await database;
    await db.insert(
      'notes',
      note.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // Modification
  static Future<void> updateNote(Note note) async {
    final db = await database;
    await db.update(
      'notes',
      note.toMap(),
      where: 'id = ?',
      whereArgs: [note.id],
    );
  }

  // Suppression
  static Future<void> deleteNote(int id) async {
    final db = await database;
    await db.delete('notes', where: 'id = ?', whereArgs: [id]);
  }

  // Lecture
  static Future<List<Note>> getAllNotes() async {
    final db = await database;
    final List<Map<String, dynamic>> maps = await db.query('notes');
    return List.generate(maps.length, (i) {
      return Note(
        id: maps[i]['id'],
        titre: maps[i]['titre'],
        date: DateTime.parse(maps[i]['date']),
        noteTexte: maps[i]['noteTexte'],
      );
    });
  }
}
