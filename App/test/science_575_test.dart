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

  group('Science 575 Candidate Package Comprehensive QA Suite', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;
    late Uint8List pkgBytes;
    late ParsedNavDeckPackage parsed;

    setUpAll(() async {
      final pkgFile = File(
        r'C:\Users\WORK\Downloads\NavDeck_Science_600_Candidate\corrected_candidate\NavDeck_Science_Candidate_Audited.navdeck',
      );
      expect(pkgFile.existsSync(), isTrue, reason: 'Science .navdeck package file must exist.');
      pkgBytes = await pkgFile.readAsBytes();

      final initTemp = await Directory.systemTemp.createTemp('navdeck_science575_init_');
      final initService = PackageService(customAppSupportDir: initTemp.path);
      parsed = await initService.parsePackageBytes(
        pkgBytes,
        fileName: 'NavDeck_Science_Candidate_Audited.navdeck',
      );
      await initTemp.delete(recursive: true);
    });

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_science575_qa_');
      final dbPath = p.join(tempDir.path, 'test_science575.db');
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

    test('1. Verify Science package manifest and integrity of all 575 parsed questions', () async {
      expect(parsed.isValid, isTrue, reason: 'Parsed package must be valid: ${parsed.fatalError}');
      expect(parsed.bank.name, contains('Science Practice Bank'));
      expect(parsed.bank.version, '1.1.0-audited');
      expect(parsed.questions.length, 575);
      expect(parsed.chapters.length, 15);

      // Verify double-minus fix in Light
      final q281 = parsed.questions.firstWhere((q) => q.id == 'SCI-0281');
      final q281Ans = q281.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(q281Ans, contains('v=−12 cm'));
      expect(q281Ans, isNot(contains('−-12')));

      final q551 = parsed.questions.firstWhere((q) => q.id == 'SCI-0551');
      final q551Ans = q551.answerBlocks.map((b) => b.text ?? '').join(' ');
      expect(q551Ans, contains('v=−10.5 cm'));
      expect(q551Ans, isNot(contains('−-10.5')));

      // Verify all question IDs are unique
      final ids = parsed.questions.map((q) => q.id).toSet();
      expect(ids.length, 575);

      // Verify no empty question stems
      for (final q in parsed.questions) {
        expect(q.contentBlocks, isNotEmpty, reason: 'Question ${q.id} has no content blocks');
        expect(q.plainTextSearch.trim(), isNotEmpty, reason: 'Question ${q.id} has empty plain text');
      }
    });

    test('2. Import into isolated test database and verify zero data loss across 15 chapters', () async {
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );

      expect(stats['inserted'], 575);

      final dbQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
      );
      expect(dbQuestions.length, 575);

      final chapterCounts = <String, int>{};
      for (final q in dbQuestions) {
        final cName = q.chapterName ?? 'Unknown';
        chapterCounts[cName] = (chapterCounts[cName] ?? 0) + 1;
      }

      expect(chapterCounts.length, 15);
      expect(chapterCounts['Chemical Reactions and Equations'], 30);
      expect(chapterCounts['Acids, Bases and Salts'], 30);
      expect(chapterCounts['Metals and Non-metals'], 30);
      expect(chapterCounts['Carbon and its Compounds'], 30);
      expect(chapterCounts['Periodic Classification of Elements'], 27);
      expect(chapterCounts['Life Processes'], 30);
      expect(chapterCounts['Control and Coordination'], 30);
      expect(chapterCounts['How do Organisms Reproduce?'], 30);
      expect(chapterCounts['Heredity and Evolution'], 30);
      expect(chapterCounts['Light: Reflection and Refraction'], 60);
      expect(chapterCounts['The Human Eye and the Colourful World'], 30);
      expect(chapterCounts['Electricity'], 120);
      expect(chapterCounts['Magnetic Effects of Electric Current'], 30);
      expect(chapterCounts['Our Environment'], 40);
      expect(chapterCounts['Practical Skills and Integrated Case Studies'], 28);
    });

    testWidgets('3. Render all 575 questions through QuestionBlockRenderer without error', (tester) async {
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

      expect(renderedCount, 575);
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

      // Representative sample across Chemistry, Biology, Physics, Practical
      final sampleQuestions = [
        parsed.questions[0],   // Chemical Reactions (SCI-0001: Fe + H2O)
        parsed.questions[30],  // Acids & Bases
        parsed.questions[60],  // Metals & Non-metals
        parsed.questions[90],  // Carbon
        parsed.questions[120], // Periodic Table
        parsed.questions[150], // Life Processes
        parsed.questions[180], // Control & Coordination
        parsed.questions[210], // Reproduction
        parsed.questions[240], // Light
        parsed.questions[300], // Electricity
        parsed.questions[420], // Magnetic Effects
        parsed.questions[450], // Environment
        parsed.questions[550], // Practical Skills
      ];

      await tester.pumpWidget(
        ChangeNotifierProvider<AppState>.value(
          value: appState,
          child: MaterialApp(
            theme: NavDeckTheme.lightTheme(),
            home: QuestionViewerScreen(
              title: 'Science 575 Practice QA',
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
      expect(copiedText, contains('Fe + H₂O'));
      expect(copiedText, isNot(contains('Fe₃O₄ + 4H₂'))); // Strict answer privacy

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();

      tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        SystemChannels.platform,
        null,
      );
    });

    test('5. Verify shipping Release ZIP NavDeck_Science_Audited_Release_Bundle.zip integrity and extractability', () async {
      final zipFile = File(r'C:\Users\WORK\Downloads\NavDeck_Science_Audited_Release_Bundle.zip');
      expect(zipFile.existsSync(), isTrue, reason: 'Release ZIP must exist');
      final zipBytes = await zipFile.readAsBytes();
      expect(zipBytes.length, greaterThan(50000));

      final archive = ZipDecoder().decodeBytes(zipBytes);
      final entryNames = archive.files.map((f) => f.name).toSet();
      expect(entryNames.contains('NavDeck_Science_Candidate_Audited.navdeck'), isTrue);
      expect(entryNames.contains('manifest.json'), isTrue);
      expect(entryNames.contains('catalog.json'), isTrue);
      expect(entryNames.contains('questions.json'), isTrue);
      expect(entryNames.contains('QA_Audit_Report.txt'), isTrue);
      expect(entryNames.contains('CORRECTION_LOG.md'), isTrue);
      expect(entryNames.contains('SCIENCE_SYLLABUS_COVERAGE.md'), isTrue);
      expect(entryNames.contains('SCIENCE_AUDIT_REPORT.md'), isTrue);
      expect(entryNames.contains('README.md'), isTrue);

      final navdeckEntry = archive.findFile('NavDeck_Science_Candidate_Audited.navdeck')!;
      final navdeckBytes = navdeckEntry.content as List<int>;

      final testTemp = await Directory.systemTemp.createTemp('science_release_zip_test_');
      final svc = PackageService(customAppSupportDir: testTemp.path);
      final parsedRelease = await svc.parsePackageBytes(
        Uint8List.fromList(navdeckBytes),
        fileName: 'NavDeck_Science_Candidate_Audited.navdeck',
      );
      await testTemp.delete(recursive: true);

      expect(parsedRelease.isValid, isTrue);
      expect(parsedRelease.bank.name, contains('Science Practice Bank'));
      expect(parsedRelease.bank.version, '1.1.0-audited');
      expect(parsedRelease.questions.length, 575);
      expect(parsedRelease.chapters.length, 15);
    });
  });
}
