import 'dart:convert';

enum Difficulty {
  easy('Easy'),
  medium('Medium'),
  hard('Hard'),
  challenge('Challenge');

  final String label;
  const Difficulty(this.label);

  static Difficulty fromString(String? value) {
    if (value == null) return Difficulty.medium;
    final lower = value.trim().toLowerCase();
    for (final d in Difficulty.values) {
      if (d.label.toLowerCase() == lower || d.name.toLowerCase() == lower) {
        return d;
      }
    }
    return Difficulty.medium;
  }
}

enum QuestionType {
  mcq('MCQ'),
  shortAnswer('Short Answer'),
  longAnswer('Long Answer'),
  caseBased('Case-Based'),
  assertionReason('Assertion–Reason'),
  other('Other');

  final String label;
  const QuestionType(this.label);

  static QuestionType fromString(String? value) {
    if (value == null) return QuestionType.shortAnswer;
    final lower = value.trim().toLowerCase().replaceAll('-', '–');
    for (final qt in QuestionType.values) {
      if (qt.label.toLowerCase() == lower || qt.name.toLowerCase() == lower) {
        return qt;
      }
    }
    if (lower.contains('mcq') || lower.contains('multiple choice')) {
      return QuestionType.mcq;
    }
    if (lower.contains('short')) return QuestionType.shortAnswer;
    if (lower.contains('long')) return QuestionType.longAnswer;
    if (lower.contains('case')) return QuestionType.caseBased;
    if (lower.contains('assertion')) return QuestionType.assertionReason;
    return QuestionType.other;
  }
}

class SubjectModel {
  final String id;
  final String name;
  final String? description;
  final String colorHex;
  final int sortOrder;
  final bool isArchived;
  final int createdAt;
  final int updatedAt;

  const SubjectModel({
    required this.id,
    required this.name,
    this.description,
    this.colorHex = '#D98A9C',
    this.sortOrder = 0,
    this.isArchived = false,
    required this.createdAt,
    required this.updatedAt,
  });

  SubjectModel copyWith({
    String? id,
    String? name,
    String? description,
    String? colorHex,
    int? sortOrder,
    bool? isArchived,
    int? createdAt,
    int? updatedAt,
  }) {
    return SubjectModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      colorHex: colorHex ?? this.colorHex,
      sortOrder: sortOrder ?? this.sortOrder,
      isArchived: isArchived ?? this.isArchived,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'description': description,
        'color_hex': colorHex,
        'sort_order': sortOrder,
        'is_archived': isArchived ? 1 : 0,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };

  factory SubjectModel.fromMap(Map<String, dynamic> map) => SubjectModel(
        id: map['id'] as String,
        name: map['name'] as String,
        description: map['description'] as String?,
        colorHex: (map['color_hex'] as String?) ?? '#D98A9C',
        sortOrder: (map['sort_order'] as int?) ?? 0,
        isArchived: ((map['is_archived'] as int?) ?? 0) == 1,
        createdAt: (map['created_at'] as int?) ?? 0,
        updatedAt: (map['updated_at'] as int?) ?? 0,
      );
}

class ChapterModel {
  final String id;
  final String subjectId;
  final String name;
  final String? description;
  final int sortOrder;
  final bool isArchived;
  final int activeRound;
  final int createdAt;
  final int updatedAt;

  const ChapterModel({
    required this.id,
    required this.subjectId,
    required this.name,
    this.description,
    this.sortOrder = 0,
    this.isArchived = false,
    this.activeRound = 1,
    required this.createdAt,
    required this.updatedAt,
  });

  ChapterModel copyWith({
    String? id,
    String? subjectId,
    String? name,
    String? description,
    int? sortOrder,
    bool? isArchived,
    int? activeRound,
    int? createdAt,
    int? updatedAt,
  }) {
    return ChapterModel(
      id: id ?? this.id,
      subjectId: subjectId ?? this.subjectId,
      name: name ?? this.name,
      description: description ?? this.description,
      sortOrder: sortOrder ?? this.sortOrder,
      isArchived: isArchived ?? this.isArchived,
      activeRound: activeRound ?? this.activeRound,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'subject_id': subjectId,
        'name': name,
        'description': description,
        'sort_order': sortOrder,
        'is_archived': isArchived ? 1 : 0,
        'active_round': activeRound,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };

  factory ChapterModel.fromMap(Map<String, dynamic> map) => ChapterModel(
        id: map['id'] as String,
        subjectId: map['subject_id'] as String,
        name: map['name'] as String,
        description: map['description'] as String?,
        sortOrder: (map['sort_order'] as int?) ?? 0,
        isArchived: ((map['is_archived'] as int?) ?? 0) == 1,
        activeRound: (map['active_round'] as int?) ?? 1,
        createdAt: (map['created_at'] as int?) ?? 0,
        updatedAt: (map['updated_at'] as int?) ?? 0,
      );
}

class QuestionBankModel {
  final String id;
  final String name;
  final String version;
  final String schemaVersion;
  final String sourceType; // 'navdeck_package' | 'pdf_import' | 'manual'
  final String? description;
  final String? packageHash;
  final String? sourcePdfPath;
  final bool isArchived;
  final List<String> importWarnings;
  final int createdAt;
  final int updatedAt;

