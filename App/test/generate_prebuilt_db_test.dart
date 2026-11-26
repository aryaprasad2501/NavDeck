import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi/sqflite_ffi.dart';
import 'package:path/path.dart' as p;
import 'package:navdeck/data/app_database.dart';
import 'package:navdeck/data/study_repository.dart';
import 'package:navdeck/services/package_service.dart';

void main() {
  test('Generate prebuilt DB with all 5 subjects (Maths, Science, SST, English, Hindi)', () async {
    sqfliteFfiInit();
    final factory = databaseFactoryFfi;
    final dbFile = File(r'D:\NavDeck\assets\db\navdeck_prebuilt_v2.db');
    
    // Backup old db
    final backupFile = File(r'D:\NavDeck\assets\db\navdeck_prebuilt_v2_backup.db');
    if (!backupFile.existsSync() && dbFile.existsSync()) {
      await dbFile.copy(backupFile.path);
    }
    
    // Delete existing prebuilt db to create clean one with correct schema
    if (await dbFile.exists()) {
      await dbFile.delete();
    }
    
    final appDb = AppDatabase(
      customDbPath: dbFile.path,
      customFactory: factory,
      copyPrebuiltIfMissing: false,
    );
    final repo = StudyRepository(appDb);
    final tempDir = await Directory.systemTemp.createTemp('prebuild_assets_');
    final packageService = PackageService(customAppSupportDir: tempDir.path);
    
    final packages = [
      r'C:\Users\WORK\Downloads\NavDeck_Maths_500_Production\corrected_candidate\NavDeck_Maths_500_Production_Audited.navdeck',
      r'C:\Users\WORK\Downloads\NavDeck_Science_600_Candidate\corrected_candidate\NavDeck_Science_Candidate_Audited.navdeck',
      r'C:\Users\WORK\Downloads\NavDeck_SST_630_Candidate\corrected_candidate\NavDeck_SST_Audited_Candidate.navdeck',
      r'C:\Users\WORK\Downloads\qa_build\packages\NavDeck_English_ImportReady_v2.0.0.navdeck',
      r'C:\Users\WORK\Downloads\qa_build\packages\NavDeck_HindiA_ImportReady_v2.0.0.navdeck',
    ];
    
    int totalImported = 0;
    for (final pkgPath in packages) {
      final f = File(pkgPath);
      print('Loading package: ${f.path}');
      expect(f.existsSync(), isTrue);
      final bytes = await f.readAsBytes();
      final parsed = await packageService.parsePackageBytes(bytes, fileName: p.basename(pkgPath));
      expect(parsed.isValid, isTrue, reason: parsed.fatalError);
      
      final res = await repo.importQuestionBankTransactional(
        bank: parsed.bank,
        subjects: parsed.subjects,
        chapters: parsed.chapters,
        questions: parsed.questions,
        duplicateMode: 'update',
      );
      print('Imported ${parsed.bank.name}: ${res['inserted']} inserted, ${res['updated']} updated');
      totalImported += (res['inserted'] as int) + (res['updated'] as int);
    }
    
    print('Total questions imported into prebuilt DB: $totalImported');
    expect(totalImported, equals(3358));

    // Run duplicate & empty chapter cleanup to guarantee 0 orphaned or duplicate chapters
    final cleaned = await repo.cleanupDuplicateOrEmptyChapters();
    print('Cleaned up duplicate/empty chapters: $cleaned');
    
    final db = await appDb.database;
    final qCount = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM questions'));
    final sCount = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM subjects'));
    final chCount = Sqflite.firstIntValue(await db.rawQuery('SELECT COUNT(*) FROM chapters'));
    print('Final verification -> Subjects: $sCount, Chapters: $chCount, Questions: $qCount');
    expect(sCount, equals(5));
    expect(qCount, equals(3358));
    
    await appDb.close();
    await tempDir.delete(recursive: true);
    print('Prebuilt DB successfully generated at ${dbFile.path} (Size: ${dbFile.lengthSync()} bytes)');
  });
}
