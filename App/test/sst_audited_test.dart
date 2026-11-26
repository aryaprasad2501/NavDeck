import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';
import 'package:navdeck/screens/question_viewer_screen.dart';
import 'package:navdeck/services/package_service.dart';
import 'package:navdeck/state/app_state.dart';
import 'package:navdeck/theme/navdeck_theme.dart';
import 'package:navdeck/widgets/question_block_renderer.dart';
import 'package:navdeck/widgets/tulip_motif.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  group('Social Science (SST) 883 Audited Package Comprehensive QA Suite', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;
    late Uint8List pkgBytes;
    late ParsedNavDeckPackage parsed;

    setUpAll(() async {
      final pkgFile = File(
        r'C:\Users\WORK\Downloads\NavDeck_SST_630_Candidate\corrected_candidate\NavDeck_SST_Audited_Candidate.navdeck',
      );
      expect(pkgFile.existsSync(), isTrue, reason: 'SST .navdeck package file must exist.');
      pkgBytes = await pkgFile.readAsBytes();

      final initTemp = await Directory.systemTemp.createTemp('navdeck_sst883_init_');
      final initService = PackageService(customAppSupportDir: initTemp.path);
      parsed = await initService.parsePackageBytes(
        pkgBytes,
        fileName: 'NavDeck_SST_Audited_Candidate.navdeck',
      );
      await initTemp.delete(recursive: true);
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_sst883_qa_');
      final dbPath = p.join(tempDir.path, 'test_sst883.db');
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

    test('1. Verify SST package manifest and integrity of all 883 parsed questions', () async {
      expect(parsed.isValid, isTrue, reason: 'Parsed package must be valid: ${parsed.fatalError}');
      expect(parsed.bank.name, contains('Social Science'));
      expect(parsed.bank.version, '2.0.0-audited');
      expect(parsed.questions.length, 883);
      expect(parsed.chapters.length, 21);

      // Verify all question IDs are unique
      final ids = parsed.questions.map((q) => q.id).toSet();
      expect(ids.length, 883);

      // Verify no empty question stems
      for (final q in parsed.questions) {
        expect(q.contentBlocks, isNotEmpty, reason: 'Question ${q.id} has no content blocks');
        expect(q.plainTextSearch.trim(), isNotEmpty, reason: 'Question ${q.id} has empty plain text');
      }

      // Verify Assertion-Reason questions have distinct Assertion and Reason and verified answer keys
      final arQuestions = parsed.questions.where((q) => q.questionType == QuestionType.assertionReason).toList();
      expect(arQuestions.length, 210);
      for (final ar in arQuestions) {
        final text = ar.contentBlocks.map((b) => b.text ?? '').join('\n');
        expect(text, contains('Assertion (A):'));
        expect(text, contains('Reason (R):'));
        // Verify Reason is not identical to Assertion
        final aPart = text.split('Assertion (A):').last.split('Reason (R):').first.trim();
        final rPart = text.split('Reason (R):').last.trim();
        expect(aPart, isNot(equals(rPart)), reason: 'Assertion and Reason must not be identical in ${ar.id}');
        // Verify solution has explicit answer key
        final solText = ar.answerBlocks.map((b) => b.text ?? '').join('\n');
        expect(solText, contains('Option ('));
      }

      // Verify MCQs are present and structured
      final mcqs = parsed.questions.where((q) => q.questionType == QuestionType.mcq).toList();
      expect(mcqs.length, 168);
      for (final mcq in mcqs) {
        expect(mcq.plainTextSearch, contains('(A)'));
        expect(mcq.plainTextSearch, contains('(B)'));
        expect(mcq.plainTextSearch, contains('(C)'));
        expect(mcq.plainTextSearch, contains('(D)'));
      }

      // Verify Map work questions are present
      final mapQuestions = parsed.questions.where((q) => q.questionType == QuestionType.other).toList();
      expect(mapQuestions.length, 48);
      for (final mq in mapQuestions) {
        final text = mq.contentBlocks.map((b) => b.text ?? '').join('\n');
        expect(text.toLowerCase(), contains('map'));
      }

      // Verify 5-mark Long Answers
      final longAns = parsed.questions.where((q) => q.questionType == QuestionType.longAnswer).toList();
      expect(longAns.length, 24);
      for (final la in longAns) {
        expect(la.marks, 5);
        final solText = la.answerBlocks.map((b) => b.text ?? '').join('\n');
        expect(solText, contains('Marking Scheme'));
      }
    });

    test('2. Import into isolated test database and verify zero data loss across 21 chapters in 4 books', () async {
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );

      expect(stats['inserted'], 883);

      final dbQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
      );
      expect(dbQuestions.length, 883);

      final chapterCounts = <String, int>{};
      for (final q in dbQuestions) {
        final cName = q.chapterName ?? 'Unknown';
        chapterCounts[cName] = (chapterCounts[cName] ?? 0) + 1;
      }

      expect(chapterCounts.length, 21);
      // History (5 chapters, 209 questions)
      expect(chapterCounts['The Rise of Nationalism in Europe'], 41);
      expect(chapterCounts['Nationalism in India'], 50);
      expect(chapterCounts['The Making of a Global World'], 39);
      expect(chapterCounts['The Age of Industrialisation'], 38);
      expect(chapterCounts['Print Culture and the Modern World'], 41);

      // Geography (7 chapters, 316 questions)
      expect(chapterCounts['Resources and Development'], 47);
      expect(chapterCounts['Forest and Wildlife Resources'], 39);
      expect(chapterCounts['Water Resources'], 48);
      expect(chapterCounts['Agriculture'], 48);
      expect(chapterCounts['Minerals and Energy Resources'], 51);
      expect(chapterCounts['Manufacturing Industries'], 42);
      expect(chapterCounts['Lifelines of National Economy'], 41);

      // Political Science (5 chapters, 198 questions)
      expect(chapterCounts['Power-sharing'], 40);
      expect(chapterCounts['Federalism'], 41);
      expect(chapterCounts['Gender, Religion and Caste'], 38);
      expect(chapterCounts['Political Parties'], 40);
      expect(chapterCounts['Outcomes of Democracy'], 39);

      // Economics (4 chapters, 160 questions)
      expect(chapterCounts['Development'], 40);
      expect(chapterCounts['Sectors of the Indian Economy'], 40);
      expect(chapterCounts['Money and Credit'], 40);
      expect(chapterCounts['Globalisation and the Indian Economy'], 40);
    });

    testWidgets('3. Render all 883 questions through QuestionBlockRenderer without error', (tester) async {
      const batchSize = 35;
      int renderedCount = 0;
      for (var i = 0; i < parsed.questions.length; i += batchSize) {
        final batch = parsed.questions.sublist(
          i,
          (i + batchSize > parsed.questions.length) ? parsed.questions.length : i + batchSize,
        );

        await tester.pumpWidget(
          MaterialApp(
            theme: NavDeckTheme.lightTheme(),
            home: Scaffold(
              body: ListView(
                children: [
                  for (final q in batch) ...[
                    QuestionBlockRenderer(blocks: q.contentBlocks),
                    QuestionBlockRenderer(blocks: q.answerBlocks),
                  ],
                ],
              ),
            ),
          ),
        );
        expect(tester.takeException(), isNull, reason: 'Rendering exception in batch starting at $i');
        renderedCount += batch.length;
      }

      expect(renderedCount, 883);
    });

    testWidgets('4. QuestionViewerScreen end-to-end rendering, verification badges, and copy privacy', (tester) async {
      String? copiedText;
      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        (MethodCall call) async {
          if (call.method == 'Clipboard.setData') {
            copiedText = (call.arguments as Map)['text']?.toString();
            return null;
          }
          return null;
        },
      );

      final appState = AppState(
        repository: repo,
        packageService: packageService,
      );

      // Representative sample across History, Geography, Pol Sci, Economics, MCQs, Map Work
      final sampleQuestions = [
        parsed.questions[0],   // Europe (Short Answer)
        parsed.questions[10],  // Europe (Case Study)
        parsed.questions[20],  // Europe (Assertion-Reason)
        parsed.questions[630], // MCQ sample
        parsed.questions[800], // Long Answer sample
        parsed.questions[835], // Map Work sample
      ];

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            theme: NavDeckTheme.lightTheme(),
            home: QuestionViewerScreen(
              title: 'Social Science 883 Practice QA',
              staticQuestions: sampleQuestions,
            ),
          ),
        ),
      );

      await tester.pumpAndSettle();
      expect(find.text('Q.1'), findsOneWidget);
      expect(find.byKey(const Key('copy_question_button')), findsOneWidget);
      expect(find.byType(FloatingWaveNavBar), findsOneWidget);

      // Verify Show / Hide solution toggle
      expect(find.text('Show'), findsOneWidget);
      await tester.tap(find.text('Show'));
      await tester.pumpAndSettle();
      expect(find.text('Hide'), findsOneWidget);

      // Copy question to clipboard
      await tester.tap(find.byKey(const Key('copy_question_button')));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 250));
      expect(find.byType(SnackBar), findsOneWidget);
      expect(copiedText, isNotNull);
      expect(copiedText, contains('French Revolution'));
      // Strict answer privacy: answer/solution content must not be copied
      expect(copiedText, isNot(contains('collective identity as citizens')));

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    test('5. Verify shipping Release ZIP NavDeck_SST_Audited_Release_Bundle.zip integrity and extractability', () async {
      final zipFile = File(r'C:\Users\WORK\Downloads\NavDeck_SST_Audited_Release_Bundle.zip');
      expect(zipFile.existsSync(), isTrue, reason: 'Release ZIP must exist');
      final zipBytes = await zipFile.readAsBytes();
      expect(zipBytes.length, greaterThan(1000000));

      final archive = ZipDecoder().decodeBytes(zipBytes);
      final entryNames = archive.files.map((f) => f.name).toSet();
      expect(entryNames.contains('NavDeck_SST_Audited_Candidate.navdeck'), isTrue);
      expect(entryNames.contains('manifest.json'), isTrue);
      expect(entryNames.contains('catalog.json'), isTrue);
      expect(entryNames.contains('questions.json'), isTrue);
      expect(entryNames.contains('SST_Questions_Only.pdf'), isTrue);
      expect(entryNames.contains('SST_Answers_and_Solutions.pdf'), isTrue);
      expect(entryNames.contains('SST_SYLLABUS_COVERAGE.md'), isTrue);
      expect(entryNames.contains('SST_AUDIT_REPORT.md'), isTrue);
      expect(entryNames.contains('CORRECTION_LOG.md'), isTrue);
      expect(entryNames.contains('README.md'), isTrue);

      final navdeckEntry = archive.findFile('NavDeck_SST_Audited_Candidate.navdeck')!;
      final navdeckBytes = navdeckEntry.content as List<int>;

      final testTemp = await Directory.systemTemp.createTemp('sst_release_zip_test_');
      final svc = PackageService(customAppSupportDir: testTemp.path);
      final parsedRelease = await svc.parsePackageBytes(
        Uint8List.fromList(navdeckBytes),
        fileName: 'NavDeck_SST_Audited_Candidate.navdeck',
      );
      await testTemp.delete(recursive: true);

      expect(parsedRelease.isValid, isTrue);
      expect(parsedRelease.bank.name, contains('Social Science'));
      expect(parsedRelease.bank.version, '2.0.0-audited');
      expect(parsedRelease.questions.length, 883);
      expect(parsedRelease.chapters.length, 21);
    });
  });
}