  const QuestionBankModel({
    required this.id,
    required this.name,
    this.version = '1.0.0',
    this.schemaVersion = '1.0',
    this.sourceType = 'navdeck_package',
    this.description,
    this.packageHash,
    this.sourcePdfPath,
    this.isArchived = false,
    this.importWarnings = const [],
    required this.createdAt,
    required this.updatedAt,
  });

  QuestionBankModel copyWith({
    String? id,
    String? name,
    String? version,
    String? schemaVersion,
    String? sourceType,
    String? description,
    String? packageHash,
    String? sourcePdfPath,
    bool? isArchived,
    List<String>? importWarnings,
    int? createdAt,
    int? updatedAt,
  }) {
    return QuestionBankModel(
      id: id ?? this.id,
      name: name ?? this.name,
      version: version ?? this.version,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      sourceType: sourceType ?? this.sourceType,
      description: description ?? this.description,
      packageHash: packageHash ?? this.packageHash,
      sourcePdfPath: sourcePdfPath ?? this.sourcePdfPath,
      isArchived: isArchived ?? this.isArchived,
      importWarnings: importWarnings ?? this.importWarnings,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'name': name,
        'version': version,
        'schema_version': schemaVersion,
        'source_type': sourceType,
        'description': description,
        'package_hash': packageHash,
        'source_pdf_path': sourcePdfPath,
        'is_archived': isArchived ? 1 : 0,
        'import_warnings_json': jsonEncode(importWarnings),
        'created_at': createdAt,
        'updated_at': updatedAt,
      };

  factory QuestionBankModel.fromMap(Map<String, dynamic> map) {
    List<String> warnings = [];
    final rawWarnings = map['import_warnings_json'] as String?;
    if (rawWarnings != null && rawWarnings.isNotEmpty) {
      try {
        warnings = List<String>.from(jsonDecode(rawWarnings) as List);
      } catch (_) {}
    }
    return QuestionBankModel(
      id: map['id'] as String,
      name: map['name'] as String,
      version: (map['version'] as String?) ?? '1.0.0',
      schemaVersion: (map['schema_version'] as String?) ?? '1.0',
      sourceType: (map['source_type'] as String?) ?? 'navdeck_package',
      description: map['description'] as String?,
      packageHash: map['package_hash'] as String?,
      sourcePdfPath: map['source_pdf_path'] as String?,
      isArchived: ((map['is_archived'] as int?) ?? 0) == 1,
      importWarnings: warnings,
      createdAt: (map['created_at'] as int?) ?? 0,
      updatedAt: (map['updated_at'] as int?) ?? 0,
    );
  }
}

class ContentBlock {
  /// Supported types:
  /// - 'paragraph': text (may contain inline `$...$` LaTeX math and Unicode/Hindi)
  /// - 'math': standalone display LaTeX formula (`latex` or `text`)
  /// - 'list': bulleted or numbered list (`items`, `ordered`)
  /// - 'subparts': question subparts like (i), (ii) or (a), (b)
  /// - 'options': MCQ options
  /// - 'table': structured rows
  /// - 'image': diagram or cropped PDF fallback (`assetPath`, `caption`)
  final String type;
  final String? text;
  final String? latex;
  final List<String>? items;
  final bool ordered;
  final List<Map<String, String>>? subparts;
  final List<Map<String, String>>? options;
  final List<String>? headers;
  final List<List<String>>? rows;
  final String? assetPath;
  final String? caption;

  const ContentBlock({
    required this.type,
    this.text,
    this.latex,
    this.items,
    this.ordered = false,
    this.subparts,
    this.options,
    this.headers,
    this.rows,
    this.assetPath,
    this.caption,
  });

  factory ContentBlock.paragraph(String text) => ContentBlock(
        type: 'paragraph',
        text: text,
      );

  factory ContentBlock.math(String latex) => ContentBlock(
        type: 'math',
        latex: latex,
      );

  factory ContentBlock.image(String assetPath, {String? caption}) => ContentBlock(
        type: 'image',
        assetPath: assetPath,
        caption: caption,
      );

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{'type': type};
    if (text != null) map['text'] = text;
    if (latex != null) map['latex'] = latex;
    if (items != null) map['items'] = items;
    if (ordered) map['ordered'] = ordered;
    if (subparts != null) map['subparts'] = subparts;
    if (options != null) map['options'] = options;
    if (headers != null) map['headers'] = headers;
    if (rows != null) map['rows'] = rows;
    if (assetPath != null) map['assetPath'] = assetPath;
    if (caption != null) map['caption'] = caption;
    return map;
  }

