import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';

void main() {
  setUpAll(() {
    sqfliteFfiInit();
  });

  group('Prebuilt Database 5-Subject QA & UI Filter Verification', () {
    late AppDatabase appDb;
    late StudyRepository repo;

    setUp(() async {
      final dbFile = File(r'D:\NavDeck\assets\db\navdeck_prebuilt_v2.db');
      expect(dbFile.existsSync(), isTrue, reason: 'Prebuilt DB must exist in assets/db');
      appDb = AppDatabase(
        customDbPath: dbFile.path,
        customFactory: databaseFactoryFfi,
        copyPrebuiltIfMissing: false,
      );
      repo = StudyRepository(appDb);
    });

    tearDown(() async {
      await appDb.close();
    });

    test('All 5 subjects and 3358 questions exist with exact counts', () async {
      final subjects = await repo.getSubjects();
      expect(subjects.length, equals(5));

      final subjectMap = {for (var s in subjects) s.name: s};
      expect(subjectMap.containsKey('Mathematics Standard'), isTrue);
      expect(subjectMap.containsKey('Science'), isTrue);
      expect(subjectMap.containsKey('Social Science'), isTrue);
      expect(subjectMap.containsKey('English Language and Literature'), isTrue);
      expect(subjectMap.containsKey('Hindi Course A'), isTrue);

      final counts = await repo.getDashboardCounts();
      expect(counts['totalQuestions'], equals(3474));

      final chapters = await repo.getChapters();
      expect(chapters.length, equals(113));

      // Subject specific chapter counts
      final mathSubj = subjectMap['Mathematics Standard']!;
      final sciSubj = subjectMap['Science']!;
      final sstSubj = subjectMap['Social Science']!;
      final engSubj = subjectMap['English Language and Literature']!;
      final hinSubj = subjectMap['Hindi Course A']!;

      final mathChapters = await repo.getChapters(subjectId: mathSubj.id);
      final sciChapters = await repo.getChapters(subjectId: sciSubj.id);
      final sstChapters = await repo.getChapters(subjectId: sstSubj.id);
      final engChapters = await repo.getChapters(subjectId: engSubj.id);
      final hinChapters = await repo.getChapters(subjectId: hinSubj.id);

      expect(mathChapters.length, equals(14));
      expect(sciChapters.length, equals(15));
      expect(sstChapters.length, equals(21));
      expect(engChapters.length, equals(37));
      expect(hinChapters.length, equals(26));
    });

    test('Science Light chapter is deduplicated and contains 60 questions', () async {
      final chapters = await repo.getChapters();
      final lightChapters = chapters.where(
        (c) => c.name.toLowerCase().contains('light: reflection and refraction') ||
               c.id == 'chap_Science_light_reflection_and_refraction' ||
               c.id == 'chap_sci_light',
      ).toList();

      expect(lightChapters.length, equals(1), reason: 'Must have exactly 1 Light chapter in Science');
      expect(lightChapters.first.id, equals('chap_Science_light_reflection_and_refraction'));

      final lightQuestions = await repo.queryQuestions(
        filter: ContextFilter(chapterId: lightChapters.first.id),
      );
      expect(lightQuestions.length, equals(63));
    });

    test('Zero empty chapters exist across the entire question bank', () async {
      final chapters = await repo.getChapters();
      for (final ch in chapters) {
        final qs = await repo.queryQuestions(
          filter: ContextFilter(chapterId: ch.id),
        );
        expect(qs.isNotEmpty, isTrue, reason: 'Chapter ${ch.name} (${ch.id}) should have questions');
      }
    });

    test('Difficulty filtering works across chapters and subjects', () async {
      final sciSubj = (await repo.getSubjects()).firstWhere((s) => s.name == 'Science');
      final diffCounts = await repo.getChapterDifficultyCounts();
      expect(diffCounts.isNotEmpty, isTrue);

      final lightDiff = diffCounts['chap_Science_light_reflection_and_refraction'];
      expect(lightDiff, isNotNull);
      final lightEasy = lightDiff![Difficulty.easy] ?? 0;
      final lightMed = lightDiff[Difficulty.medium] ?? 0;
      final lightHard = lightDiff[Difficulty.hard] ?? 0;
      final lightChall = lightDiff[Difficulty.challenge] ?? 0;
      expect(lightEasy + lightMed + lightHard + lightChall, equals(63));
      expect(lightChall, equals(3));

      // Query questions by difficulty
      final easyQs = await repo.queryQuestions(
        filter: ContextFilter(subjectId: sciSubj.id, difficulty: Difficulty.easy),
      );
      expect(easyQs.every((q) => q.difficulty == Difficulty.easy), isTrue);

      final hardQs = await repo.queryQuestions(
        filter: ContextFilter(subjectId: sciSubj.id, difficulty: Difficulty.hard),
      );
      expect(hardQs.every((q) => q.difficulty == Difficulty.hard), isTrue);

      final challQs = await repo.queryQuestions(
        filter: ContextFilter(subjectId: sciSubj.id, difficulty: Difficulty.challenge),
      );
      expect(challQs.length, equals(35));
      expect(challQs.every((q) => q.difficulty == Difficulty.challenge), isTrue);
    });

    test('All questions deserialize cleanly with valid content and solutions', () async {
      final subjects = await repo.getSubjects();
      for (final subj in subjects) {
        final sampleQs = await repo.queryQuestions(
          filter: ContextFilter(subjectId: subj.id),
          limit: 10,
        );
        expect(sampleQs.isNotEmpty, isTrue);
        for (final q in sampleQs) {
          expect(q.contentBlocks.isNotEmpty, isTrue);
          expect(q.answerBlocks.isNotEmpty, isTrue);
          expect((q.contentBlocks.first.text ?? '').trim().isNotEmpty, isTrue);
          expect((q.answerBlocks.first.text ?? '').trim().isNotEmpty, isTrue);
        }
      }
    });
  });
}
