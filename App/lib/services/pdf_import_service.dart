import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:path/path.dart' as p;
import 'package:pdfrx/pdfrx.dart';
import '../models/models.dart';
import 'package_service.dart';

class PdfDraftQuestion {
  String sourceQuestionNumber;
  String text;
  Difficulty difficulty;
  QuestionType questionType;
  int marks;
  int pageNumber;
  bool hasWarning;
  String? warningNote;
  String? attachedImagePath;

  PdfDraftQuestion({
    required this.sourceQuestionNumber,
    required this.text,
    this.difficulty = Difficulty.medium,
    this.questionType = QuestionType.shortAnswer,
    this.marks = 2,
    this.pageNumber = 1,
    this.hasWarning = false,
    this.warningNote,
    this.attachedImagePath,
  });
}

class PdfExtractionResult {
  final String pdfPath;
  final int pageCount;
  final List<PdfDraftQuestion> drafts;
  final List<String> documentWarnings;

  const PdfExtractionResult({
    required this.pdfPath,
    required this.pageCount,
    required this.drafts,
    this.documentWarnings = const [],
  });
}

class PdfImportService {
  final PackageService _packageService;

  PdfImportService(this._packageService);

  /// Extracts text from a PDF file and segments it into candidate questions.
  /// Supports [onProgress] callback (`currentPage`, `totalPages`) and [isCancelled]
  /// check so large PDF imports can report live progress and abort safely.
  Future<PdfExtractionResult> extractCandidateQuestions(
    String pdfFilePath, {
    void Function(int currentPage, int totalPages)? onProgress,
    bool Function()? isCancelled,
  }) async {
    if (isCancelled != null && isCancelled()) {
      throw StateError('PDF import cancelled by user.');
    }
    final doc = await PdfDocument.openFile(pdfFilePath);
    try {
      final pageTexts = <int, String>{};
      final docWarnings = <String>[];
      final total = doc.pages.length;

      for (var idx = 0; idx < total; idx++) {
        if (isCancelled != null && isCancelled()) {
          throw StateError('PDF import cancelled by user.');
        }
        final page = doc.pages[idx];
        onProgress?.call(page.pageNumber, total);
        final rawText = await page.loadText();
        final text = rawText?.fullText.trim() ?? '';
        pageTexts[page.pageNumber] = text;
        if (text.isEmpty) {
          docWarnings.add(
            'Page ${page.pageNumber} has no extractable text (might be a scanned image). Use "Attach Page Image" in review.',
          );
        }
        // Yield briefly to keep UI responsive during multi-page extraction
        await Future<void>.delayed(Duration.zero);
      }

      final drafts = parseRawPagesIntoDrafts(pageTexts);
      if (drafts.isEmpty && doc.pages.isNotEmpty) {
        // Create 1 placeholder draft per page so the user can attach rendered page images
        for (final page in doc.pages) {
          drafts.add(
            PdfDraftQuestion(
              sourceQuestionNumber: '${page.pageNumber}',
              text: '[Scanned or image-only page ${page.pageNumber} — tap "Attach Page Image" or enter text]',
              pageNumber: page.pageNumber,
              hasWarning: true,
              warningNote: 'No selectable text detected on page ${page.pageNumber}.',
            ),
          );
        }
      }

      return PdfExtractionResult(
        pdfPath: pdfFilePath,
        pageCount: doc.pages.length,
        drafts: drafts,
        documentWarnings: docWarnings,
      );
    } finally {
      await doc.dispose();
    }
  }

