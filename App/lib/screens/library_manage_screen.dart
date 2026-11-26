import 'dart:io';
import 'dart:typed_data';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:path/path.dart' as p;
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../services/package_service.dart';
import '../services/pdf_import_service.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import '../widgets/confirmation_dialog.dart';
import '../widgets/question_block_renderer.dart';

class LibraryManageScreen extends StatefulWidget {
  const LibraryManageScreen({super.key});

  @override
  State<LibraryManageScreen> createState() => _LibraryManageScreenState();
}

class _LibraryManageScreenState extends State<LibraryManageScreen> {
  bool _showArchived = false;
  bool _showOutOfSyllabus = false;
  List<QuestionBankModel> _banks = [];
  List<QuestionModel> _outOfSyllabusQuestions = [];
  final Map<String, Map<String, int>> _bankCounts = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadBanks();
  }

  Future<void> _loadBanks() async {
    setState(() => _isLoading = true);
    final repo = context.read<AppState>().repository;
    final banks = await repo.getQuestionBanks(includeArchived: _showArchived);
    final outOfSyllabus = await repo.getOutOfSyllabusQuestions();
    final counts = <String, Map<String, int>>{};
    for (final b in banks) {
      counts[b.id] = await repo.getBankImpactCounts(b.id);
    }

    if (!mounted) return;
    setState(() {
      _banks = banks;
      _outOfSyllabusQuestions = outOfSyllabus;
      _bankCounts
        ..clear()
        ..addAll(counts);
      _isLoading = false;
    });
  }

  Future<void> _confirmRestoreQuestion(QuestionModel q) async {
    final confirmed = await NavDeckConfirmationDialog.showRestoreToLibrary(context);
    if (!confirmed || !mounted) return;
    final appState = context.read<AppState>();
    await appState.setQuestionOutOfSyllabus(
      questionId: q.id,
      isOutOfSyllabus: false,
    );
    await _loadBanks();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Restored Q.${q.sourceQuestionNumber} to ${q.subjectName ?? 'Subject'} › ${q.chapterName ?? 'Chapter'}.',
        ),
      ),
    );
  }

  Future<void> _pickAndPreviewPackage() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['navdeck', 'zip', 'json'],
      withData: true,
    );
    if (res == null || res.files.isEmpty) return;
    final file = res.files.first;
    Uint8List? bytes = file.bytes;
    if (bytes == null && file.path != null) {
      bytes = await File(file.path!).readAsBytes();
    }
    if (bytes == null || !mounted) return;

    await _openPackagePreview(bytes, file.name);
  }

  Future<void> _openPackagePreview(Uint8List bytes, String fileName) async {
    final appState = context.read<AppState>();
    final parsed = await appState.packageService.parsePackageBytes(
      bytes,
      fileName: fileName,
    );

    if (!mounted) return;
    if (!parsed.isValid) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          title: const Text('Invalid Question Bank Package'),
          content: Text(
            parsed.fatalError ?? 'The selected package could not be validated.',
          ),
          actions: [
            FilledButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('OK'),
            ),
          ],
        ),
      );
      return;
    }

    final existingDup = await appState.repository.findDuplicateBank(
      bankId: parsed.bank.id,
      packageHash: parsed.bank.packageHash,
    );

    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PackagePreviewReviewScreen(
          parsedPackage: parsed,
          existingDuplicateBank: existingDup,
        ),
      ),
    );
    await appState.refreshAll();
    await _loadBanks();
  }

  Future<void> _pickAndImportStandalonePdf() async {
    final res = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );
    if (res == null || res.files.isEmpty) return;
    final path = res.files.first.path;
    if (path == null || !mounted) return;

    final appState = context.read<AppState>();
    // Copy PDF to app-private storage for safe retention
    final baseDir = await appState.packageService.getAppStorageDir();
    final pdfStorageDir = Directory(p.join(baseDir.path, 'imported_pdfs'));
    if (!await pdfStorageDir.exists()) {
      await pdfStorageDir.create(recursive: true);
    }
    final safePdfPath = p.join(
      pdfStorageDir.path,
      '${DateTime.now().millisecondsSinceEpoch}_${p.basename(path)}',
    );
    await File(path).copy(safePdfPath);

    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => PdfImportReviewScreen(
          pdfFilePath: safePdfPath,
          originalFileName: p.basenameWithoutExtension(path),
        ),
      ),
    );
    await appState.refreshAll();
    await _loadBanks();
  }

  Future<void> _exportBank(QuestionBankModel bank) async {
    final appState = context.read<AppState>();
    final questions = await appState.repository.queryQuestions(
      bankId: bank.id,
      includeArchived: true,
    );
    final bytes = await appState.packageService.buildNavDeckArchive(
      bank: bank,
      questions: questions,
    );
    final baseDir = await appState.packageService.getAppStorageDir();
    final exportDir = Directory(p.join(baseDir.path, 'exports'));
    if (!await exportDir.exists()) await exportDir.create(recursive: true);

    final safeName = bank.name.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_');
    final outFile = File(p.join(exportDir.path, '$safeName.navdeck'));
    await outFile.writeAsBytes(bytes, flush: true);

    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Exported to ${outFile.path}'),
        action: SnackBarAction(
          label: 'Share',
          onPressed: () {
            SharePlus.instance.share(
              ShareParams(files: [XFile(outFile.path)], text: bank.name),
            );
          },
        ),
      ),
    );
  }

  Future<void> _renameBankDialog(QuestionBankModel bank) async {
    final nameCtrl = TextEditingController(text: bank.name);
    final descCtrl = TextEditingController(text: bank.description ?? '');
    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Rename Question Bank'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: 'Bank Name'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: descCtrl,
              decoration: const InputDecoration(labelText: 'Description'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (nameCtrl.text.trim().isEmpty) return;
              Navigator.pop(ctx, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (saved == true && mounted) {
      final appState = context.read<AppState>();
      await appState.repository.updateQuestionBank(
        bank.copyWith(
          name: nameCtrl.text.trim(),
          description: descCtrl.text.trim(),
          updatedAt: DateTime.now().millisecondsSinceEpoch,
        ),
      );
      await appState.refreshAll();
      await _loadBanks();
    }
  }

  Future<void> _confirmBankArchiveOrDelete(QuestionBankModel bank) async {
    final appState = context.read<AppState>();
    final impact = await appState.repository.getBankImpactCounts(bank.id);
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Manage "${bank.name}"'),
        content: Text(
          'This question bank contains:\n'
          '• ${impact['questions']} question(s)\n'
          '• ${impact['solvedRecords']} solved round record(s)\n'
          '• ${impact['taggedQuestions']} tagged question(s) (Doubts/Revision/Bookmarks)\n\n'
          'Archiving hides this bank while keeping your study history intact. Deleting permanently removes this bank and its questions.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          OutlinedButton(
            onPressed: () async {
              Navigator.pop(ctx);
              await appState.repository.archiveQuestionBank(
                bank.id,
                archive: !bank.isArchived,
              );
              await appState.refreshAll();
              await _loadBanks();
            },
            child: Text(bank.isArchived ? 'Unarchive' : 'Archive Safely'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
            onPressed: () async {
              Navigator.pop(ctx);
              await appState.repository.deleteQuestionBankPermanently(bank.id);
              await appState.refreshAll();
              await _loadBanks();
            },
            child: const Text('Delete Bank'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Library & Question Banks'),
        actions: [
          FilterChip(
            visualDensity: VisualDensity.compact,
            label: Text(
              _outOfSyllabusQuestions.isEmpty
                  ? 'Out of Syllabus'
                  : 'Out of Syllabus (${_outOfSyllabusQuestions.length})',
              style: const TextStyle(fontSize: 12),
            ),
            selected: _showOutOfSyllabus,
            onSelected: (v) {
              setState(() => _showOutOfSyllabus = v);
            },
          ),
          const SizedBox(width: 6),
          FilterChip(
            visualDensity: VisualDensity.compact,
            label: const Text('Archived', style: TextStyle(fontSize: 12)),
            selected: _showArchived,
            onSelected: (v) {
              setState(() => _showArchived = v);
              _loadBanks();
            },
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
        children: [
          // Import Actions Card
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Import Question Bank',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 6),
                  const Text(
                    'Import a structured .navdeck / .json package with verified LaTeX math, Hindi Unicode & diagrams, or extract questions from a standalone PDF.',
                    style: TextStyle(fontSize: 13, color: NavDeckColors.inkMuted),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: [
                      FilledButton.icon(
                        onPressed: _pickAndPreviewPackage,
                        icon: const Icon(Icons.folder_zip_outlined, size: 18),
                        label: const Text('Import .navdeck / JSON'),
                      ),
                      OutlinedButton.icon(
                        onPressed: _pickAndImportStandalonePdf,
                        icon: const Icon(Icons.picture_as_pdf_outlined, size: 18),
                        label: const Text('Import Standalone PDF'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 20),
          Text(
            'Your Local Question Banks (${_banks.length})',
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),

          if (_isLoading)
            const Center(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: CircularProgressIndicator(),
              ),
            )
          else if (_banks.isEmpty)
            const Card(
              child: Padding(
                padding: EdgeInsets.all(24),
                child: Text(
                  'No question banks imported yet. Tap "Load Class 10 Starter Deck" or import a .navdeck package above.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: NavDeckColors.inkMuted),
                ),
              ),
            )
          else
            ..._banks.map((bank) {
              final counts = _bankCounts[bank.id] ?? {};
              final qCount = counts['questions'] ?? 0;
              final solvedCount = counts['solvedRecords'] ?? 0;

              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => BankDetailManageScreen(bank: bank),
                        ),
                      );
                      await _loadBanks();
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: bank.sourceType == 'pdf_import'
                                      ? NavDeckColors.amberSoft
                                      : NavDeckColors.roseSoft,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  bank.sourceType == 'pdf_import'
                                      ? Icons.description_outlined
                                      : Icons.inventory_2_outlined,
                                  color: bank.sourceType == 'pdf_import'
                                      ? NavDeckColors.warmAmber
                                      : NavDeckColors.mutedRose,
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      bank.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 15.5,
                                      ),
                                    ),
                                    const SizedBox(height: 3),
                                    Text(
                                      '$qCount Questions • $solvedCount Solved Records • v${bank.version}',
                                      style: const TextStyle(
                                        fontSize: 12.5,
                                        color: NavDeckColors.inkMuted,
                                      ),
                                    ),
                                    if (bank.description != null &&
                                        bank.description!.isNotEmpty) ...[
                                      const SizedBox(height: 4),
                                      Text(
                                        bank.description!,
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(fontSize: 12.5),
                                      ),
                                    ],
                                  ],
                                ),
                              ),
                              PopupMenuButton<String>(
                                onSelected: (action) {
                                  if (action == 'open') {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => BankDetailManageScreen(bank: bank),
                                      ),
                                    ).then((_) => _loadBanks());
                                  } else if (action == 'rename') {
                                    _renameBankDialog(bank);
                                  } else if (action == 'export') {
                                    _exportBank(bank);
                                  } else if (action == 'delete') {
                                    _confirmBankArchiveOrDelete(bank);
                                  }
                                },
                                itemBuilder: (_) => const [
                                  PopupMenuItem(
                                    value: 'open',
                                    child: Text('View & Edit Questions'),
                                  ),
                                  PopupMenuItem(
                                    value: 'rename',
                                    child: Text('Rename Bank'),
                                  ),
                                  PopupMenuItem(
                                    value: 'export',
                                    child: Text('Export as .navdeck'),
                                  ),
                                  PopupMenuItem(
                                    value: 'delete',
                                    child: Text('Archive or Remove Bank'),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          if (bank.importWarnings.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: NavDeckColors.amberSoft,
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                '${bank.importWarnings.length} import warning(s) logged',
                                style: const TextStyle(
                                  fontSize: 12,
                                  color: NavDeckColors.warmAmber,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }),

          if (_showOutOfSyllabus) ...[
            const SizedBox(height: 16),
            Row(
              children: [
                const Icon(
                  Icons.history_toggle_off_rounded,
                  size: 16,
                  color: NavDeckColors.inkMuted,
                ),
                const SizedBox(width: 6),
                Text(
                  'Recently Deleted • Out of Syllabus (${_outOfSyllabusQuestions.length})',
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: NavDeckColors.inkMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            if (_outOfSyllabusQuestions.isEmpty)
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Text(
                    'No questions are currently marked as out of syllabus.',
                    style: TextStyle(fontSize: 13, color: NavDeckColors.inkMuted),
                  ),
                ),
              )
            else
              ..._outOfSyllabusQuestions.map((q) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Q.${q.sourceQuestionNumber} • ${q.subjectName ?? ''} › ${q.chapterName ?? ''}',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    fontWeight: FontWeight.w700,
                                    color: NavDeckColors.inkMuted,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                style: TextButton.styleFrom(
                                  visualDensity: VisualDensity.compact,
                                ),
                                onPressed: () => _confirmRestoreQuestion(q),
                                icon: const Icon(Icons.restore_rounded, size: 16),
                                label: const Text(
                                  'Restore',
                                  style: TextStyle(fontSize: 12.5),
                                ),
                              ),
                            ],
                          ),
                          Text(
                            'Bank: ${q.bankName ?? q.bankId} • ${q.difficulty.label} • ${q.questionType.label}',
                            style: const TextStyle(
                              fontSize: 11.5,
                              color: NavDeckColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 6),
                          QuestionBlockRenderer(
                            blocks: q.contentBlocks,
                            fontSize: 14,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
          ],
        ],
      ),
    );
  }
}

/// Preview & duplicate handling screen before publishing a `.navdeck` package.
class PackagePreviewReviewScreen extends StatefulWidget {
  final ParsedNavDeckPackage parsedPackage;
  final QuestionBankModel? existingDuplicateBank;

  const PackagePreviewReviewScreen({
    super.key,
    required this.parsedPackage,
    this.existingDuplicateBank,
  });

  @override
  State<PackagePreviewReviewScreen> createState() =>
      _PackagePreviewReviewScreenState();
}

class _PackagePreviewReviewScreenState extends State<PackagePreviewReviewScreen> {
  String _duplicateMode = 'update'; // 'update' | 'skip' | 'distinct'
  bool _isPublishing = false;

  Future<void> _publishPackage() async {
    final pkg = widget.parsedPackage;
    final isDup = widget.existingDuplicateBank != null;
    final confirmed = await NavDeckConfirmationDialog.show(
      context,
      title: isDup ? 'Update Question Bank?' : 'Import Question Bank?',
      message: isDup
          ? 'Apply "${pkg.bank.name}" (${pkg.questions.length} questions) using mode "$_duplicateMode"? Existing study progress, tags, and Out-of-Syllabus status will be preserved.'
          : 'Import "${pkg.bank.name}" with ${pkg.questions.length} question(s) into your local study library?',
      confirmLabel: isDup ? 'Apply Update' : 'Import Bank',
    );
    if (!confirmed || !mounted) return;

    setState(() => _isPublishing = true);
    final appState = context.read<AppState>();
    final stats = await appState.repository.importQuestionBankTransactional(
      bank: widget.parsedPackage.bank,
      subjects: widget.parsedPackage.subjects,
      chapters: widget.parsedPackage.chapters,
      questions: widget.parsedPackage.questions,
      duplicateMode: _duplicateMode,
    );
    await appState.refreshAll();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          'Published: ${stats['inserted']} added, ${stats['updated']} updated, ${stats['flaggedForReview']} flagged for review.',
        ),
      ),
    );
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final pkg = widget.parsedPackage;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Preview Question Bank'),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          pkg.bank.name,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Bank ID: ${pkg.bank.id} • Schema v${pkg.bank.schemaVersion} • ${pkg.questions.length} Questions across ${pkg.subjects.length} Subject(s)',
                          style: const TextStyle(
                            fontSize: 12.5,
                            color: NavDeckColors.inkMuted,
                          ),
                        ),
                        if (pkg.warnings.isNotEmpty) ...[
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: NavDeckColors.amberSoft,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  'Import Warnings:',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 12.5,
                                  ),
                                ),
                                for (final w in pkg.warnings)
                                  Text('• $w', style: const TextStyle(fontSize: 12)),
                              ],
                            ),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),

                if (widget.existingDuplicateBank != null) ...[
                  const SizedBox(height: 12),
                  Card(
                    color: NavDeckColors.amberSoft,
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Row(
                            children: [
                              Icon(Icons.warning_amber_rounded, color: NavDeckColors.warmAmber),
                              SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  'Duplicate Question Bank Detected!',
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: NavDeckColors.inkDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 6),
                          const Text(
                            'This bank is already in your library. Choose how to handle existing questions and study history:',
                            style: TextStyle(fontSize: 12.5, color: NavDeckColors.inkDark),
                          ),
                          const SizedBox(height: 10),
                          DropdownButtonFormField<String>(
                            initialValue: _duplicateMode,
                            decoration: const InputDecoration(
                              labelText: 'Duplicate Handling Mode',
                            ),
                            items: const [
                              DropdownMenuItem(
                                value: 'update',
                                child: Text('Update & preserve progress (Recommended)'),
                              ),
                              DropdownMenuItem(
                                value: 'skip',
                                child: Text('Skip duplicate import'),
                              ),
                              DropdownMenuItem(
                                value: 'distinct',
                                child: Text('Import as distinct copy'),
                              ),
                            ],
                            onChanged: (v) {
                              if (v != null) setState(() => _duplicateMode = v);
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],

                const SizedBox(height: 16),
                Text(
                  'Questions Preview (${pkg.questions.length})',
                  style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 8),
                ...pkg.questions.map((q) {
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${q.subjectName} › ${q.chapterName} • Q.${q.sourceQuestionNumber} (${q.difficulty.label} • ${q.questionType.label} • ${q.marks}M)',
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w700,
                                color: NavDeckColors.mutedRose,
                              ),
                            ),
                            const SizedBox(height: 8),
                            QuestionBlockRenderer(
                              blocks: q.contentBlocks,
                              fontSize: 14.5,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              border: const Border(top: BorderSide(color: NavDeckColors.borderSubtle)),
            ),
            child: SafeArea(
              top: false,
              child: SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _isPublishing ? null : _publishPackage,
                  icon: const Icon(Icons.publish_rounded),
                  label: Text(
                    _isPublishing
                        ? 'Publishing...'
                        : 'Confirm & Publish ${pkg.questions.length} Questions',
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Detailed Question Bank Manager: view, edit, add, or remove individual questions,
/// correct chapter mappings and difficulty/type metadata.
class BankDetailManageScreen extends StatefulWidget {
  final QuestionBankModel bank;

  const BankDetailManageScreen({super.key, required this.bank});

  @override
  State<BankDetailManageScreen> createState() => _BankDetailManageScreenState();
}

class _BankDetailManageScreenState extends State<BankDetailManageScreen> {
  List<QuestionModel> _questions = [];
  bool _showOutOfSyllabusOnly = false;
  int _outOfSyllabusCount = 0;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  Future<void> _loadQuestions() async {
    setState(() => _isLoading = true);
    final repo = context.read<AppState>().repository;
    final qs = await repo.queryQuestions(
      bankId: widget.bank.id,
      includeArchived: true,
      onlyOutOfSyllabus: _showOutOfSyllabusOnly,
    );
    final oosCount = await repo.getOutOfSyllabusCount(bankId: widget.bank.id);
    if (!mounted) return;
    setState(() {
      _questions = qs;
      _outOfSyllabusCount = oosCount;
      _isLoading = false;
    });
  }

  Future<void> _openQuestionEditor({QuestionModel? existing}) async {
    final appState = context.read<AppState>();
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionEditScreen(
          bank: widget.bank,
          existingQuestion: existing,
          nextQuestionNumber: '${_questions.length + 1}',
        ),
      ),
    );
    if (!mounted) return;
    await appState.refreshAll();
    await _loadQuestions();
  }

  Future<void> _confirmMarkOutOfSyllabus(QuestionModel q) async {
    final confirmed = await NavDeckConfirmationDialog.showMarkOutOfSyllabus(context);
    if (!confirmed || !mounted) return;
    final appState = context.read<AppState>();
    await appState.setQuestionOutOfSyllabus(
      questionId: q.id,
      isOutOfSyllabus: true,
    );
    await _loadQuestions();
  }

  Future<void> _confirmRestoreQuestion(QuestionModel q) async {
    final confirmed = await NavDeckConfirmationDialog.showRestoreToLibrary(context);
    if (!confirmed || !mounted) return;
    final appState = context.read<AppState>();
    await appState.setQuestionOutOfSyllabus(
      questionId: q.id,
      isOutOfSyllabus: false,
    );
    await _loadQuestions();
  }

  Future<void> _confirmDeleteQuestion(QuestionModel q) async {
    final confirmed = await NavDeckConfirmationDialog.show(
      context,
      title: 'Remove Question Q.${q.sourceQuestionNumber}?',
      message:
          'This will permanently remove this question and its tags/round status from this bank.',
      cancelLabel: 'Cancel',
      confirmLabel: 'Remove',
      isDestructive: true,
    );
    if (confirmed && mounted) {
      final appState = context.read<AppState>();
      await appState.repository.deleteQuestion(q.id);
      await appState.refreshAll();
      await _loadQuestions();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.bank.name),
        actions: [
          FilterChip(
            visualDensity: VisualDensity.compact,
            label: Text(
              _outOfSyllabusCount > 0
                  ? 'Out of Syllabus ($_outOfSyllabusCount)'
                  : 'Out of Syllabus',
              style: const TextStyle(fontSize: 12),
            ),
            selected: _showOutOfSyllabusOnly,
            onSelected: (v) {
              setState(() => _showOutOfSyllabusOnly = v);
              _loadQuestions();
            },
          ),
          const SizedBox(width: 4),
          IconButton(
            tooltip: 'Add Question',
            onPressed: () => _openQuestionEditor(),
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _questions.isEmpty
              ? Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _showOutOfSyllabusOnly
                            ? 'No out-of-syllabus questions in this bank.'
                            : 'No questions in this bank.',
                      ),
                      const SizedBox(height: 12),
                      if (!_showOutOfSyllabusOnly)
                        FilledButton.icon(
                          onPressed: () => _openQuestionEditor(),
                          icon: const Icon(Icons.add),
                          label: const Text('Add Question'),
                        ),
                    ],
                  ),
                )
              : ListView.separated(
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
                  itemCount: _questions.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 10),
                  itemBuilder: (context, idx) {
                    final q = _questions[idx];
                    return Card(
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Text(
                                    'Q.${q.sourceQuestionNumber} • ${q.subjectName ?? ''} › ${q.chapterName ?? ''}',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      fontWeight: FontWeight.w700,
                                      color: q.isOutOfSyllabus
                                          ? NavDeckColors.inkMuted
                                          : NavDeckColors.mutedRose,
                                    ),
                                  ),
                                ),
                                IconButton(
                                  visualDensity: VisualDensity.compact,
                                  tooltip: 'Edit Question & Metadata',
                                  onPressed: () => _openQuestionEditor(existing: q),
                                  icon: const Icon(Icons.edit_outlined, size: 18),
                                ),
                                PopupMenuButton<String>(
                                  tooltip: 'More actions',
                                  icon: const Icon(
                                    Icons.more_horiz_rounded,
                                    size: 19,
                                    color: NavDeckColors.inkMuted,
                                  ),
                                  onSelected: (action) {
                                    if (action == 'edit') {
                                      _openQuestionEditor(existing: q);
                                    } else if (action == 'out_of_syllabus') {
                                      _confirmMarkOutOfSyllabus(q);
                                    } else if (action == 'restore') {
                                      _confirmRestoreQuestion(q);
                                    } else if (action == 'delete') {
                                      _confirmDeleteQuestion(q);
                                    }
                                  },
                                  itemBuilder: (_) => [
                                    const PopupMenuItem<String>(
                                      value: 'edit',
                                      height: 38,
                                      child: Row(
                                        children: [
                                          Icon(Icons.edit_outlined, size: 16),
                                          SizedBox(width: 8),
                                          Text('Edit question', style: TextStyle(fontSize: 13.5)),
                                        ],
                                      ),
                                    ),
                                    if (!q.isOutOfSyllabus)
                                      const PopupMenuItem<String>(
                                        value: 'out_of_syllabus',
                                        height: 36,
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.playlist_remove_rounded,
                                              size: 16,
                                              color: NavDeckColors.inkMuted,
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              'Mark out of syllabus',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: NavDeckColors.inkMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    else
                                      const PopupMenuItem<String>(
                                        value: 'restore',
                                        height: 36,
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.restore_rounded,
                                              size: 16,
                                              color: NavDeckColors.inkMuted,
                                            ),
                                            SizedBox(width: 8),
                                            Text(
                                              'Restore to study library',
                                              style: TextStyle(
                                                fontSize: 13,
                                                color: NavDeckColors.inkMuted,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    const PopupMenuDivider(height: 8),
                                    const PopupMenuItem<String>(
                                      value: 'delete',
                                      height: 36,
                                      child: Row(
                                        children: [
                                          Icon(
                                            Icons.delete_outline_rounded,
                                            size: 16,
                                            color: NavDeckColors.inkMuted,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            'Delete permanently',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: NavDeckColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            Text(
                              '${q.difficulty.label} • ${q.questionType.label} • ${q.marks} Marks',
                              style: const TextStyle(
                                fontSize: 11.5,
                                color: NavDeckColors.inkMuted,
                              ),
                            ),
                            if (q.needsReview) ...[
                              const SizedBox(height: 6),
                              const Text(
                                'Needs Verification',
                                style: TextStyle(
                                  fontSize: 11.5,
                                  color: NavDeckColors.inkMuted,
                                  fontStyle: FontStyle.italic,
                                ),
                              ),
                            ],
                            const SizedBox(height: 8),
                            QuestionBlockRenderer(
                              blocks: q.contentBlocks,
                              fontSize: 14.5,
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
    );
  }
}

/// Full Editor for adding or editing a question's text, LaTeX math, subject/chapter mapping,
/// difficulty, question type, and marks.
class QuestionEditScreen extends StatefulWidget {
  final QuestionBankModel bank;
  final QuestionModel? existingQuestion;
  final String nextQuestionNumber;

  const QuestionEditScreen({
    super.key,
    required this.bank,
    this.existingQuestion,
    required this.nextQuestionNumber,
  });

  @override
  State<QuestionEditScreen> createState() => _QuestionEditScreenState();
}

class _QuestionEditScreenState extends State<QuestionEditScreen> {
  late TextEditingController _qNumCtrl;
  late TextEditingController _textCtrl;
  late TextEditingController _mathCtrl;
  late TextEditingController _answerCtrl;

  String? _selectedSubjectId;
  String? _selectedChapterId;
  Difficulty _difficulty = Difficulty.medium;
  QuestionType _questionType = QuestionType.shortAnswer;
  int _marks = 2;

  @override
  void initState() {
    super.initState();
    final q = widget.existingQuestion;
    _qNumCtrl = TextEditingController(
      text: q?.sourceQuestionNumber ?? widget.nextQuestionNumber,
    );

    final mainParagraph = q?.contentBlocks
            .where((b) => b.type == 'paragraph')
            .map((b) => b.text ?? '')
            .join('\n\n') ??
        '';
    final mathFormula = q?.contentBlocks
            .where((b) => b.type == 'math')
            .map((b) => b.latex ?? '')
            .join('\n') ??
        '';
    final answerText = q?.answerBlocks
            .map((b) => b.text ?? b.latex ?? '')
            .join('\n') ??
        '';

    _textCtrl = TextEditingController(text: mainParagraph);
    _mathCtrl = TextEditingController(text: mathFormula);
    _answerCtrl = TextEditingController(text: answerText);

    final appState = context.read<AppState>();
    _selectedSubjectId = q?.subjectId ?? appState.subjects.firstOrNull?.id;
    final chaps = _selectedSubjectId != null
        ? appState.chaptersForSubject(_selectedSubjectId!)
        : appState.chapters;
    _selectedChapterId = q?.chapterId ?? chaps.firstOrNull?.id;
    _difficulty = q?.difficulty ?? Difficulty.medium;
    _questionType = q?.questionType ?? QuestionType.shortAnswer;
    _marks = q?.marks ?? 2;
  }

  @override
  void dispose() {
    _qNumCtrl.dispose();
    _textCtrl.dispose();
    _mathCtrl.dispose();
    _answerCtrl.dispose();
    super.dispose();
  }

  Future<void> _saveQuestion() async {
    if (_textCtrl.text.trim().isEmpty && _mathCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Question content cannot be empty.')),
      );
      return;
    }

    final appState = context.read<AppState>();
    final now = DateTime.now().millisecondsSinceEpoch;

    // Ensure at least one subject and chapter exist if library was empty
    String subjId = _selectedSubjectId ?? 'subj_general';
    String chapId = _selectedChapterId ?? 'chap_general';

    if (appState.subjects.isEmpty) {
      await appState.repository.upsertSubject(
        SubjectModel(
          id: subjId,
          name: 'General Subject',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }
    if (appState.chapters.isEmpty) {
      await appState.repository.upsertChapter(
        ChapterModel(
          id: chapId,
          subjectId: subjId,
          name: 'General Chapter',
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    final blocks = <ContentBlock>[];
    if (_textCtrl.text.trim().isNotEmpty) {
      blocks.add(ContentBlock.paragraph(_textCtrl.text.trim()));
    }
    if (_mathCtrl.text.trim().isNotEmpty) {
      blocks.add(ContentBlock.math(_mathCtrl.text.trim()));
    }
    // Preserve any existing options, subparts, tables, or images from existingQuestion
    if (widget.existingQuestion != null) {
      for (final b in widget.existingQuestion!.contentBlocks) {
        if (b.type != 'paragraph' && b.type != 'math') {
          blocks.add(b);
        }
      }
    }

    final answers = <ContentBlock>[];
    if (_answerCtrl.text.trim().isNotEmpty) {
      answers.add(ContentBlock.paragraph(_answerCtrl.text.trim()));
    }

    final plainText = QuestionModel.computePlainText(blocks, answers);
    final qModel = QuestionModel(
      id: widget.existingQuestion?.id ??
          '${widget.bank.id}_q_${const Uuid().v4().substring(0, 8)}',
      bankId: widget.bank.id,
      subjectId: subjId,
      chapterId: chapId,
      sourceQuestionNumber:
          _qNumCtrl.text.trim().isEmpty ? '1' : _qNumCtrl.text.trim(),
      difficulty: _difficulty,
      questionType: _questionType,
      marks: _marks,
      contentBlocks: blocks,
      answerBlocks: answers,
      assetPaths: widget.existingQuestion?.assetPaths ?? const [],
      plainTextSearch: plainText,
      contentHash: '',
      needsReview: false,
      isArchived: widget.existingQuestion?.isArchived ?? false,
      isOutOfSyllabus: widget.existingQuestion?.isOutOfSyllabus ?? false,
      outOfSyllabusAt: widget.existingQuestion?.outOfSyllabusAt,
      provenance:
          widget.existingQuestion?.provenance ?? const QuestionProvenance(),
      createdAt: widget.existingQuestion?.createdAt ?? now,
      updatedAt: now,
    );

    await appState.repository.upsertQuestion(qModel);
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final subjects = appState.subjects;
    final chapters = _selectedSubjectId != null
        ? appState.chaptersForSubject(_selectedSubjectId!)
        : appState.chapters;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.existingQuestion == null ? 'Add Question' : 'Edit Question',
        ),
        actions: [
          FilledButton(
            onPressed: _saveQuestion,
            child: const Text('Save'),
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              SizedBox(
                width: 110,
                child: TextField(
                  controller: _qNumCtrl,
                  decoration: const InputDecoration(labelText: 'Source Q#'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<Difficulty>(
                  initialValue: _difficulty,
                  decoration: const InputDecoration(labelText: 'Difficulty'),
                  items: Difficulty.values
                      .map((d) => DropdownMenuItem(value: d, child: Text(d.label)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _difficulty = v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                flex: 2,
                child: DropdownButtonFormField<QuestionType>(
                  initialValue: _questionType,
                  decoration: const InputDecoration(labelText: 'Question Type'),
                  items: QuestionType.values
                      .map((qt) =>
                          DropdownMenuItem(value: qt, child: Text(qt.label)))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _questionType = v);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: DropdownButtonFormField<int>(
                  initialValue: _marks,
                  decoration: const InputDecoration(labelText: 'Marks'),
                  items: [1, 2, 3, 4, 5]
                      .map((m) => DropdownMenuItem(value: m, child: Text('$m M')))
                      .toList(),
                  onChanged: (v) {
                    if (v != null) setState(() => _marks = v);
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (subjects.isNotEmpty)
            DropdownButtonFormField<String>(
              initialValue: subjects.any((s) => s.id == _selectedSubjectId)
                  ? _selectedSubjectId
                  : subjects.first.id,
              decoration: const InputDecoration(labelText: 'Subject'),
              items: subjects
                  .map((s) => DropdownMenuItem(value: s.id, child: Text(s.name)))
                  .toList(),
              onChanged: (val) {
                setState(() {
                  _selectedSubjectId = val;
                  final chs = val != null ? appState.chaptersForSubject(val) : <ChapterModel>[];
                  _selectedChapterId = chs.firstOrNull?.id;
                });
              },
            ),
          const SizedBox(height: 12),
          if (chapters.isNotEmpty)
            DropdownButtonFormField<String>(
              initialValue: chapters.any((c) => c.id == _selectedChapterId)
                  ? _selectedChapterId
                  : chapters.first.id,
              decoration: const InputDecoration(labelText: 'Chapter'),
              items: chapters
                  .map((c) => DropdownMenuItem(value: c.id, child: Text(c.name)))
                  .toList(),
              onChanged: (val) => setState(() => _selectedChapterId = val),
            ),
          const SizedBox(height: 16),
          TextField(
            controller: _textCtrl,
            maxLines: 5,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Question Text (supports Unicode / Hindi & inline \$...\$ LaTeX)',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _mathCtrl,
            maxLines: 2,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Optional Display Equation (LaTeX)',
              hintText: r'e.g. x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a}',
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _answerCtrl,
            maxLines: 3,
            decoration: const InputDecoration(
              labelText: 'Answer / Solution (Optional)',
              alignLabelWithHint: true,
            ),
          ),
          const SizedBox(height: 20),
          const Text(
            'Live Formatted Preview',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
          ),
          const SizedBox(height: 8),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: QuestionBlockRenderer(
                blocks: [
                  if (_textCtrl.text.trim().isNotEmpty)
                    ContentBlock.paragraph(_textCtrl.text.trim()),
                  if (_mathCtrl.text.trim().isNotEmpty)
                    ContentBlock.math(_mathCtrl.text.trim()),
                ],
              ),
            ),
          ),
          if (widget.existingQuestion != null) ...[
            const SizedBox(height: 24),
            const Divider(height: 1),
            const SizedBox(height: 12),
            const Text(
              'More actions',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: NavDeckColors.inkMuted,
              ),
            ),
            const SizedBox(height: 4),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton.icon(
                style: TextButton.styleFrom(
                  foregroundColor: NavDeckColors.inkMuted,
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                  visualDensity: VisualDensity.compact,
                ),
                onPressed: () async {
                  final existing = widget.existingQuestion!;
                  if (!existing.isOutOfSyllabus) {
                    final confirmed =
                        await NavDeckConfirmationDialog.showMarkOutOfSyllabus(context);
                    if (!confirmed || !context.mounted) return;
                    await context.read<AppState>().setQuestionOutOfSyllabus(
                          questionId: existing.id,
                          isOutOfSyllabus: true,
                        );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  } else {
                    final confirmed =
                        await NavDeckConfirmationDialog.showRestoreToLibrary(context);
                    if (!confirmed || !context.mounted) return;
                    await context.read<AppState>().setQuestionOutOfSyllabus(
                          questionId: existing.id,
                          isOutOfSyllabus: false,
                        );
                    if (!context.mounted) return;
                    Navigator.pop(context);
                  }
                },
                icon: Icon(
                  widget.existingQuestion!.isOutOfSyllabus
                      ? Icons.restore_rounded
                      : Icons.playlist_remove_rounded,
                  size: 16,
                  color: NavDeckColors.inkMuted,
                ),
                label: Text(
                  widget.existingQuestion!.isOutOfSyllabus
                      ? 'Restore to study library'
                      : 'Mark out of syllabus',
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: NavDeckColors.inkMuted,
                  ),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

/// Secondary Import Path: Standalone PDF extraction, boundary review, merge/split/edit,
/// and rendered page-crop fallback before publishing.
class PdfImportReviewScreen extends StatefulWidget {
  final String pdfFilePath;
  final String originalFileName;

  const PdfImportReviewScreen({
    super.key,
    required this.pdfFilePath,
    required this.originalFileName,
  });

  @override
  State<PdfImportReviewScreen> createState() => _PdfImportReviewScreenState();
}

class _PdfImportReviewScreenState extends State<PdfImportReviewScreen> {
  late TextEditingController _bankNameCtrl;
  late TextEditingController _subjectNameCtrl;
  late TextEditingController _chapterNameCtrl;

  List<PdfDraftQuestion> _drafts = [];
  List<String> _docWarnings = [];
  int _pageCount = 1;
  int _extractedCurrentPage = 0;
  bool _isCancelled = false;
  bool _isExtracting = true;
  bool _isPublishing = false;
  late String _bankId;

  @override
  void initState() {
    super.initState();
    _bankId = 'pdf_bank_${const Uuid().v4().substring(0, 8)}';
    _bankNameCtrl = TextEditingController(text: widget.originalFileName);
    _subjectNameCtrl = TextEditingController(text: 'Mathematics');
    _chapterNameCtrl = TextEditingController(text: 'Imported Chapter');
    _extractPdf();
  }

  @override
  void dispose() {
    _bankNameCtrl.dispose();
    _subjectNameCtrl.dispose();
    _chapterNameCtrl.dispose();
    super.dispose();
  }

  Future<void> _extractPdf() async {
    setState(() {
      _isExtracting = true;
      _isCancelled = false;
      _extractedCurrentPage = 0;
    });
    final appState = context.read<AppState>();
    final pdfService = PdfImportService(appState.packageService);

    try {
      final result = await pdfService.extractCandidateQuestions(
        widget.pdfFilePath,
        isCancelled: () => _isCancelled || !mounted,
        onProgress: (curr, total) {
          if (mounted) {
            setState(() {
              _extractedCurrentPage = curr;
              _pageCount = total;
            });
          }
        },
      );
      if (!mounted || _isCancelled) return;
      setState(() {
        _drafts = result.drafts;
        _docWarnings = result.documentWarnings;
        _pageCount = result.pageCount;
        _isExtracting = false;
      });
    } catch (e) {
      if (!mounted) return;
      if (_isCancelled) {
        try {
          final f = File(widget.pdfFilePath);
          if (await f.exists()) await f.delete();
        } catch (_) {}
        if (!mounted) return;
        Navigator.pop(context);
        return;
      }
      setState(() {
        _docWarnings = ['Could not auto-extract PDF text ($e). Added manual review card.'];
        _drafts = [
          PdfDraftQuestion(
            sourceQuestionNumber: '1',
            text: 'Enter question text or attach rendered PDF page image.',
            hasWarning: true,
            warningNote: 'PDF text extraction encountered an error.',
          ),
        ];
        _isExtracting = false;
      });
    }
  }

  void _mergeWithNext(int index) {
    if (index < 0 || index >= _drafts.length - 1) return;
    setState(() {
      final curr = _drafts[index];
      final next = _drafts.removeAt(index + 1);
      curr.text = '${curr.text.trim()}\n${next.text.trim()}';
    });
  }

  void _splitDraft(int index) {
    final curr = _drafts[index];
    final lines = curr.text.split('\n');
    if (lines.length < 2) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Add a line break where you want to split this question.'),
        ),
      );
      return;
    }
    final mid = lines.length ~/ 2;
    final firstHalf = lines.sublist(0, mid).join('\n').trim();
    final secondHalf = lines.sublist(mid).join('\n').trim();

    setState(() {
      curr.text = firstHalf;
      _drafts.insert(
        index + 1,
        PdfDraftQuestion(
          sourceQuestionNumber: '${curr.sourceQuestionNumber}b',
          text: secondHalf,
          difficulty: curr.difficulty,
          questionType: curr.questionType,
          marks: curr.marks,
          pageNumber: curr.pageNumber,
        ),
      );
    });
  }

  Future<void> _attachRenderedPageCrop(int index) async {
    final draft = _drafts[index];
    final appState = context.read<AppState>();
    final pdfService = PdfImportService(appState.packageService);

    int selectedPage = draft.pageNumber.clamp(1, _pageCount);
    double topFrac = 0.0;
    double bottomFrac = 1.0;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: const Text('Attach Rendered PDF Page Region'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Text(
                    'Select the PDF page and vertical slice to attach as a verified diagram or visual fallback for this question:',
                    style: TextStyle(fontSize: 13),
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    initialValue: selectedPage,
                    decoration: const InputDecoration(labelText: 'PDF Page Number'),
                    items: [
                      for (var pNum = 1; pNum <= _pageCount; pNum++)
                        DropdownMenuItem(value: pNum, child: Text('Page $pNum')),
                    ],
                    onChanged: (v) {
                      if (v != null) setDialogState(() => selectedPage = v);
                    },
                  ),
                  const SizedBox(height: 14),
                  Text(
                    'Vertical Crop: ${(topFrac * 100).round()}% to ${(bottomFrac * 100).round()}%',
                    style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600),
                  ),
                  RangeSlider(
                    values: RangeValues(topFrac, bottomFrac),
                    min: 0.0,
                    max: 1.0,
                    divisions: 10,
                    onChanged: (vals) {
                      if (vals.end - vals.start >= 0.1) {
                        setDialogState(() {
                          topFrac = vals.start;
                          bottomFrac = vals.end;
                        });
                      }
                    },
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancel'),
                ),
                FilledButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Render & Attach'),
                ),
              ],
            );
          },
        );
      },
    );

    if (confirmed == true && mounted) {
      final pngPath = await pdfService.renderPdfPageRegionToPng(
        pdfFilePath: widget.pdfFilePath,
        bankId: _bankId,
        pageNumber: selectedPage,
        topFraction: topFrac,
        bottomFraction: bottomFrac,
      );
      if (pngPath != null && mounted) {
        setState(() {
          draft.attachedImagePath = pngPath;
          draft.hasWarning = false;
        });
      }
    }
  }

  Future<void> _publishReviewedPdfQuestions() async {
    final validDrafts = _drafts
        .where((d) =>
            d.text.trim().isNotEmpty ||
            (d.attachedImagePath != null && d.attachedImagePath!.isNotEmpty))
        .toList();

    if (validDrafts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('No valid questions to publish.')),
      );
      return;
    }

    final confirmed = await NavDeckConfirmationDialog.show(
      context,
      title: 'Publish PDF Question Bank?',
      message:
          'Save ${validDrafts.length} reviewed question(s) from "${widget.originalFileName}" into your local study library?',
      confirmLabel: 'Publish',
    );
    if (!confirmed || !mounted) return;

    setState(() => _isPublishing = true);
    final now = DateTime.now().millisecondsSinceEpoch;
    final subjName = _subjectNameCtrl.text.trim().isEmpty
        ? 'General'
        : _subjectNameCtrl.text.trim();
    final chapName = _chapterNameCtrl.text.trim().isEmpty
        ? 'Imported PDF Chapter'
        : _chapterNameCtrl.text.trim();
    final bankName = _bankNameCtrl.text.trim().isEmpty
        ? widget.originalFileName
        : _bankNameCtrl.text.trim();

    final subjId = 'subj_${subjName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';
    final chapId =
        'chap_${subjId}_${chapName.toLowerCase().replaceAll(RegExp(r'[^a-z0-9]+'), '_')}';

    final subj = SubjectModel(
      id: subjId,
      name: subjName,
      createdAt: now,
      updatedAt: now,
    );
    final chap = ChapterModel(
      id: chapId,
      subjectId: subjId,
      name: chapName,
      createdAt: now,
      updatedAt: now,
    );

    final questions = <QuestionModel>[];
    for (var i = 0; i < validDrafts.length; i++) {
      final d = validDrafts[i];
      final blocks = <ContentBlock>[];
      if (d.text.trim().isNotEmpty) {
        blocks.add(ContentBlock.paragraph(d.text.trim()));
      }
      final assets = <String>[];
      if (d.attachedImagePath != null) {
        blocks.add(
          ContentBlock.image(
            d.attachedImagePath!,
            caption: 'Source PDF Page ${d.pageNumber}',
          ),
        );
        assets.add(d.attachedImagePath!);
      }
      final plainText = QuestionModel.computePlainText(blocks, const []);
      questions.add(
        QuestionModel(
          id: '${_bankId}_q${i + 1}',
          bankId: _bankId,
          subjectId: subjId,
          chapterId: chapId,
          sourceQuestionNumber: d.sourceQuestionNumber,
          difficulty: d.difficulty,
          questionType: d.questionType,
          marks: d.marks,
          contentBlocks: blocks,
          assetPaths: assets,
          plainTextSearch: plainText,
          contentHash: '',
          hasExtractionWarning: d.hasWarning,
          extractionWarningNote: d.warningNote,
          createdAt: now,
          updatedAt: now,
        ),
      );
    }

    final bank = QuestionBankModel(
      id: _bankId,
      name: bankName,
      sourceType: 'pdf_import',
      sourcePdfPath: widget.pdfFilePath,
      importWarnings: _docWarnings,
      createdAt: now,
      updatedAt: now,
    );

    final appState = context.read<AppState>();
    await appState.repository.importQuestionBankTransactional(
      bank: bank,
      subjects: [subj],
      chapters: [chap],
      questions: questions,
      duplicateMode: 'update',
    );
    await appState.refreshAll();
    if (!mounted) return;
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review PDF Import'),
      ),
      body: _isExtracting
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const CircularProgressIndicator(),
                    const SizedBox(height: 16),
                    Text(
                      _extractedCurrentPage > 0
                          ? 'Extracting page $_extractedCurrentPage of $_pageCount...'
                          : 'Opening PDF & analyzing pages...',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 12),
                    OutlinedButton.icon(
                      onPressed: () => setState(() => _isCancelled = true),
                      icon: const Icon(Icons.cancel_outlined, size: 18),
                      label: const Text('Cancel Import Safely'),
                    ),
                  ],
                ),
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
                    children: [
                      // Target Bank, Subject & Chapter Assignment
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                '1. Assign Bank, Subject & Chapter',
                                style: TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 15,
                                ),
                              ),
                              const SizedBox(height: 10),
                              TextField(
                                controller: _bankNameCtrl,
                                decoration: const InputDecoration(
                                  labelText: 'Question Bank Title',
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: [
                                  Expanded(
                                    child: TextField(
                                      controller: _subjectNameCtrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Subject Name',
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  Expanded(
                                    child: TextField(
                                      controller: _chapterNameCtrl,
                                      decoration: const InputDecoration(
                                        labelText: 'Chapter Name',
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),

                      if (_docWarnings.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: NavDeckColors.amberSoft,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'PDF Extraction Notices:',
                                style: TextStyle(fontWeight: FontWeight.w700),
                              ),
                              for (final w in _docWarnings)
                                Text('• $w', style: const TextStyle(fontSize: 12.5)),
                            ],
                          ),
                        ),
                      ],

                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            '2. Detected Questions (${_drafts.length})',
                            style: const TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: () {
                              setState(() {
                                _drafts.add(
                                  PdfDraftQuestion(
                                    sourceQuestionNumber: '${_drafts.length + 1}',
                                    text: '',
                                  ),
                                );
                              });
                            },
                            icon: const Icon(Icons.add_rounded, size: 18),
                            label: const Text('Add Blank'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),

                      for (var i = 0; i < _drafts.length; i++)
                        _buildDraftEditorCard(i),
                    ],
                  ),
                ),

                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardTheme.color,
                    border: const Border(
                      top: BorderSide(color: NavDeckColors.borderSubtle),
                    ),
                  ),
                  child: SafeArea(
                    top: false,
                    child: SizedBox(
                      width: double.infinity,
                      child: FilledButton.icon(
                        onPressed:
                            _isPublishing ? null : _publishReviewedPdfQuestions,
                        icon: const Icon(Icons.check_circle_outline_rounded),
                        label: Text(
                          _isPublishing
                              ? 'Publishing...'
                              : 'Confirm & Publish ${_drafts.length} Questions',
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _buildDraftEditorCard(int index) {
    final draft = _drafts[index];
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: NavDeckColors.roseSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Q.${draft.sourceQuestionNumber} (Page ${draft.pageNumber})',
                      style: const TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.5,
                        color: NavDeckColors.mutedRose,
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (index < _drafts.length - 1)
                    TextButton.icon(
                      onPressed: () => _mergeWithNext(index),
                      icon: const Icon(Icons.merge_type_rounded, size: 16),
                      label: const Text('Merge Next', style: TextStyle(fontSize: 12)),
                    ),
                  TextButton.icon(
                    onPressed: () => _splitDraft(index),
                    icon: const Icon(Icons.call_split_rounded, size: 16),
                    label: const Text('Split', style: TextStyle(fontSize: 12)),
                  ),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    onPressed: () => setState(() => _drafts.removeAt(index)),
                    icon: const Icon(Icons.delete_outline_rounded, size: 18),
                  ),
                ],
              ),
              if (draft.hasWarning && draft.warningNote != null) ...[
                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: NavDeckColors.amberSoft,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.warning_amber_rounded,
                        size: 16,
                        color: NavDeckColors.warmAmber,
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          draft.warningNote!,
                          style: const TextStyle(fontSize: 12),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 10),
              TextFormField(
                key: ValueKey('draft_${index}_${draft.sourceQuestionNumber}'),
                initialValue: draft.text,
                maxLines: 3,
                onChanged: (v) => draft.text = v,
                decoration: const InputDecoration(
                  labelText: 'Extracted Question Text (Editable)',
                ),
              ),
              const SizedBox(height: 10),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  DropdownButton<Difficulty>(
                    value: draft.difficulty,
                    underline: const SizedBox.shrink(),
                    items: Difficulty.values
                        .map((d) =>
                            DropdownMenuItem(value: d, child: Text(d.label)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => draft.difficulty = v);
                    },
                  ),
                  DropdownButton<QuestionType>(
                    value: draft.questionType,
                    underline: const SizedBox.shrink(),
                    items: QuestionType.values
                        .map((qt) =>
                            DropdownMenuItem(value: qt, child: Text(qt.label)))
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => draft.questionType = v);
                    },
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _attachRenderedPageCrop(index),
                    icon: const Icon(Icons.crop_original_rounded, size: 16),
                    label: Text(
                      draft.attachedImagePath == null
                          ? 'Attach Page Diagram / Crop'
                          : 'Change Page Crop',
                      style: const TextStyle(fontSize: 12),
                    ),
                  ),
                ],
              ),
              if (draft.attachedImagePath != null) ...[
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.file(
                    File(draft.attachedImagePath!),
                    height: 120,
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
