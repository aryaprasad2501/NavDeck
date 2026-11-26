import 'dart:io';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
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

  group('Maths 500 Production Package Comprehensive QA Suite', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;
    late Uint8List pkgBytes;
    late ParsedNavDeckPackage parsed;

    setUpAll(() async {
      final pkgFile = File(
        r'C:\Users\WORK\Downloads\NavDeck_Maths_500_Production\NavDeck_Maths_500_Production.navdeck',
      );
      expect(pkgFile.existsSync(), isTrue, reason: 'Maths 500 .navdeck package file must exist.');
      pkgBytes = await pkgFile.readAsBytes();

      final initTemp = await Directory.systemTemp.createTemp('navdeck_maths500_init_');
      final initService = PackageService(customAppSupportDir: initTemp.path);
      parsed = await initService.parsePackageBytes(
        pkgBytes,
        fileName: 'NavDeck_Maths_500_Production.navdeck',
      );
      await initTemp.delete(recursive: true);
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_maths500_qa_');
      final dbPath = p.join(tempDir.path, 'test_maths500.db');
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

    test('1. Verify package manifest and integrity of all 500 parsed questions', () async {
      expect(parsed.isValid, isTrue);
      expect(parsed.fatalError, isNull);
      expect(parsed.bank.id, 'navdeck-maths-standard-cbse-class10-2026-27-500');
      expect(parsed.questions.length, 500);
      expect(parsed.chapters.length, 14);

      // Verify each question has clean statement and non-empty answers
      for (final q in parsed.questions) {
        expect(q.id, isNotEmpty);
        expect(q.chapterId, isNotEmpty);
        expect(q.chapterName, isNotEmpty);
        expect(q.contentBlocks, isNotEmpty);
        expect(q.answerBlocks, isNotEmpty);

        final firstBlockText = q.contentBlocks.first.text ?? '';
        expect(firstBlockText.startsWith('{text:'), isFalse,
            reason: 'Question ${q.id} content block contains unparsed map literal.');

        final ansText = q.answerBlocks.first.text ?? '';
        expect(ansText.contains('Answer:'), isTrue,
            reason: 'Question ${q.id} answer block missing Answer text.');
        expect(ansText.contains('Solution:'), isTrue,
            reason: 'Question ${q.id} answer block missing Solution text.');
      }
    });

    test('2. Import into isolated test database and verify zero data loss', () async {
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );

      expect(stats['inserted'], 500);

      // Verify questions in DB
      final dbQuestions = await repo.queryQuestions(
        bankId: 'navdeck-maths-standard-cbse-class10-2026-27-500',
      );
      expect(dbQuestions.length, 500);

      // Check chapter distribution in DB
      final chapterCounts = <String, int>{};
      for (final q in dbQuestions) {
        chapterCounts[q.chapterName ?? 'Unknown'] = (chapterCounts[q.chapterName ?? 'Unknown'] ?? 0) + 1;
      }

      expect(chapterCounts.length, 14);
      expect(chapterCounts['Probability'], 32);
      expect(chapterCounts['Real Numbers'], 36);
      expect(chapterCounts['Polynomials'], 36);
      expect(chapterCounts['Quadratic Equations'], 36);
      expect(chapterCounts['Introduction to Trigonometry'], 36);
      expect(chapterCounts['Surface Areas and Volumes'], 36);
      expect(chapterCounts['Statistics'], 36);
    });

    testWidgets('3. Render all 500 questions through QuestionBlockRenderer without error', (tester) async {
      const batchSize = 25;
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

      expect(renderedCount, 500);
    });

    testWidgets('4. QuestionViewerScreen end-to-end rendering and interaction', (tester) async {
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

      // Sample representative questions across chapters
      final sampleQuestions = [
        parsed.questions[0],   // Real Numbers (M10-REAL_NUMBERS-001)
        parsed.questions[36],  // Polynomials
        parsed.questions[72],  // Linear Equations
        parsed.questions[108], // Quadratic Equations
        parsed.questions[144], // AP
        parsed.questions[180], // Coordinate Geometry
        parsed.questions[216], // Triangles
        parsed.questions[252], // Circles
        parsed.questions[288], // Trigonometry
        parsed.questions[324], // Applications of Trigonometry
        parsed.questions[360], // Areas Related to Circles
        parsed.questions[396], // Surface Areas and Volumes
        parsed.questions[432], // Statistics
        parsed.questions[468], // Probability
      ];

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            theme: NavDeckTheme.lightTheme(),
            home: QuestionViewerScreen(
              title: 'Maths 500 Practice QA',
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
      expect(copiedText, contains('Find the HCF and LCM of 84 and 126.'));

      // Let SnackBar dismiss
      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    test('5. Verify Audited Candidate package parses cleanly with updated version and corrected fields', () async {
      final auditedFile = File(
        r'C:\Users\WORK\Downloads\NavDeck_Maths_500_Production\corrected_candidate\NavDeck_Maths_500_Production_Audited.navdeck',
      );
      expect(auditedFile.existsSync(), isTrue);
      final auditedBytes = await auditedFile.readAsBytes();

      final auditedInitTemp = await Directory.systemTemp.createTemp('navdeck_audited_test_');
      final svc = PackageService(customAppSupportDir: auditedInitTemp.path);
      final auditedParsed = await svc.parsePackageBytes(
        auditedBytes,
        fileName: 'NavDeck_Maths_500_Production_Audited.navdeck',
      );
      await auditedInitTemp.delete(recursive: true);

      expect(auditedParsed.bank.version, '4.1.0-audited');
      expect(auditedParsed.questions.length, 500);

      // Verify the cone slant height fix
      final coneQ = auditedParsed.questions.firstWhere((q) => q.id == 'M10-SURFACE_AREAS_AND_VOLUMES-001');
      final coneAns = coneQ.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(coneAns, contains('√58'));
      expect(coneAns, isNot(contains('Slant height=7 cm')));

      // Verify linear equations fix
      final linQ = auditedParsed.questions.firstWhere((q) => q.id == 'M10-PAIR_OF_LINEAR_EQUATIONS-010');
      final linAns = linQ.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(linAns, contains('11.5'));

      // Verify unique solution k fix
      final kQ = auditedParsed.questions.firstWhere((q) => q.id == 'M10-PAIR_OF_LINEAR_EQUATIONS-016');
      final kAns = kQ.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(kAns, contains('k ≠ 8'));

      // Verify coordinate geometry equidistant fix
      final coordQ = auditedParsed.questions.firstWhere((q) => q.id == 'M10-COORDINATE_GEOMETRY-023');
      final coordAns = coordQ.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(coordAns, contains('−3/2'));

      // Verify trigonometry fix
      final trigQ = auditedParsed.questions.firstWhere((q) => q.id == 'M10-APPLICATIONS_OF_TRIGONOMETRY-030');
      final trigAns = trigQ.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(trigAns, isNot(contains('310/2')));
      expect(trigAns, contains('x = 15 m'));
    });

    test('6. Verify shipping Release ZIP NavDeck_Maths_500_Audited_Release_Bundle.zip integrity and extractability', () async {
      final zipFile = File(r'C:\Users\WORK\Downloads\NavDeck_Maths_500_Audited_Release_Bundle.zip');
      expect(zipFile.existsSync(), isTrue, reason: 'Release ZIP must exist');
      final zipBytes = await zipFile.readAsBytes();
      expect(zipBytes.length, greaterThan(50000));

      final archive = ZipDecoder().decodeBytes(zipBytes);
      final entryNames = archive.files.map((f) => f.name).toSet();
      expect(entryNames.contains('NavDeck_Maths_500_Production_Audited.navdeck'), isTrue);
      expect(entryNames.contains('manifest.json'), isTrue);
      expect(entryNames.contains('catalog.json'), isTrue);
      expect(entryNames.contains('questions.json'), isTrue);
      expect(entryNames.contains('QA_Audit_Report.txt'), isTrue);
      expect(entryNames.contains('CORRECTION_LOG.md'), isTrue);
      expect(entryNames.contains('MATHS_500_AUDIT_REPORT.md'), isTrue);
      expect(entryNames.contains('README.md'), isTrue);

      final navdeckEntry = archive.findFile('NavDeck_Maths_500_Production_Audited.navdeck')!;
      final navdeckBytes = navdeckEntry.content as List<int>;

      final testTemp = await Directory.systemTemp.createTemp('maths_release_zip_test_');
      final svc = PackageService(customAppSupportDir: testTemp.path);
      final parsedRelease = await svc.parsePackageBytes(
        Uint8List.fromList(navdeckBytes),
        fileName: 'NavDeck_Maths_500_Production_Audited.navdeck',
      );
      await testTemp.delete(recursive: true);

      expect(parsedRelease.isValid, isTrue);
      expect(parsedRelease.bank.id, 'navdeck-maths-standard-cbse-class10-2026-27-500');
      expect(parsedRelease.bank.version, '4.1.0-audited');
      expect(parsedRelease.questions.length, 500);
      expect(parsedRelease.chapters.length, 14);
    });
  });
}