  factory ContentBlock.fromJson(Map<String, dynamic> json) {
    final type = (json['type'] as String?) ?? 'paragraph';
    return ContentBlock(
      type: type,
      text: json['text'] as String?,
      latex: json['latex'] as String?,
      items: json['items'] != null
          ? List<String>.from((json['items'] as List).map((e) => e.toString()))
          : null,
      ordered: (json['ordered'] as bool?) ?? false,
      subparts: json['subparts'] != null
          ? (json['subparts'] as List)
              .map((e) => Map<String, String>.from(
                  (e as Map).map((k, v) => MapEntry(k.toString(), v.toString()))))
              .toList()
          : null,
      options: json['options'] != null
          ? (json['options'] as List)
              .map((e) => Map<String, String>.from(
                  (e as Map).map((k, v) => MapEntry(k.toString(), v.toString()))))
              .toList()
          : null,
      headers: json['headers'] != null
          ? List<String>.from((json['headers'] as List).map((e) => e.toString()))
          : null,
      rows: json['rows'] != null
          ? (json['rows'] as List)
              .map((r) => List<String>.from((r as List).map((c) => c.toString())))
              .toList()
          : null,
      assetPath: (json['assetPath'] ?? json['asset_path']) as String?,
      caption: json['caption'] as String?,
    );
  }
}

enum SourceType {
  officialSamplePaper('official_sample_paper', 'Official CBSE Sample Paper'),
  officialPreviousYearQuestion(
    'official_previous_year_question',
    'Official Previous-Year Board Paper',
  ),
  ncertTextbook('ncert_textbook', 'NCERT Textbook'),
  ncertExemplar('ncert_exemplar', 'NCERT Exemplar'),
  adaptedPractice('adapted_practice', 'Adapted Practice'),
  originalCbsePatternPractice(
    'original_cbse_pattern_practice',
    'Original CBSE-Pattern Practice',
  ),
  unverified('unverified', 'Unverified');

  final String code;
  final String label;
  const SourceType(this.code, this.label);

  static SourceType fromString(String? value) {
    if (value == null || value.trim().isEmpty) return SourceType.unverified;
    final norm = value.trim().toLowerCase().replaceAll(' ', '_').replaceAll('-', '_');
    for (final st in SourceType.values) {
      if (st.code == norm || st.name.toLowerCase() == norm) {
        return st;
      }
    }
    if (norm.contains('original') && norm.contains('practice')) {
      return SourceType.originalCbsePatternPractice;
    }
    if (norm.contains('adapted')) {
      return SourceType.adaptedPractice;
    }
    if (norm.contains('sample_paper') || norm.contains('sqp')) {
      return SourceType.officialSamplePaper;
    }
    if (norm.contains('previous_year') || norm.contains('pyq')) {
      return SourceType.officialPreviousYearQuestion;
    }
    if (norm.contains('exemplar')) {
      return SourceType.ncertExemplar;
    }
    if (norm.contains('ncert')) {
      return SourceType.ncertTextbook;
    }
    return SourceType.unverified;
  }
}

/// Lightweight source and provenance metadata for a question.
/// Never invents missing fields; defaults to `unverified` with null optional fields.
class QuestionProvenance {
  final SourceType sourceType;
  final String? sourceTitle;
  final String? year;
  final String? originalQuestionNumber;
  final String? paperCode;
  final String? sourceUrl;
  final String? verificationStatus;
  final String? adaptationNotes;

  const QuestionProvenance({
    this.sourceType = SourceType.unverified,
    this.sourceTitle,
    this.year,
    this.originalQuestionNumber,
    this.paperCode,
    this.sourceUrl,
    this.verificationStatus,
    this.adaptationNotes,
  });

  bool get hasAnyMetadata =>
      sourceType != SourceType.unverified ||
      (sourceTitle != null && sourceTitle!.trim().isNotEmpty) ||
      (year != null && year!.trim().isNotEmpty) ||
      (originalQuestionNumber != null && originalQuestionNumber!.trim().isNotEmpty) ||
      (paperCode != null && paperCode!.trim().isNotEmpty) ||
      (sourceUrl != null && sourceUrl!.trim().isNotEmpty) ||
      (verificationStatus != null && verificationStatus!.trim().isNotEmpty) ||
      (adaptationNotes != null && adaptationNotes!.trim().isNotEmpty);

  QuestionProvenance copyWith({
    SourceType? sourceType,
    String? sourceTitle,
    String? year,
    String? originalQuestionNumber,
    String? paperCode,
    String? sourceUrl,
    String? verificationStatus,
    String? adaptationNotes,
  }) {
    return QuestionProvenance(
      sourceType: sourceType ?? this.sourceType,
      sourceTitle: sourceTitle ?? this.sourceTitle,
      year: year ?? this.year,
      originalQuestionNumber:
          originalQuestionNumber ?? this.originalQuestionNumber,
      paperCode: paperCode ?? this.paperCode,
      sourceUrl: sourceUrl ?? this.sourceUrl,
      verificationStatus: verificationStatus ?? this.verificationStatus,
      adaptationNotes: adaptationNotes ?? this.adaptationNotes,
    );
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{
      'sourceType': sourceType.code,
    };
    if (sourceTitle != null && sourceTitle!.trim().isNotEmpty) {
      map['sourceTitle'] = sourceTitle!.trim();
    }
    if (year != null && year!.trim().isNotEmpty) {
      map['year'] = year!.trim();
    }
    if (originalQuestionNumber != null &&
        originalQuestionNumber!.trim().isNotEmpty) {
      map['originalQuestionNumber'] = originalQuestionNumber!.trim();
    }
    if (paperCode != null && paperCode!.trim().isNotEmpty) {
      map['paperCode'] = paperCode!.trim();
    }
    if (sourceUrl != null && sourceUrl!.trim().isNotEmpty) {
      map['sourceUrl'] = sourceUrl!.trim();
    }
    if (verificationStatus != null && verificationStatus!.trim().isNotEmpty) {
      map['verificationStatus'] = verificationStatus!.trim();
    }
    if (adaptationNotes != null && adaptationNotes!.trim().isNotEmpty) {
      map['adaptationNotes'] = adaptationNotes!.trim();
    }
    return map;
  }

