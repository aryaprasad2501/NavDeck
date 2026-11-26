import 'dart:convert';
import 'dart:io';
import 'package:archive/archive.dart';
import 'package:crypto/crypto.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import '../data/study_repository.dart';
import '../models/models.dart';

class ParsedNavDeckPackage {
  final QuestionBankModel bank;
  final List<SubjectModel> subjects;
  final List<ChapterModel> chapters;
  final List<QuestionModel> questions;
  final List<String> warnings;
  final bool isValid;
  final String? fatalError;

  const ParsedNavDeckPackage({
    required this.bank,
    required this.subjects,
    required this.chapters,
    required this.questions,
    this.warnings = const [],
    this.isValid = true,
    this.fatalError,
  });

  factory ParsedNavDeckPackage.invalid(String error) {
    final now = DateTime.now().millisecondsSinceEpoch;
    return ParsedNavDeckPackage(
      bank: QuestionBankModel(
        id: 'invalid',
        name: 'Invalid Package',
        createdAt: now,
        updatedAt: now,
      ),
      subjects: const [],
      chapters: const [],
      questions: const [],
      isValid: false,
      fatalError: error,
    );
  }
}

Archive _decodeZipIsolate(Uint8List bytes) {
  return ZipDecoder().decodeBytes(bytes, verify: true);
}

class PackageService {
  final String? customAppSupportDir;

  PackageService({this.customAppSupportDir});

