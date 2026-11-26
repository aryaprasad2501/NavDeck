import 'dart:convert';
import 'dart:math';
import 'package:crypto/crypto.dart';
import 'package:sqflite/sqflite.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import 'app_database.dart';

class StudyRepository {
  final AppDatabase _appDb;
  final Uuid _uuid = const Uuid();

  StudyRepository(this._appDb);

  Future<Database> get _db => _appDb.database;

  static String computeContentHash(List<ContentBlock> blocks, List<ContentBlock> answers) {
    final text = QuestionModel.computePlainText(blocks, answers);
    return sha256.convert(utf8.encode(text)).toString().substring(0, 16);
  }

  // ===========================================================================
  // SETTINGS
  // ===========================================================================

  Future<String?> getSetting(String key) async {
    final db = await _db;
    final rows = await db.query(
      'app_settings',
      where: 'key = ?',
      whereArgs: [key],
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return rows.first['value'] as String?;
  }

  Future<void> setSetting(String key, String value) async {
    final db = await _db;
    await db.insert(
      'app_settings',
      {'key': key, 'value': value},
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  // ===========================================================================
  // SUBJECTS & CHAPTERS CRUD
  // ===========================================================================

  Future<List<SubjectModel>> getSubjects({bool includeArchived = false}) async {
    final db = await _db;
    final rows = await db.query(
      'subjects',
      where: includeArchived ? null : 'is_archived = 0',
      orderBy: 'sort_order ASC, name ASC',
    );
    return rows.map((r) => SubjectModel.fromMap(r)).toList();
  }

  Future<SubjectModel?> getSubjectById(String id) async {
    final db = await _db;
    final rows = await db.query('subjects', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) return null;
    return SubjectModel.fromMap(rows.first);
  }

  Future<void> upsertSubject(SubjectModel subject) async {
    final db = await _db;
    await db.insert(
      'subjects',
      subject.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> reorderSubjects(List<String> subjectIds) async {
    final db = await _db;
    await db.transaction((txn) async {
      final now = DateTime.now().millisecondsSinceEpoch;
      for (var i = 0; i < subjectIds.length; i++) {
        await txn.update(
          'subjects',
          {'sort_order': i, 'updated_at': now},
          where: 'id = ?',
          whereArgs: [subjectIds[i]],
        );
      }
    });
  }

  Future<Map<String, int>> getSubjectImpactCounts(String subjectId) async {
    final db = await _db;
    final chCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM chapters WHERE subject_id = ?',
          [subjectId],
        )) ??
        0;
    final qCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM questions WHERE subject_id = ?',
          [subjectId],
        )) ??
        0;
    final histCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM question_round_status WHERE subject_id = ? AND is_solved = 1',
          [subjectId],
        )) ??
        0;
    return {
      'chapters': chCount,
      'questions': qCount,
      'solvedRecords': histCount,
    };
  }

  Future<void> archiveSubject(String subjectId, {required bool archive}) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        'subjects',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'id = ?',
        whereArgs: [subjectId],
      );
      await txn.update(
        'chapters',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'subject_id = ?',
        whereArgs: [subjectId],
      );
      await txn.update(
        'questions',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'subject_id = ?',
        whereArgs: [subjectId],
      );
    });
  }

  Future<void> deleteSubjectPermanently(String subjectId) async {
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('question_round_status', where: 'subject_id = ?', whereArgs: [subjectId]);
      await txn.delete('questions', where: 'subject_id = ?', whereArgs: [subjectId]);
      await txn.delete('chapters', where: 'subject_id = ?', whereArgs: [subjectId]);
      await txn.delete('subjects', where: 'id = ?', whereArgs: [subjectId]);
    });
  }

  Future<List<ChapterModel>> getChapters({
    String? subjectId,
    bool includeArchived = false,
  }) async {
    final db = await _db;
    final whereClauses = <String>[];
    final whereArgs = <Object?>[];

    if (subjectId != null) {
      whereClauses.add('subject_id = ?');
      whereArgs.add(subjectId);
    }
    if (!includeArchived) {
      whereClauses.add('is_archived = 0');
    }

    final rows = await db.query(
      'chapters',
      where: whereClauses.isEmpty ? null : whereClauses.join(' AND '),
      whereArgs: whereArgs.isEmpty ? null : whereArgs,
      orderBy: 'sort_order ASC, name ASC',
    );
    return rows.map((r) => ChapterModel.fromMap(r)).toList();
  }

  Future<ChapterModel?> getChapterById(String id) async {
    final db = await _db;
    final rows = await db.query('chapters', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) return null;
    return ChapterModel.fromMap(rows.first);
  }

  Future<void> upsertChapter(ChapterModel chapter) async {
    final db = await _db;
    await db.insert(
      'chapters',
      chapter.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> reorderChapters(String subjectId, List<String> chapterIds) async {
    final db = await _db;
    await db.transaction((txn) async {
      final now = DateTime.now().millisecondsSinceEpoch;
      for (var i = 0; i < chapterIds.length; i++) {
        await txn.update(
          'chapters',
          {'sort_order': i, 'updated_at': now},
          where: 'id = ? AND subject_id = ?',
          whereArgs: [chapterIds[i], subjectId],
        );
      }
    });
  }

  Future<Map<String, int>> getChapterImpactCounts(String chapterId) async {
    final db = await _db;
    final qCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM questions WHERE chapter_id = ?',
          [chapterId],
        )) ??
        0;
    final histCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM question_round_status WHERE chapter_id = ? AND is_solved = 1',
          [chapterId],
        )) ??
        0;
    return {
      'questions': qCount,
      'solvedRecords': histCount,
    };
  }

  Future<void> archiveChapter(String chapterId, {required bool archive}) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        'chapters',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'id = ?',
        whereArgs: [chapterId],
      );
      await txn.update(
        'questions',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'chapter_id = ?',
        whereArgs: [chapterId],
      );
    });
  }

  Future<void> deleteChapterPermanently(String chapterId) async {
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('question_round_status', where: 'chapter_id = ?', whereArgs: [chapterId]);
      await txn.delete('questions', where: 'chapter_id = ?', whereArgs: [chapterId]);
      await txn.delete('chapters', where: 'id = ?', whereArgs: [chapterId]);
    });
  }

  /// Prunes duplicate or empty orphaned chapters (such as old starter chapters
  /// like 'chap_sci_light' when canonical 'chap_Science_light_reflection_and_refraction' exists).
  Future<int> cleanupDuplicateOrEmptyChapters() async {
    final db = await _db;
    int deletedCount = 0;
    await db.transaction((txn) async {
      // 1. Remap known legacy/starter chapter IDs to canonical full package chapter IDs if canonical exists
      final remaps = {
        'chap_sci_light': 'chap_Science_light_reflection_and_refraction',
        'chap_sci_chemical': 'chap_Science_chemical_reactions_and_equations',
        'chap_math_real_numbers': 'chap_math_01',
        'chap_math_triangles': 'chap_math_06',
        'chap_math_trig': 'chap_math_08',
        'chap_math_stats': 'chap_math_13',
        'chap_sst_power': 'power-sharing',
        'chap_sst_dev': 'development',
      };

      for (final entry in remaps.entries) {
        final legacyId = entry.key;
        final canonicalId = entry.value;

        final canonicalCheck = await txn.query('chapters', where: 'id = ?', whereArgs: [canonicalId], limit: 1);
        if (canonicalCheck.isNotEmpty) {
          await txn.update(
            'questions',
            {'chapter_id': canonicalId},
            where: 'chapter_id = ? AND chapter_id != ?',
            whereArgs: [legacyId, canonicalId],
          );
          await txn.update(
            'question_round_status',
            {'chapter_id': canonicalId},
            where: 'chapter_id = ? AND chapter_id != ?',
            whereArgs: [legacyId, canonicalId],
          );
        }
      }

      // 2. Identify all chapters with 0 active questions
      final emptyRows = await txn.rawQuery('''
        SELECT c1.id, c1.name, c1.subject_id
        FROM chapters c1
        WHERE (SELECT COUNT(*) FROM questions q WHERE q.chapter_id = c1.id) = 0
      ''');

      for (final r in emptyRows) {
        final emptyId = r['id'] as String;
        final rawName = (r['name'] as String? ?? '');
        final cleanName = rawName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
        final subjId = (r['subject_id'] as String? ?? '');

        final isStarter = emptyId.startsWith('chap_sci_') ||
            emptyId.startsWith('chap_math_') ||
            emptyId.startsWith('chap_sst_');

        bool duplicateExists = false;
        final siblingRows = await txn.rawQuery('''
          SELECT c2.id, c2.name
          FROM chapters c2
          JOIN questions q ON q.chapter_id = c2.id
          WHERE (c2.subject_id = ? OR c2.subject_id LIKE ?) AND c2.id != ?
        ''', [subjId, '%${subjId.replaceAll('subj_', '')}%', emptyId]);

        for (final sib in siblingRows) {
          final sibName = (sib['name'] as String? ?? '').toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
          if (sibName.isNotEmpty && sibName == cleanName) {
            duplicateExists = true;
            break;
          }
        }

        if (isStarter || duplicateExists) {
          deletedCount += await txn.delete('chapters', where: 'id = ?', whereArgs: [emptyId]);
        }
      }
    });
    return deletedCount;
  }

  /// Returns count of questions by difficulty for each chapter.
  Future<Map<String, Map<Difficulty, int>>> getChapterDifficultyCounts() async {
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT
        chapter_id,
        difficulty,
        COUNT(id) AS count
      FROM questions
      WHERE is_archived = 0 AND is_out_of_syllabus = 0
      GROUP BY chapter_id, difficulty
    ''');

    final result = <String, Map<Difficulty, int>>{};
    for (final r in rows) {
      final chId = r['chapter_id'] as String;
      final diffStr = r['difficulty'] as String?;
      final diff = Difficulty.fromString(diffStr);
      final count = (r['count'] as int?) ?? 0;
      result.putIfAbsent(chId, () => {})[diff] = count;
    }
    return result;
  }

  // ===========================================================================
  // QUESTION BANKS CRUD & DUPLICATE DETECTION
  // ===========================================================================

  Future<List<QuestionBankModel>> getQuestionBanks({bool includeArchived = false}) async {
    final db = await _db;
    final rows = await db.query(
      'question_banks',
      where: includeArchived ? null : 'is_archived = 0',
      orderBy: 'updated_at DESC',
    );
    return rows.map((r) => QuestionBankModel.fromMap(r)).toList();
  }

  Future<QuestionBankModel?> getQuestionBankById(String id) async {
    final db = await _db;
    final rows = await db.query('question_banks', where: 'id = ?', whereArgs: [id], limit: 1);
    if (rows.isEmpty) return null;
    return QuestionBankModel.fromMap(rows.first);
  }

  Future<QuestionBankModel?> findDuplicateBank({String? bankId, String? packageHash}) async {
    final db = await _db;
    if (bankId != null && bankId.isNotEmpty) {
      final rows = await db.query('question_banks', where: 'id = ?', whereArgs: [bankId], limit: 1);
      if (rows.isNotEmpty) return QuestionBankModel.fromMap(rows.first);
    }
    if (packageHash != null && packageHash.isNotEmpty) {
      final rows = await db.query(
        'question_banks',
        where: 'package_hash = ?',
        whereArgs: [packageHash],
        limit: 1,
      );
      if (rows.isNotEmpty) return QuestionBankModel.fromMap(rows.first);
    }
    return null;
  }

  Future<Map<String, int>> getBankImpactCounts(String bankId) async {
    final db = await _db;
    final qCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM questions WHERE bank_id = ? AND is_out_of_syllabus = 0',
          [bankId],
        )) ??
        0;
    final outOfSyllabusCount = Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM questions WHERE bank_id = ? AND is_out_of_syllabus = 1',
          [bankId],
        )) ??
        0;
    final solvedCount = Sqflite.firstIntValue(await db.rawQuery('''
          SELECT COUNT(*) FROM question_round_status qrs
          INNER JOIN questions q ON q.id = qrs.question_id
          WHERE q.bank_id = ? AND qrs.is_solved = 1
        ''', [bankId])) ??
        0;
    final tagCount = Sqflite.firstIntValue(await db.rawQuery('''
          SELECT COUNT(*) FROM question_tags qt
          INNER JOIN questions q ON q.id = qt.question_id
          WHERE q.bank_id = ? AND (qt.is_doubt = 1 OR qt.is_revision = 1 OR qt.is_bookmark = 1)
        ''', [bankId])) ??
        0;
    return {
      'questions': qCount,
      'outOfSyllabusQuestions': outOfSyllabusCount,
      'solvedRecords': solvedCount,
      'taggedQuestions': tagCount,
    };
  }

  Future<void> updateQuestionBank(QuestionBankModel bank) async {
    final db = await _db;
    await db.update(
      'question_banks',
      bank.toMap(),
      where: 'id = ?',
      whereArgs: [bank.id],
    );
  }

  Future<void> archiveQuestionBank(String bankId, {required bool archive}) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        'question_banks',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'id = ?',
        whereArgs: [bankId],
      );
      await txn.update(
        'questions',
        {'is_archived': archive ? 1 : 0, 'updated_at': now},
        where: 'bank_id = ?',
        whereArgs: [bankId],
      );
    });
  }

  Future<void> deleteQuestionBankPermanently(String bankId) async {
    final db = await _db;
    await db.transaction((txn) async {
      await txn.execute('''
        DELETE FROM question_round_status
        WHERE question_id IN (SELECT id FROM questions WHERE bank_id = ?)
      ''', [bankId]);
      await txn.execute('''
        DELETE FROM question_tags
        WHERE question_id IN (SELECT id FROM questions WHERE bank_id = ?)
      ''', [bankId]);
      await txn.delete('questions', where: 'bank_id = ?', whereArgs: [bankId]);
      await txn.delete('question_banks', where: 'id = ?', whereArgs: [bankId]);
    });
  }

  /// Transactionally imports or updates a question bank package along with its subjects,
  /// chapters, and questions.
  ///
  /// [duplicateMode]:
  /// - 'skip': if bank exists, do nothing and return 0 imported
  /// - 'update': match questions by ID or (bank_id + source_question_number).
  ///   Preserve tags and round history. If contentHash changed substantially on a question
  ///   that already has solved/tag progress, set `needsReview = true`.
  /// - 'distinct': assign new bankId and new questionIds so it imports as an independent bank.
  Future<Map<String, int>> importQuestionBankTransactional({
    required QuestionBankModel bank,
    required List<SubjectModel> subjects,
    required List<ChapterModel> chapters,
    required List<QuestionModel> questions,
    String duplicateMode = 'update', // 'skip' | 'update' | 'distinct'
  }) async {
    final db = await _db;
    int insertedCount = 0;
    int updatedCount = 0;
    int flaggedForReviewCount = 0;
    int skippedCount = 0;

    await db.transaction((txn) async {
      final now = DateTime.now().millisecondsSinceEpoch;

      final existingBanks = await txn.query(
        'question_banks',
        where: 'id = ?',
        whereArgs: [bank.id],
        limit: 1,
      );

      if (existingBanks.isNotEmpty && duplicateMode == 'skip') {
        skippedCount = questions.length;
        return;
      }

      String effectiveBankId = bank.id;
      String effectiveBankName = bank.name;

      if (existingBanks.isNotEmpty && duplicateMode == 'distinct') {
        effectiveBankId = '${bank.id}_${now.toString().substring(8)}';
        effectiveBankName = '${bank.name} (Copy)';
      }

      final effectiveBank = bank.copyWith(
        id: effectiveBankId,
        name: effectiveBankName,
        updatedAt: now,
      );

      await txn.insert(
        'question_banks',
        effectiveBank.toMap(),
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // Map subject IDs (reuse existing subject by ID or matching name case-insensitively)
      final subjectIdMap = <String, String>{};
      for (final subj in subjects) {
        final byId = await txn.query('subjects', where: 'id = ?', whereArgs: [subj.id], limit: 1);
        if (byId.isNotEmpty) {
          subjectIdMap[subj.id] = subj.id;
        } else {
          final byName = await txn.query(
            'subjects',
            where: 'LOWER(name) = ?',
            whereArgs: [subj.name.trim().toLowerCase()],
            limit: 1,
          );
          if (byName.isNotEmpty) {
            subjectIdMap[subj.id] = byName.first['id'] as String;
          } else {
            await txn.insert('subjects', subj.toMap());
            subjectIdMap[subj.id] = subj.id;
          }
        }
      }

      // Map chapter IDs (reuse existing chapter by ID or matching name within subject)
      final chapterIdMap = <String, String>{};
      for (final ch in chapters) {
        final targetSubjectId = subjectIdMap[ch.subjectId] ?? ch.subjectId;
        final byId = await txn.query('chapters', where: 'id = ?', whereArgs: [ch.id], limit: 1);
        if (byId.isNotEmpty) {
          chapterIdMap[ch.id] = ch.id;
        } else {
          final byName = await txn.query(
            'chapters',
            where: 'subject_id = ? AND LOWER(name) = ?',
            whereArgs: [targetSubjectId, ch.name.trim().toLowerCase()],
            limit: 1,
          );
          if (byName.isNotEmpty) {
            chapterIdMap[ch.id] = byName.first['id'] as String;
          } else {
            await txn.insert(
              'chapters',
              ch.copyWith(subjectId: targetSubjectId).toMap(),
            );
            chapterIdMap[ch.id] = ch.id;
          }
        }
      }

      // Process questions
      final seenIdsInBatch = <String>{};
      for (final q in questions) {
        final targetSubjectId = subjectIdMap[q.subjectId] ?? q.subjectId;
        final targetChapterId = chapterIdMap[q.chapterId] ?? q.chapterId;

        String targetQuestionId = q.id;
        if (duplicateMode == 'distinct') {
          targetQuestionId = '${effectiveBankId}_${q.sourceQuestionNumber}_${_uuid.v4().substring(0, 6)}';
        }
        if (seenIdsInBatch.contains(targetQuestionId)) {
          skippedCount++;
          continue;
        }
        seenIdsInBatch.add(targetQuestionId);

        // Check if question already exists by ID or (bank_id + source_question_number)
        List<Map<String, Object?>> existingQRows = await txn.query(
          'questions',
          where: 'id = ?',
          whereArgs: [targetQuestionId],
          limit: 1,
        );
        if (existingQRows.isEmpty && duplicateMode == 'update') {
          final byNumRows = await txn.query(
            'questions',
            where: 'bank_id = ? AND chapter_id = ? AND source_question_number = ?',
            whereArgs: [effectiveBankId, targetChapterId, q.sourceQuestionNumber],
            limit: 1,
          );
          if (byNumRows.isNotEmpty) {
            final candidateId = byNumRows.first['id'] as String;
            if (!seenIdsInBatch.contains(candidateId)) {
              existingQRows = byNumRows;
              targetQuestionId = candidateId;
              seenIdsInBatch.add(candidateId);
            }
          }
        }

        final newPlainText = QuestionModel.computePlainText(q.contentBlocks, q.answerBlocks);
        final newHash = computeContentHash(q.contentBlocks, q.answerBlocks);

        if (existingQRows.isNotEmpty) {
          final existingQ = QuestionModel.fromMap(existingQRows.first);
          final hashChanged = existingQ.contentHash != newHash;

          // Check if user had history or tags on this question
          final hasSolvedHistory = Sqflite.firstIntValue(await txn.rawQuery(
                'SELECT COUNT(*) FROM question_round_status WHERE question_id = ? AND is_solved = 1',
                [targetQuestionId],
              ))! >
              0;
          final hasTags = Sqflite.firstIntValue(await txn.rawQuery(
                'SELECT COUNT(*) FROM question_tags WHERE question_id = ? AND (is_doubt = 1 OR is_revision = 1 OR is_bookmark = 1)',
                [targetQuestionId],
              ))! >
              0;

          final shouldFlagReview = hashChanged && (hasSolvedHistory || hasTags);
          if (shouldFlagReview) {
            flaggedForReviewCount++;
          }

          final updatedQ = q.copyWith(
            id: targetQuestionId,
            bankId: effectiveBankId,
            subjectId: targetSubjectId,
            chapterId: targetChapterId,
            plainTextSearch: newPlainText,
            contentHash: newHash,
            needsReview: shouldFlagReview || q.needsReview,
            extractionWarningNote: shouldFlagReview
                ? 'Question content changed during bank update; please verify your previous progress.'
                : q.extractionWarningNote,
            isOutOfSyllabus: existingQ.isOutOfSyllabus,
            outOfSyllabusAt: existingQ.outOfSyllabusAt,
            provenance: q.provenance.hasAnyMetadata ? q.provenance : existingQ.provenance,
            createdAt: existingQ.createdAt,
            updatedAt: now,
          );

          await txn.update(
            'questions',
            updatedQ.toMap(),
            where: 'id = ?',
            whereArgs: [targetQuestionId],
          );
          updatedCount++;
        } else {
          final freshQ = q.copyWith(
            id: targetQuestionId,
            bankId: effectiveBankId,
            subjectId: targetSubjectId,
            chapterId: targetChapterId,
            plainTextSearch: newPlainText,
            contentHash: newHash,
            isOutOfSyllabus: false,
            outOfSyllabusAt: null,
            createdAt: now,
            updatedAt: now,
          );
          await txn.insert('questions', freshQ.toMap());
          insertedCount++;
        }
      }
    });

    return {
      'inserted': insertedCount,
      'updated': updatedCount,
      'flaggedForReview': flaggedForReviewCount,
      'skipped': skippedCount,
    };
  }

  // ===========================================================================
  // QUESTIONS & CONTEXT-AWARE QUERIES
  // ===========================================================================

  static const String _questionSelectSql = '''
    SELECT
      q.*,
      s.name AS subject_name,
      c.name AS chapter_name,
      c.active_round AS active_round,
      qb.name AS bank_name,
      COALESCE(qt.is_doubt, 0) AS is_doubt,
      COALESCE(qt.is_revision, 0) AS is_revision,
      COALESCE(qt.is_bookmark, 0) AS is_bookmark,
      COALESCE(qrs.is_solved, 0) AS is_solved_active
    FROM questions q
    INNER JOIN subjects s ON s.id = q.subject_id
    INNER JOIN chapters c ON c.id = q.chapter_id
    LEFT JOIN question_banks qb ON qb.id = q.bank_id
    LEFT JOIN question_tags qt ON qt.question_id = q.id
    LEFT JOIN question_round_status qrs
      ON qrs.question_id = q.id AND qrs.round_number = c.active_round
  ''';

  Future<QuestionModel?> getQuestionById(String id) async {
    final db = await _db;
    final rows = await db.rawQuery('''
      $_questionSelectSql
      WHERE q.id = ?
      LIMIT 1
    ''', [id]);
    if (rows.isEmpty) return null;
    return QuestionModel.fromMap(rows.first);
  }

  Future<List<QuestionModel>> getQuestionsByIds(List<String> ids) async {
    if (ids.isEmpty) return [];
    final db = await _db;
    final placeholders = List.filled(ids.length, '?').join(',');
    final rows = await db.rawQuery('''
      $_questionSelectSql
      WHERE q.id IN ($placeholders)
    ''', ids);
    final byId = {for (final r in rows) r['id'] as String: QuestionModel.fromMap(r)};
    return ids.where(byId.containsKey).map((id) => byId[id]!).toList();
  }

  /// Unified context-aware query for Global, Subject, and Chapter lists:
  /// - [listType]: 'all' | 'doubt' | 'revision' | 'bookmark' | 'solved'
  /// Supports optional [limit] and [offset] pagination so thousands of questions
  /// never need to be decoded into memory at once.
  Future<List<QuestionModel>> queryQuestions({
    String listType = 'all',
    ContextFilter filter = const ContextFilter(),
    String? bankId,
    bool includeArchived = false,
    bool includeOutOfSyllabus = false,
    bool onlyOutOfSyllabus = false,
    int? limit,
    int? offset,
  }) async {
    final db = await _db;
    final where = <String>[];
    final args = <Object?>[];

    if (!includeArchived) {
      where.add('q.is_archived = 0 AND s.is_archived = 0 AND c.is_archived = 0');
    }
    if (onlyOutOfSyllabus) {
      where.add('q.is_out_of_syllabus = 1');
    } else if (!includeOutOfSyllabus) {
      where.add('q.is_out_of_syllabus = 0');
    }
    if (bankId != null) {
      where.add('q.bank_id = ?');
      args.add(bankId);
    }
    if (filter.subjectId != null) {
      where.add('q.subject_id = ?');
      args.add(filter.subjectId);
    }
    if (filter.chapterId != null) {
      where.add('q.chapter_id = ?');
      args.add(filter.chapterId);
    }
    if (filter.difficulty != null) {
      where.add('q.difficulty = ?');
      args.add(filter.difficulty!.label);
    }
    if (filter.questionType != null) {
      where.add('q.question_type = ?');
      args.add(filter.questionType!.label);
    }
    if (filter.searchQuery.trim().isNotEmpty) {
      where.add('(LOWER(q.plain_text_search) LIKE ? OR LOWER(q.source_question_number) LIKE ?)');
      final qStr = '%${filter.searchQuery.trim().toLowerCase()}%';
      args.add(qStr);
      args.add(qStr);
    }

    switch (listType) {
      case 'doubt':
        where.add('COALESCE(qt.is_doubt, 0) = 1');
        break;
      case 'revision':
        where.add('COALESCE(qt.is_revision, 0) = 1');
        break;
      case 'bookmark':
        where.add('COALESCE(qt.is_bookmark, 0) = 1');
        break;
      case 'solved':
        if (filter.specificRoundNumber != null) {
          where.add('''
            EXISTS (
              SELECT 1 FROM question_round_status qrs_hist
              WHERE qrs_hist.question_id = q.id
                AND qrs_hist.round_number = ?
                AND qrs_hist.is_solved = 1
            )
          ''');
          args.add(filter.specificRoundNumber);
        } else {
          where.add('COALESCE(qrs.is_solved, 0) = 1');
        }
        break;
      default:
        break;
    }

    if (filter.solvedInCurrentRound != null) {
      where.add('COALESCE(qrs.is_solved, 0) = ?');
      args.add(filter.solvedInCurrentRound! ? 1 : 0);
    }

    final whereSql = where.isEmpty ? '' : 'WHERE ${where.join(' AND ')}';
    final limitSql = limit != null ? 'LIMIT $limit OFFSET ${offset ?? 0}' : '';
    final rows = await db.rawQuery('''
      $_questionSelectSql
      $whereSql
      ORDER BY s.sort_order ASC, c.sort_order ASC, CAST(q.source_question_number AS INTEGER) ASC, q.created_at ASC
      $limitSql
    ''', args);

    return rows.map((r) => QuestionModel.fromMap(r)).toList();
  }

  /// Queries solved question records across past or all rounds for history view.
  Future<List<SolvedRoundEntry>> getSolvedRoundHistory({
    String? subjectId,
    String? chapterId,
    int? roundNumber,
    bool pastRoundsOnly = false,
  }) async {
    final db = await _db;
    final where = <String>[
      'qrs_all.is_solved = 1',
      'q.is_archived = 0',
      'q.is_out_of_syllabus = 0',
    ];
    final args = <Object?>[];

    if (subjectId != null) {
      where.add('q.subject_id = ?');
      args.add(subjectId);
    }
    if (chapterId != null) {
      where.add('q.chapter_id = ?');
      args.add(chapterId);
    }
    if (roundNumber != null) {
      where.add('qrs_all.round_number = ?');
      args.add(roundNumber);
    }
    if (pastRoundsOnly) {
      where.add('qrs_all.round_number < c.active_round');
    }

    final rows = await db.rawQuery('''
      SELECT
        qrs_all.question_id,
        qrs_all.chapter_id,
        qrs_all.subject_id,
        qrs_all.round_number,
        qrs_all.is_solved,
        qrs_all.solved_at,
        qrs_all.session_id,
        q.*,
        s.name AS subject_name,
        c.name AS chapter_name,
        c.active_round AS active_round,
        qb.name AS bank_name,
        COALESCE(qt.is_doubt, 0) AS is_doubt,
        COALESCE(qt.is_revision, 0) AS is_revision,
        COALESCE(qt.is_bookmark, 0) AS is_bookmark,
        COALESCE(qrs_curr.is_solved, 0) AS is_solved_active
      FROM question_round_status qrs_all
      INNER JOIN questions q ON q.id = qrs_all.question_id
      INNER JOIN subjects s ON s.id = q.subject_id
      INNER JOIN chapters c ON c.id = q.chapter_id
      LEFT JOIN question_banks qb ON qb.id = q.bank_id
      LEFT JOIN question_tags qt ON qt.question_id = q.id
      LEFT JOIN question_round_status qrs_curr
        ON qrs_curr.question_id = q.id AND qrs_curr.round_number = c.active_round
      WHERE ${where.join(' AND ')}
      ORDER BY qrs_all.solved_at DESC
    ''', args);

    return rows.map((r) {
      return SolvedRoundEntry(
        questionId: r['question_id'] as String,
        chapterId: r['chapter_id'] as String,
        subjectId: r['subject_id'] as String,
        roundNumber: r['round_number'] as int,
        isSolved: ((r['is_solved'] as int?) ?? 0) == 1,
        solvedAt: (r['solved_at'] as int?) ?? 0,
        sessionId: r['session_id'] as String?,
        question: QuestionModel.fromMap(r),
      );
    }).toList();
  }

  Future<void> upsertQuestion(QuestionModel question) async {
    final db = await _db;
    final plainText = QuestionModel.computePlainText(
      question.contentBlocks,
      question.answerBlocks,
    );
    final hash = computeContentHash(question.contentBlocks, question.answerBlocks);
    final updated = question.copyWith(
      plainTextSearch: plainText,
      contentHash: hash,
      updatedAt: DateTime.now().millisecondsSinceEpoch,
    );
    await db.insert(
      'questions',
      updated.toMap(),
      conflictAlgorithm: ConflictAlgorithm.replace,
    );
  }

  Future<void> deleteQuestion(String questionId) async {
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('question_round_status', where: 'question_id = ?', whereArgs: [questionId]);
      await txn.delete('question_tags', where: 'question_id = ?', whereArgs: [questionId]);
      await txn.delete('questions', where: 'id = ?', whereArgs: [questionId]);
    });
  }

  /// Transactionally marks a question as Out of Syllabus (or restores it to the active library).
  ///
  /// - Retains original question content, source-bank reference, stable question ID,
  ///   Solved round records, Doubts, Needs Revision, Bookmarks, and attempt history.
  /// - When marked Out of Syllabus, immediately removes the question from any active/incomplete
  ///   practice session queues so active practice refreshes safely.
  Future<void> setQuestionOutOfSyllabus({
    required String questionId,
    required bool isOutOfSyllabus,
  }) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.update(
        'questions',
        {
          'is_out_of_syllabus': isOutOfSyllabus ? 1 : 0,
          'out_of_syllabus_at': isOutOfSyllabus ? now : null,
          'updated_at': now,
        },
        where: 'id = ?',
        whereArgs: [questionId],
      );

      await txn.insert('attempt_history', {
        'id': _uuid.v4(),
        'question_id': questionId,
        'session_id': null,
        'round_number': 1,
        'action': isOutOfSyllabus ? 'marked_out_of_syllabus' : 'restored_to_syllabus',
        'timestamp': now,
      });

      if (isOutOfSyllabus) {
        final sessionRows = await txn.query(
          'practice_sessions',
          where: 'is_completed = 0',
        );
        for (final row in sessionRows) {
          final session = PracticeSessionModel.fromMap(row);
          if (session.orderedQuestionIds.contains(questionId) ||
              session.remainingQuestionIds.contains(questionId)) {
            final newOrdered = List<String>.from(session.orderedQuestionIds)
              ..remove(questionId);
            final newRemaining = List<String>.from(session.remainingQuestionIds)
              ..remove(questionId);
            final newStatus = Map<String, bool>.from(session.perQuestionStatus)
              ..remove(questionId);
            final nextIndex = newOrdered.isEmpty
                ? 0
                : session.currentIndex.clamp(0, newOrdered.length - 1);
            final isNowCompleted = newOrdered.isEmpty || newRemaining.isEmpty;

            final updatedSession = session.copyWith(
              orderedQuestionIds: newOrdered,
              remainingQuestionIds: newRemaining,
              perQuestionStatus: newStatus,
              currentIndex: nextIndex,
              isCompleted: isNowCompleted,
              completedAt: isNowCompleted ? now : session.completedAt,
              updatedAt: now,
            );

            await txn.update(
              'practice_sessions',
              updatedSession.toMap(),
              where: 'id = ?',
              whereArgs: [session.id],
            );
          }
        }
      }
    });
  }

  Future<List<QuestionModel>> getOutOfSyllabusQuestions({String? bankId}) async {
    return queryQuestions(
      bankId: bankId,
      includeArchived: true,
      onlyOutOfSyllabus: true,
    );
  }

  Future<int> getOutOfSyllabusCount({String? bankId}) async {
    final db = await _db;
    final where = <String>['is_out_of_syllabus = 1'];
    final args = <Object?>[];
    if (bankId != null) {
      where.add('bank_id = ?');
      args.add(bankId);
    }
    return Sqflite.firstIntValue(await db.rawQuery(
          'SELECT COUNT(*) FROM questions WHERE ${where.join(' AND ')}',
          args,
        )) ??
        0;
  }

  // ===========================================================================
  // TAGS (DOUBT, REVISION, BOOKMARK) — INDEPENDENT FROM SOLVED STATE
  // ===========================================================================

  Future<void> updateQuestionTags({
    required String questionId,
    bool? isDoubt,
    bool? isRevision,
    bool? isBookmark,
  }) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      final rows = await txn.query(
        'question_tags',
        where: 'question_id = ?',
        whereArgs: [questionId],
        limit: 1,
      );
      bool currentDoubt = false;
      bool currentRevision = false;
      bool currentBookmark = false;
      if (rows.isNotEmpty) {
        currentDoubt = ((rows.first['is_doubt'] as int?) ?? 0) == 1;
        currentRevision = ((rows.first['is_revision'] as int?) ?? 0) == 1;
        currentBookmark = ((rows.first['is_bookmark'] as int?) ?? 0) == 1;
      }

      final nextDoubt = isDoubt ?? currentDoubt;
      final nextRevision = isRevision ?? currentRevision;
      final nextBookmark = isBookmark ?? currentBookmark;

      await txn.insert(
        'question_tags',
        {
          'question_id': questionId,
          'is_doubt': nextDoubt ? 1 : 0,
          'is_revision': nextRevision ? 1 : 0,
          'is_bookmark': nextBookmark ? 1 : 0,
          'updated_at': now,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      // Log attempt history without touching solved status
      String action = 'tag_updated';
      if (isDoubt != null) action = isDoubt ? 'marked_doubt' : 'unmarked_doubt';
      if (isRevision != null) action = isRevision ? 'marked_revision' : 'unmarked_revision';
      if (isBookmark != null) action = isBookmark ? 'marked_bookmark' : 'unmarked_bookmark';

      await txn.insert('attempt_history', {
        'id': _uuid.v4(),
        'question_id': questionId,
        'session_id': null,
        'round_number': 1,
        'action': action,
        'timestamp': now,
      });
    });
  }

  // ===========================================================================
  // PRACTICE ENGINE, SOLVED STATUS BY ROUND & RANDOMIZATION
  // ===========================================================================

  /// Lightweight query returning only matching Question IDs (no JSON block decoding)
  /// so Study Setup count and session creation stay < 5ms even with thousands of questions.
  Future<List<String>> getMatchingQuestionIdsForPractice(
    PracticeFilterConfig config,
  ) async {
    final db = await _db;
    final where = <String>[
      'q.is_archived = 0',
      'q.is_out_of_syllabus = 0',
      's.is_archived = 0',
      'c.is_archived = 0',
    ];
    final args = <Object?>[];

    if (config.chapterIds.isNotEmpty) {
      final ph = List.filled(config.chapterIds.length, '?').join(',');
      where.add('q.chapter_id IN ($ph)');
      args.addAll(config.chapterIds);
    } else if (config.subjectIds.isNotEmpty) {
      final ph = List.filled(config.subjectIds.length, '?').join(',');
      where.add('q.subject_id IN ($ph)');
      args.addAll(config.subjectIds);
    }

    if (config.difficulties.isNotEmpty) {
      final ph = List.filled(config.difficulties.length, '?').join(',');
      where.add('q.difficulty IN ($ph)');
      args.addAll(config.difficulties.map((d) => d.label));
    }

    if (config.questionTypes.isNotEmpty) {
      final ph = List.filled(config.questionTypes.length, '?').join(',');
      where.add('q.question_type IN ($ph)');
      args.addAll(config.questionTypes.map((qt) => qt.label));
    }

    if (config.marksList.isNotEmpty) {
      final ph = List.filled(config.marksList.length, '?').join(',');
      where.add('q.marks IN ($ph)');
      args.addAll(config.marksList);
    }

    if (config.unsolvedOnly) {
      where.add('COALESCE(qrs.is_solved, 0) = 0');
    }

    if (config.tagFilter == 'doubt') {
      where.add('COALESCE(qt.is_doubt, 0) = 1');
    } else if (config.tagFilter == 'revision') {
      where.add('COALESCE(qt.is_revision, 0) = 1');
    } else if (config.tagFilter == 'bookmark') {
      where.add('COALESCE(qt.is_bookmark, 0) = 1');
    }

    final rows = await db.rawQuery('''
      SELECT q.id
      FROM questions q
      INNER JOIN subjects s ON s.id = q.subject_id
      INNER JOIN chapters c ON c.id = q.chapter_id
      LEFT JOIN question_tags qt ON qt.question_id = q.id
      LEFT JOIN question_round_status qrs
        ON qrs.question_id = q.id AND qrs.round_number = c.active_round
      WHERE ${where.join(' AND ')}
      ORDER BY s.sort_order ASC, c.sort_order ASC, CAST(q.source_question_number AS INTEGER) ASC, q.created_at ASC
    ''', args);

    final seen = <String>{};
    final ids = <String>[];
    for (final r in rows) {
      final id = r['id'] as String;
      if (seen.add(id)) {
        ids.add(id);
      }
    }
    return ids;
  }

  /// Queries questions matching a [PracticeFilterConfig].
  /// Never returns duplicate question IDs.
  Future<List<QuestionModel>> getMatchingQuestionsForPractice(
    PracticeFilterConfig config,
  ) async {
    final ids = await getMatchingQuestionIdsForPractice(config);
    return getQuestionsByIds(ids);
  }

  /// Diagnoses why 0 questions matched a [PracticeFilterConfig].
  Future<String> explainEmptyMatch(PracticeFilterConfig config) async {
    final total = (await getDashboardCounts())['totalQuestions'] ?? 0;
    if (total == 0) {
      return 'Your library is currently empty. Import a question bank to begin practicing.';
    }

    // Check if ignoring unsolvedOnly yields results
    if (config.unsolvedOnly) {
      final includingSolved = await getMatchingQuestionsForPractice(
        config.copyWith(unsolvedOnly: false),
      );
      if (includingSolved.isNotEmpty) {
        return 'All ${includingSolved.length} matching questions in the selected chapters have already been Solved in the current round! Start a Fresh Round or disable "Unsolved questions only" to review them.';
      }
    }

    // Check if difficulty or questionType filter is too narrow
    if (config.difficulties.isNotEmpty || config.questionTypes.isNotEmpty || config.marksList.isNotEmpty) {
      final withoutMeta = await getMatchingQuestionsForPractice(
        config.copyWith(
          difficulties: [],
          questionTypes: [],
          marksList: [],
          unsolvedOnly: false,
        ),
      );
      if (withoutMeta.isNotEmpty) {
        return 'No questions match the selected Difficulty, Question Type, or Marks combination (${withoutMeta.length} questions exist in the selected chapters). Try selecting "All" for Difficulty or Question Type.';
      }
    }

    return 'No questions exist in the selected chapters yet. Select additional chapters or import a question bank.';
  }

  /// Creates and persists a new randomized (or ordered) practice session without replacement.
  Future<PracticeSessionModel> createPracticeSession({
    required PracticeFilterConfig config,
    required String title,
    int? randomSeed,
  }) async {
    final uniqueIds = await getMatchingQuestionIdsForPractice(config);

    if (config.randomize && uniqueIds.length > 1) {
      final rng = randomSeed != null ? Random(randomSeed) : Random();
      // Fisher-Yates shuffle without replacement
      for (var i = uniqueIds.length - 1; i > 0; i--) {
        final j = rng.nextInt(i + 1);
        final tmp = uniqueIds[i];
        uniqueIds[i] = uniqueIds[j];
        uniqueIds[j] = tmp;
      }
    }

    final now = DateTime.now().millisecondsSinceEpoch;
    final statusMap = <String, bool>{
      for (final id in uniqueIds) id: false,
    };

    final session = PracticeSessionModel(
      id: _uuid.v4(),
      title: title,
      filterConfig: config,
      orderedQuestionIds: uniqueIds,
      remainingQuestionIds: List<String>.from(uniqueIds),
      perQuestionStatus: statusMap,
      currentIndex: 0,
      isCompleted: uniqueIds.isEmpty,
      startedAt: now,
      updatedAt: now,
    );

    final db = await _db;
    await db.insert('practice_sessions', session.toMap());
    await setSetting('active_session_id', session.id);
    return session;
  }

  Future<PracticeSessionModel?> getActivePracticeSession() async {
    final activeId = await getSetting('active_session_id');
    final db = await _db;
    if (activeId != null && activeId.isNotEmpty) {
      final rows = await db.query(
        'practice_sessions',
        where: 'id = ?',
        whereArgs: [activeId],
        limit: 1,
      );
      if (rows.isNotEmpty) {
        final session = PracticeSessionModel.fromMap(rows.first);
        if (!session.isCompleted && session.orderedQuestionIds.isNotEmpty) {
          return session;
        }
      }
    }
    // Fallback to most recent incomplete session
    final rows = await db.query(
      'practice_sessions',
      where: 'is_completed = 0',
      orderBy: 'updated_at DESC',
      limit: 1,
    );
    if (rows.isEmpty) return null;
    return PracticeSessionModel.fromMap(rows.first);
  }

  Future<List<PracticeSessionModel>> getRecentPracticeSessions({int limit = 20}) async {
    final db = await _db;
    final rows = await db.query(
      'practice_sessions',
      orderBy: 'updated_at DESC',
      limit: limit,
    );
    return rows.map((r) => PracticeSessionModel.fromMap(r)).toList();
  }

  Future<void> savePracticeSession(PracticeSessionModel session) async {
    final db = await _db;
    final updated = session.copyWith(updatedAt: DateTime.now().millisecondsSinceEpoch);
    await db.update(
      'practice_sessions',
      updated.toMap(),
      where: 'id = ?',
      whereArgs: [session.id],
    );
  }

  /// Marks or unmarks a question as Solved for its chapter's current active round,
  /// and updates the given [session] if provided.
  ///
  /// Does NOT modify Doubt, Revision, or Bookmark tags!
  Future<PracticeSessionModel?> setQuestionSolvedForCurrentRound({
    required String questionId,
    required bool isSolved,
    PracticeSessionModel? session,
  }) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    PracticeSessionModel? updatedSession = session;

    await db.transaction((txn) async {
      final qRows = await txn.rawQuery('''
        SELECT q.id, q.chapter_id, q.subject_id, c.active_round
        FROM questions q
        INNER JOIN chapters c ON c.id = q.chapter_id
        WHERE q.id = ?
        LIMIT 1
      ''', [questionId]);

      if (qRows.isEmpty) return;
      final chapterId = qRows.first['chapter_id'] as String;
      final subjectId = qRows.first['subject_id'] as String;
      final activeRound = (qRows.first['active_round'] as int?) ?? 1;

      await txn.insert(
        'question_round_status',
        {
          'question_id': questionId,
          'chapter_id': chapterId,
          'subject_id': subjectId,
          'round_number': activeRound,
          'is_solved': isSolved ? 1 : 0,
          'solved_at': now,
          'session_id': session?.id,
        },
        conflictAlgorithm: ConflictAlgorithm.replace,
      );

      await txn.insert('attempt_history', {
        'id': _uuid.v4(),
        'question_id': questionId,
        'session_id': session?.id,
        'round_number': activeRound,
        'action': isSolved ? 'solved' : 'unsolved',
        'timestamp': now,
      });

      if (session != null) {
        final newStatus = Map<String, bool>.from(session.perQuestionStatus);
        newStatus[questionId] = isSolved;

        final newRemaining = List<String>.from(session.remainingQuestionIds);
        if (isSolved) {
          newRemaining.remove(questionId);
        } else if (!newRemaining.contains(questionId)) {
          newRemaining.add(questionId);
        }

        final allSolved = newRemaining.isEmpty;
        updatedSession = session.copyWith(
          perQuestionStatus: newStatus,
          remainingQuestionIds: newRemaining,
          isCompleted: allSolved,
          completedAt: allSolved ? now : null,
          updatedAt: now,
        );

        await txn.update(
          'practice_sessions',
          updatedSession!.toMap(),
          where: 'id = ?',
          whereArgs: [session.id],
        );
      }
    });

    return updatedSession;
  }

  /// Starts a Fresh Round for the specified chapters (increments `active_round` by 1).
  /// Preserves all historical `question_round_status` records from previous rounds and all tags!
  Future<void> startFreshRoundForChapters(List<String> chapterIds) async {
    if (chapterIds.isEmpty) return;
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      for (final chId in chapterIds) {
        await txn.rawUpdate('''
          UPDATE chapters
          SET active_round = active_round + 1, updated_at = ?
          WHERE id = ?
        ''', [now, chId]);
      }
    });
  }

  // ===========================================================================
  // DASHBOARD & PROGRESS METRICS
  // ===========================================================================

  /// Single aggregated query returning dashboard counts for all chapters at once
  /// (eliminates N+1 queries when browsing subjects and chapters).
  Future<Map<String, Map<String, int>>> getAllChapterCounts() async {
    final db = await _db;
    final rows = await db.rawQuery('''
      SELECT
        q.chapter_id AS chapter_id,
        COUNT(q.id) AS total_questions,
        SUM(CASE WHEN COALESCE(qrs.is_solved, 0) = 1 THEN 1 ELSE 0 END) AS solved_active,
        SUM(CASE WHEN COALESCE(qt.is_doubt, 0) = 1 THEN 1 ELSE 0 END) AS doubts_count,
        SUM(CASE WHEN COALESCE(qt.is_revision, 0) = 1 THEN 1 ELSE 0 END) AS revision_count,
        SUM(CASE WHEN COALESCE(qt.is_bookmark, 0) = 1 THEN 1 ELSE 0 END) AS bookmarks_count
      FROM questions q
      INNER JOIN chapters c ON c.id = q.chapter_id
      LEFT JOIN question_tags qt ON qt.question_id = q.id
      LEFT JOIN question_round_status qrs
        ON qrs.question_id = q.id AND qrs.round_number = c.active_round
      WHERE q.is_archived = 0 AND q.is_out_of_syllabus = 0
      GROUP BY q.chapter_id
    ''');

    final result = <String, Map<String, int>>{};
    for (final r in rows) {
      final chId = r['chapter_id'] as String;
      final total = (r['total_questions'] as int?) ?? 0;
      final solved = (r['solved_active'] as int?) ?? 0;
      result[chId] = {
        'totalQuestions': total,
        'solvedInCurrentRound': solved,
        'unsolvedInCurrentRound': max(0, total - solved),
        'doubts': (r['doubts_count'] as int?) ?? 0,
        'revision': (r['revision_count'] as int?) ?? 0,
        'bookmarks': (r['bookmarks_count'] as int?) ?? 0,
      };
    }
    return result;
  }

  Future<Map<String, int>> getDashboardCounts({
    String? subjectId,
    String? chapterId,
  }) async {
    final db = await _db;
    final where = <String>[
      'q.is_archived = 0',
      'q.is_out_of_syllabus = 0',
      's.is_archived = 0',
      'c.is_archived = 0',
    ];
    final args = <Object?>[];

    if (subjectId != null) {
      where.add('q.subject_id = ?');
      args.add(subjectId);
    }
    if (chapterId != null) {
      where.add('q.chapter_id = ?');
      args.add(chapterId);
    }

    final whereSql = 'WHERE ${where.join(' AND ')}';

    final rows = await db.rawQuery('''
      SELECT
        COUNT(q.id) AS total_questions,
        SUM(CASE WHEN COALESCE(qrs.is_solved, 0) = 1 THEN 1 ELSE 0 END) AS solved_active,
        SUM(CASE WHEN COALESCE(qt.is_doubt, 0) = 1 THEN 1 ELSE 0 END) AS doubts_count,
        SUM(CASE WHEN COALESCE(qt.is_revision, 0) = 1 THEN 1 ELSE 0 END) AS revision_count,
        SUM(CASE WHEN COALESCE(qt.is_bookmark, 0) = 1 THEN 1 ELSE 0 END) AS bookmarks_count
      FROM questions q
      INNER JOIN subjects s ON s.id = q.subject_id
      INNER JOIN chapters c ON c.id = q.chapter_id
      LEFT JOIN question_tags qt ON qt.question_id = q.id
      LEFT JOIN question_round_status qrs
        ON qrs.question_id = q.id AND qrs.round_number = c.active_round
      $whereSql
    ''', args);

    final first = rows.isNotEmpty ? rows.first : <String, Object?>{};
    final total = (first['total_questions'] as int?) ?? 0;
    final solved = (first['solved_active'] as int?) ?? 0;
    final doubts = (first['doubts_count'] as int?) ?? 0;
    final revision = (first['revision_count'] as int?) ?? 0;
    final bookmarks = (first['bookmarks_count'] as int?) ?? 0;

    return {
      'totalQuestions': total,
      'solvedInCurrentRound': solved,
      'unsolvedInCurrentRound': max(0, total - solved),
      'doubts': doubts,
      'revision': revision,
      'bookmarks': bookmarks,
    };
  }

  /// Resets study progress (solved status, active rounds, sessions, attempt history)
  /// while keeping question banks, subjects, chapters, and questions intact.
  Future<void> resetStudyProgress({bool clearTags = false}) async {
    final db = await _db;
    final now = DateTime.now().millisecondsSinceEpoch;
    await db.transaction((txn) async {
      await txn.delete('question_round_status');
      await txn.delete('practice_sessions');
      await txn.delete('attempt_history');
      await txn.update('chapters', {'active_round': 1, 'updated_at': now});
      await txn.delete('app_settings', where: 'key = ?', whereArgs: ['active_session_id']);
      if (clearTags) {
        await txn.delete('question_tags');
      }
    });
  }

  // ===========================================================================
  // FULL DATABASE SNAPSHOT FOR BACKUP & RESTORE
  // ===========================================================================

  Future<Map<String, dynamic>> exportFullSnapshot() async {
    final db = await _db;
    final subjects = await db.query('subjects');
    final chapters = await db.query('chapters');
    final banks = await db.query('question_banks');
    final questions = await db.query('questions');
    final tags = await db.query('question_tags');
    final roundStatus = await db.query('question_round_status');
    final sessions = await db.query('practice_sessions');
    final history = await db.query('attempt_history');
    final settings = await db.query('app_settings');

    return {
      'backupSchemaVersion': 1,
      'createdAt': DateTime.now().millisecondsSinceEpoch,
      'subjects': subjects,
      'chapters': chapters,
      'question_banks': banks,
      'questions': questions,
      'question_tags': tags,
      'question_round_status': roundStatus,
      'practice_sessions': sessions,
      'attempt_history': history,
      'app_settings': settings,
    };
  }

  Future<void> restoreFullSnapshot(Map<String, dynamic> snapshot) async {
    final db = await _db;
    await db.transaction((txn) async {
      await txn.delete('attempt_history');
      await txn.delete('practice_sessions');
      await txn.delete('question_round_status');
      await txn.delete('question_tags');
      await txn.delete('questions');
      await txn.delete('question_banks');
      await txn.delete('chapters');
      await txn.delete('subjects');

      for (final row in (snapshot['subjects'] as List? ?? [])) {
        await txn.insert('subjects', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['chapters'] as List? ?? [])) {
        await txn.insert('chapters', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['question_banks'] as List? ?? [])) {
        await txn.insert('question_banks', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['questions'] as List? ?? [])) {
        await txn.insert('questions', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['question_tags'] as List? ?? [])) {
        await txn.insert('question_tags', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['question_round_status'] as List? ?? [])) {
        await txn.insert('question_round_status', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['practice_sessions'] as List? ?? [])) {
        await txn.insert('practice_sessions', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['attempt_history'] as List? ?? [])) {
        await txn.insert('attempt_history', Map<String, Object?>.from(row as Map));
      }
      for (final row in (snapshot['app_settings'] as List? ?? [])) {
        await txn.insert(
          'app_settings',
          Map<String, Object?>.from(row as Map),
          conflictAlgorithm: ConflictAlgorithm.replace,
        );
      }
    });
  }
}