  factory QuestionProvenance.fromJson(Map<String, dynamic>? json) {
    if (json == null || json.isEmpty) {
      return const QuestionProvenance();
    }
    String? clean(dynamic val) {
      if (val == null) return null;
      final s = val.toString().trim();
      return s.isEmpty ? null : s;
    }

    final rawVerif = json['verificationStatus'] ??
        json['verification_status'] ??
        (json['sourceVerified'] is bool
            ? (json['sourceVerified'] == true ? 'verified' : 'unverified')
            : null);

    return QuestionProvenance(
      sourceType: SourceType.fromString(
        (json['sourceType'] ??
                json['source_type'] ??
                json['origin'] ??
                json['type'])
            ?.toString(),
      ),
      sourceTitle: clean(json['sourceTitle'] ?? json['source_title'] ?? json['title']),
      year: clean(json['year'] ?? json['publicationYear'] ?? json['examYear']),
      originalQuestionNumber: clean(
        json['originalQuestionNumber'] ?? json['original_question_number'],
      ),
      paperCode: clean(json['paperCode'] ?? json['paper_code'] ?? json['paperSet']),
      sourceUrl: clean(json['sourceUrl'] ?? json['source_url'] ?? json['url']),
      verificationStatus: clean(rawVerif),
      adaptationNotes: clean(
        json['adaptationNotes'] ??
            json['adaptation_notes'] ??
            json['sourceNote'] ??
            json['source_note'] ??
            json['notes'],
      ),
    );
  }
}

class QuestionModel {
  final String id;
  final String bankId;
  final String subjectId;
  final String chapterId;
  final String sourceQuestionNumber;
  final Difficulty difficulty;
  final QuestionType questionType;
  final int marks;
  final List<ContentBlock> contentBlocks;
  final List<ContentBlock> answerBlocks;
  final List<String> assetPaths;
  final String plainTextSearch;
  final String contentHash;
  final String schemaVersion;
  final QuestionProvenance provenance;
  final bool hasExtractionWarning;
  final String? extractionWarningNote;
  final bool needsReview;
  final bool isArchived;
  final bool isOutOfSyllabus;
  final int? outOfSyllabusAt;
  final int createdAt;
  final int updatedAt;

  // Joined runtime properties (populated by repository queries)
  final String? subjectName;
  final String? chapterName;
  final String? bankName;
  final bool isDoubt;
  final bool isRevision;
  final bool isBookmark;
  final bool isSolvedInActiveRound;
  final int activeRoundNumber;

  const QuestionModel({
    required this.id,
    required this.bankId,
    required this.subjectId,
    required this.chapterId,
    required this.sourceQuestionNumber,
    required this.difficulty,
    required this.questionType,
    this.marks = 1,
    required this.contentBlocks,
    this.answerBlocks = const [],
    this.assetPaths = const [],
    required this.plainTextSearch,
    required this.contentHash,
    this.schemaVersion = '1.0',
    this.provenance = const QuestionProvenance(),
    this.hasExtractionWarning = false,
    this.extractionWarningNote,
    this.needsReview = false,
    this.isArchived = false,
    this.isOutOfSyllabus = false,
    this.outOfSyllabusAt,
    required this.createdAt,
    required this.updatedAt,
    this.subjectName,
    this.chapterName,
    this.bankName,
    this.isDoubt = false,
    this.isRevision = false,
    this.isBookmark = false,
    this.isSolvedInActiveRound = false,
    this.activeRoundNumber = 1,
  });

