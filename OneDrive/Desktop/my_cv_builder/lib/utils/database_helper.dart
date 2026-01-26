import 'dart:io';
import 'package:path/path.dart';
import 'package:path_provider/path_provider.dart';
import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  // Singleton pattern
  static final DatabaseHelper _instance = DatabaseHelper._internal();
  factory DatabaseHelper() => _instance;
  DatabaseHelper._internal();

  static Database? _database;

  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  Future<Database> _initDatabase() async {
    Directory documentsDirectory = await getApplicationDocumentsDirectory();
    String path = join(documentsDirectory.path, 'cv_builder.db');

    return await openDatabase(
      path,
      version: 3,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  Future<void> _onUpgrade(Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      // Drop all old broken tables
      await db.execute("DROP TABLE IF EXISTS careerObjective");
      await db.execute("DROP TABLE IF EXISTS skills");
      await db.execute("DROP TABLE IF EXISTS employmentHistory");
      await db.execute(
        "DROP TABLE IF EXISTS education",
      ); // This will drop old education table if exists
      await db.execute("DROP TABLE IF EXISTS professionalInfo");

      // Recreate them with correct schema
      await _onCreate(db, newVersion);
    }

    // If you need to add education table in future versions
    if (oldVersion < 3) {
      await db.execute('''
      CREATE TABLE IF NOT EXISTS education (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        personalInfoId INTEGER NOT NULL,
        educationType TEXT NOT NULL,
        degreeName TEXT,
        instituteName TEXT,
        admissionYear TEXT,
        passingYear TEXT NOT NULL,
        marksPercent REAL,
        created_at TEXT DEFAULT (datetime('now')),
        FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
      )
    ''');
    }
  }

  Future<void> _onCreate(Database db, int version) async {
    var batch = db.batch();

    // 1. Personal Information (1 row per CV)
    batch.execute('''
    CREATE TABLE personalInfo (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      name TEXT NOT NULL,
      email TEXT,
      dob TEXT,
      number TEXT,
      address TEXT,
      profileImg TEXT,
      created_at TEXT DEFAULT (datetime('now'))
    )
  ''');

    // 2. Professional Summary / Objective (1 row per CV)
    batch.execute('''
    CREATE TABLE careerObjective (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      personalInfoId INTEGER NOT NULL,
      objective TEXT,
      FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
    )
  ''');

    // 3. Skills (many per CV)
    batch.execute('''
    CREATE TABLE skills (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      personalInfoId INTEGER,
      skillName TEXT NOT NULL,
      level TEXT,
      years TEXT,
      FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
    )
  ''');

    // 4. Employment History (many jobs per CV)
    batch.execute('''
    CREATE TABLE employmentHistory (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      personalInfoId INTEGER,
      company TEXT,
      position TEXT,
      startDate TEXT,
      endDate TEXT,
      currentJob INTEGER DEFAULT 0,
      description TEXT,
      FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
    )
  ''');

    // 5. Professional Info
    batch.execute('''
    CREATE TABLE professionalInfo (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      personalInfoId INTEGER,
      profession TEXT,
      experienceLevel TEXT,
      linkedin TEXT,
      github TEXT,
      website TEXT,
      FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
    )
  ''');

    // 6. Education Details (NEW TABLE)
    batch.execute('''
    CREATE TABLE education (
      id INTEGER PRIMARY KEY AUTOINCREMENT,
      personalInfoId INTEGER NOT NULL,
      educationType TEXT NOT NULL,  -- 'high_school', 'intermediate', 'bachelor', 'master'
      degreeName TEXT,              -- For degrees only (bachelor, master)
      instituteName TEXT,
      admissionYear TEXT,
      passingYear TEXT NOT NULL,
      marksPercent REAL,            -- Store as decimal for percentage
      created_at TEXT DEFAULT (datetime('now')),
      FOREIGN KEY (personalInfoId) REFERENCES personalInfo(id) ON DELETE CASCADE
    )
  ''');

    await batch.commit(noResult: true);
  }
}