  Future<Directory> getAppStorageDir() async {
    if (customAppSupportDir != null) {
      final dir = Directory(customAppSupportDir!);
      if (!await dir.exists()) await dir.create(recursive: true);
      return dir;
    }
    final dir = await getApplicationSupportDirectory();
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<Directory> getBankAssetsDir(String bankId) async {
    final base = await getAppStorageDir();
    final dir = Directory(p.join(base.path, 'bank_assets', bankId));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  /// Parses and validates either a `.navdeck` / `.zip` archive or a standalone `.json`
  /// structured question bank file. Extracts any `assets/*` into app-private storage.
  Future<ParsedNavDeckPackage> parsePackageBytes(
    Uint8List bytes, {
    required String fileName,
  }) async {
    if (bytes.isEmpty) {
      return ParsedNavDeckPackage.invalid('The selected file is empty.');
    }

    final packageHash = sha256.convert(bytes).toString().substring(0, 20);
    final lowerName = fileName.toLowerCase();

    // Check if it is raw JSON first
    if (lowerName.endsWith('.json') || _looksLikeJson(bytes)) {
      try {
        final jsonStr = utf8.decode(bytes);
        final decoded = jsonDecode(jsonStr);
        if (decoded is! Map<String, dynamic>) {
          return ParsedNavDeckPackage.invalid('Root JSON must be an object.');
        }
        return _parseJsonPayload(
          manifestMap: decoded['manifest'] is Map
              ? Map<String, dynamic>.from(decoded['manifest'] as Map)
              : decoded,
          questionsMap: decoded,
          packageHash: packageHash,
          extractedAssets: const {},
          sourcePdfPath: null,
        );
      } catch (e) {
        return ParsedNavDeckPackage.invalid('Malformed JSON package: $e');
      }
    }

    // Decode ZIP archive off the UI isolate using compute()
    Archive archive;
    try {
      archive = await compute(_decodeZipIsolate, bytes);
    } catch (e) {
      return ParsedNavDeckPackage.invalid(
        'Could not decode .navdeck archive. File is not a valid ZIP or JSON package ($e).',
      );
    }

    ArchiveFile? manifestFile;
    ArchiveFile? catalogFile;
    ArchiveFile? questionsFile;
    ArchiveFile? pdfFile;
    ArchiveFile? nestedNavDeckFile;
    final assetFiles = <String, Uint8List>{};

    for (final file in archive.files) {
      if (!file.isFile) continue;
      final normName = file.name.replaceAll('\\', '/');
      final base = p.posix.basename(normName);

      if (base == 'manifest.json') {
        manifestFile = file;
      } else if (base == 'catalog.json') {
        catalogFile = file;
      } else if (base == 'questions.json') {
        questionsFile = file;
      } else if (normName.toLowerCase().endsWith('.navdeck')) {
        nestedNavDeckFile = file;
      } else if (normName.endsWith('.pdf')) {
        pdfFile = file;
      } else if (normName.startsWith('assets/') || normName.contains('/assets/')) {
        final content = file.content as List<int>;
        final idx = normName.indexOf('assets/');
        final relKey = idx >= 0 ? normName.substring(idx) : 'assets/$base';
        assetFiles[relKey] = Uint8List.fromList(content);
      }
    }

    if (questionsFile == null && manifestFile == null) {
      if (nestedNavDeckFile != null) {
        final nestedBytes = Uint8List.fromList(nestedNavDeckFile.content as List<int>);
        return parsePackageBytes(
          nestedBytes,
          fileName: p.posix.basename(nestedNavDeckFile.name),
        );
      }
      return ParsedNavDeckPackage.invalid(
        'Archive is missing both manifest.json and questions.json.',
      );
    }

    Map<String, dynamic> manifestMap = {};
    Map<String, dynamic> catalogMap = {};
    Map<String, dynamic> questionsMap = {};

    try {
      if (manifestFile != null) {
        final str = utf8.decode(manifestFile.content as List<int>);
        manifestMap = Map<String, dynamic>.from(jsonDecode(str) as Map);
      }
      if (catalogFile != null) {
        final str = utf8.decode(catalogFile.content as List<int>);
        final decoded = jsonDecode(str);
        if (decoded is Map) {
          catalogMap = Map<String, dynamic>.from(decoded);
        }
      }
      if (questionsFile != null) {
        final str = utf8.decode(questionsFile.content as List<int>);
        final decoded = jsonDecode(str);
        if (decoded is List) {
          questionsMap = {'questions': decoded};
        } else if (decoded is Map) {
          questionsMap = Map<String, dynamic>.from(decoded);
        }
      } else {
        questionsMap = manifestMap;
      }
      if (manifestMap.isEmpty) {
        manifestMap = questionsMap;
      }
    } catch (e) {
      return ParsedNavDeckPackage.invalid(
        'Corrupted JSON inside .navdeck archive: $e',
      );
    }

    final bankId = (manifestMap['packageId'] ??
            manifestMap['package_id'] ??
            manifestMap['bankId'] ??
            manifestMap['id'] ??
            'bank_${packageHash.substring(0, 8)}')
        .toString()
        .trim();

    if (bankId.isEmpty) {
      return ParsedNavDeckPackage.invalid('Bank ID cannot be empty.');
    }

    // Write extracted assets to app-private directory, deduplicating by SHA-256 content hash
    final assetsDir = await getBankAssetsDir(bankId);
    final extractedPaths = <String, String>{};
    for (final entry in assetFiles.entries) {
      final ext = p.extension(entry.key).isEmpty ? '.png' : p.extension(entry.key);
      final assetHash = sha256.convert(entry.value).toString().substring(0, 16);
      final safeName = '${p.basenameWithoutExtension(entry.key)}_$assetHash$ext';
      final targetPath = p.join(assetsDir.path, safeName);
      final outFile = File(targetPath);
      if (!await outFile.exists()) {
        final tmpFile = File('$targetPath.tmp');
        await tmpFile.writeAsBytes(entry.value, flush: true);
        await tmpFile.rename(targetPath);
      }
      extractedPaths[entry.key] = targetPath;
      extractedPaths[p.basename(entry.key)] = targetPath;
    }

    String? savedPdfPath;
    if (pdfFile != null) {
      final pdfBytes = pdfFile.content as List<int>;
      final targetPdf = File(p.join(assetsDir.path, p.basename(pdfFile.name)));
      await targetPdf.writeAsBytes(pdfBytes, flush: true);
      savedPdfPath = targetPdf.path;
    }

    return _parseJsonPayload(
      manifestMap: manifestMap,
      catalogMap: catalogMap,
      questionsMap: questionsMap,
      packageHash: packageHash,
      extractedAssets: extractedPaths,
      sourcePdfPath: savedPdfPath,
    );
  }

  bool _looksLikeJson(Uint8List bytes) {
    for (final b in bytes) {
      if (b == 0x20 || b == 0x0A || b == 0x0D || b == 0x09) continue;
      return b == 0x7B; // '{'
    }
    return false;
  }

  ParsedNavDeckPackage _parseJsonPayload({
    required Map<String, dynamic> manifestMap,
    Map<String, dynamic> catalogMap = const {},
    required Map<String, dynamic> questionsMap,
    required String packageHash,
    required Map<String, String> extractedAssets,
    required String? sourcePdfPath,
  }) {
    final now = DateTime.now().millisecondsSinceEpoch;
    final warnings = <String>[];

    final schemaVersion =
        (manifestMap['schemaVersion'] ?? manifestMap['schema_version'] ?? '1.0')
            .toString();
    final bankId = (manifestMap['packageId'] ??
            manifestMap['package_id'] ??
            manifestMap['bankId'] ??
            manifestMap['id'] ??
            'bank_${packageHash.substring(0, 8)}')
        .toString()
        .trim();
    final bankName = (manifestMap['name'] ??
            manifestMap['title'] ??
            manifestMap['packageName'] ??
            manifestMap['package_name'] ??
            '')
        .toString()
        .trim();

    if (bankName.isEmpty) {
      return ParsedNavDeckPackage.invalid('Package manifest is missing a valid bank "name".');
    }

    final rawQuestions = questionsMap['questions'];
    if (rawQuestions is! List || rawQuestions.isEmpty) {
      return ParsedNavDeckPackage.invalid('Package does not contain a non-empty "questions" list.');
    }

    final subjectsById = <String, SubjectModel>{};
    final chaptersById = <String, ChapterModel>{};
    final parsedQuestions = <QuestionModel>[];

    const palette = [
      '#D98A9C', // Muted Rose
      '#9B8EC7', // Lavender
      '#7FA99B', // Sage Green
      '#6E98C2', // Calm Blue
      '#D49B72', // Warm Terracotta
    ];

    int subjIndex = 0;
    int chapIndex = 0;

    final defaultSubjId = (questionsMap['subjectId'] ??
            questionsMap['subject_id'] ??
            manifestMap['subjectId'] ??
            manifestMap['subject_id'] ??
            manifestMap['subject'] ??
            '')
        .toString()
        .trim();
    final defaultSubjName = (questionsMap['subjectName'] ??
            questionsMap['subject_name'] ??
            manifestMap['subjectName'] ??
            manifestMap['subject_name'] ??
            manifestMap['subject'] ??
            '')
        .toString()
        .trim();

    if (defaultSubjId.isNotEmpty && defaultSubjName.isNotEmpty) {
      subjectsById[defaultSubjId] = SubjectModel(
        id: defaultSubjId,
        name: defaultSubjName,
        colorHex: palette[subjIndex++ % palette.length],
        sortOrder: subjIndex,
        createdAt: now,
        updatedAt: now,
      );
    }

    final rawSubjects =
        questionsMap['subjects'] ?? manifestMap['subjects'] ?? catalogMap['subjects'];
    if (rawSubjects is List) {
      for (final s in rawSubjects) {
        if (s is Map) {
          final sId = (s['id'] ?? s['subjectId'] ?? defaultSubjId).toString().trim();
          final sName =
              (s['name'] ?? s['subjectName'] ?? defaultSubjName).toString().trim();
          if (sId.isNotEmpty && sName.isNotEmpty) {
            subjectsById.putIfAbsent(
              sId,
              () => SubjectModel(
                id: sId,
                name: sName,
                colorHex: palette[subjIndex++ % palette.length],
                sortOrder: subjIndex,
                createdAt: now,
                updatedAt: now,
              ),
            );
          }
          // Also check nested catalog sections[].chapters[]
          final sections = s['sections'];
          if (sections is List) {
            for (final sec in sections) {
              if (sec is Map && sec['chapters'] is List) {
                for (final c in (sec['chapters'] as List)) {
                  if (c is Map) {
                    final cId = (c['id'] ?? c['chapterId'] ?? '').toString().trim();
                    final cName = (c['name'] ?? c['chapterName'] ?? '').toString().trim();
                    if (cId.isNotEmpty && cName.isNotEmpty) {
                      chaptersById.putIfAbsent(
                        cId,
                        () => ChapterModel(
                          id: cId,
                          subjectId: sId,
                          name: cName,
                          sortOrder: chapIndex++,
                          activeRound: 1,
                          createdAt: now,
                          updatedAt: now,
                        ),
                      );
                    }
                  }
                }
              }
            }
          }
        }
      }
    }

    final rawChapters =
        questionsMap['chapters'] ?? manifestMap['chapters'] ?? catalogMap['chapters'];
    if (rawChapters is List) {
      for (final c in rawChapters) {
        if (c is Map) {
          final cId = (c['id'] ?? c['chapterId'] ?? '').toString().trim();
          final rawSId = (c['subjectId'] ?? c['subject_id'] ?? '').toString().trim();
          final sId = rawSId.isNotEmpty
              ? rawSId
              : (defaultSubjId.isNotEmpty
                  ? defaultSubjId
                  : (subjectsById.keys.firstOrNull ?? ''));
          final cName = (c['name'] ?? c['chapterName'] ?? '').toString().trim();
          if (cId.isNotEmpty && cName.isNotEmpty) {
            chaptersById.putIfAbsent(
              cId,
              () => ChapterModel(
                id: cId,
                subjectId: sId,
                name: cName,
                sortOrder: chapIndex++,
                activeRound: 1,
                createdAt: now,
                updatedAt: now,
              ),
            );
          }
        }
      }
    }

    for (var i = 0; i < rawQuestions.length; i++) {
      final item = rawQuestions[i];
      if (item is! Map) {
        warnings.add('Question at index ${i + 1} is not a JSON object and was skipped.');
        continue;
      }
      final qMap = Map<String, dynamic>.from(item);

      final qId = (qMap['id'] ?? qMap['questionId'] ?? '${bankId}_q${i + 1}').toString().trim();
      final chapId = (qMap['chapterId'] ?? qMap['chapter_id'] ?? '').toString().trim();
      final rawChapName =
          (qMap['chapterName'] ?? qMap['chapter_name'] ?? qMap['chapter'] ?? '').toString().trim();
      final chapName = rawChapName.isNotEmpty
          ? rawChapName
          : (chaptersById[chapId]?.name ?? '');

      final rawSubjId = (qMap['subjectId'] ?? qMap['subject_id'] ?? '').toString().trim();
      final subjId = rawSubjId.isNotEmpty
          ? rawSubjId
          : (chaptersById[chapId]?.subjectId.isNotEmpty == true
              ? chaptersById[chapId]!.subjectId
              : defaultSubjId);
      final rawSubjName =
          (qMap['subjectName'] ?? qMap['subject_name'] ?? qMap['subject'] ?? '').toString().trim();
      final subjName = rawSubjName.isNotEmpty
          ? rawSubjName
          : (subjectsById[subjId]?.name ?? defaultSubjName);

      if (subjName.isEmpty || chapName.isEmpty) {
        warnings.add('Question "$qId" is missing subjectName or chapterName and was skipped.');
        continue;
      }

      final effectiveSubjId = subjId.isNotEmpty
          ? subjId
          : 'subj_${subjName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';
      final effectiveChapId = chapId.isNotEmpty
          ? chapId
          : 'chap_${effectiveSubjId}_${chapName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';

      subjectsById.putIfAbsent(
        effectiveSubjId,
        () => SubjectModel(
          id: effectiveSubjId,
          name: subjName,
          colorHex: palette[subjIndex++ % palette.length],
          sortOrder: subjIndex,
          createdAt: now,
          updatedAt: now,
        ),
      );

      chaptersById.putIfAbsent(
        effectiveChapId,
        () => ChapterModel(
          id: effectiveChapId,
          subjectId: effectiveSubjId,
          name: chapName,
          sortOrder: chapIndex++,
          activeRound: 1,
          createdAt: now,
          updatedAt: now,
        ),
      );

      // Parse content blocks & validate optional asset references
      final contentBlocks = <ContentBlock>[];
      bool hasMissingAsset = false;
      String? missingAssetNote;
      final rawBlocks = qMap['contentBlocks'] ?? qMap['content_blocks'];
      if (rawBlocks is List && rawBlocks.isNotEmpty) {
        for (final b in rawBlocks) {
          if (b is Map) {
            final block = ContentBlock.fromJson(Map<String, dynamic>.from(b));
            if (block.assetPath != null && block.assetPath!.trim().isNotEmpty) {
              final rawAsset = block.assetPath!.trim();
              final resolved = extractedAssets[rawAsset] ??
                  extractedAssets[p.basename(rawAsset)];
              final resolvedPath = resolved ?? rawAsset;
              final existsInPkgOrDisk = resolved != null ||
                  rawAsset.startsWith('assets/') && File(rawAsset).existsSync() ||
                  File(resolvedPath).existsSync();
              if (!existsInPkgOrDisk) {
                hasMissingAsset = true;
                missingAssetNote =
                    'Referenced asset "$rawAsset" was not found in the package.';
                warnings.add('Question "$qId": $missingAssetNote');
              }
              contentBlocks.add(ContentBlock(
                type: block.type,
                text: block.text,
                latex: block.latex,
                items: block.items,
                ordered: block.ordered,
                subparts: block.subparts,
                options: block.options,
                headers: block.headers,
                rows: block.rows,
                assetPath: resolvedPath,
                caption: block.caption,
              ));
            } else {
              contentBlocks.add(block);
            }
          }
        }
      } else if (qMap['content'] != null || qMap['text'] != null || qMap['question'] != null) {
        final dynamic rawContent = qMap['content'] ?? qMap['text'] ?? qMap['question'];
        String rawText = '';
        if (rawContent is Map && rawContent['text'] != null) {
          rawText = rawContent['text'].toString().trim();
        } else if (rawContent != null) {
          rawText = rawContent.toString().trim();
        }
        if (rawText.isNotEmpty) {
          contentBlocks.addAll(_parseStructuredContentString(rawText));
        }
      }

      if (contentBlocks.isEmpty) {
        warnings.add('Question "$qId" has no readable content blocks and was skipped.');
        continue;
      }

      // Parse answer blocks
      final answerBlocks = <ContentBlock>[];
      final rawAnswers = qMap['answerBlocks'] ?? qMap['answer_blocks'];
      if (rawAnswers is List) {
        for (final b in rawAnswers) {
          if (b is Map) {
            answerBlocks.add(ContentBlock.fromJson(Map<String, dynamic>.from(b)));
          }
        }
      } else {
        final ansStr = (qMap['correctAnswer'] ??
                qMap['correct_answer'] ??
                qMap['answer'])
            ?.toString()
            .trim();
        final solStr = (qMap['solution'] ??
                qMap['workedSolution'] ??
                qMap['worked_solution'])
            ?.toString()
            .trim();

        if (ansStr != null && ansStr.isNotEmpty && solStr != null && solStr.isNotEmpty) {
          answerBlocks.add(
            ContentBlock.paragraph('Answer: $ansStr\n\nSolution: $solStr'),
          );
        } else if (ansStr != null && ansStr.isNotEmpty) {
          answerBlocks.add(ContentBlock.paragraph(ansStr));
        } else if (solStr != null && solStr.isNotEmpty) {
          answerBlocks.add(ContentBlock.paragraph(solStr));
        }
      }

      final assetsList = <String>[];
      if (qMap['assets'] is List) {
        for (final a in (qMap['assets'] as List)) {
          final key = a.toString().trim();
          if (key.isEmpty) continue;
          final resolved = extractedAssets[key] ?? extractedAssets[p.basename(key)];
          final resolvedPath = resolved ?? key;
          if (resolved == null && !File(resolvedPath).existsSync()) {
            hasMissingAsset = true;
            missingAssetNote ??= 'Referenced asset "$key" was not found in the package.';
            warnings.add('Question "$qId" references missing asset "$key".');
          }
          assetsList.add(resolvedPath);
        }
      }
      for (final b in contentBlocks) {
        if (b.assetPath != null && !assetsList.contains(b.assetPath!)) {
          assetsList.add(b.assetPath!);
        }
      }

      // Parse optional provenance / source metadata without inventing fields
      QuestionProvenance provenance = const QuestionProvenance();
      final rawProv = qMap['provenance'] ?? qMap['source'];
      Map<String, dynamic> provMap = {};
      if (rawProv is Map) {
        provMap = Map<String, dynamic>.from(rawProv);
      } else if (rawProv is String && rawProv.trim().isNotEmpty) {
        provMap = {
          'sourceNote': rawProv.trim(),
          'sourceType': rawProv.toLowerCase().contains('official')
              ? 'official_pyq'
              : 'original_practice',
        };
      } else if (qMap.containsKey('sourceType') ||
          qMap.containsKey('source_type') ||
          qMap.containsKey('origin') ||
          qMap.containsKey('sourceNote') ||
          qMap.containsKey('source_note') ||
          qMap.containsKey('sourceVerified') ||
          qMap.containsKey('sourceTitle') ||
          qMap.containsKey('paperCode') ||
          qMap.containsKey('year')) {
        provMap = Map<String, dynamic>.from(qMap);
      }
      if (!provMap.containsKey('verificationStatus') &&
          !provMap.containsKey('verification_status')) {
        final v = qMap['verificationStatus'] ??
            qMap['verification_status'] ??
            qMap['answerVerificationStatus'] ??
            qMap['answer_verification_status'];
        if (v != null) {
          provMap['verificationStatus'] = v.toString();
        }
      }
      if (provMap.isNotEmpty) {
        provenance = QuestionProvenance.fromJson(provMap);
      }

      final plainText = QuestionModel.computePlainText(contentBlocks, answerBlocks);
      final hash = StudyRepository.computeContentHash(contentBlocks, answerBlocks);

      final sourceNum = (qMap['sourceQuestionNumber'] ??
              qMap['source_question_number'] ??
              '${i + 1}')
          .toString();
      final marks = (qMap['marks'] is int)
          ? (qMap['marks'] as int)
          : int.tryParse(qMap['marks']?.toString() ?? '1') ?? 1;

      final statusLower = provenance.verificationStatus?.toLowerCase() ?? '';
      final explicitNeedsReview = (qMap['needsReview'] as bool?) ??
          (qMap['needsVerification'] as bool?) ??
          (statusLower.contains('needs') ||
              statusLower.contains('review') ||
              statusLower.contains('unverified'));

      parsedQuestions.add(
        QuestionModel(
          id: qId,
          bankId: bankId,
          subjectId: effectiveSubjId,
          chapterId: effectiveChapId,
          sourceQuestionNumber: sourceNum,
          difficulty: Difficulty.fromString(qMap['difficulty']?.toString()),
          questionType: QuestionType.fromString(
            (qMap['questionType'] ?? qMap['question_type'])?.toString(),
          ),
          marks: marks,
          contentBlocks: contentBlocks,
          answerBlocks: answerBlocks,
          assetPaths: assetsList,
          plainTextSearch: plainText,
          contentHash: hash,
          schemaVersion: (qMap['schemaVersion'] ?? schemaVersion).toString(),
          provenance: provenance,
          hasExtractionWarning:
              ((qMap['hasExtractionWarning'] as bool?) ?? false) || hasMissingAsset,
          extractionWarningNote:
              (qMap['extractionWarningNote'] as String?) ?? missingAssetNote,
          needsReview: explicitNeedsReview,
          createdAt: now,
          updatedAt: now,
          subjectName: subjName,
          chapterName: chapName,
          bankName: bankName,
        ),
      );
    }

    if (parsedQuestions.isEmpty) {
      return ParsedNavDeckPackage.invalid(
        'No valid questions remained after validating the package.',
      );
    }

    final bankModel = QuestionBankModel(
      id: bankId,
      name: bankName,
      version: (manifestMap['packageVersion'] ?? manifestMap['version'] ?? schemaVersion).toString(),
      schemaVersion: schemaVersion,
      sourceType: 'navdeck_package',
      description: (manifestMap['description'] ?? manifestMap['note'])?.toString(),
      packageHash: packageHash,
      sourcePdfPath: sourcePdfPath,
      importWarnings: warnings,
      createdAt: now,
      updatedAt: now,
    );

    return ParsedNavDeckPackage(
      bank: bankModel,
      subjects: subjectsById.values.toList(),
      chapters: chaptersById.values.toList(),
      questions: parsedQuestions,
      warnings: warnings,
      isValid: true,
    );
  }

  /// Parses a `"content"` / `"text"` string into structured [ContentBlock]s (paragraphs,
  /// MCQ options, Assertion–Reason options, Case-Based subparts, and markdown tables)
  /// while preserving 100% of the original question wording.
  List<ContentBlock> _parseStructuredContentString(String rawText) {
    final blocks = <ContentBlock>[];
    final lines = rawText.split('\n');
    final inlineMcqRegex = RegExp(
      r'^A[\.\)]\s*(.+?)\s{2,}B[\.\)]\s*(.+?)\s{2,}C[\.\)]\s*(.+?)\s{2,}D[\.\)]\s*(.+)$',
    );
    final arOptionRegex = RegExp(
      r'^(.*?)\(A\)\s*(.+?);\s*\(B\)\s*(.+?);\s*\(C\)\s*(.+?);\s*\(D\)\s*(.+)$',
    );
    final subpartRegex = RegExp(
      r'^(\([ivx]+\)|\([a-d]\))\s+(.+)$',
      caseSensitive: false,
    );

    final pendingParagraphLines = <String>[];
    final pendingSubparts = <Map<String, String>>[];

    void flushParagraphs() {
      if (pendingParagraphLines.isNotEmpty) {
        blocks.add(ContentBlock.paragraph(pendingParagraphLines.join('\n')));
        pendingParagraphLines.clear();
      }
    }

    void flushSubparts() {
      if (pendingSubparts.isNotEmpty) {
        blocks.add(
          ContentBlock(
            type: 'subparts',
            subparts: List<Map<String, String>>.from(pendingSubparts),
          ),
        );
        pendingSubparts.clear();
      }
    }

    for (final rawLine in lines) {
      final line = rawLine.trim();
      if (line.isEmpty) continue;

      final mcqMatch = inlineMcqRegex.firstMatch(line);
      if (mcqMatch != null) {
        flushParagraphs();
        flushSubparts();
        blocks.add(
          ContentBlock(
            type: 'options',
            options: [
              {'key': 'A', 'text': mcqMatch.group(1)!.trim()},
              {'key': 'B', 'text': mcqMatch.group(2)!.trim()},
              {'key': 'C', 'text': mcqMatch.group(3)!.trim()},
              {'key': 'D', 'text': mcqMatch.group(4)!.trim()},
            ],
          ),
        );
        continue;
      }

      final arMatch = arOptionRegex.firstMatch(line);
      if (arMatch != null) {
        final prefix = arMatch.group(1)!.trim();
        if (prefix.isNotEmpty) {
          pendingParagraphLines.add(prefix);
        }
        flushParagraphs();
        flushSubparts();
        blocks.add(
          ContentBlock(
            type: 'options',
            options: [
              {'key': 'A', 'text': arMatch.group(2)!.trim()},
              {'key': 'B', 'text': arMatch.group(3)!.trim()},
              {'key': 'C', 'text': arMatch.group(4)!.trim()},
              {'key': 'D', 'text': arMatch.group(5)!.trim()},
            ],
          ),
        );
        continue;
      }

      final spMatch = subpartRegex.firstMatch(line);
      if (spMatch != null) {
        flushParagraphs();
        pendingSubparts.add({
          'label': spMatch.group(1)!.trim(),
          'text': spMatch.group(2)!.trim(),
        });
        continue;
      }

      flushSubparts();
      pendingParagraphLines.add(line);
    }

    flushSubparts();
    flushParagraphs();

    if (blocks.isEmpty && rawText.trim().isNotEmpty) {
      blocks.add(ContentBlock.paragraph(rawText.trim()));
    }
    return blocks;
  }

  /// Builds a portable `.navdeck` ZIP archive from a QuestionBankModel and its questions.
  Future<Uint8List> buildNavDeckArchive({
    required QuestionBankModel bank,
    required List<QuestionModel> questions,
  }) async {
    final archive = Archive();

    final manifest = {
      'schemaVersion': bank.schemaVersion,
      'bankId': bank.id,
      'name': bank.name,
      'version': bank.version,
      'description': bank.description ?? 'Exported from NavDeck',
      'exportedAt': DateTime.now().toIso8601String(),
      'questionCount': questions.length,
    };

    final manifestBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(manifest));
    archive.addFile(ArchiveFile('manifest.json', manifestBytes.length, manifestBytes));

    final questionMaps = <Map<String, dynamic>>[];
    for (final q in questions) {
      // Rewrite local asset paths to portable `assets/<filename>` in the exported JSON
      final portableBlocks = <Map<String, dynamic>>[];
      final addedAssetNames = <String>{};
      for (final b in q.contentBlocks) {
        if (b.assetPath != null && b.assetPath!.isNotEmpty) {
          final file = File(b.assetPath!);
          final baseName = p.basename(b.assetPath!);
          if (await file.exists() && addedAssetNames.add(baseName)) {
            final fileBytes = await file.readAsBytes();
            archive.addFile(ArchiveFile('assets/$baseName', fileBytes.length, fileBytes));
          }
          final map = b.toJson();
          map['assetPath'] = 'assets/$baseName';
          portableBlocks.add(map);
        } else {
          portableBlocks.add(b.toJson());
        }
      }

      questionMaps.add({
        'id': q.id,
        'subjectId': q.subjectId,
        'subjectName': q.subjectName ?? 'General',
        'chapterId': q.chapterId,
        'chapterName': q.chapterName ?? 'Chapter 1',
        'sourceBankId': bank.id,
        'sourceQuestionNumber': q.sourceQuestionNumber,
        'difficulty': q.difficulty.label,
        'questionType': q.questionType.label,
        'marks': q.marks,
        'schemaVersion': q.schemaVersion,
        'provenance': q.provenance.toJson(),
        'contentBlocks': portableBlocks,
        'answerBlocks': q.answerBlocks.map((e) => e.toJson()).toList(),
      });
    }

    final questionsPayload = {
      'schemaVersion': bank.schemaVersion,
      'bankId': bank.id,
      'questions': questionMaps,
    };

    final qBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(questionsPayload));
    archive.addFile(ArchiveFile('questions.json', qBytes.length, qBytes));

    final encoded = ZipEncoder().encode(archive);
    return Uint8List.fromList(encoded);
  }