  QuestionModel copyWith({
    String? id,
    String? bankId,
    String? subjectId,
    String? chapterId,
    String? sourceQuestionNumber,
    Difficulty? difficulty,
    QuestionType? questionType,
    int? marks,
    List<ContentBlock>? contentBlocks,
    List<ContentBlock>? answerBlocks,
    List<String>? assetPaths,
    String? plainTextSearch,
    String? contentHash,
    String? schemaVersion,
    QuestionProvenance? provenance,
    bool? hasExtractionWarning,
    String? extractionWarningNote,
    bool? needsReview,
    bool? isArchived,
    bool? isOutOfSyllabus,
    int? outOfSyllabusAt,
    int? createdAt,
    int? updatedAt,
    String? subjectName,
    String? chapterName,
    String? bankName,
    bool? isDoubt,
    bool? isRevision,
    bool? isBookmark,
    bool? isSolvedInActiveRound,
    int? activeRoundNumber,
  }) {
    return QuestionModel(
      id: id ?? this.id,
      bankId: bankId ?? this.bankId,
      subjectId: subjectId ?? this.subjectId,
      chapterId: chapterId ?? this.chapterId,
      sourceQuestionNumber: sourceQuestionNumber ?? this.sourceQuestionNumber,
      difficulty: difficulty ?? this.difficulty,
      questionType: questionType ?? this.questionType,
      marks: marks ?? this.marks,
      contentBlocks: contentBlocks ?? this.contentBlocks,
      answerBlocks: answerBlocks ?? this.answerBlocks,
      assetPaths: assetPaths ?? this.assetPaths,
      plainTextSearch: plainTextSearch ?? this.plainTextSearch,
      contentHash: contentHash ?? this.contentHash,
      schemaVersion: schemaVersion ?? this.schemaVersion,
      provenance: provenance ?? this.provenance,
      hasExtractionWarning: hasExtractionWarning ?? this.hasExtractionWarning,
      extractionWarningNote: extractionWarningNote ?? this.extractionWarningNote,
      needsReview: needsReview ?? this.needsReview,
      isArchived: isArchived ?? this.isArchived,
      isOutOfSyllabus: isOutOfSyllabus ?? this.isOutOfSyllabus,
      outOfSyllabusAt: outOfSyllabusAt ?? this.outOfSyllabusAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      subjectName: subjectName ?? this.subjectName,
      chapterName: chapterName ?? this.chapterName,
      bankName: bankName ?? this.bankName,
      isDoubt: isDoubt ?? this.isDoubt,
      isRevision: isRevision ?? this.isRevision,
      isBookmark: isBookmark ?? this.isBookmark,
      isSolvedInActiveRound: isSolvedInActiveRound ?? this.isSolvedInActiveRound,
      activeRoundNumber: activeRoundNumber ?? this.activeRoundNumber,
    );
  }

  static String computePlainText(List<ContentBlock> blocks, List<ContentBlock> answers) {
    final buffer = StringBuffer();
    for (final b in [...blocks, ...answers]) {
      if (b.text != null) buffer.write('${b.text} ');
      if (b.latex != null) buffer.write('${b.latex} ');
      if (b.items != null) buffer.write('${b.items!.join(' ')} ');
      if (b.subparts != null) {
        for (final sp in b.subparts!) {
          buffer.write('${sp['label'] ?? ''} ${sp['text'] ?? ''} ');
        }
      }
      if (b.options != null) {
        for (final opt in b.options!) {
          buffer.write('${opt['key'] ?? ''} ${opt['text'] ?? ''} ');
        }
      }
      if (b.caption != null) buffer.write('${b.caption} ');
    }
    return buffer.toString().trim();
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'bank_id': bankId,
        'subject_id': subjectId,
        'chapter_id': chapterId,
        'source_question_number': sourceQuestionNumber,
        'difficulty': difficulty.label,
        'question_type': questionType.label,
        'marks': marks,
        'content_blocks_json': jsonEncode(contentBlocks.map((e) => e.toJson()).toList()),
        'answer_blocks_json': jsonEncode(answerBlocks.map((e) => e.toJson()).toList()),
        'assets_json': jsonEncode(assetPaths),
        'plain_text_search': plainTextSearch,
        'content_hash': contentHash,
        'schema_version': schemaVersion,
        'source_type': provenance.sourceType.code,
        'provenance_json': jsonEncode(provenance.toJson()),
        'has_extraction_warning': hasExtractionWarning ? 1 : 0,
        'extraction_warning_note': extractionWarningNote,
        'needs_review': needsReview ? 1 : 0,
        'is_archived': isArchived ? 1 : 0,
        'is_out_of_syllabus': isOutOfSyllabus ? 1 : 0,
        'out_of_syllabus_at': outOfSyllabusAt,
        'created_at': createdAt,
        'updated_at': updatedAt,
      };

