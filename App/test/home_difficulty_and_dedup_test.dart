import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';
import 'package:navdeck/services/package_service.dart';
import 'package:navdeck/state/app_state.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  group('Home Dropdown, Difficulty Filters & Science Light Deduplication QA', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;
    late AppState appState;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_ui_dedup_test_');
      final dbPath = p.join(tempDir.path, 'test_ui_dedup.db');
      appDb = AppDatabase(
        customDbPath: dbPath,
        customFactory: databaseFactoryFfi,
        copyPrebuiltIfMissing: false,
      );
      repo = StudyRepository(appDb);
      packageService = PackageService(
        customAppSupportDir: p.join(tempDir.path, 'app_support'),
      );
      appState = AppState(repository: repo, packageService: packageService);
    });

    tearDown(() async {
      await appDb.close();
      try {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      } catch (_) {}
    });

    test('1. cleanupDuplicateOrEmptyChapters cleans up duplicate Light chapter with 0 data', () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      // 1. Insert Science Subject
      final sciSubj = SubjectModel(
        id: 'Science',
        name: 'Science',
        colorHex: '#7FA99B',
        sortOrder: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertSubject(sciSubj);

      // 2. Insert duplicate legacy chapter with 0 questions (e.g. from starter deck)
      final legacyLight = ChapterModel(
        id: 'chap_sci_light',
        subjectId: 'Science',
        name: 'Light – Reflection and Refraction',
        sortOrder: 1,
        activeRound: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertChapter(legacyLight);

      // 3. Insert canonical Science chapter with full questions
      final canonicalLight = ChapterModel(
        id: 'chap_Science_light_reflection_and_refraction',
        subjectId: 'Science',
        name: 'Light: Reflection and Refraction',
        sortOrder: 2,
        activeRound: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertChapter(canonicalLight);

      // Add a question to canonical
      final q = QuestionModel(
        id: 'SCI-0001',
        bankId: 'test_bank',
        subjectId: 'Science',
        chapterId: 'chap_Science_light_reflection_and_refraction',
        sourceQuestionNumber: '1',
        difficulty: Difficulty.hard,
        questionType: QuestionType.shortAnswer,
        marks: 2,
        contentBlocks: const [ContentBlock(type: 'paragraph', text: 'Lens formula question')],
        plainTextSearch: 'Lens formula question',
        contentHash: 'hash1',
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertQuestion(q);

      // Verify before cleanup: 2 Light chapters exist
      final beforeChaps = await repo.getChapters(subjectId: 'Science');
      expect(beforeChaps.length, 2);

      // Run cleanup
      final deletedCount = await repo.cleanupDuplicateOrEmptyChapters();
      expect(deletedCount, 1);

      // Verify after cleanup: Only the canonical chapter with questions remains
      final afterChaps = await repo.getChapters(subjectId: 'Science');
      expect(afterChaps.length, 1);
      expect(afterChaps.first.id, 'chap_Science_light_reflection_and_refraction');
      expect(afterChaps.first.name, 'Light: Reflection and Refraction');
    });

    test('2. Chapter difficulty counts and AppState difficulty filter operate accurately', () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final mathSubj = SubjectModel(
        id: 'Maths',
        name: 'Mathematics',
        colorHex: '#D98A9C',
        sortOrder: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertSubject(mathSubj);

      final ch = ChapterModel(
        id: 'chap_math_quad',
        subjectId: 'Maths',
        name: 'Quadratic Equations',
        sortOrder: 1,
        activeRound: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertChapter(ch);

      // Add questions with different difficulties
      final difficulties = [
        Difficulty.easy,
        Difficulty.easy,
        Difficulty.medium,
        Difficulty.hard,
        Difficulty.challenge,
      ];

      for (var i = 0; i < difficulties.length; i++) {
        await repo.upsertQuestion(
          QuestionModel(
            id: 'MATH-Q$i',
            bankId: 'math_bank',
            subjectId: 'Maths',
            chapterId: 'chap_math_quad',
            sourceQuestionNumber: '$i',
            difficulty: difficulties[i],
            questionType: QuestionType.shortAnswer,
            marks: 2,
            contentBlocks: const [ContentBlock(type: 'paragraph', text: 'Quad Q')],
            plainTextSearch: 'Quad Q',
            contentHash: 'h$i',
            createdAt: now,
            updatedAt: now,
          ),
        );
      }

      await appState.refreshAll();

      expect(appState.questionCountForChapter('chap_math_quad'), 5);
      expect(appState.questionCountForChapter('chap_math_quad', Difficulty.easy), 2);
      expect(appState.questionCountForChapter('chap_math_quad', Difficulty.medium), 1);
      expect(appState.questionCountForChapter('chap_math_quad', Difficulty.hard), 1);
      expect(appState.questionCountForChapter('chap_math_quad', Difficulty.challenge), 1);

      // Test AppState filter setter
      appState.setSelectedDifficultyFilter(Difficulty.hard);
      expect(appState.selectedDifficultyFilter, Difficulty.hard);
      expect(appState.difficultyQuestionCountForSubject('Maths', Difficulty.hard), 1);
    });

    test('3. AppState difficulty filter updates subject question counts and filtered state correctly', () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      await repo.upsertSubject(
        SubjectModel(
          id: 'Maths',
          name: 'Mathematics',
          colorHex: '#D98A9C',
          sortOrder: 1,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await repo.upsertChapter(
        ChapterModel(
          id: 'chap_math_01',
          subjectId: 'Maths',
          name: 'Real Numbers',
          sortOrder: 1,
          activeRound: 1,
          createdAt: now,
          updatedAt: now,
        ),
      );
      await repo.upsertQuestion(
        QuestionModel(
          id: 'M-1',
          bankId: 'b1',
          subjectId: 'Maths',
          chapterId: 'chap_math_01',
          sourceQuestionNumber: '1',
          difficulty: Difficulty.hard,
          questionType: QuestionType.mcq,
          marks: 1,
          contentBlocks: const [ContentBlock(type: 'paragraph', text: 'Real numbers Q')],
          plainTextSearch: 'Real numbers Q',
          contentHash: 'h1',
          createdAt: now,
          updatedAt: now,
        ),
      );

      await appState.refreshAll();

      // Initially no difficulty filter is active (null = All)
      expect(appState.selectedDifficultyFilter, isNull);
      expect(appState.questionCountForChapter('chap_math_01'), 1);

      // Select 'Hard' difficulty filter
      appState.setSelectedDifficultyFilter(Difficulty.hard);
      expect(appState.selectedDifficultyFilter, Difficulty.hard);
      expect(appState.questionCountForChapter('chap_math_01', Difficulty.hard), 1);
      expect(appState.questionCountForChapter('chap_math_01', Difficulty.easy), 0);
      expect(appState.difficultyQuestionCountForSubject('Maths', Difficulty.hard), 1);
      expect(appState.difficultyQuestionCountForSubject('Maths', Difficulty.easy), 0);

      // Reset filter back to All
      appState.setSelectedDifficultyFilter(null);
      expect(appState.selectedDifficultyFilter, isNull);
    });

    test('4. Chapter questions and practice session filter correctly by difficulty', () async {
      final now = DateTime.now().millisecondsSinceEpoch;
      final subj = SubjectModel(
        id: 'Maths',
        name: 'Mathematics',
        colorHex: '#D98A9C',
        sortOrder: 1,
        createdAt: now,
        updatedAt: now,
      );
      final ch = ChapterModel(
        id: 'chap_math_01',
        subjectId: 'Maths',
        name: 'Real Numbers',
        sortOrder: 1,
        activeRound: 1,
        createdAt: now,
        updatedAt: now,
      );
      await repo.upsertSubject(subj);
      await repo.upsertChapter(ch);

      // 1 Easy question, 1 Hard question
      await repo.upsertQuestion(
        QuestionModel(
          id: 'Q-EASY',
          bankId: 'b1',
          subjectId: 'Maths',
          chapterId: 'chap_math_01',
          sourceQuestionNumber: '1',
          difficulty: Difficulty.easy,
          questionType: QuestionType.mcq,
          marks: 1,
          contentBlocks: const [ContentBlock(type: 'paragraph', text: 'Easy question text')],
          plainTextSearch: 'Easy question text',
          contentHash: 'heasy',
          createdAt: now,
          updatedAt: now,
        ),
      );
      await repo.upsertQuestion(
        QuestionModel(
          id: 'Q-HARD',
          bankId: 'b1',
          subjectId: 'Maths',
          chapterId: 'chap_math_01',
          sourceQuestionNumber: '2',
          difficulty: Difficulty.hard,
          questionType: QuestionType.mcq,
          marks: 1,
          contentBlocks: const [ContentBlock(type: 'paragraph', text: 'Hard question text')],
          plainTextSearch: 'Hard question text',
          contentHash: 'hhard',
          createdAt: now,
          updatedAt: now,
        ),
      );

      // Verify filtered query returns only Hard questions
      final hardQuestions = await repo.queryQuestions(
        listType: 'all',
        filter: const ContextFilter(
          subjectId: 'Maths',
          chapterId: 'chap_math_01',
          difficulty: Difficulty.hard,
        ),
      );
      expect(hardQuestions.length, 1);
      expect(hardQuestions.first.id, 'Q-HARD');

      // Verify practice match config with Difficulty.hard returns only Q-HARD
      final cfg = const PracticeFilterConfig(
        subjectIds: ['Maths'],
        chapterIds: ['chap_math_01'],
        difficulties: [Difficulty.hard],
      );
      final matches = await repo.getMatchingQuestionIdsForPractice(cfg);
      expect(matches.length, 1);
      expect(matches.first, 'Q-HARD');
    });
  });
}
