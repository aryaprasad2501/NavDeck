import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/models/models.dart';
import 'package:navdeck/services/package_service.dart';
import 'package:navdeck/theme/navdeck_theme.dart';
import 'package:navdeck/widgets/question_block_renderer.dart';
import 'package:path/path.dart' as p;
import 'package:sqflite_common_ffi/sqflite_ffi.dart';

void main() {
  sqfliteFfiInit();

  group('Future Package Architecture & Multilingual (English & Hindi) QA Suite', () {
    late Directory tempDir;
    late AppDatabase appDb;
    late StudyRepository repo;
    late PackageService packageService;

    setUp(() async {
      tempDir = await Directory.systemTemp.createTemp('navdeck_future_multilingual_');
      final dbPath = p.join(tempDir.path, 'test_multilingual.db');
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

    // Helper to build a test in-memory .navdeck package archive
    List<int> createTestNavdeckBytes({
      required Map<String, dynamic> manifest,
      required Map<String, dynamic> catalog,
      required List<Map<String, dynamic>> questions,
    }) {
      final archive = Archive();
      final mBytes = utf8.encode(jsonEncode(manifest));
      archive.addFile(ArchiveFile('manifest.json', mBytes.length, mBytes));
      final cBytes = utf8.encode(jsonEncode(catalog));
      archive.addFile(ArchiveFile('catalog.json', cBytes.length, cBytes));
      final qBytes = utf8.encode(jsonEncode({'questions': questions}));
      archive.addFile(ArchiveFile('questions.json', qBytes.length, qBytes));
      return ZipEncoder().encode(archive);
    }

    test('1. Future English package imports without hardcoded restrictions', () async {
      final englishManifest = {
        'packageId': 'com.navdeck.cbse10.english.2026_27',
        'name': 'CBSE Class 10 English Language & Literature',
        'version': '1.0.0',
        'subjectId': 'english-lang-lit',
        'subjectName': 'English Language and Literature',
        'class': '10',
        'board': 'CBSE',
        'session': '2026-27',
        'questionCount': 3,
        'chapterCount': 2,
      };

      final englishCatalog = {
        'subjects': [
          {
            'subjectId': 'english-lang-lit',
            'subjectName': 'English Language and Literature',
            'chapters': [
              {'chapterId': 'a-letter-to-god', 'chapterName': 'A Letter to God'},
              {'chapterId': 'nelson-mandela', 'chapterName': 'Nelson Mandela: Long Walk to Freedom'}
            ]
          }
        ]
      };

      final englishQuestions = [
        {
          'id': 'ENG-0001',
          'subjectId': 'english-lang-lit',
          'subjectName': 'English Language and Literature',
          'chapterId': 'a-letter-to-god',
          'chapterName': 'A Letter to God',
          'questionType': 'Short Answer',
          'difficulty': 'Medium',
          'marks': 2,
          'content': {
            'text': 'Why did Lencho say the raindrops were like "new coins"? Explain with reference to his hopes for the corn crop.'
          },
          'correctAnswer': 'Lencho compared raindrops to new coins because rain was essential for his ripe corn crop, promising a prosperous harvest and income.',
          'solution': 'Raindrops promised a good harvest, symbolizing financial prosperity (10-cent and 5-cent pieces).',
        },
        {
          'id': 'ENG-0002',
          'subjectId': 'english-lang-lit',
          'subjectName': 'English Language and Literature',
          'chapterId': 'a-letter-to-god',
          'chapterName': 'A Letter to God',
          'questionType': 'Multiple Choice',
          'difficulty': 'Easy',
          'marks': 1,
          'content': {
            'text': 'What destroyed Lencho\'s fields completely?\n(A) Locust swarm\n(B) Heavy hailstorm\n(C) Severe drought\n(D) Flooding river'
          },
          'correctAnswer': '(B) Heavy hailstorm',
          'solution': 'A devastating hailstorm lasted an hour, covering the field like white salt and destroying all crops.',
        },
        {
          'id': 'ENG-0003',
          'subjectId': 'english-lang-lit',
          'subjectName': 'English Language and Literature',
          'chapterId': 'nelson-mandela',
          'chapterName': 'Nelson Mandela: Long Walk to Freedom',
          'questionType': 'Long Answer',
          'difficulty': 'Hard',
          'marks': 5,
          'content': {
            'text': 'How does Nelson Mandela define "courage" and the "twin obligations" of every human being?'
          },
          'correctAnswer': 'Mandela asserts courage is not the absence of fear but triumph over it. Twin obligations: to family and to community/country.',
          'solution': 'Marking Scheme:\n1. Courage as triumph over fear.\n2. Twin obligations defined.\n3. Apartheid preventing fulfillment of obligations.',
        }
      ];

      final pkgBytes = Uint8List.fromList(createTestNavdeckBytes(
        manifest: englishManifest,
        catalog: englishCatalog,
        questions: englishQuestions,
      ));

      final parsed = await packageService.parsePackageBytes(pkgBytes, fileName: 'english.navdeck');
      expect(parsed.isValid, isTrue);
      expect(parsed.bank.name, 'CBSE Class 10 English Language & Literature');
      expect(parsed.questions.length, 3);
      expect(parsed.chapters.length, 2);

      // Import into DB
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(stats['inserted'], 3);

      final dbQuestions = await repo.queryQuestions(bankId: parsed.bank.id);
      expect(dbQuestions.length, 3);
      expect(dbQuestions.map((q) => q.chapterName).toSet(), containsAll(['A Letter to God', 'Nelson Mandela: Long Walk to Freedom']));
    });

    test('2. Future Hindi package with Devanagari Unicode imports, queries and searches correctly', () async {
      final hindiManifest = {
        'packageId': 'com.navdeck.cbse10.hindi.2026_27',
        'name': 'सीबीएसई कक्षा १० हिन्दी ‘अ’ (क्षितिज एवं कृतिका)',
        'version': '1.0.0',
        'subjectId': 'hindi-course-a',
        'subjectName': 'हिन्दी कोर्स-अ',
        'class': '10',
        'board': 'CBSE',
        'session': '2026-27',
        'questionCount': 3,
        'chapterCount': 2,
      };

      final hindiCatalog = {
        'subjects': [
          {
            'subjectId': 'hindi-course-a',
            'subjectName': 'हिन्दी कोर्स-अ',
            'chapters': [
              {'chapterId': 'netaji-ka-chashma', 'chapterName': 'नेताजी का चश्मा'},
              {'chapterId': 'balgobin-bhagat', 'chapterName': 'बालगोबिन भगत'}
            ]
          }
        ]
      };

      final hindiQuestions = [
        {
          'id': 'HIN-0001',
          'subjectId': 'hindi-course-a',
          'subjectName': 'हिन्दी कोर्स-अ',
          'chapterId': 'netaji-ka-chashma',
          'chapterName': 'नेताजी का चश्मा',
          'questionType': 'Short Answer',
          'difficulty': 'Medium',
          'marks': 2,
          'content': {
            'text': 'सेनानी न होते हुए भी चश्मेवाले को लोग ‘कैप्टन’ क्यों कहते थे?'
          },
          'correctAnswer': 'चश्मेवाले के मन में देश-प्रेम और देशभक्तों के प्रति अपार श्रद्धा थी। नेताजी की बिना चश्मे वाली मूर्ति उसे आहत करती थी, इसलिए लोग उसे आदर से कैप्टन कहते थे।',
          'solution': 'मुख्य बिंदु: देशभक्ति की अगाध भावना तथा शहीदों व स्वतंत्रता सेनानियों के प्रति सम्मान।',
        },
        {
          'id': 'HIN-0002',
          'subjectId': 'hindi-course-a',
          'subjectName': 'हिन्दी कोर्स-अ',
          'chapterId': 'netaji-ka-chashma',
          'chapterName': 'नेताजी का चश्मा',
          'questionType': 'Multiple Choice',
          'difficulty': 'Easy',
          'marks': 1,
          'content': {
            'text': 'नेताजी की मूर्ति किस पदार्थ से बनी थी?\n(A) संगमरमर\n(B) कांस्य\n(C) मिट्टी\n(D) ग्रेनाइट'
          },
          'correctAnswer': '(A) संगमरमर',
          'solution': 'कस्बे के मुख्य चौराहे पर नेताजी सुभाषचंद्र बोस की संगमरमर की प्रतिमा स्थापित की गई थी।',
        },
        {
          'id': 'HIN-0003',
          'subjectId': 'hindi-course-a',
          'subjectName': 'हिन्दी कोर्स-अ',
          'chapterId': 'balgobin-bhagat',
          'chapterName': 'बालगोबिन भगत',
          'questionType': 'Short Answer',
          'difficulty': 'Medium',
          'marks': 2,
          'content': {
            'text': 'बालगोबिन भगत की संगीत साधना का चरम उत्कर्ष किस दिन देखा गया?'
          },
          'correctAnswer': 'बालगोबिन भगत की संगीत साधना का चरम उत्कर्ष उस दिन देखा गया जिस दिन उनके इकलौते पुत्र की मृत्यु हुई।',
          'solution': 'पुत्र की मृत्यु पर शोक मनाने के बजाय वे आत्मा का परमात्मा से मिलन मानकर आनंद गीत गा रहे थे।',
        }
      ];

      final pkgBytes = Uint8List.fromList(createTestNavdeckBytes(
        manifest: hindiManifest,
        catalog: hindiCatalog,
        questions: hindiQuestions,
      ));

      final parsed = await packageService.parsePackageBytes(pkgBytes, fileName: 'hindi.navdeck');
      expect(parsed.isValid, isTrue);
      expect(parsed.bank.name, 'सीबीएसई कक्षा १० हिन्दी ‘अ’ (क्षितिज एवं कृतिका)');
      expect(parsed.questions.length, 3);
      expect(parsed.chapters.length, 2);

      // Import into DB
      final stats = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      expect(stats['inserted'], 3);

      // Test Devanagari text search in DB
      final searchResults1 = await repo.queryQuestions(
        filter: const ContextFilter(searchQuery: 'चश्मेवाले'),
      );
      expect(searchResults1.length, 1);
      expect(searchResults1.first.id, 'HIN-0001');

      final searchResults2 = await repo.queryQuestions(
        filter: const ContextFilter(searchQuery: 'बालगोबिन'),
      );
      expect(searchResults2.length, 1);
      expect(searchResults2.first.id, 'HIN-0003');

      // Test Devanagari clipboard formatting
      final hinQ = searchResults1.first;
      final clipText = hinQ.toClipboardPromptText();
      expect(clipText, contains('सेनानी न होते हुए भी चश्मेवाले को लोग ‘कैप्टन’ क्यों कहते थे?'));
      expect(clipText, contains('हिन्दी कोर्स-अ › नेताजी का चश्मा'));
      // Strict answer privacy: answer/solution content must not be copied
      expect(clipText, isNot(contains('देश-प्रेम और देशभक्तों')));
    });

    testWidgets('3. English and Hindi questions render smoothly through QuestionBlockRenderer without layout error', (tester) async {
      final hindiBlocks = [
        ContentBlock.paragraph('सेनानी न होते हुए भी चश्मेवाले को लोग ‘कैप्टन’ क्यों कहते थे?'),
        ContentBlock(
          type: 'subparts',
          subparts: [
            {'label': '(क)', 'text': 'देशभक्ति की भावना'},
            {'label': '(ख)', 'text': 'व्यापारिक लाभ'},
            {'label': '(ग)', 'text': 'शारीरिक बल'},
            {'label': '(घ)', 'text': 'सरकारी पद'}
          ],
        )
      ];

      await tester.pumpWidget(
        MaterialApp(
          theme: NavDeckTheme.lightTheme(),
          home: Scaffold(
            body: QuestionBlockRenderer(blocks: hindiBlocks),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.textContaining('सेनानी न होते हुए भी'), findsOneWidget);
    });

    test('4. Importer error resilience: malformed packages fail safely with rollback', () async {
      // Archive missing questions.json and manifest.json
      final emptyArchive = Archive();
      final dummyBytes = utf8.encode('Dummy text');
      emptyArchive.addFile(ArchiveFile('readme.txt', dummyBytes.length, dummyBytes));
      final invalidPkgBytes = Uint8List.fromList(ZipEncoder().encode(emptyArchive));

      final parsed = await packageService.parsePackageBytes(invalidPkgBytes, fileName: 'corrupt.navdeck');
      expect(parsed.isValid, isFalse);
      expect(parsed.fatalError, contains('missing both manifest.json and questions.json'));

      // Verify that no partial records were written to DB
      final allBanks = await repo.getQuestionBanks();
      expect(allBanks, isEmpty);
    });
  });
}