  factory QuestionModel.fromMap(Map<String, dynamic> map) {
    List<ContentBlock> parseBlocks(String? raw) {
      if (raw == null || raw.isEmpty) return [];
      try {
        final list = jsonDecode(raw) as List;
        return list
            .map((e) => ContentBlock.fromJson(Map<String, dynamic>.from(e as Map)))
            .toList();
      } catch (_) {
        return [ContentBlock.paragraph(raw)];
      }
    }

    List<String> parseAssets(String? raw) {
      if (raw == null || raw.isEmpty) return [];
      try {
        return List<String>.from(jsonDecode(raw) as List);
      } catch (_) {
        return [];
      }
    }

    QuestionProvenance parseProvenance(String? rawJson, String? rawSourceType) {
      Map<String, dynamic> map = {};
      if (rawJson != null && rawJson.isNotEmpty) {
        try {
          map = Map<String, dynamic>.from(jsonDecode(rawJson) as Map);
        } catch (_) {}
      }
      if (rawSourceType != null &&
          rawSourceType.isNotEmpty &&
          !map.containsKey('sourceType')) {
        map['sourceType'] = rawSourceType;
      }
      return QuestionProvenance.fromJson(map);
    }

    return QuestionModel(
      id: map['id'] as String,
      bankId: map['bank_id'] as String,
      subjectId: map['subject_id'] as String,
      chapterId: map['chapter_id'] as String,
      sourceQuestionNumber: (map['source_question_number'] as String?) ?? '1',
      difficulty: Difficulty.fromString(map['difficulty'] as String?),
      questionType: QuestionType.fromString(map['question_type'] as String?),
      marks: (map['marks'] as int?) ?? 1,
      contentBlocks: parseBlocks(map['content_blocks_json'] as String?),
      answerBlocks: parseBlocks(map['answer_blocks_json'] as String?),
      assetPaths: parseAssets(map['assets_json'] as String?),
      plainTextSearch: (map['plain_text_search'] as String?) ?? '',
      contentHash: (map['content_hash'] as String?) ?? '',
      schemaVersion: (map['schema_version'] as String?) ?? '1.0',
      provenance: parseProvenance(
        map['provenance_json'] as String?,
        map['source_type'] as String?,
      ),
      hasExtractionWarning: ((map['has_extraction_warning'] as int?) ?? 0) == 1,
      extractionWarningNote: map['extraction_warning_note'] as String?,
      needsReview: ((map['needs_review'] as int?) ?? 0) == 1,
      isArchived: ((map['is_archived'] as int?) ?? 0) == 1,
      isOutOfSyllabus: ((map['is_out_of_syllabus'] as int?) ?? 0) == 1,
      outOfSyllabusAt: map['out_of_syllabus_at'] as int?,
      createdAt: (map['created_at'] as int?) ?? 0,
      updatedAt: (map['updated_at'] as int?) ?? 0,
      subjectName: map['subject_name'] as String?,
      chapterName: map['chapter_name'] as String?,
      bankName: map['bank_name'] as String?,
      isDoubt: ((map['is_doubt'] as int?) ?? 0) == 1,
      isRevision: ((map['is_revision'] as int?) ?? 0) == 1,
      isBookmark: ((map['is_bookmark'] as int?) ?? 0) == 1,
      isSolvedInActiveRound: ((map['is_solved_active'] as int?) ?? 0) == 1,
      activeRoundNumber: (map['active_round'] as int?) ?? 1,
    );
  }

  /// Formats the question content cleanly for the system clipboard so it can be pasted
  /// directly into ChatGPT for study help and explanation.
  ///
  /// Strictly excludes correct answers, solution steps, internal database IDs,
  /// and verification metadata so the user never sees spoilers accidentally.
  String toClipboardPromptText() {
    final buffer = StringBuffer();

    // 1. Subject & Chapter breadcrumb
    final subj = (subjectName != null && subjectName!.trim().isNotEmpty)
        ? subjectName!.trim()
        : 'Subject';
    final chap = (chapterName != null && chapterName!.trim().isNotEmpty)
        ? chapterName!.trim()
        : 'Chapter';
    buffer.writeln('$subj › $chap');

    // 2. Question metadata line: Q.<N> (Type • Marks • Difficulty)
    final qNum = sourceQuestionNumber.trim().isNotEmpty
        ? 'Q.${sourceQuestionNumber.trim()}'
        : 'Question';
    final marksStr = marks == 1 ? '1 Mark' : '$marks Marks';
    buffer.writeln('$qNum (${questionType.label} • $marksStr • ${difficulty.label})');
    buffer.writeln();

    // 3. Render content blocks in order (statement, equations, lists, tables, options, subparts, diagrams)
    for (var i = 0; i < contentBlocks.length; i++) {
      final block = contentBlocks[i];
      final formatted = _formatContentBlockForClipboard(block);
      if (formatted.isNotEmpty) {
        buffer.writeln(formatted);
        if (i < contentBlocks.length - 1) {
          buffer.writeln();
        }
      }
    }

    return buffer.toString().trim();
  }