  /// Builds a complete backup ZIP archive containing `backup_db.json` and any local asset files.
  Future<Uint8List> createFullBackupArchive(StudyRepository repo) async {
    final snapshot = await repo.exportFullSnapshot();
    final archive = Archive();

    final jsonBytes = utf8.encode(const JsonEncoder.withIndent('  ').convert(snapshot));
    archive.addFile(ArchiveFile('backup_db.json', jsonBytes.length, jsonBytes));

    final baseDir = await getAppStorageDir();
    final bankAssetsRoot = Directory(p.join(baseDir.path, 'bank_assets'));
    if (await bankAssetsRoot.exists()) {
      await for (final entity in bankAssetsRoot.list(recursive: true)) {
        if (entity is File) {
          final relPath = p.relative(entity.path, from: baseDir.path).replaceAll('\\', '/');
          final fBytes = await entity.readAsBytes();
          archive.addFile(ArchiveFile(relPath, fBytes.length, fBytes));
        }
      }
    }

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  /// Restores a full backup archive created by [createFullBackupArchive] and verifies asset paths.
  Future<void> restoreFullBackupArchive(Uint8List bytes, StudyRepository repo) async {
    final archive = ZipDecoder().decodeBytes(bytes, verify: true);
    ArchiveFile? dbFile;
    final baseDir = await getAppStorageDir();

    for (final file in archive.files) {
      if (!file.isFile) continue;
      final normName = file.name.replaceAll('\\', '/');
      if (normName == 'backup_db.json') {
        dbFile = file;
      } else if (normName.startsWith('bank_assets/')) {
        final outPath = p.join(baseDir.path, normName);
        final outFile = File(outPath);
        await outFile.parent.create(recursive: true);
        await outFile.writeAsBytes(file.content as List<int>, flush: true);
      }
    }

    if (dbFile == null) {
      throw const FormatException('Backup archive is missing backup_db.json');
    }

    final snapshotStr = utf8.decode(dbFile.content as List<int>);
    final snapshot = Map<String, dynamic>.from(jsonDecode(snapshotStr) as Map);

    // Remap any asset paths inside questions so they point to current baseDir
    final rawQuestions = snapshot['questions'] as List? ?? [];
    for (var i = 0; i < rawQuestions.length; i++) {
      final qMap = Map<String, dynamic>.from(rawQuestions[i] as Map);
      final bankId = qMap['bank_id'] as String? ?? 'default';
      final blocksStr = qMap['content_blocks_json'] as String? ?? '[]';
      try {
        final decodedBlocks = jsonDecode(blocksStr) as List;
        for (var j = 0; j < decodedBlocks.length; j++) {
          final bMap = Map<String, dynamic>.from(decodedBlocks[j] as Map);
          final oldAsset = bMap['assetPath'] as String?;
          if (oldAsset != null && oldAsset.isNotEmpty) {
            final candidate = p.join(baseDir.path, 'bank_assets', bankId, p.basename(oldAsset));
            if (await File(candidate).exists()) {
              bMap['assetPath'] = candidate;
            }
          }
          decodedBlocks[j] = bMap;
        }
        qMap['content_blocks_json'] = jsonEncode(decodedBlocks);
        rawQuestions[i] = qMap;
      } catch (_) {}
    }

    await repo.restoreFullSnapshot(snapshot);
  }
}