  /// Pure function (also testable without native PDFium) that segments page text into draft questions
  /// and flags uncertain extraction, broken equations, or missing diagrams.
  static List<PdfDraftQuestion> parseRawPagesIntoDrafts(Map<int, String> pageTexts) {
    final drafts = <PdfDraftQuestion>[];
    // Matches lines starting with Q1., Q.1, प्र. 1, प्रश्न 1, 1., 1), [1]
    final boundaryRegex = RegExp(
      r'^(?:Q\.?\s*(\d+)[\.\)\]:-]?|प्र(?:श्न)?\.?\s*(\d+)[\.\)\]:-]?|(\d+)\s*[\.\)\]])\s+(.*)$',
      caseSensitive: false,
    );

    PdfDraftQuestion? current;

    void finalizeCurrent() {
      if (current == null) return;
      final cleaned = current!.text.trim();
      final warnings = <String>[];

      if (cleaned.length < 15) {
        warnings.add('Very short question text — verify if extraction is incomplete.');
      }
      if (cleaned.contains('\uFFFD') || cleaned.contains('□')) {
        warnings.add('Unrecognized font glyphs detected — check mathematical symbols or Hindi ligatures.');
      }
      if (RegExp(r'(figure|diagram|graph|adj\.?\s*fig|चित्र|आकृति)', caseSensitive: false)
          .hasMatch(cleaned)) {
        warnings.add('Question mentions a figure/diagram — attach the page diagram crop if needed.');
      }
      // Detect auto-inferred question type
      if (RegExp(r'\([aA]\)|\([bB]\)|\(क\)|\(ख\)').hasMatch(cleaned)) {
        current!.questionType = QuestionType.mcq;
        current!.marks = 1;
      } else if (RegExp(r'assertion|reason|अभिकथन|कारण', caseSensitive: false).hasMatch(cleaned)) {
        current!.questionType = QuestionType.assertionReason;
        current!.marks = 1;
      } else if (cleaned.length > 260) {
        current!.questionType = QuestionType.longAnswer;
        current!.marks = 5;
      }

      current!.text = cleaned;
      if (warnings.isNotEmpty) {
        current!.hasWarning = true;
        current!.warningNote = warnings.join(' ');
      }
      drafts.add(current!);
      current = null;
    }

    for (final entry in pageTexts.entries) {
      final pageNum = entry.key;
      final lines = entry.value.split(RegExp(r'\r?\n'));
      for (final rawLine in lines) {
        final line = rawLine.trim();
        if (line.isEmpty) continue;

        final match = boundaryRegex.firstMatch(line);
        if (match != null) {
          finalizeCurrent();
          final qNum = match.group(1) ?? match.group(2) ?? match.group(3) ?? '${drafts.length + 1}';
          final remainder = match.group(4) ?? '';
          current = PdfDraftQuestion(
            sourceQuestionNumber: qNum,
            text: remainder,
            pageNumber: pageNum,
          );
        } else {
          if (current == null) {
            current = PdfDraftQuestion(
              sourceQuestionNumber: '${drafts.length + 1}',
              text: line,
              pageNumber: pageNum,
            );
          } else {
            current!.text = '${current!.text}\n$line';
          }
        }
      }
    }
    finalizeCurrent();

    return drafts;
  }

  /// Renders a specific page (or vertical slice `[topFraction]..[bottomFraction]`) of a PDF
  /// into a PNG file inside the bank's private assets directory.
  Future<String?> renderPdfPageRegionToPng({
    required String pdfFilePath,
    required String bankId,
    required int pageNumber,
    double topFraction = 0.0,
    double bottomFraction = 1.0,
  }) async {
    final doc = await PdfDocument.openFile(pdfFilePath);
    try {
      if (pageNumber < 1 || pageNumber > doc.pages.length) return null;
      final page = doc.pages[pageNumber - 1];
      const scale = 2.0;
      final fullW = (page.width * scale).round();
      final fullH = (page.height * scale).round();

      final clampedTop = topFraction.clamp(0.0, 0.9);
      final clampedBottom = bottomFraction.clamp(clampedTop + 0.1, 1.0);
      final yOffset = (fullH * clampedTop).round();
      final cropH = (fullH * (clampedBottom - clampedTop)).round();

      final pdfImage = await page.render(
        x: 0,
        y: yOffset,
        width: fullW,
        height: cropH,
        fullWidth: fullW.toDouble(),
        fullHeight: fullH.toDouble(),
      );
      if (pdfImage == null) return null;

      try {
        final uiImage = await pdfImage.createImage();
        final byteData = await uiImage.toByteData(format: ui.ImageByteFormat.png);
        uiImage.dispose();
        if (byteData == null) return null;

        final assetsDir = await _packageService.getBankAssetsDir(bankId);
        final fileName =
            'pdf_p${pageNumber}_${DateTime.now().millisecondsSinceEpoch}.png';
        final outFile = File(p.join(assetsDir.path, fileName));
        await outFile.writeAsBytes(
          Uint8List.view(byteData.buffer, byteData.offsetInBytes, byteData.lengthInBytes),
          flush: true,
        );
        return outFile.path;
      } finally {
        pdfImage.dispose();
      }
    } finally {
      await doc.dispose();
    }
  }
}