  static String _formatContentBlockForClipboard(ContentBlock block) {
    switch (block.type) {
      case 'math':
        final latex = (block.latex ?? block.text ?? '').trim();
        if (latex.isEmpty) return '';
        if (latex.startsWith(r'$$') && latex.endsWith(r'$$')) {
          return latex;
        }
        return '\$\$$latex\$\$';

      case 'options':
        final opts = block.options ?? const [];
        if (opts.isEmpty) return '';
        final lines = <String>[];
        for (final opt in opts) {
          final key = (opt['key'] ?? '').trim();
          final text = (opt['text'] ?? '').trim();
          if (key.isNotEmpty) {
            lines.add('($key) $text');
          } else {
            lines.add(text);
          }
        }
        return lines.join('\n');

      case 'subparts':
        final subparts = block.subparts ?? const [];
        if (subparts.isEmpty) return '';
        final lines = <String>[];
        for (final sp in subparts) {
          final label = (sp['label'] ?? '').trim();
          final text = (sp['text'] ?? '').trim();
          if (label.isNotEmpty && text.isNotEmpty) {
            lines.add('$label $text');
          } else if (text.isNotEmpty) {
            lines.add(text);
          } else if (label.isNotEmpty) {
            lines.add(label);
          }
        }
        return lines.join('\n');

      case 'list':
        final items = block.items ?? const [];
        if (items.isEmpty) return '';
        final lines = <String>[];
        for (var idx = 0; idx < items.length; idx++) {
          final prefix = block.ordered ? '${idx + 1}. ' : '• ';
          lines.add('$prefix${items[idx]}');
        }
        return lines.join('\n');

      case 'table':
        final headers = block.headers ?? const [];
        final rows = block.rows ?? const [];
        final colCount = headers.isNotEmpty
            ? headers.length
            : (rows.isNotEmpty ? rows.first.length : 0);
        if (colCount == 0) return '';
        final buf = StringBuffer();
        if (headers.isNotEmpty) {
          buf.writeln('| ${headers.join(' | ')} |');
          buf.writeln('| ${List.filled(colCount, '---').join(' | ')} |');
        }
        for (final row in rows) {
          final cells = List<String>.generate(
            colCount,
            (c) => c < row.length ? row[c] : '',
          );
          buf.writeln('| ${cells.join(' | ')} |');
        }
        return buf.toString().trimRight();

      case 'image':
        final caption = block.caption?.trim();
        if (caption != null && caption.isNotEmpty) {
          return '[Diagram: $caption]';
        }
        return '[Diagram included in question]';

      case 'paragraph':
      default:
        return (block.text ?? block.latex ?? '').trim();
    }
  }
}

class PracticeFilterConfig {
  final List<String> subjectIds;
  final List<String> chapterIds;
  final List<Difficulty> difficulties; // Empty = All
  final List<QuestionType> questionTypes; // Empty = All
  final List<int> marksList; // Empty = All
  final bool unsolvedOnly;
  final bool randomize;
  final String? tagFilter; // 'doubt' | 'revision' | 'bookmark' | null

  const PracticeFilterConfig({
    this.subjectIds = const [],
    this.chapterIds = const [],
    this.difficulties = const [],
    this.questionTypes = const [],
    this.marksList = const [],
    this.unsolvedOnly = true,
    this.randomize = true,
    this.tagFilter,
  });

  PracticeFilterConfig copyWith({
    List<String>? subjectIds,
    List<String>? chapterIds,
    List<Difficulty>? difficulties,
    List<QuestionType>? questionTypes,
    List<int>? marksList,
    bool? unsolvedOnly,
    bool? randomize,
    String? tagFilter,
    bool clearTagFilter = false,
  }) {
    return PracticeFilterConfig(
      subjectIds: subjectIds ?? this.subjectIds,
      chapterIds: chapterIds ?? this.chapterIds,
      difficulties: difficulties ?? this.difficulties,
      questionTypes: questionTypes ?? this.questionTypes,
      marksList: marksList ?? this.marksList,
      unsolvedOnly: unsolvedOnly ?? this.unsolvedOnly,
      randomize: randomize ?? this.randomize,
      tagFilter: clearTagFilter ? null : (tagFilter ?? this.tagFilter),
    );
  }

  Map<String, dynamic> toJson() => {
        'subjectIds': subjectIds,
        'chapterIds': chapterIds,
        'difficulties': difficulties.map((e) => e.label).toList(),
        'questionTypes': questionTypes.map((e) => e.label).toList(),
        'marksList': marksList,
        'unsolvedOnly': unsolvedOnly,
        'randomize': randomize,
        'tagFilter': tagFilter,
      };

  factory PracticeFilterConfig.fromJson(Map<String, dynamic> json) =>
      PracticeFilterConfig(
        subjectIds: List<String>.from((json['subjectIds'] as List?) ?? []),
        chapterIds: List<String>.from((json['chapterIds'] as List?) ?? []),
        difficulties: ((json['difficulties'] as List?) ?? [])
            .map((e) => Difficulty.fromString(e.toString()))
            .toList(),
        questionTypes: ((json['questionTypes'] as List?) ?? [])
            .map((e) => QuestionType.fromString(e.toString()))
            .toList(),
        marksList: List<int>.from((json['marksList'] as List?) ?? []),
        unsolvedOnly: (json['unsolvedOnly'] as bool?) ?? true,
        randomize: (json['randomize'] as bool?) ?? true,
        tagFilter: json['tagFilter'] as String?,
      );
}

class PracticeSessionModel {
  final String id;
  final String title;
  final PracticeFilterConfig filterConfig;
  final List<String> orderedQuestionIds;
  final List<String> remainingQuestionIds;
  final Map<String, bool> perQuestionStatus; // questionId -> solved in this session
  final int currentIndex;
  final bool isCompleted;
  final int startedAt;
  final int updatedAt;
  final int? completedAt;

  const PracticeSessionModel({
    required this.id,
    required this.title,
    required this.filterConfig,
    required this.orderedQuestionIds,
    required this.remainingQuestionIds,
    required this.perQuestionStatus,
    this.currentIndex = 0,
    this.isCompleted = false,
    required this.startedAt,
    required this.updatedAt,
    this.completedAt,
  });

