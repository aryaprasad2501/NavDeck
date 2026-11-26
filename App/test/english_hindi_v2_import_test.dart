import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';
import 'package:navdeck/services/package_service.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  group('English & Hindi v2.0.0 Production Packages Automated QA Test', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;

    final packagesDir = r'C:\Users\WORK\Downloads\qa_build\packages';

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_eng_hin_v2_');
      final dbPath = p.join(tempDir.path, 'test_v2.db');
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
      try {
        if (await tempDir.exists()) {
          await tempDir.delete(recursive: true);
        }
      } catch (_) {}
    });

    test('1. English standalone package parses and imports 750 questions across 37 chapters', () async {
      final pkgFile = File(p.join(packagesDir, 'NavDeck_English_ImportReady_v2.0.0.zip'));
      expect(pkgFile.existsSync(), isTrue, reason: 'English ZIP must exist');
      final bytes = await pkgFile.readAsBytes();

      final parsed = await packageService.parsePackageBytes(bytes, fileName: 'NavDeck_English_ImportReady_v2.0.0.zip');
      expect(parsed.isValid, isTrue, reason: 'Parsed package must be valid: ${parsed.fatalError}');
      expect(parsed.questions.length, 750);
      expect(parsed.chapters.length, 37);
      expect(parsed.bank.id, 'com.navdeck.english.cbse.class10.2026_27');

      // Import into DB
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(stats['inserted'], 750);

      // Verify DB queries
      final allDbQuestions = await repo.queryQuestions(bankId: parsed.bank.id);
      expect(allDbQuestions.length, 750);

      // Verify sections
      final readingQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'comprehension'),
      );
      expect(readingQuestions.isNotEmpty, isTrue);

      // Verify First Flight question
      final lenchoQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'Lencho'),
      );
      expect(lenchoQuestions.isNotEmpty, isTrue);
    });

    test('2. Hindi Course A standalone package parses and imports 650 questions across 26 chapters', () async {
      final pkgFile = File(p.join(packagesDir, 'NavDeck_HindiA_ImportReady_v2.0.0.zip'));
      expect(pkgFile.existsSync(), isTrue, reason: 'Hindi ZIP must exist');
      final bytes = await pkgFile.readAsBytes();

      final parsed = await packageService.parsePackageBytes(bytes, fileName: 'NavDeck_HindiA_ImportReady_v2.0.0.zip');
      expect(parsed.isValid, isTrue, reason: 'Parsed package must be valid: ${parsed.fatalError}');
      expect(parsed.questions.length, 650);
      expect(parsed.chapters.length, 26);
      expect(parsed.bank.id, 'com.navdeck.hindi_a.cbse.class10.2026_27');

      // Import into DB
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(stats['inserted'], 650);

      // Verify DB queries
      final allDbQuestions = await repo.queryQuestions(bankId: parsed.bank.id);
      expect(allDbQuestions.length, 650);

      // Verify Devanagari text search
      final netajiQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'नेताजी'),
      );
      expect(netajiQuestions.isNotEmpty, isTrue);

      final surdasQuestions = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'सूरदास'),
      );
      expect(surdasQuestions.isNotEmpty, isTrue);

      // Verify excluded chapters are NOT present
      final excludedSearch1 = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'जॉर्ज पंचम'),
      );
      expect(excludedSearch1.isEmpty, isTrue, reason: 'Excluded chapter जॉर्ज पंचम की नाक must not exist');

      final excludedSearch2 = await repo.queryQuestions(
        bankId: parsed.bank.id,
        filter: const ContextFilter(searchQuery: 'एही ठैयाँ'),
      );
      expect(excludedSearch2.isEmpty, isTrue, reason: 'Excluded chapter एही ठैयाँ must not exist');
    });

    test('3. Combined English & Hindi package parses and imports all 1,400 questions across 63 chapters', () async {
      final pkgFile = File(p.join(packagesDir, 'NavDeck_English_HindiA_ImportReady_v2.0.0.zip'));
      expect(pkgFile.existsSync(), isTrue, reason: 'Combined ZIP must exist');
      final bytes = await pkgFile.readAsBytes();

      final parsed = await packageService.parsePackageBytes(bytes, fileName: 'NavDeck_English_HindiA_ImportReady_v2.0.0.zip');
      expect(parsed.isValid, isTrue, reason: 'Parsed package must be valid: ${parsed.fatalError}');
      expect(parsed.questions.length, 1400);
      expect(parsed.chapters.length, 63);
      expect(parsed.subjects.length, 2);

      // Import into DB
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(stats['inserted'], 1400);

      final allDbQuestions = await repo.queryQuestions(bankId: parsed.bank.id);
      expect(allDbQuestions.length, 1400);

      // Verify both subjects exist in the repository
      final subjects = await repo.getSubjects();
      final subjectIds = subjects.map((s) => s.id).toSet();
      expect(subjectIds, containsAll(['subj_english_class10', 'subj_hindi_a_class10']));
    });

    test('4. Question Block and Answer Block structures validate for English and Hindi questions', () async {
      final pkgFile = File(p.join(packagesDir, 'NavDeck_English_HindiA_ImportReady_v2.0.0.zip'));
      final bytes = await pkgFile.readAsBytes();
      final parsed = await packageService.parsePackageBytes(bytes, fileName: 'NavDeck_English_HindiA_ImportReady_v2.0.0.zip');

      // Pick an English MCQ question
      final engMcq = parsed.questions.firstWhere((q) => q.subjectId == 'subj_english_class10' && q.questionType == QuestionType.mcq);
      expect(engMcq.contentBlocks.length, greaterThanOrEqualTo(2));
      expect(engMcq.contentBlocks.first.type, 'paragraph');
      expect(engMcq.contentBlocks[1].type, 'options');
      expect(engMcq.contentBlocks[1].options?.length, 4);
      expect(engMcq.answerBlocks.isNotEmpty, isTrue);

      // Pick a Hindi question
      final hinQ = parsed.questions.firstWhere((q) => q.subjectId == 'subj_hindi_a_class10');
      expect(hinQ.contentBlocks.isNotEmpty, isTrue);
      expect(hinQ.contentBlocks.first.text, isNotNull);
      expect(hinQ.contentBlocks.first.text!.contains('\ufffd'), isFalse);
      expect(hinQ.answerBlocks.isNotEmpty, isTrue);
    });
  });
}
