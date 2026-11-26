import 'dart:async';
import 'dart:io';
import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite/sqflite.dart';

class AppDatabase {
  static const String dbName = 'navdeck_v3.db';
  static const String bundledDbAssetPath = 'assets/db/navdeck_prebuilt_v2.db';
  static const int schemaVersion = 4;

  Database? _db;
  Completer<Database>? _initCompleter;
  final String? customDbPath;
  final DatabaseFactory? customFactory;
  final bool copyPrebuiltIfMissing;

  AppDatabase({
    this.customDbPath,
    this.customFactory,
    this.copyPrebuiltIfMissing = true,
  });

  /// Single-flight database initialization so concurrent callers never open
  /// duplicate connections.
  Future<Database> get database async {
    if (_db != null && _db!.isOpen) return _db!;
    if (_initCompleter != null) return _initCompleter!.future;

    _initCompleter = Completer<Database>();
    try {
      final opened = await _initDb();
      _db = opened;
      _initCompleter!.complete(opened);
      return opened;
    } catch (e, st) {
      _initCompleter!.completeError(e, st);
      _initCompleter = null;
      rethrow;
    }
  }

  Future<Database> _initDb() async {
    final factory = customFactory ?? databaseFactory;
    final String path;
    if (customDbPath != null) {
      path = customDbPath!;
    } else {
      final dbDir = await factory.getDatabasesPath();
      path = p.join(dbDir, dbName);
    }

    if (copyPrebuiltIfMissing && customDbPath == null) {
      final dbFile = File(path);
      if (!await dbFile.exists()) {
        await _tryCopyPrebuiltDatabase(dbFile);
      }
    }

    return await factory.openDatabase(
      path,
      options: OpenDatabaseOptions(
        version: schemaVersion,
        onConfigure: (db) async {
          await db.execute('PRAGMA foreign_keys = ON');
        },
        onCreate: (db, version) async {
          await _createTables(db);
        },
        onUpgrade: (db, oldVersion, newVersion) async {
          await _migrateDb(db, oldVersion, newVersion);
        },
      ),
    );
  }

  /// Copies the bundled prebuilt SQLite database atomically via a `.tmp` file
  /// on first launch if present in Flutter assets. Never overwrites an existing DB.
  Future<void> _tryCopyPrebuiltDatabase(File targetDbFile) async {
    try {
      final byteData = await rootBundle.load(bundledDbAssetPath);
      final bytes = byteData.buffer.asUint8List(
        byteData.offsetInBytes,
        byteData.lengthInBytes,
      );
      if (bytes.isEmpty) return;

      await targetDbFile.parent.create(recursive: true);
      final tempFile = File('${targetDbFile.path}.tmp');
      await tempFile.writeAsBytes(bytes, flush: true);
      await tempFile.rename(targetDbFile.path);
    } catch (_) {
      // If bundled asset is not present (e.g. unit test environment),
      // onCreate will initialize the empty schema cleanly.
    }
  }