  PracticeSessionModel copyWith({
    String? id,
    String? title,
    PracticeFilterConfig? filterConfig,
    List<String>? orderedQuestionIds,
    List<String>? remainingQuestionIds,
    Map<String, bool>? perQuestionStatus,
    int? currentIndex,
    bool? isCompleted,
    int? startedAt,
    int? updatedAt,
    int? completedAt,
  }) {
    return PracticeSessionModel(
      id: id ?? this.id,
      title: title ?? this.title,
      filterConfig: filterConfig ?? this.filterConfig,
      orderedQuestionIds: orderedQuestionIds ?? this.orderedQuestionIds,
      remainingQuestionIds: remainingQuestionIds ?? this.remainingQuestionIds,
      perQuestionStatus: perQuestionStatus ?? this.perQuestionStatus,
      currentIndex: currentIndex ?? this.currentIndex,
      isCompleted: isCompleted ?? this.isCompleted,
      startedAt: startedAt ?? this.startedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      completedAt: completedAt ?? this.completedAt,
    );
  }

  int get solvedCount =>
      perQuestionStatus.values.where((solved) => solved).length;

  int get totalCount => orderedQuestionIds.length;

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'filter_config_json': jsonEncode(filterConfig.toJson()),
        'ordered_question_ids_json': jsonEncode(orderedQuestionIds),
        'remaining_question_ids_json': jsonEncode(remainingQuestionIds),
        'per_question_status_json': jsonEncode(perQuestionStatus),
        'current_index': currentIndex,
        'is_completed': isCompleted ? 1 : 0,
        'started_at': startedAt,
        'updated_at': updatedAt,
        'completed_at': completedAt,
      };

  factory PracticeSessionModel.fromMap(Map<String, dynamic> map) {
    final filterMap = jsonDecode((map['filter_config_json'] as String?) ?? '{}')
        as Map<String, dynamic>;
    final ordered = List<String>.from(
        jsonDecode((map['ordered_question_ids_json'] as String?) ?? '[]') as List);
    final remaining = List<String>.from(
        jsonDecode((map['remaining_question_ids_json'] as String?) ?? '[]') as List);
    final rawStatus = jsonDecode(
            (map['per_question_status_json'] as String?) ?? '{}')
        as Map<String, dynamic>;
    final statusMap =
        rawStatus.map((k, v) => MapEntry(k, (v as bool?) ?? false));

    return PracticeSessionModel(
      id: map['id'] as String,
      title: (map['title'] as String?) ?? 'Practice Session',
      filterConfig: PracticeFilterConfig.fromJson(filterMap),
      orderedQuestionIds: ordered,
      remainingQuestionIds: remaining,
      perQuestionStatus: statusMap,
      currentIndex: (map['current_index'] as int?) ?? 0,
      isCompleted: ((map['is_completed'] as int?) ?? 0) == 1,
      startedAt: (map['started_at'] as int?) ?? 0,
      updatedAt: (map['updated_at'] as int?) ?? 0,
      completedAt: map['completed_at'] as int?,
    );
  }
}

class SolvedRoundEntry {
  final String questionId;
  final String chapterId;
  final String subjectId;
  final int roundNumber;
  final bool isSolved;
  final int solvedAt;
  final String? sessionId;
  final QuestionModel? question;

  const SolvedRoundEntry({
    required this.questionId,
    required this.chapterId,
    required this.subjectId,
    required this.roundNumber,
    required this.isSolved,
    required this.solvedAt,
    this.sessionId,
    this.question,
  });
}

class ContextFilter {
  final String? subjectId;
  final String? chapterId;
  final Difficulty? difficulty;
  final QuestionType? questionType;
  final String searchQuery;
  final bool? solvedInCurrentRound;
  final int? specificRoundNumber; // null = current active round for solved filter

  const ContextFilter({
    this.subjectId,
    this.chapterId,
    this.difficulty,
    this.questionType,
    this.searchQuery = '',
    this.solvedInCurrentRound,
    this.specificRoundNumber,
  });

  ContextFilter copyWith({
    String? subjectId,
    bool clearSubject = false,
    String? chapterId,
    bool clearChapter = false,
    Difficulty? difficulty,
    bool clearDifficulty = false,
    QuestionType? questionType,
    bool clearQuestionType = false,
    String? searchQuery,
    bool? solvedInCurrentRound,
    bool clearSolved = false,
    int? specificRoundNumber,
    bool clearRound = false,
  }) {
    return ContextFilter(
      subjectId: clearSubject ? null : (subjectId ?? this.subjectId),
      chapterId: clearChapter ? null : (chapterId ?? this.chapterId),
      difficulty: clearDifficulty ? null : (difficulty ?? this.difficulty),
      questionType: clearQuestionType ? null : (questionType ?? this.questionType),
      searchQuery: searchQuery ?? this.searchQuery,
      solvedInCurrentRound:
          clearSolved ? null : (solvedInCurrentRound ?? this.solvedInCurrentRound),
      specificRoundNumber:
          clearRound ? null : (specificRoundNumber ?? this.specificRoundNumber),
    );
  }

  bool get hasAnyFilter =>
      subjectId != null ||
      chapterId != null ||
      difficulty != null ||
      questionType != null ||
      searchQuery.trim().isNotEmpty ||
      solvedInCurrentRound != null ||
      specificRoundNumber != null;
}
