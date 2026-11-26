import 'dart:io';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';
import 'package:navdeck/screens/home_screen.dart';
import 'package:navdeck/screens/question_viewer_screen.dart';
import 'package:navdeck/services/package_service.dart';
import 'package:navdeck/services/pdf_import_service.dart';
import 'package:navdeck/services/sample_package_generator.dart';
import 'package:navdeck/state/app_state.dart';
import 'package:navdeck/theme/navdeck_theme.dart';
import 'package:navdeck/widgets/confirmation_dialog.dart';
import 'package:navdeck/widgets/question_block_renderer.dart';
import 'package:navdeck/widgets/tulip_motif.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void _noopTab(int _) {}

void main() {
  sqfliteFfiInit();

  late Directory tempDir;
  late AppDatabase appDb;
  late StudyRepository repo;
  late PackageService packageService;

  setUp(() async {
    tempDir = await Directory.systemTemp.createTemp('navdeck_test_');
    final dbPath = p.join(tempDir.path, 'test_navdeck.db');
    appDb = AppDatabase(
      customDbPath: dbPath,
      customFactory: databaseFactoryFfi,
    );
    repo = StudyRepository(appDb);
    packageService = PackageService(
      customAppSupportDir: p.join(tempDir.path, 'app_support'),
    );
  });

  tearDown(() async {
    await appDb.close();
    if (await tempDir.exists()) {
      await tempDir.delete(recursive: true);
    }
  });

  test('0. Generate prebuilt SQLite database and bundled assets', () async {
    final pkgBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final pkgFile = File(r'D:\NavDeck\assets\samples\class10_starter.navdeck');
    await pkgFile.parent.create(recursive: true);
    await pkgFile.writeAsBytes(pkgBytes, flush: true);

    final prebuiltDbFile = File(r'D:\NavDeck\assets\db\navdeck_prebuilt_v2.db');
    if (await prebuiltDbFile.exists()) {
      await prebuiltDbFile.delete();
    }
    await prebuiltDbFile.parent.create(recursive: true);

    final prebuiltDb = AppDatabase(
      customDbPath: prebuiltDbFile.path,
      customFactory: databaseFactoryFfi,
      copyPrebuiltIfMissing: false,
    );
    final prebuiltRepo = StudyRepository(prebuiltDb);
    final parsed = await packageService.parsePackageBytes(
      pkgBytes,
      fileName: 'class10_starter.navdeck',
    );
    final remappedQuestions = parsed.questions.map((q) {
      final newBlocks = q.contentBlocks.map((b) {
        if (b.assetPath != null && b.assetPath!.isNotEmpty) {
          final origName = b.assetPath!.contains('right_triangle_trig')
              ? 'right_triangle_trig.png'
              : (b.assetPath!.contains('convex_lens_ray')
                  ? 'convex_lens_ray.png'
                  : p.basename(b.assetPath!));
          return ContentBlock(
            type: b.type,
            text: b.text,
            latex: b.latex,
            items: b.items,
            ordered: b.ordered,
            subparts: b.subparts,
            options: b.options,
            headers: b.headers,
            rows: b.rows,
            assetPath: 'assets/samples/$origName',
            caption: b.caption,
          );
        }
        return b;
      }).toList();
      return q.copyWith(
        contentBlocks: newBlocks,
        assetPaths: newBlocks
            .where((b) => b.assetPath != null)
            .map((b) => b.assetPath!)
            .toList(),
      );
    }).toList();

    await prebuiltRepo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: remappedQuestions,
      duplicateMode: 'update',
    );
    await prebuiltDb.close();
    expect(await prebuiltDbFile.exists(), isTrue);
  });

  test('20. High-volume 2,000-question performance benchmark (session creation, filter count, pagination, solved & tag toggles)', () async {
    final now = DateTime.now().millisecondsSinceEpoch;
    final subj = SubjectModel(
      id: 'subj_perf',
      name: 'Performance Math',
      createdAt: now,
      updatedAt: now,
    );
    final chap = ChapterModel(
      id: 'chap_perf_1',
      subjectId: 'subj_perf',
      name: 'High Volume Algebra',
      createdAt: now,
      updatedAt: now,
    );
    final bank = QuestionBankModel(
      id: 'bank_perf_2000',
      name: '2,000 Question Benchmark Bank',
      createdAt: now,
      updatedAt: now,
    );

    final bulkQuestions = List<QuestionModel>.generate(2000, (i) {
      final diff = Difficulty.values[i % Difficulty.values.length];
      final qType = QuestionType.values[i % QuestionType.values.length];
      final text = 'Solve equation #${i + 1}: x^2 + ${i + 2}x + 1 = 0';
      return QuestionModel(
        id: 'q_perf_${i + 1}',
        bankId: bank.id,
        subjectId: subj.id,
        chapterId: chap.id,
        sourceQuestionNumber: '${i + 1}',
        difficulty: diff,
        questionType: qType,
        marks: (i % 5) + 1,
        contentBlocks: [ContentBlock.paragraph(text)],
        plainTextSearch: text,
        contentHash: 'hash_${i + 1}',
        createdAt: now,
        updatedAt: now,
      );
    });

    final importWatch = Stopwatch()..start();
    final stats = await repo.importQuestionBankTransactional(
      bank: bank,
      subjects: [subj],
      chapters: [chap],
      questions: bulkQuestions,
    );
    importWatch.stop();
    expect(stats['inserted'], equals(2000));

    // Benchmark 1: Filter count & ID query on 2,000 questions
    final filterWatch = Stopwatch()..start();
    final matchingIds = await repo.getMatchingQuestionIdsForPractice(
      const PracticeFilterConfig(
        difficulties: [Difficulty.hard],
        unsolvedOnly: true,
      ),
    );
    filterWatch.stop();
    expect(matchingIds.length, equals(500));
    expect(filterWatch.elapsedMilliseconds, lessThan(150));

    // Benchmark 2: Shuffled session creation on all 2,000 questions
    final sessionWatch = Stopwatch()..start();
    final session = await repo.createPracticeSession(
      config: const PracticeFilterConfig(unsolvedOnly: true, randomize: true),
      title: '2000 Question Session',
      randomSeed: 99,
    );
    sessionWatch.stop();
    expect(session.orderedQuestionIds.length, equals(2000));
    expect(sessionWatch.elapsedMilliseconds, lessThan(250));

    // Benchmark 3: Sliding-window fetch (3 questions for Next/Prev navigation)
    final navWatch = Stopwatch()..start();
    final windowQs = await repo.getQuestionsByIds(
      session.orderedQuestionIds.sublist(0, 3),
    );
    navWatch.stop();
    expect(windowQs.length, equals(3));
    expect(navWatch.elapsedMilliseconds, lessThan(50));

    // Benchmark 4: Paginated My Lists query (page size 50 out of 2,000)
    final pageWatch = Stopwatch()..start();
    final firstPage = await repo.queryQuestions(
      listType: 'all',
      limit: 50,
      offset: 0,
    );
    pageWatch.stop();
    expect(firstPage.length, equals(50));
    expect(pageWatch.elapsedMilliseconds, lessThan(80));

    // Benchmark 5: Solved toggle + Tag toggle on 2,000-question session
    final toggleWatch = Stopwatch()..start();
    await repo.setQuestionSolvedForCurrentRound(
      questionId: session.orderedQuestionIds.first,
      isSolved: true,
      session: session,
    );
    await repo.updateQuestionTags(
      questionId: session.orderedQuestionIds.first,
      isDoubt: true,
    );
    toggleWatch.stop();
    expect(toggleWatch.elapsedMilliseconds, lessThan(120));

    // ignore: avoid_print
    print(
      'PERF_BENCHMARK_2000: import=${importWatch.elapsedMilliseconds}ms, '
      'filterIds=${filterWatch.elapsedMilliseconds}ms, '
      'createSession=${sessionWatch.elapsedMilliseconds}ms, '
      'windowNav3=${navWatch.elapsedMilliseconds}ms, '
      'paginated50=${pageWatch.elapsedMilliseconds}ms, '
      'toggleSolvedAndTag=${toggleWatch.elapsedMilliseconds}ms',
    );
  });

  testWidgets('1. App launches cleanly with an empty library state', (tester) async {
    final appState = AppState(
      repository: repo,
      packageService: packageService,
    );
    await tester.runAsync(() async {
      await appState.initialize();
    });

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: const MaterialApp(
          home: HomeScreen(onNavigateTab: _noopTab),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Hello, Navya ✨'), findsOneWidget);
    expect(find.byType(HomeMotivationalQuoteView), findsOneWidget);
    expect(find.text('Your Study Deck is Empty'), findsOneWidget);
    expect(find.text('Import Question Bank'), findsOneWidget);
  });

  test('2 & 3. Valid .navdeck package imports; invalid package fails safely without corruption', () async {
    final sampleBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      sampleBytes,
      fileName: 'class10_starter.navdeck',
    );
    expect(parsed.isValid, isTrue);
    expect(parsed.questions.length, equals(8));
    expect(parsed.subjects.length, equals(3));

    final stats = await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
    );
    expect(stats['inserted'], equals(8));

    // Attempt malformed package import
    final badBytes = Uint8List.fromList([1, 2, 3, 4, 5]);
    final badParsed = await packageService.parsePackageBytes(
      badBytes,
      fileName: 'corrupted.navdeck',
    );
    expect(badParsed.isValid, isFalse);

    // Verify existing data is untouched
    final counts = await repo.getDashboardCounts();
    expect(counts['totalQuestions'], equals(8));
  });

  test('4. Standalone PDF import parser detects boundaries, warnings, and supports merge/split', () {
    final samplePages = {
      1: '''
Q1. Find the roots of the quadratic equation 2x^2 - 7x + 3 = 0.
(a) 3, 1/2   (b) -3, 1/2

Q2. Observe the given figure and find the angle of elevation.

प्र. 3 द्विघात समीकरण के मूलों की प्रकृति ज्ञात कीजिए यदि विविक्तकर शून्य है।
''',
    };

    final drafts = PdfImportService.parseRawPagesIntoDrafts(samplePages);
    expect(drafts.length, equals(3));
    expect(drafts[0].sourceQuestionNumber, equals('1'));
    expect(drafts[0].questionType, equals(QuestionType.mcq));
    // Q2 mentions "figure", so it must flag an extraction warning
    expect(drafts[1].hasWarning, isTrue);
    expect(drafts[1].warningNote, contains('figure/diagram'));
    // Q3 is Hindi
    expect(drafts[2].sourceQuestionNumber, equals('3'));
    expect(drafts[2].text, contains('द्विघात समीकरण'));
  });

  testWidgets('5 & 19. Mathematical LaTeX expressions, Hindi Unicode, and long blocks render without overflow', (tester) async {
    final blocks = [
      ContentBlock.paragraph(
        r'द्विघात सूत्र $x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}$ का उपयोग करके हल कीजिए:',
      ),
      ContentBlock.math(
        r'\int_{0}^{\pi} \sin^2(\theta) \, d\theta = \frac{\pi}{2} \quad \text{और} \quad \sqrt{\alpha^2 + \beta^2}',
      ),
      ContentBlock(
        type: 'subparts',
        subparts: const [
          {'label': '(i)', 'text': r'Find $\sin A \cos C + \cos A \sin C$'},
          {'label': '(ii)', 'text': 'विविक्तकर का मान ज्ञात कीजिए।'},
        ],
      ),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SingleChildScrollView(
            child: QuestionBlockRenderer(blocks: blocks),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(QuestionBlockRenderer), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  test('6, 7 & 8. Multi-subject/chapter selection, independent difficulty & type filters, and no duplicate questions in queue', () async {
    final sampleBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      sampleBytes,
      fileName: 'class10_starter.navdeck',
    );
    await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
    );

    // Combine chapters from Mathematics and Science
    final multiChapterConfig = const PracticeFilterConfig(
      chapterIds: ['chap_math_quadratic', 'chap_sci_light'],
      unsolvedOnly: true,
      randomize: true,
    );
    final multiMatches = await repo.getMatchingQuestionsForPractice(multiChapterConfig);
    expect(multiMatches.length, equals(3)); // 2 in Quadratic + 1 in Light

    // Independent Difficulty = Easy AND QuestionType = MCQ
    final easyMcqConfig = const PracticeFilterConfig(
      difficulties: [Difficulty.easy],
      questionTypes: [QuestionType.mcq],
    );
    final easyMcqs = await repo.getMatchingQuestionsForPractice(easyMcqConfig);
    expect(easyMcqs.length, equals(2)); // 1 Math MCQ + 1 Hindi MCQ
    expect(easyMcqs.every((q) => q.difficulty == Difficulty.easy && q.questionType == QuestionType.mcq), isTrue);

    // Randomized session queue has no duplicates
    final session = await repo.createPracticeSession(
      config: const PracticeFilterConfig(randomize: true),
      title: 'Full Shuffled Test',
      randomSeed: 42,
    );
    expect(session.orderedQuestionIds.length, equals(8));
    expect(session.orderedQuestionIds.toSet().length, equals(8));
  });

  test('9, 10, 11 & 12. Round-based Solved behaviour, session persistence across restart, Fresh Round creation & history preservation', () async {
    final sampleBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      sampleBytes,
      fileName: 'class10_starter.navdeck',
    );
    await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
    );

    const trigConfig = PracticeFilterConfig(
      chapterIds: ['chap_math_trigonometry'],
      unsolvedOnly: true,
      randomize: true,
    );

    // Start session on Trigonometry (1 question: q_math_trig_01)
    var session = await repo.createPracticeSession(
      config: trigConfig,
      title: 'Trigonometry Round 1',
    );
    expect(session.orderedQuestionIds, equals(['q_math_trig_01']));

    // Simulate app restart and restore active session
    final restored = await repo.getActivePracticeSession();
    expect(restored, isNotNull);
    expect(restored!.id, equals(session.id));
    expect(restored.orderedQuestionIds, equals(session.orderedQuestionIds));

    // Tag question as Doubt and Bookmark before solving
    await repo.updateQuestionTags(
      questionId: 'q_math_trig_01',
      isDoubt: true,
      isBookmark: true,
    );

    // Mark question Solved in Round 1
    session = (await repo.setQuestionSolvedForCurrentRound(
      questionId: 'q_math_trig_01',
      isSolved: true,
      session: session,
    ))!;
    expect(session.isCompleted, isTrue);
    expect(session.remainingQuestionIds, isEmpty);

    // Next-day default practice on Trigonometry excludes already-solved question
    final remainingInRound1 = await repo.getMatchingQuestionsForPractice(trigConfig);
    expect(remainingInRound1, isEmpty);

    // Start Fresh Round (Round 2) for Trigonometry
    await repo.startFreshRoundForChapters(['chap_math_trigonometry']);
    final chAfterFresh = await repo.getChapterById('chap_math_trigonometry');
    expect(chAfterFresh!.activeRound, equals(2));

    // Question is now available again in Round 2!
    final availableInRound2 = await repo.getMatchingQuestionsForPractice(trigConfig);
    expect(availableInRound2.length, equals(1));
    expect(availableInRound2.first.isSolvedInActiveRound, isFalse);
    // Tags are preserved!
    expect(availableInRound2.first.isDoubt, isTrue);
    expect(availableInRound2.first.isBookmark, isTrue);

    // Round 1 solved history is preserved in past rounds query!
    final pastHistory = await repo.getSolvedRoundHistory(
      chapterId: 'chap_math_trigonometry',
      pastRoundsOnly: true,
    );
    expect(pastHistory.length, equals(1));
    expect(pastHistory.first.roundNumber, equals(1));
  });

  test('13 & 14. Doubts, Revision, and Bookmarks work independently and filter by Global, Subject, and Chapter contexts', () async {
    final sampleBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      sampleBytes,
      fileName: 'class10_starter.navdeck',
    );
    await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
    );

    // Mark q_math_quad_01 as Solved first
    await repo.setQuestionSolvedForCurrentRound(
      questionId: 'q_math_quad_01',
      isSolved: true,
    );

    // Mark q_math_quad_01 as Doubt + Revision, and q_sci_light_01 as Doubt
    await repo.updateQuestionTags(
      questionId: 'q_math_quad_01',
      isDoubt: true,
      isRevision: true,
    );
    await repo.updateQuestionTags(
      questionId: 'q_sci_light_01',
      isDoubt: true,
    );

    // Verify changing Doubt/Revision did NOT alter Solved state of q_math_quad_01
    final qMath = await repo.getQuestionById('q_math_quad_01');
    expect(qMath!.isSolvedInActiveRound, isTrue);
    expect(qMath.isDoubt, isTrue);
    expect(qMath.isRevision, isTrue);
    expect(qMath.isBookmark, isFalse);

    // Global Doubts = 2 (Math + Science)
    final globalDoubts = await repo.queryQuestions(listType: 'doubt');
    expect(globalDoubts.length, equals(2));

    // Mathematics Doubts = 1
    final mathDoubts = await repo.queryQuestions(
      listType: 'doubt',
      filter: const ContextFilter(subjectId: 'subj_mathematics'),
    );
    expect(mathDoubts.length, equals(1));
    expect(mathDoubts.first.id, equals('q_math_quad_01'));

    // Mathematics -> Statistics Doubts = 0
    final statDoubts = await repo.queryQuestions(
      listType: 'doubt',
      filter: const ContextFilter(
        subjectId: 'subj_mathematics',
        chapterId: 'chap_math_statistics',
      ),
    );
    expect(statDoubts, isEmpty);
  });

  test('15, 16, 17 & 18. CRUD persistence, duplicate import detection/review flag, backup & restore, and safe deletion', () async {
    final sampleBytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      sampleBytes,
      fileName: 'class10_starter.navdeck',
    );
    await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
    );

    // Duplicate detection finds existing bank
    final dup = await repo.findDuplicateBank(
      bankId: parsed.bank.id,
      packageHash: parsed.bank.packageHash,
    );
    expect(dup, isNotNull);

    // Mark q_math_quad_01 solved, then re-import with modified text in 'update' mode
    await repo.setQuestionSolvedForCurrentRound(
      questionId: 'q_math_quad_01',
      isSolved: true,
    );

    final modifiedQuestions = parsed.questions.map((q) {
      if (q.id == 'q_math_quad_01') {
        return q.copyWith(
          contentBlocks: [
            ContentBlock.paragraph(r'Substantially changed equation $5x^2 - kx + 10 = 0$:'),
          ],
        );
      }
      return q;
    }).toList();

    final updateStats = await repo.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: modifiedQuestions,
      duplicateMode: 'update',
    );
    expect(updateStats['flaggedForReview'], equals(1));
    final updatedQ = await repo.getQuestionById('q_math_quad_01');
    expect(updatedQ!.needsReview, isTrue);
    expect(updatedQ.isSolvedInActiveRound, isTrue); // History preserved

    // Full Backup & Restore verification
    final backupBytes = await packageService.createFullBackupArchive(repo);
    await repo.resetStudyProgress(clearTags: true);
    final afterReset = await repo.getQuestionById('q_math_quad_01');
    expect(afterReset!.isSolvedInActiveRound, isFalse);

    await packageService.restoreFullBackupArchive(backupBytes, repo);
    final afterRestore = await repo.getQuestionById('q_math_quad_01');
    expect(afterRestore!.isSolvedInActiveRound, isTrue);
  });

  testWidgets(
      '21. Out-of-Syllabus confirmation cancellation, marking, active session refresh, filtering, and restoration with progress preservation',
      (WidgetTester tester) async {
    late QuestionBankModel importedBank;
    await tester.runAsync(() async {
      final sampleBytes =
          SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
      final parsed = await packageService.parsePackageBytes(
        sampleBytes,
        fileName: 'class10_starter.navdeck',
      );
      importedBank = parsed.bank;
      await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
      );

      // 1. Add Solved status and Doubt + Revision + Bookmark tags to q_math_quad_01
      await repo.setQuestionSolvedForCurrentRound(
        questionId: 'q_math_quad_01',
        isSolved: true,
      );
      await repo.updateQuestionTags(
        questionId: 'q_math_quad_01',
        isDoubt: true,
        isRevision: true,
        isBookmark: true,
      );

      // Create an active practice session containing all 8 questions (including q_math_quad_01)
      final session = await repo.createPracticeSession(
        config: const PracticeFilterConfig(unsolvedOnly: false, randomize: false),
        title: 'All Questions Session',
      );
      expect(session.orderedQuestionIds.contains('q_math_quad_01'), isTrue);
      expect(session.orderedQuestionIds.length, equals(8));
    });

    // 2. Test Confirmation Dialog cancellation leaves data unchanged
    bool? dialogResult;
    await tester.pumpWidget(
      MaterialApp(
        theme: NavDeckTheme.lightTheme(),
        home: Builder(
          builder: (context) => Scaffold(
            body: ElevatedButton(
              onPressed: () async {
                dialogResult =
                    await NavDeckConfirmationDialog.showMarkOutOfSyllabus(context);
              },
              child: const Text('Trigger Out Of Syllabus Dialog'),
            ),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Trigger Out Of Syllabus Dialog'));
    await tester.pumpAndSettle();

    expect(find.text('Remove from study library?'), findsOneWidget);
    expect(
      find.text(
        'This question may not belong to the current syllabus. It will be removed from normal practice and marked as out of syllabus. You can recover it from Recently Deleted if needed.',
      ),
      findsOneWidget,
    );
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);

    // Tap Cancel -> returns false and leaves DB unchanged
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(dialogResult, isFalse);

    await tester.runAsync(() async {
      final countsBefore = await repo.getDashboardCounts();
      expect(countsBefore['totalQuestions'], equals(8));
    });

    // 3. Test Confirmation Dialog Confirm -> returns true
    await tester.tap(find.text('Trigger Out Of Syllabus Dialog'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(dialogResult, isTrue);

    // 4. Mark q_math_quad_01 as Out of Syllabus
    await tester.runAsync(() async {
      await repo.setQuestionOutOfSyllabus(
        questionId: 'q_math_quad_01',
        isOutOfSyllabus: true,
      );

      // Immediately excluded from eligible counts, normal queries, and practice matching
      final countsAfter = await repo.getDashboardCounts();
      expect(countsAfter['totalQuestions'], equals(7));
      expect(countsAfter['solvedInCurrentRound'], equals(0));
      expect(countsAfter['doubts'], equals(0));

      final chapterCounts = await repo.getAllChapterCounts();
      expect(chapterCounts['chap_math_quadratic']?['totalQuestions'], equals(1));

      final activeMatchingIds = await repo.getMatchingQuestionIdsForPractice(
        const PracticeFilterConfig(unsolvedOnly: false),
      );
      expect(activeMatchingIds.contains('q_math_quad_01'), isFalse);
      expect(activeMatchingIds.length, equals(7));

      // Active practice session refreshed safely to exclude q_math_quad_01
      final refreshedSession = await repo.getActivePracticeSession();
      expect(refreshedSession, isNotNull);
      expect(refreshedSession!.orderedQuestionIds.contains('q_math_quad_01'), isFalse);
      expect(refreshedSession.orderedQuestionIds.length, equals(7));

      // Out of Syllabus filter returns the question with original content & ID intact
      final oosList = await repo.getOutOfSyllabusQuestions(bankId: importedBank.id);
      expect(oosList.length, equals(1));
      expect(oosList.first.id, equals('q_math_quad_01'));
      expect(oosList.first.isOutOfSyllabus, isTrue);
      expect(oosList.first.subjectId, equals('subj_mathematics'));
      expect(oosList.first.chapterId, equals('chap_math_quadratic'));

      // 5. Restore question to active study library and verify all prior history & tags are preserved
      await repo.setQuestionOutOfSyllabus(
        questionId: 'q_math_quad_01',
        isOutOfSyllabus: false,
      );

      final countsRestored = await repo.getDashboardCounts();
      expect(countsRestored['totalQuestions'], equals(8));
      expect(countsRestored['solvedInCurrentRound'], equals(1));
      expect(countsRestored['doubts'], equals(1));
      expect(countsRestored['revision'], equals(1));
      expect(countsRestored['bookmarks'], equals(1));

      final restoredQ = await repo.getQuestionById('q_math_quad_01');
      expect(restoredQ, isNotNull);
      expect(restoredQ!.isOutOfSyllabus, isFalse);
      expect(restoredQ.isSolvedInActiveRound, isTrue);
      expect(restoredQ.isDoubt, isTrue);
      expect(restoredQ.isRevision, isTrue);
      expect(restoredQ.isBookmark, isTrue);
    });
  });

  testWidgets(
      '22. Content Pipeline: Source & provenance metadata persistence, missing/unverified provenance, optional asset validation, safe import cancellation, offline incremental import, and Question Details sheet',
      (WidgetTester tester) async {
    late QuestionModel verifiedQuestion;
    late QuestionModel unverifiedQuestion;

    await tester.runAsync(() async {
      // 1. Import initial synthetic starter package and verify provenance fields
      final sampleBytes =
          SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
      final parsedStarter = await packageService.parsePackageBytes(
        sampleBytes,
        fileName: 'class10_starter.navdeck',
      );
      await repo.importQuestionBankTransactional(
        bank: parsedStarter.bank,
        subjects: parsedStarter.subjects,
        chapters: parsedStarter.chapters,
        questions: parsedStarter.questions,
      );

      final qQuad1 = await repo.getQuestionById('q_math_quad_01');
      expect(qQuad1, isNotNull);
      expect(
        qQuad1!.provenance.sourceType,
        equals(SourceType.originalCbsePatternPractice),
      );
      expect(
        qQuad1.provenance.sourceTitle,
        equals('NavDeck Synthetic Development Fixture'),
      );
      expect(qQuad1.provenance.verificationStatus, equals('synthetic_fixture'));
      // Year & paperCode were not supplied -> must be null (never invented)
      expect(qQuad1.provenance.year, isNull);
      expect(qQuad1.provenance.paperCode, isNull);

      // q_math_quad_02 has adapted_practice provenance
      final qQuad2 = await repo.getQuestionById('q_math_quad_02');
      expect(qQuad2, isNotNull);
      expect(qQuad2!.provenance.sourceType, equals(SourceType.adaptedPractice));

      // q_math_trig_01 had no provenance supplied -> defaults to unverified with all optional fields null
      final qTrig1 = await repo.getQuestionById('q_math_trig_01');
      expect(qTrig1, isNotNull);
      expect(qTrig1!.provenance.sourceType, equals(SourceType.unverified));
      expect(qTrig1.provenance.sourceTitle, isNull);
      expect(qTrig1.provenance.year, isNull);
      expect(qTrig1.provenance.originalQuestionNumber, isNull);
      expect(qTrig1.provenance.paperCode, isNull);
      expect(qTrig1.provenance.sourceUrl, isNull);
      expect(qTrig1.provenance.verificationStatus, isNull);
      expect(qTrig1.provenance.adaptationNotes, isNull);
      expect(qTrig1.provenance.hasAnyMetadata, isFalse);

      // Mark q_math_quad_01 solved to verify incremental offline import preserves existing progress
      await repo.setQuestionSolvedForCurrentRound(
        questionId: 'q_math_quad_01',
        isSolved: true,
      );

      // 2. Import additional content offline with full provenance & optional missing asset reference
      final additionalJson = '''
{
  "schemaVersion": "1.0",
  "bankId": "bank_offline_add_01",
  "name": "Additional Offline Practice Pack",
  "version": "1.0.0",
  "subjects": [
    {"id": "subj_mathematics", "name": "Mathematics"}
  ],
  "chapters": [
    {"id": "chap_math_quadratic", "subjectId": "subj_mathematics", "name": "Quadratic Equations"}
  ],
  "questions": [
    {
      "id": "q_prov_full_01",
      "subjectId": "subj_mathematics",
      "chapterId": "chap_math_quadratic",
      "sourceQuestionNumber": "14",
      "difficulty": "medium",
      "questionType": "shortAnswer",
      "marks": 3,
      "contentBlocks": [
        {"type": "paragraph", "text": "Find the roots of \$2x^2 - 7x + 3 = 0\$."},
        {"type": "image", "assetPath": "assets/missing_diagram.png", "caption": "Missing Diagram Test"}
      ],
      "provenance": {
        "sourceType": "official_previous_year_question",
        "sourceTitle": "CBSE Class 10 Mathematics Standard",
        "year": 2023,
        "originalQuestionNumber": "Q.26",
        "paperCode": "30/1/1",
        "sourceUrl": "https://cbseacademic.nic.in",
        "verificationStatus": "verified_by_author",
        "adaptationNotes": "Numbers unchanged; formatting adapted to LaTeX."
      }
    },
    {
      "id": "q_prov_empty_02",
      "subjectId": "subj_mathematics",
      "chapterId": "chap_math_quadratic",
      "sourceQuestionNumber": "15",
      "difficulty": "easy",
      "questionType": "mcq",
      "marks": 1,
      "contentBlocks": [
        {"type": "paragraph", "text": "Unverified practice item."}
      ]
    }
  ]
}
''';

      final parsedAdditional = await packageService.parsePackageBytes(
        Uint8List.fromList(additionalJson.codeUnits),
        fileName: 'additional_offline.json',
      );

      // Optional asset validation: missing_diagram.png is flagged with warning, not crashing
      expect(
        parsedAdditional.warnings.any((w) => w.contains('missing_diagram.png')),
        isTrue,
      );
      expect(parsedAdditional.questions.first.hasExtractionWarning, isTrue);

      await repo.importQuestionBankTransactional(
        bank: parsedAdditional.bank,
        subjects: parsedAdditional.subjects,
        chapters: parsedAdditional.chapters,
        questions: parsedAdditional.questions,
      );

      // Existing bank and solved progress remain intact
      final counts = await repo.getDashboardCounts();
      expect(counts['totalQuestions'], equals(10)); // 8 starter + 2 additional
      expect(counts['solvedInCurrentRound'], equals(1));

      verifiedQuestion = (await repo.getQuestionById('q_prov_full_01'))!;
      expect(
        verifiedQuestion.provenance.sourceType,
        equals(SourceType.officialPreviousYearQuestion),
      );
      expect(
        verifiedQuestion.provenance.sourceTitle,
        equals('CBSE Class 10 Mathematics Standard'),
      );
      expect(verifiedQuestion.provenance.year, equals('2023'));
      expect(verifiedQuestion.provenance.originalQuestionNumber, equals('Q.26'));
      expect(verifiedQuestion.provenance.paperCode, equals('30/1/1'));
      expect(
        verifiedQuestion.provenance.sourceUrl,
        equals('https://cbseacademic.nic.in'),
      );
      expect(
        verifiedQuestion.provenance.verificationStatus,
        equals('verified_by_author'),
      );
      expect(
        verifiedQuestion.provenance.adaptationNotes,
        equals('Numbers unchanged; formatting adapted to LaTeX.'),
      );

      unverifiedQuestion = (await repo.getQuestionById('q_prov_empty_02'))!;
      expect(
        unverifiedQuestion.provenance.sourceType,
        equals(SourceType.unverified),
      );
      expect(unverifiedQuestion.provenance.year, isNull);

      // 3. Round-trip export preserves provenance JSON
      final exportedBytes = await packageService.buildNavDeckArchive(
        bank: parsedAdditional.bank,
        questions: [verifiedQuestion, unverifiedQuestion],
      );
      final reparsed = await packageService.parsePackageBytes(
        exportedBytes,
        fileName: 'reexport.navdeck',
      );
      expect(
        reparsed.questions.first.provenance.sourceType,
        equals(SourceType.officialPreviousYearQuestion),
      );
      expect(reparsed.questions.first.provenance.year, equals('2023'));
      expect(reparsed.questions.first.provenance.paperCode, equals('30/1/1'));

      // 4. Safe PDF import cancellation throws StateError and leaves DB untouched
      final pdfService = PdfImportService(packageService);
      await expectLater(
        () => pdfService.extractCandidateQuestions(
          'non_existent_or_cancelled.pdf',
          isCancelled: () => true,
        ),
        throwsA(isA<StateError>()),
      );
      final countsAfterCancel = await repo.getDashboardCounts();
      expect(countsAfterCancel['totalQuestions'], equals(10));
    });
  });

  testWidgets(
      '23. Batch 02 End-to-End Validation: 40 Maths questions across 4 chapters, structured rendering, filters, randomized practice, tags/Solved/Out-of-Syllabus, persistence across DB reopen, and safe duplicate re-import',
      (WidgetTester tester) async {
    final userProfile = Platform.environment['USERPROFILE'] ?? '';
    final batchZipFile = File(
      p.join(userProfile, 'Downloads', 'NavDeck_Maths_Batch02_Questions_Only.zip'),
    );
    if (!batchZipFile.existsSync()) {
      return;
    }

    late List<QuestionModel> importedQuestions;

    await tester.runAsync(() async {
      final zipBytes = await batchZipFile.readAsBytes();
      final parsed = await packageService.parsePackageBytes(
        zipBytes,
        fileName: 'NavDeck_Maths_Batch02_Questions_Only.zip',
      );
      expect(parsed.isValid, isTrue, reason: parsed.fatalError ?? '');
      expect(parsed.warnings, isEmpty);
      expect(parsed.bank.id, equals('maths-batch-02'));
      expect(parsed.bank.name, equals('NavDeck Maths Question Bank — Batch 02'));
      expect(parsed.questions.length, equals(40));
      expect(parsed.chapters.length, equals(4));

      // Verify all 40 questions import cleanly
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
      );
      expect(stats['inserted'], equals(40));
      expect(stats['updated'], equals(0));

      final counts = await repo.getDashboardCounts();
      expect(counts['totalQuestions'], equals(40));

      // Verify chapter mappings & 10 questions per chapter
      final chapterCounts = await repo.getAllChapterCounts();
      final chapters = await repo.getChapters(includeArchived: false);
      expect(chapters.length, equals(4));
      for (final ch in chapters) {
        expect(chapterCounts[ch.id]?['totalQuestions'], equals(10));
      }

      // Verify stable unique question IDs and provenance
      importedQuestions = await repo.queryQuestions(bankId: 'maths-batch-02');
      expect(importedQuestions.length, equals(40));
      final uniqueIds = importedQuestions.map((q) => q.id).toSet();
      expect(uniqueIds.length, equals(40));
      expect(
        uniqueIds.contains('mathematics-standard-some-applications-of-trigonometry-b02-q01'),
        isTrue,
      );
      expect(
        uniqueIds.contains('mathematics-standard-probability-b02-q10'),
        isTrue,
      );

      for (final q in importedQuestions) {
        expect(
          q.provenance.sourceType,
          equals(SourceType.originalCbsePatternPractice),
        );
        expect(q.provenance.verificationStatus, equals('unverified'));
        expect(q.provenance.adaptationNotes, isNotNull);
      }

      // Verify structured MCQ options, Assertion-Reason options, and Case-Based subparts
      final qMcq = await repo.getQuestionById(
        'mathematics-standard-some-applications-of-trigonometry-b02-q01',
      );
      expect(qMcq!.questionType, equals(QuestionType.mcq));
      expect(qMcq.contentBlocks.any((b) => b.type == 'options'), isTrue);

      final qAr = await repo.getQuestionById(
        'mathematics-standard-some-applications-of-trigonometry-b02-q02',
      );
      expect(qAr!.questionType, equals(QuestionType.assertionReason));
      expect(qAr.contentBlocks.any((b) => b.type == 'options'), isTrue);

      final qCase = await repo.getQuestionById(
        'mathematics-standard-some-applications-of-trigonometry-b02-q06',
      );
      expect(qCase!.questionType, equals(QuestionType.caseBased));
      expect(qCase.contentBlocks.any((b) => b.type == 'subparts'), isTrue);

      // Verify filters (by difficulty, type, chapter) and randomized practice session
      final mcqIds = await repo.getMatchingQuestionIdsForPractice(
        const PracticeFilterConfig(questionTypes: [QuestionType.mcq]),
      );
      expect(mcqIds.length, equals(6));

      final caseIds = await repo.getMatchingQuestionIdsForPractice(
        const PracticeFilterConfig(questionTypes: [QuestionType.caseBased]),
      );
      expect(caseIds.length, equals(7));

      final arIds = await repo.getMatchingQuestionIdsForPractice(
        const PracticeFilterConfig(questionTypes: [QuestionType.assertionReason]),
      );
      expect(arIds.length, equals(4));

      final session = await repo.createPracticeSession(
        config: const PracticeFilterConfig(unsolvedOnly: true, randomize: true),
        title: 'Batch 02 Randomized Practice',
        randomSeed: 42,
      );
      expect(session.orderedQuestionIds.length, equals(40));

      // Verify Solved, Doubt, Needs Revision, Bookmark, and Out of Syllabus actions
      const targetId = 'mathematics-standard-some-applications-of-trigonometry-b02-q01';
      await repo.setQuestionSolvedForCurrentRound(
        questionId: targetId,
        isSolved: true,
        session: session,
      );
      await repo.updateQuestionTags(
        questionId: targetId,
        isDoubt: true,
        isRevision: true,
        isBookmark: true,
      );

      const oosTargetId = 'mathematics-standard-probability-b02-q10';
      await repo.setQuestionOutOfSyllabus(
        questionId: oosTargetId,
        isOutOfSyllabus: true,
      );
      final afterOosCounts = await repo.getDashboardCounts();
      expect(afterOosCounts['totalQuestions'], equals(39));

      // Simulate closing and reopening the database
      final dbPath = p.join(tempDir.path, 'test_navdeck.db');
      await appDb.close();
      appDb = AppDatabase(
        customDbPath: dbPath,
        customFactory: databaseFactoryFfi,
      );
      repo = StudyRepository(appDb);

      final reopenedCounts = await repo.getDashboardCounts();
      expect(reopenedCounts['totalQuestions'], equals(39));
      expect(reopenedCounts['solvedInCurrentRound'], equals(1));
      expect(reopenedCounts['doubts'], equals(1));
      expect(reopenedCounts['revision'], equals(1));
      expect(reopenedCounts['bookmarks'], equals(1));

      // Re-import Batch 02 package in 'update' mode and verify duplicate detection & history preservation
      final dupBank = await repo.findDuplicateBank(
        bankId: parsed.bank.id,
        packageHash: parsed.bank.packageHash,
      );
      expect(dupBank, isNotNull);

      final reimportStats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(reimportStats['inserted'], equals(0));
      expect(reimportStats['updated'], equals(40));

      final afterReimportQ1 = await repo.getQuestionById(targetId);
      expect(afterReimportQ1!.isSolvedInActiveRound, isTrue);
      expect(afterReimportQ1.isDoubt, isTrue);
      expect(afterReimportQ1.isRevision, isTrue);
      expect(afterReimportQ1.isBookmark, isTrue);

      final afterReimportOos = await repo.getQuestionById(oosTargetId);
      expect(afterReimportOos!.isOutOfSyllabus, isTrue);

      // Restore Out-of-Syllabus question and verify all 40 active again
      await repo.setQuestionOutOfSyllabus(
        questionId: oosTargetId,
        isOutOfSyllabus: false,
      );
      final finalCounts = await repo.getDashboardCounts();
      expect(finalCounts['totalQuestions'], equals(40));
    });

    // Render all 40 Batch 02 questions through QuestionBlockRenderer to verify zero layout/formatting errors
    await tester.pumpWidget(
      MaterialApp(
        theme: NavDeckTheme.lightTheme(),
        home: Scaffold(
          body: ListView.builder(
            itemCount: importedQuestions.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.all(8),
                child: QuestionBlockRenderer(
                  blocks: importedQuestions[index].contentBlocks,
                ),
              );
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('FloatingWaveNavBar & Tulip motifs render and switch tabs cleanly in Light & Dark modes', (tester) async {
    expect(
      SubjectTulipPalette.resolve(subjectName: 'Mathematics Standard'),
      equals(const Color(0xFFD98A9C)),
    );
    expect(
      SubjectTulipPalette.resolve(subjectName: 'Science'),
      equals(const Color(0xFF9B8EC7)),
    );
    expect(
      SubjectTulipPalette.resolve(subjectName: 'Hindi'),
      equals(const Color(0xFF7FA99B)),
    );

    int currentTab = 0;
    for (final theme in [NavDeckTheme.lightTheme(), NavDeckTheme.darkTheme()]) {
      await tester.pumpWidget(
        MaterialApp(
          theme: theme,
          home: StatefulBuilder(
            builder: (context, setState) {
              return Scaffold(
                body: const Column(
                  children: [
                    TulipBotanicalAccent(),
                    Row(
                      children: [
                        SubjectTulipIcon(subjectName: 'Mathematics Standard'),
                        SubjectTulipIcon(subjectName: 'Science'),
                        SubjectTulipIcon(subjectName: 'Hindi'),
                      ],
                    ),
                  ],
                ),
                bottomNavigationBar: FloatingWaveNavBar(
                  selectedIndex: currentTab,
                  onDestinationSelected: (idx) => setState(() => currentTab = idx),
                ),
              );
            },
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('Home'), findsOneWidget);
      expect(find.text('Subjects'), findsOneWidget);
      expect(find.text('Practice'), findsOneWidget);
      expect(find.text('My Lists'), findsOneWidget);
      expect(find.text('Library'), findsOneWidget);

      await tester.tap(find.text('Subjects'));
      await tester.pumpAndSettle();
      expect(currentTab, equals(1));
    }
  });

  testWidgets('HomeMotivationalQuoteView rotates quotes smoothly without consecutive repeats', (tester) async {
    final rng = Random(42);
    int prev = 0;
    for (int i = 0; i < 300; i++) {
      final next = HomeMotivationalQuotes.nextNonRepeatingIndex(
        prev,
        HomeMotivationalQuotes.all.length,
        rng,
      );
      expect(next, isNot(equals(prev)));
      prev = next;
    }

    await tester.pumpWidget(
      MaterialApp(
        theme: NavDeckTheme.lightTheme(),
        home: const Scaffold(
          body: HomeMotivationalQuoteView(
            rotationInterval: Duration(seconds: 9),
            initialQuoteIndex: 0,
          ),
        ),
      ),
    );

    final firstQuote = HomeMotivationalQuotes.all[0];
    expect(find.text(firstQuote), findsOneWidget);

    // Advance 9 seconds and verify the quote rotated to a different non-repeating quote
    await tester.pump(const Duration(seconds: 9));
    await tester.pumpAndSettle();
    expect(find.text(firstQuote), findsNothing);
  });

  test('QuestionModel.toClipboardPromptText formats MCQ cleanly and strictly excludes answers and internal metadata', () {
    final mcq = QuestionModel(
      id: 'q_secret_mcq_101',
      bankId: 'bank_cbse_2024',
      subjectId: 'sub_math',
      chapterId: 'chap_quad',
      subjectName: 'Mathematics Standard',
      chapterName: 'Quadratic Equations',
      sourceQuestionNumber: '1',
      difficulty: Difficulty.medium,
      questionType: QuestionType.mcq,
      marks: 1,
      contentBlocks: [
        ContentBlock.paragraph(r'If one root of the quadratic equation $2x^2 + kx - 6 = 0$ is 2, find the value of $k$.'),
        const ContentBlock(
          type: 'options',
          options: [
            {'key': 'A', 'text': '-1'},
            {'key': 'B', 'text': '1'},
            {'key': 'C', 'text': '-2'},
            {'key': 'D', 'text': '2'},
          ],
        ),
      ],
      answerBlocks: [
        ContentBlock.paragraph('Correct Option: (A) -1'),
        ContentBlock.paragraph(r'Substitute $x = 2$: $2(2)^2 + k(2) - 6 = 0 \implies 8 + 2k - 6 = 0 \implies 2k = -2 \implies k = -1$.'),
      ],
      plainTextSearch: 'quadratic equation root k',
      contentHash: 'hash_secret_123',
      createdAt: 1700000000,
      updatedAt: 1700000000,
    );

    final text = mcq.toClipboardPromptText();

    // Verifications: Content included
    expect(text, contains('Mathematics Standard › Quadratic Equations'));
    expect(text, contains('Q.1 (MCQ • 1 Mark • Medium)'));
    expect(text, contains(r'If one root of the quadratic equation $2x^2 + kx - 6 = 0$ is 2, find the value of $k$.'));
    expect(text, contains('(A) -1'));
    expect(text, contains('(B) 1'));
    expect(text, contains('(C) -2'));
    expect(text, contains('(D) 2'));

    // Verifications: Strict Exclusions (Answers, Solutions, Internal IDs, Verification metadata)
    expect(text, isNot(contains('Correct Option')));
    expect(text, isNot(contains('Substitute')));
    expect(text, isNot(contains('q_secret_mcq_101')));
    expect(text, isNot(contains('bank_cbse_2024')));
    expect(text, isNot(contains('hash_secret_123')));
  });

  test('QuestionModel.toClipboardPromptText formats Assertion–Reason, Case-Based with tables/subparts, and LaTeX/Unicode', () {
    // 1. Assertion-Reason
    final ar = QuestionModel(
      id: 'q_secret_ar_202',
      bankId: 'bank_cbse_sci',
      subjectId: 'sub_sci',
      chapterId: 'chap_chem',
      subjectName: 'Science',
      chapterName: 'Chemical Reactions and Equations',
      sourceQuestionNumber: '6',
      difficulty: Difficulty.easy,
      questionType: QuestionType.assertionReason,
      marks: 1,
      contentBlocks: [
        ContentBlock.paragraph(
          'Assertion (A): Respiration is an exothermic process.\n'
          'Reason (R): During respiration, glucose combines with oxygen in the cells of our body and releases energy.',
        ),
        const ContentBlock(
          type: 'options',
          options: [
            {'key': 'A', 'text': 'Both Assertion (A) and Reason (R) are true and Reason (R) is the correct explanation of Assertion (A).'},
            {'key': 'B', 'text': 'Both Assertion (A) and Reason (R) are true but Reason (R) is not the correct explanation of Assertion (A).'},
            {'key': 'C', 'text': 'Assertion (A) is true but Reason (R) is false.'},
            {'key': 'D', 'text': 'Assertion (A) is false but Reason (R) is true.'},
          ],
        ),
      ],
      answerBlocks: [
        ContentBlock.paragraph('Correct: (A)'),
        ContentBlock.paragraph('Explanation: Energy is released during respiration in the form of ATP.'),
      ],
      plainTextSearch: 'respiration exothermic glucose',
      contentHash: 'hash_ar_202',
      createdAt: 1700000000,
      updatedAt: 1700000000,
    );

    final arText = ar.toClipboardPromptText();
    expect(arText, contains('Science › Chemical Reactions and Equations'));
    expect(arText, contains('Q.6 (Assertion–Reason • 1 Mark • Easy)'));
    expect(arText, contains('Assertion (A): Respiration is an exothermic process.'));
    expect(arText, contains('Reason (R): During respiration, glucose combines with oxygen'));
    expect(arText, contains('(A) Both Assertion (A) and Reason (R) are true'));
    expect(arText, isNot(contains('Correct: (A)')));
    expect(arText, isNot(contains('Explanation: Energy is released')));
    expect(arText, isNot(contains('q_secret_ar_202')));

    // 2. Case-Based with tables & subparts
    final caseQ = QuestionModel(
      id: 'q_secret_case_303',
      bankId: 'bank_cbse_stats',
      subjectId: 'sub_math',
      chapterId: 'chap_stats',
      subjectName: 'Mathematics Standard',
      chapterName: 'Statistics',
      sourceQuestionNumber: '37',
      difficulty: Difficulty.hard,
      questionType: QuestionType.caseBased,
      marks: 4,
      contentBlocks: [
        ContentBlock.paragraph('A survey was conducted among 100 students on daily study hours.'),
        const ContentBlock(
          type: 'table',
          headers: ['Daily Hours', 'Number of Students'],
          rows: [
            ['0–2', '10'],
            ['2–4', '35'],
            ['4–6', '30'],
            ['6–8', '15'],
            ['8–10', '10'],
          ],
        ),
        const ContentBlock(
          type: 'subparts',
          subparts: [
            {'label': '(i) [1 Mark]', 'text': 'What is the modal class?'},
            {'label': '(ii) [1 Mark]', 'text': 'Find the median class.'},
            {'label': '(iii) [2 Marks]', 'text': 'Calculate the mean daily study hours.'},
          ],
        ),
      ],
      answerBlocks: [
        ContentBlock.paragraph('Modal class is 2-4. Median class is 4-6. Mean is 4.3 hours.'),
      ],
      plainTextSearch: 'survey students statistics daily hours',
      contentHash: 'hash_case_303',
      createdAt: 1700000000,
      updatedAt: 1700000000,
    );

    final caseText = caseQ.toClipboardPromptText();
    expect(caseText, contains('Mathematics Standard › Statistics'));
    expect(caseText, contains('Q.37 (Case-Based • 4 Marks • Hard)'));
    expect(caseText, contains('A survey was conducted among 100 students on daily study hours.'));
    expect(caseText, contains('| Daily Hours | Number of Students |'));
    expect(caseText, contains('| 0–2 | 10 |'));
    expect(caseText, contains('(i) [1 Mark] What is the modal class?'));
    expect(caseText, contains('(ii) [1 Mark] Find the median class.'));
    expect(caseText, contains('(iii) [2 Marks] Calculate the mean daily study hours.'));
    expect(caseText, isNot(contains('Modal class is 2-4')));
    expect(caseText, isNot(contains('q_secret_case_303')));

    // 3. Mathematical notation & diagram caption
    final mathQ = QuestionModel(
      id: 'q_secret_math_404',
      bankId: 'bank_cbse_elec',
      subjectId: 'sub_sci',
      chapterId: 'chap_elec',
      subjectName: 'Science',
      chapterName: 'Electricity',
      sourceQuestionNumber: '12',
      difficulty: Difficulty.medium,
      questionType: QuestionType.shortAnswer,
      marks: 3,
      contentBlocks: [
        ContentBlock.paragraph('A circuit uses 220 V supply with tariff of ₹6.50/unit. Phase angles: α = 30°, β = 60°, ±2%.'),
        const ContentBlock(
          type: 'math',
          latex: r'I = \frac{V}{R_1 + R_2}',
        ),
        const ContentBlock(
          type: 'image',
          assetPath: 'assets/circuit.png',
          caption: 'Parallel resistor combination circuit diagram',
        ),
      ],
      answerBlocks: [
        ContentBlock.paragraph('I = 1.25 A'),
      ],
      plainTextSearch: 'circuit electricity resistors',
      contentHash: 'hash_math_404',
      createdAt: 1700000000,
      updatedAt: 1700000000,
    );

    final mathText = mathQ.toClipboardPromptText();
    expect(mathText, contains('₹6.50/unit'));
    expect(mathText, contains('α = 30°, β = 60°, ±2%'));
    expect(mathText, contains(r'$$I = \frac{V}{R_1 + R_2}$$'));
    expect(mathText, contains('[Diagram: Parallel resistor combination circuit diagram]'));
    expect(mathText, isNot(contains('I = 1.25 A')));
    expect(mathText, isNot(contains('q_secret_math_404')));
  });

  testWidgets('QuestionViewerScreen provides accessible Copy button and copies question cleanly', (tester) async {
    String? copiedText;
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      SystemChannels.platform,
      (MethodCall methodCall) async {
        if (methodCall.method == 'Clipboard.setData') {
          final args = methodCall.arguments as Map?;
          copiedText = args?['text'] as String?;
          return null;
        }
        if (methodCall.method == 'Clipboard.getData') {
          return <String, dynamic>{'text': copiedText};
        }
        return null;
      },
    );

    final testQ = QuestionModel(
      id: 'q_viewer_test_1',
      bankId: 'bank_1',
      subjectId: 'sub_1',
      chapterId: 'chap_1',
      subjectName: 'Mathematics Standard',
      chapterName: 'Quadratic Equations',
      sourceQuestionNumber: '1',
      difficulty: Difficulty.medium,
      questionType: QuestionType.mcq,
      marks: 1,
      contentBlocks: [
        ContentBlock.paragraph(r'Solve for $x$: $x^2 - 5x + 6 = 0$'),
        const ContentBlock(
          type: 'options',
          options: [
            {'key': 'A', 'text': '2 and 3'},
            {'key': 'B', 'text': '-2 and -3'},
          ],
        ),
      ],
      answerBlocks: [
        ContentBlock.paragraph('Answer: 2 and 3'),
      ],
      plainTextSearch: 'solve for x',
      contentHash: 'hash_1',
      createdAt: 0,
      updatedAt: 0,
    );

    final appState = AppState(
      repository: repo,
      packageService: packageService,
    );

    await tester.pumpWidget(
      ChangeNotifierProvider<AppState>.value(
        value: appState,
        child: MaterialApp(
          theme: NavDeckTheme.lightTheme(),
          home: QuestionViewerScreen(
            staticQuestions: [testQ],
            title: 'Test Practice',
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // Verify Copy button is present near question metadata
    expect(find.text('Copy'), findsOneWidget);
    expect(find.byIcon(Icons.copy_rounded), findsOneWidget);

    // Verify FloatingWaveNavBar is visible on QuestionViewerScreen
    expect(find.byType(FloatingWaveNavBar), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);

    // Tap Copy button
    await tester.tap(find.byKey(const Key('copy_question_button')));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 250));

    // Verify SnackBar appears confirming copy
    expect(find.text('Question copied to clipboard (ready for ChatGPT)'), findsOneWidget);

    // Let the SnackBar duration complete
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    expect(copiedText, contains(r'Solve for $x$: $x^2 - 5x + 6 = 0'));
    expect(copiedText, isNot(contains('Answer: 2 and 3')));

    // Verify Question solved status and flags are not altered
    expect(testQ.isSolvedInActiveRound, isFalse);
    expect(testQ.isDoubt, isFalse);
    expect(testQ.isRevision, isFalse);
    expect(testQ.isBookmark, isFalse);
  });

  testWidgets('FloatingWaveNavBar renders smooth wavy silhouette and responsive labels on narrow screens without overflow', (tester) async {
    int selectedTab = 0;

    // Test on narrow screen width (320px) to verify no overflow
    tester.view.physicalSize = const Size(320 * 2, 600 * 2);
    tester.view.devicePixelRatio = 2.0;
    addTearDown(() => tester.view.resetPhysicalSize());

    await tester.pumpWidget(
      MaterialApp(
        theme: NavDeckTheme.lightTheme(),
        home: StatefulBuilder(
          builder: (context, setState) {
            return Scaffold(
              body: const Center(child: Text('Content')),
              bottomNavigationBar: FloatingWaveNavBar(
                selectedIndex: selectedTab,
                onDestinationSelected: (idx) => setState(() => selectedTab = idx),
              ),
            );
          },
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Subjects'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('My Lists'), findsOneWidget);
    expect(find.text('Library'), findsOneWidget);

    // Tap 'Practice' destination (index 2)
    await tester.tap(find.text('Practice'));
    await tester.pumpAndSettle();
    expect(selectedTab, equals(2));
  });
}