  Future<void> _createTables(Database db) async {
    await db.execute('''
      CREATE TABLE IF NOT EXISTS subjects (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        description TEXT,
        color_hex TEXT NOT NULL DEFAULT '#D98A9C',
        sort_order INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS chapters (
        id TEXT PRIMARY KEY,
        subject_id TEXT NOT NULL,
        name TEXT NOT NULL,
        description TEXT,
        sort_order INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        active_round INTEGER NOT NULL DEFAULT 1,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        FOREIGN KEY (subject_id) REFERENCES subjects (id) ON DELETE RESTRICT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS question_banks (
        id TEXT PRIMARY KEY,
        name TEXT NOT NULL,
        version TEXT NOT NULL DEFAULT '1.0.0',
        schema_version TEXT NOT NULL DEFAULT '1.0',
        source_type TEXT NOT NULL DEFAULT 'navdeck_package',
        description TEXT,
        package_hash TEXT,
        source_pdf_path TEXT,
        is_archived INTEGER NOT NULL DEFAULT 0,
        import_warnings_json TEXT NOT NULL DEFAULT '[]',
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS questions (
        id TEXT PRIMARY KEY,
        bank_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        chapter_id TEXT NOT NULL,
        source_question_number TEXT NOT NULL,
        difficulty TEXT NOT NULL,
        question_type TEXT NOT NULL,
        marks INTEGER NOT NULL DEFAULT 1,
        content_blocks_json TEXT NOT NULL,
        answer_blocks_json TEXT NOT NULL DEFAULT '[]',
        assets_json TEXT NOT NULL DEFAULT '[]',
        plain_text_search TEXT NOT NULL,
        content_hash TEXT NOT NULL,
        schema_version TEXT NOT NULL DEFAULT '1.0',
        source_type TEXT NOT NULL DEFAULT 'unverified',
        provenance_json TEXT NOT NULL DEFAULT '{}',
        has_extraction_warning INTEGER NOT NULL DEFAULT 0,
        extraction_warning_note TEXT,
        needs_review INTEGER NOT NULL DEFAULT 0,
        is_archived INTEGER NOT NULL DEFAULT 0,
        is_out_of_syllabus INTEGER NOT NULL DEFAULT 0,
        out_of_syllabus_at INTEGER,
        created_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        FOREIGN KEY (subject_id) REFERENCES subjects (id) ON DELETE RESTRICT,
        FOREIGN KEY (chapter_id) REFERENCES chapters (id) ON DELETE RESTRICT
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS question_tags (
        question_id TEXT PRIMARY KEY,
        is_doubt INTEGER NOT NULL DEFAULT 0,
        is_revision INTEGER NOT NULL DEFAULT 0,
        is_bookmark INTEGER NOT NULL DEFAULT 0,
        updated_at INTEGER NOT NULL,
        FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS question_round_status (
        question_id TEXT NOT NULL,
        chapter_id TEXT NOT NULL,
        subject_id TEXT NOT NULL,
        round_number INTEGER NOT NULL,
        is_solved INTEGER NOT NULL DEFAULT 0,
        solved_at INTEGER NOT NULL,
        session_id TEXT,
        PRIMARY KEY (question_id, round_number),
        FOREIGN KEY (question_id) REFERENCES questions (id) ON DELETE CASCADE
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS practice_sessions (
        id TEXT PRIMARY KEY,
        title TEXT NOT NULL,
        filter_config_json TEXT NOT NULL,
        ordered_question_ids_json TEXT NOT NULL,
        remaining_question_ids_json TEXT NOT NULL,
        per_question_status_json TEXT NOT NULL,
        current_index INTEGER NOT NULL DEFAULT 0,
        is_completed INTEGER NOT NULL DEFAULT 0,
        started_at INTEGER NOT NULL,
        updated_at INTEGER NOT NULL,
        completed_at INTEGER
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS attempt_history (
        id TEXT PRIMARY KEY,
        question_id TEXT NOT NULL,
        session_id TEXT,
        round_number INTEGER NOT NULL,
        action TEXT NOT NULL,
        timestamp INTEGER NOT NULL
      )
    ''');

    await db.execute('''
      CREATE TABLE IF NOT EXISTS app_settings (
        key TEXT PRIMARY KEY,
        value TEXT NOT NULL
      )
    ''');

    await _createIndexes(db);
  }

  Future<void> _createIndexes(Database db) async {
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_chapters_subject ON chapters(subject_id, is_archived, sort_order)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_questions_subject_chapter ON questions(subject_id, chapter_id, is_archived)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_questions_bank ON questions(bank_id, source_question_number)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_questions_diff_type ON questions(difficulty, question_type, marks)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_tags_flags ON question_tags(is_doubt, is_revision, is_bookmark)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_round_status ON question_round_status(chapter_id, round_number, is_solved)');
    await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_questions_syllabus ON questions(is_out_of_syllabus, is_archived, bank_id)');
  }

  Future<void> _migrateDb(Database db, int oldVersion, int newVersion) async {
    final cols = await db.rawQuery('PRAGMA table_info(questions)');
    final colNames = cols.map((c) => c['name'] as String).toSet();
    if (oldVersion < 3) {
      if (!colNames.contains('is_out_of_syllabus')) {
        await db.execute(
          'ALTER TABLE questions ADD COLUMN is_out_of_syllabus INTEGER NOT NULL DEFAULT 0',
        );
      }
      if (!colNames.contains('out_of_syllabus_at')) {
        await db.execute(
          'ALTER TABLE questions ADD COLUMN out_of_syllabus_at INTEGER',
        );
      }
    }
    if (oldVersion < 4) {
      if (!colNames.contains('source_type')) {
        await db.execute(
          "ALTER TABLE questions ADD COLUMN source_type TEXT NOT NULL DEFAULT 'unverified'",
        );
      }
      if (!colNames.contains('provenance_json')) {
        await db.execute(
          "ALTER TABLE questions ADD COLUMN provenance_json TEXT NOT NULL DEFAULT '{}'",
        );
      }
    }
    await _createIndexes(db);
  }

  Future<void> close() async {
    if (_db != null && _db!.isOpen) {
      await _db!.close();
    }
    _db = null;
    _initCompleter = null;
  }
}
