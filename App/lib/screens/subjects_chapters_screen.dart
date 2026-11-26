import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import '../widgets/question_block_renderer.dart';
import '../widgets/tulip_motif.dart';
import 'my_lists_screen.dart';
import 'question_viewer_screen.dart';

class SubjectsChaptersScreen extends StatefulWidget {
  const SubjectsChaptersScreen({super.key});

  @override
  State<SubjectsChaptersScreen> createState() => _SubjectsChaptersScreenState();
}

class _SubjectsChaptersScreenState extends State<SubjectsChaptersScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _showArchived = false;
  List<SubjectModel> _allSubjects = [];
  List<ChapterModel> _allChapters = [];
  final Map<String, Map<String, int>> _chapterCounts = {};
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Watch AppState so imports, edits, or study progress changes on other tabs
    // automatically refresh Subjects & Chapters inside the IndexedStack.
    context.watch<AppState>();
    _loadData();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadData() async {
    setState(() => _isLoading = true);
    final appState = context.read<AppState>();
    final subjs = await appState.repository.getSubjects(includeArchived: _showArchived);
    final chaps = await appState.repository.getChapters(includeArchived: _showArchived);
    final countsMap = await appState.repository.getAllChapterCounts();

    if (!mounted) return;
    setState(() {
      _allSubjects = subjs;
      _allChapters = chaps;
      _chapterCounts
        ..clear()
        ..addAll(countsMap);
      _isLoading = false;
    });
  }

  Future<void> _showAddOrEditSubjectDialog({SubjectModel? existing}) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');
    String selectedColor = existing?.colorHex ?? '#D98A9C';
    const colors = ['#D98A9C', '#887BB0', '#5D9482', '#5B86B0', '#C88A4B'];

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (ctx, setDialogState) {
            return AlertDialog(
              title: Text(existing == null ? 'New Subject' : 'Edit Subject'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  TextField(
                    controller: nameCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Subject Name',
                      hintText: 'e.g. Mathematics',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: descCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Description (Optional)',
                    ),
                  ),
                  const SizedBox(height: 14),
                  const Text(
                    'Accent Color',
                    style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: colors.map((hex) {
                      final isSel = selectedColor == hex;
                      return GestureDetector(
                        onTap: () => setDialogState(() => selectedColor = hex),
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            color: NavDeckColors.fromHex(hex),
                            shape: BoxShape.circle,
                            border: isSel
                                ? Border.all(color: NavDeckColors.inkDark, width: 2.5)
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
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
            );
          },
        );
      },
    );

    if (saved == true && mounted) {
      final now = DateTime.now().millisecondsSinceEpoch;
      final appState = context.read<AppState>();
      final model = SubjectModel(
        id: existing?.id ?? 'subj_${const Uuid().v4().substring(0, 8)}',
        name: nameCtrl.text.trim(),
        description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
        colorHex: selectedColor,
        sortOrder: existing?.sortOrder ?? _allSubjects.length,
        isArchived: existing?.isArchived ?? false,
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );
      await appState.repository.upsertSubject(model);
      await appState.refreshAll();
      await _loadData();
    }
  }

  Future<void> _showAddOrEditChapterDialog({
    required SubjectModel subject,
    ChapterModel? existing,
  }) async {
    final nameCtrl = TextEditingController(text: existing?.name ?? '');
    final descCtrl = TextEditingController(text: existing?.description ?? '');

    final saved = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text(existing == null
              ? 'Add Chapter to ${subject.name}'
              : 'Edit Chapter'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameCtrl,
                decoration: const InputDecoration(
                  labelText: 'Chapter Name',
                  hintText: 'e.g. Quadratic Equations',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                decoration: const InputDecoration(
                  labelText: 'Notes / Syllabus Topic (Optional)',
                ),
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
        );
      },
    );

    if (saved == true && mounted) {
      final now = DateTime.now().millisecondsSinceEpoch;
      final appState = context.read<AppState>();
      final existingChaps =
          _allChapters.where((c) => c.subjectId == subject.id).length;
      final model = ChapterModel(
        id: existing?.id ?? 'chap_${const Uuid().v4().substring(0, 8)}',
        subjectId: subject.id,
        name: nameCtrl.text.trim(),
        description: descCtrl.text.trim().isEmpty ? null : descCtrl.text.trim(),
        sortOrder: existing?.sortOrder ?? existingChaps,
        isArchived: existing?.isArchived ?? false,
        activeRound: existing?.activeRound ?? 1,
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      );
      await appState.repository.upsertChapter(model);
      await appState.refreshAll();
      await _loadData();
    }
  }

  Future<void> _confirmSubjectArchiveOrDelete(SubjectModel subject) async {
    final appState = context.read<AppState>();
    final impact = await appState.repository.getSubjectImpactCounts(subject.id);
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Manage "${subject.name}"'),
          content: Text(
            'This subject contains:\n'
            '• ${impact['chapters']} chapter(s)\n'
            '• ${impact['questions']} question(s)\n'
            '• ${impact['solvedRecords']} solved history record(s)\n\n'
            'Archiving safely hides this subject without destroying your study history. Permanent deletion removes all associated chapters and questions.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            OutlinedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                await appState.repository.archiveSubject(
                  subject.id,
                  archive: !subject.isArchived,
                );
                await appState.refreshAll();
                await _loadData();
              },
              child: Text(subject.isArchived ? 'Unarchive' : 'Archive Safely'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
              onPressed: () async {
                Navigator.pop(ctx);
                await appState.repository.deleteSubjectPermanently(subject.id);
                await appState.refreshAll();
                await _loadData();
              },
              child: const Text('Delete Permanently'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _confirmChapterArchiveOrDelete(ChapterModel chapter) async {
    final appState = context.read<AppState>();
    final impact = await appState.repository.getChapterImpactCounts(chapter.id);
    if (!mounted) return;

    showDialog(
      context: context,
      builder: (ctx) {
        return AlertDialog(
          title: Text('Manage "${chapter.name}"'),
          content: Text(
            'This chapter contains:\n'
            '• ${impact['questions']} question(s)\n'
            '• ${impact['solvedRecords']} solved round record(s)\n\n'
            'Prefer archiving to keep your past round history safe.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('Cancel'),
            ),
            OutlinedButton(
              onPressed: () async {
                Navigator.pop(ctx);
                await appState.repository.archiveChapter(
                  chapter.id,
                  archive: !chapter.isArchived,
                );
                await appState.refreshAll();
                await _loadData();
              },
              child: Text(chapter.isArchived ? 'Unarchive' : 'Archive Safely'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Colors.red.shade700),
              onPressed: () async {
                Navigator.pop(ctx);
                await appState.repository.deleteChapterPermanently(chapter.id);
                await appState.refreshAll();
                await _loadData();
              },
              child: const Text('Delete Permanently'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _moveChapter(
      SubjectModel subject, List<ChapterModel> chList, int index, int delta) async {
    final newIdx = index + delta;
    if (newIdx < 0 || newIdx >= chList.length) return;
    final ids = chList.map((c) => c.id).toList();
    final item = ids.removeAt(index);
    ids.insert(newIdx, item);
    final appState = context.read<AppState>();
    await appState.repository.reorderChapters(subject.id, ids);
    await appState.refreshAll();
    await _loadData();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final q = _searchController.text.trim().toLowerCase();
    final diffFilter = appState.selectedDifficultyFilter;
    final filteredSubjects = _allSubjects.where((s) {
      if (q.isEmpty) return true;
      if (s.name.toLowerCase().contains(q)) return true;
      return _allChapters.any(
        (c) => c.subjectId == s.id && c.name.toLowerCase().contains(q),
      );
    }).toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subjects & Chapters'),
        actions: [
          FilterChip(
            label: const Text('Archived'),
            selected: _showArchived,
            onSelected: (v) {
              setState(() => _showArchived = v);
              _loadData();
            },
          ),
          const SizedBox(width: 8),
          IconButton(
            tooltip: 'Add Subject',
            onPressed: () => _showAddOrEditSubjectDialog(),
            icon: const Icon(Icons.add_circle_outline_rounded),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search subjects or chapters...',
                prefixIcon: const Icon(Icons.search_rounded),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () => setState(() => _searchController.clear()),
                        icon: const Icon(Icons.close_rounded),
                      )
                    : null,
              ),
            ),
          ),
          // Difficulty Filter Bar
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            child: Row(
              children: [
                FilterChip(
                  label: const Text('All Difficulties'),
                  selected: diffFilter == null,
                  onSelected: (_) => appState.setSelectedDifficultyFilter(null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.sageGreen),
                  label: const Text('Easy'),
                  selected: diffFilter == Difficulty.easy,
                  onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.easy : null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.warmAmber),
                  label: const Text('Medium'),
                  selected: diffFilter == Difficulty.medium,
                  onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.medium : null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.mutedRose),
                  label: const Text('Hard'),
                  selected: diffFilter == Difficulty.hard,
                  onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.hard : null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.lavender),
                  label: const Text('Challenge (Extreme)'),
                  selected: diffFilter == Difficulty.challenge,
                  onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.challenge : null),
                ),
              ],
            ),
          ),
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredSubjects.isEmpty
                    ? Center(
                        child: Padding(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const TulipBotanicalAccent(
                                width: 68,
                                height: 64,
                              ),
                              const SizedBox(height: 12),
                              const Text(
                                'No subjects found.',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Create a subject manually or import a question bank package.',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: NavDeckColors.inkMuted),
                              ),
                              const SizedBox(height: 16),
                              FilledButton.icon(
                                onPressed: () => _showAddOrEditSubjectDialog(),
                                icon: const Icon(Icons.add_rounded),
                                label: const Text('Create Subject'),
                              ),
                            ],
                          ),
                        ),
                      )
                    : ListView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                        itemCount: filteredSubjects.length,
                        itemBuilder: (context, idx) {
                          final subj = filteredSubjects[idx];
                          final chList = _allChapters
                              .where((c) =>
                                  c.subjectId == subj.id &&
                                  (q.isEmpty ||
                                      subj.name.toLowerCase().contains(q) ||
                                      c.name.toLowerCase().contains(q)))
                              .toList();

                          return Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Card(
                              child: ExpansionTile(
                                initiallyExpanded: idx == 0 || q.isNotEmpty,
                                shape: const Border(),
                                collapsedShape: const Border(),
                                leading: SubjectTulipIcon(
                                  subjectName: subj.name,
                                  colorHex: subj.colorHex,
                                  size: 38,
                                ),
                                title: Row(
                                  children: [
                                    Expanded(
                                      child: Text(
                                        subj.name,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w800,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    if (subj.isArchived)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 6, vertical: 2),
                                        decoration: BoxDecoration(
                                          color: NavDeckColors.amberSoft,
                                          borderRadius: BorderRadius.circular(6),
                                        ),
                                        child: const Text(
                                          'Archived',
                                          style: TextStyle(fontSize: 10),
                                        ),
                                      ),
                                  ],
                                ),
                                subtitle: Text(
                                  '${chList.length} chapters • Tap to browse or manage',
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: NavDeckColors.inkMuted,
                                  ),
                                ),
                                trailing: PopupMenuButton<String>(
                                  onSelected: (action) {
                                    if (action == 'add_chapter') {
                                      _showAddOrEditChapterDialog(subject: subj);
                                    } else if (action == 'edit') {
                                      _showAddOrEditSubjectDialog(existing: subj);
                                    } else if (action == 'lists') {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => MyListsScreen(
                                            initialSubjectId: subj.id,
                                          ),
                                        ),
                                      );
                                    } else if (action == 'delete') {
                                      _confirmSubjectArchiveOrDelete(subj);
                                    }
                                  },
                                  itemBuilder: (_) => const [
                                    PopupMenuItem(
                                      value: 'add_chapter',
                                      child: Text('Add Chapter'),
                                    ),
                                    PopupMenuItem(
                                      value: 'lists',
                                      child: Text('Subject Doubts / Revision / Solved'),
                                    ),
                                    PopupMenuItem(
                                      value: 'edit',
                                      child: Text('Rename / Edit Subject'),
                                    ),
                                    PopupMenuItem(
                                      value: 'delete',
                                      child: Text('Archive or Delete Subject'),
                                    ),
                                  ],
                                ),
                                children: [
                                  if (chList.isEmpty)
                                    Padding(
                                      padding: const EdgeInsets.all(14),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            'No chapters in this subject yet.',
                                            style: TextStyle(
                                              fontSize: 13,
                                              color: NavDeckColors.inkMuted,
                                            ),
                                          ),
                                          TextButton.icon(
                                            onPressed: () =>
                                                _showAddOrEditChapterDialog(
                                                    subject: subj),
                                            icon: const Icon(Icons.add, size: 16),
                                            label: const Text('Add Chapter'),
                                          ),
                                        ],
                                      ),
                                    )
                                  else
                                    for (var cIdx = 0;
                                        cIdx < chList.length;
                                        cIdx++) ...[
                                      const Divider(height: 1),
                                      _buildChapterTile(
                                          subj, chList, cIdx),
                                    ],
                                ],
                              ),
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildChapterTile(
    SubjectModel subject,
    List<ChapterModel> chList,
    int cIdx,
  ) {
    final ch = chList[cIdx];
    final appState = context.read<AppState>();
    final diffFilter = appState.selectedDifficultyFilter;
    final counts = _chapterCounts[ch.id] ?? {};
    final total = counts['totalQuestions'] ?? 0;
    final solved = counts['solvedInCurrentRound'] ?? 0;
    final doubts = counts['doubts'] ?? 0;
    final diffCount = diffFilter != null ? appState.questionCountForChapter(ch.id, diffFilter) : 0;

    return ListTile(
      contentPadding: const EdgeInsets.fromLTRB(20, 6, 12, 6),
      title: Text(
        ch.name,
        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Wrap(
          spacing: 8,
          runSpacing: 4,
          children: [
            Text(
              '$solved / $total Solved (Round ${ch.activeRound})',
              style: const TextStyle(fontSize: 12, color: NavDeckColors.sageGreen, fontWeight: FontWeight.w600),
            ),
            if (diffFilter != null)
              Text(
                '• $diffCount ${diffFilter.label} Qs',
                style: const TextStyle(fontSize: 12, color: NavDeckColors.warmAmber, fontWeight: FontWeight.w700),
              ),
            if (doubts > 0)
              Text(
                '• $doubts Doubts',
                style: const TextStyle(fontSize: 12, color: NavDeckColors.mutedRose, fontWeight: FontWeight.w600),
              ),
          ],
        ),
      ),
      onTap: () async {
        await Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChapterDetailScreen(
              subject: subject,
              chapter: ch,
              initialDifficulty: diffFilter,
            ),
          ),
        );
        await _loadData();
      },
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (cIdx > 0)
            IconButton(
              visualDensity: VisualDensity.compact,
              tooltip: 'Move Up',
              onPressed: () => _moveChapter(subject, chList, cIdx, -1),
              icon: const Icon(Icons.keyboard_arrow_up_rounded, size: 18),
            ),
          if (cIdx < chList.length - 1)
            IconButton(
              visualDensity: VisualDensity.compact,
              tooltip: 'Move Down',
              onPressed: () => _moveChapter(subject, chList, cIdx, 1),
              icon: const Icon(Icons.keyboard_arrow_down_rounded, size: 18),
            ),
          PopupMenuButton<String>(
            onSelected: (action) {
              if (action == 'edit') {
                _showAddOrEditChapterDialog(subject: subject, existing: ch);
              } else if (action == 'lists') {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => MyListsScreen(
                      initialSubjectId: subject.id,
                      initialChapterId: ch.id,
                    ),
                  ),
                );
              } else if (action == 'delete') {
                _confirmChapterArchiveOrDelete(ch);
              }
            },
            itemBuilder: (_) => const [
              PopupMenuItem(
                value: 'lists',
                child: Text('Chapter Doubts / Revision / Solved'),
              ),
              PopupMenuItem(
                value: 'edit',
                child: Text('Rename Chapter'),
              ),
              PopupMenuItem(
                value: 'delete',
                child: Text('Archive or Delete Chapter'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class ChapterDetailScreen extends StatefulWidget {
  final SubjectModel subject;
  final ChapterModel chapter;
  final Difficulty? initialDifficulty;

  const ChapterDetailScreen({
    super.key,
    required this.subject,
    required this.chapter,
    this.initialDifficulty,
  });

  @override
  State<ChapterDetailScreen> createState() => _ChapterDetailScreenState();
}

class _ChapterDetailScreenState extends State<ChapterDetailScreen> {
  List<QuestionModel> _questions = [];
  Map<String, int> _counts = {};
  ChapterModel? _liveChapter;
  Difficulty? _selectedDifficulty;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _liveChapter = widget.chapter;
    _selectedDifficulty = widget.initialDifficulty;
    _loadChapterQuestions();
  }

  Future<void> _loadChapterQuestions() async {
    setState(() => _isLoading = true);
    final repo = context.read<AppState>().repository;
    final ch = await repo.getChapterById(widget.chapter.id);
    final qs = await repo.queryQuestions(
      listType: 'all',
      filter: ContextFilter(
        subjectId: widget.subject.id,
        chapterId: widget.chapter.id,
      ),
    );
    final counts = await repo.getDashboardCounts(
      subjectId: widget.subject.id,
      chapterId: widget.chapter.id,
    );

    if (!mounted) return;
    setState(() {
      _liveChapter = ch ?? widget.chapter;
      _questions = qs;
      _counts = counts;
      _isLoading = false;
    });
  }

  Future<void> _startChapterPractice({
    required bool unsolvedOnly,
    Difficulty? difficulty,
  }) async {
    final appState = context.read<AppState>();
    final targetDiff = difficulty ?? _selectedDifficulty;
    final cfg = PracticeFilterConfig(
      subjectIds: [widget.subject.id],
      chapterIds: [widget.chapter.id],
      difficulties: targetDiff != null ? [targetDiff] : [],
      unsolvedOnly: unsolvedOnly,
      randomize: true,
    );
    final matches = await appState.repository.getMatchingQuestionsForPractice(cfg);
    if (matches.isEmpty) {
      if (!mounted) return;
      _promptFreshRoundDialog();
      return;
    }

    final diffTitle = targetDiff != null ? ' (${targetDiff.label})' : '';
    final session = await appState.startNewSession(
      config: cfg,
      title: '${widget.chapter.name}$diffTitle',
    );
    if (!mounted) return;
    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionViewerScreen(
          session: session,
          title: session.title,
        ),
      ),
    );
    await _loadChapterQuestions();
  }

  void _promptFreshRoundDialog() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('All Questions Solved in This Round!'),
        content: Text(
          'Every question in "${widget.chapter.name}" has been marked Solved for Round ${_liveChapter?.activeRound ?? 1}.\n\nWould you like to start a Fresh Round (Round ${(_liveChapter?.activeRound ?? 1) + 1}) with a new randomized order? Your previous round history and tags remain preserved.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          OutlinedButton(
            onPressed: () {
              Navigator.pop(ctx);
              _startChapterPractice(unsolvedOnly: false);
            },
            child: const Text('Review Solved'),
          ),
          FilledButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final appState = context.read<AppState>();
              await appState.repository.startFreshRoundForChapters([widget.chapter.id]);
              await appState.refreshAll();
              await _loadChapterQuestions();
              await _startChapterPractice(unsolvedOnly: true);
            },
            child: const Text('Start Fresh Round'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final total = _counts['totalQuestions'] ?? 0;
    final solved = _counts['solvedInCurrentRound'] ?? 0;
    final doubts = _counts['doubts'] ?? 0;
    final revision = _counts['revision'] ?? 0;
    final bookmarks = _counts['bookmarks'] ?? 0;

    final easyCount = _questions.where((q) => q.difficulty == Difficulty.easy).length;
    final medCount = _questions.where((q) => q.difficulty == Difficulty.medium).length;
    final hardCount = _questions.where((q) => q.difficulty == Difficulty.hard).length;
    final challCount = _questions.where((q) => q.difficulty == Difficulty.challenge).length;

    final displayedQuestions = _selectedDifficulty == null
        ? _questions
        : _questions.where((q) => q.difficulty == _selectedDifficulty).toList();

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.chapter.name,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
            ),
            Text(
              '${widget.subject.name} • Round ${_liveChapter?.activeRound ?? 1}',
              style: const TextStyle(fontSize: 12, color: NavDeckColors.inkMuted),
            ),
          ],
        ),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 28),
              children: [
                // Chapter Progress & Quick Lists Card
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'Round ${_liveChapter?.activeRound ?? 1} Progress',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 15,
                              ),
                            ),
                            Text(
                              '$solved / $total Solved',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: NavDeckColors.sageGreen,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(
                            value: total == 0 ? 0 : solved / total,
                            minHeight: 8,
                            backgroundColor: NavDeckColors.borderSubtle,
                            valueColor: const AlwaysStoppedAnimation<Color>(
                              NavDeckColors.sageGreen,
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        // Chapter Context List Shortcuts
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            ActionChip(
                              avatar: const Icon(Icons.help_outline_rounded, size: 16, color: NavDeckColors.mutedRose),
                              label: Text('Doubts ($doubts)'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyListsScreen(
                                      initialTabIndex: 0,
                                      initialSubjectId: widget.subject.id,
                                      initialChapterId: widget.chapter.id,
                                    ),
                                  ),
                                ).then((_) => _loadChapterQuestions());
                              },
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.history_edu_rounded, size: 16, color: NavDeckColors.warmAmber),
                              label: Text('Revision ($revision)'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyListsScreen(
                                      initialTabIndex: 1,
                                      initialSubjectId: widget.subject.id,
                                      initialChapterId: widget.chapter.id,
                                    ),
                                  ),
                                ).then((_) => _loadChapterQuestions());
                              },
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.bookmark_border_rounded, size: 16, color: NavDeckColors.lavender),
                              label: Text('Bookmarks ($bookmarks)'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyListsScreen(
                                      initialTabIndex: 2,
                                      initialSubjectId: widget.subject.id,
                                      initialChapterId: widget.chapter.id,
                                    ),
                                  ),
                                ).then((_) => _loadChapterQuestions());
                              },
                            ),
                            ActionChip(
                              avatar: const Icon(Icons.check_circle_outline_rounded, size: 16, color: NavDeckColors.sageGreen),
                              label: Text('Solved ($solved)'),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => MyListsScreen(
                                      initialTabIndex: 3,
                                      initialSubjectId: widget.subject.id,
                                      initialChapterId: widget.chapter.id,
                                    ),
                                  ),
                                ).then((_) => _loadChapterQuestions());
                              },
                            ),
                          ],
                        ),
                        const SizedBox(height: 14),
                        Row(
                          children: [
                            Expanded(
                              child: FilledButton.icon(
                                onPressed: displayedQuestions.isEmpty
                                    ? null
                                    : () => _startChapterPractice(
                                          unsolvedOnly: true,
                                          difficulty: _selectedDifficulty,
                                        ),
                                icon: const Icon(Icons.play_arrow_rounded),
                                label: Text(
                                  _selectedDifficulty == null
                                      ? 'Practice Unsolved'
                                      : 'Practice ${_selectedDifficulty!.label} (${displayedQuestions.length})',
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            OutlinedButton(
                              onPressed: _questions.isEmpty
                                  ? null
                                  : _promptFreshRoundDialog,
                              child: const Text('Fresh Round'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 12),

                // Difficulty Filter Card inside Chapter
                Card(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.tune_rounded, size: 18, color: NavDeckColors.mutedRose),
                            const SizedBox(width: 8),
                            const Text(
                              'Filter Questions by Difficulty',
                              style: TextStyle(fontWeight: FontWeight.w800, fontSize: 14),
                            ),
                            const Spacer(),
                            if (_selectedDifficulty != null)
                              TextButton(
                                onPressed: () => setState(() => _selectedDifficulty = null),
                                style: TextButton.styleFrom(
                                  padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                  minimumSize: Size.zero,
                                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                ),
                                child: const Text('Show All', style: TextStyle(fontSize: 12)),
                              ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: [
                              FilterChip(
                                label: Text('All (${_questions.length})'),
                                selected: _selectedDifficulty == null,
                                onSelected: (_) => setState(() => _selectedDifficulty = null),
                              ),
                              const SizedBox(width: 8),
                              FilterChip(
                                avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.sageGreen),
                                label: Text('Easy ($easyCount)'),
                                selected: _selectedDifficulty == Difficulty.easy,
                                onSelected: (sel) => setState(() => _selectedDifficulty = sel ? Difficulty.easy : null),
                              ),
                              const SizedBox(width: 8),
                              FilterChip(
                                avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.warmAmber),
                                label: Text('Medium ($medCount)'),
                                selected: _selectedDifficulty == Difficulty.medium,
                                onSelected: (sel) => setState(() => _selectedDifficulty = sel ? Difficulty.medium : null),
                              ),
                              const SizedBox(width: 8),
                              FilterChip(
                                avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.mutedRose),
                                label: Text('Hard ($hardCount)'),
                                selected: _selectedDifficulty == Difficulty.hard,
                                onSelected: (sel) => setState(() => _selectedDifficulty = sel ? Difficulty.hard : null),
                              ),
                              const SizedBox(width: 8),
                              FilterChip(
                                avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.lavender),
                                label: Text('Challenge / Extreme ($challCount)'),
                                selected: _selectedDifficulty == Difficulty.challenge,
                                onSelected: (sel) => setState(() => _selectedDifficulty = sel ? Difficulty.challenge : null),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      _selectedDifficulty == null
                          ? 'Chapter Questions (${displayedQuestions.length})'
                          : '${_selectedDifficulty!.label} Questions (${displayedQuestions.length})',
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                    ),
                    if (_selectedDifficulty != null)
                      Text(
                        'Filtered from ${_questions.length}',
                        style: const TextStyle(fontSize: 12, color: NavDeckColors.inkMuted),
                      ),
                  ],
                ),
                const SizedBox(height: 10),
                if (displayedQuestions.isEmpty)
                  Padding(
                    padding: const EdgeInsets.all(24),
                    child: Center(
                      child: Text(
                        'No ${_selectedDifficulty?.label ?? ''} questions found in this chapter.',
                        style: const TextStyle(color: NavDeckColors.inkMuted),
                      ),
                    ),
                  )
                else
                  ...displayedQuestions.asMap().entries.map((entry) {
                    final idx = entry.key;
                    final q = entry.value;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(18),
                          onTap: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => QuestionViewerScreen(
                                  staticQuestions: displayedQuestions,
                                  initialIndex: idx,
                                  title: widget.chapter.name,
                                ),
                              ),
                            );
                            await _loadChapterQuestions();
                          },
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    'Q.${q.sourceQuestionNumber} • ${q.difficulty.label} • ${q.questionType.label} (${q.marks}M)',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w700,
                                      color: NavDeckColors.mutedRose,
                                    ),
                                  ),
                                  if (q.isSolvedInActiveRound)
                                    const Icon(
                                      Icons.check_circle_rounded,
                                      size: 18,
                                      color: NavDeckColors.sageGreen,
                                    ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              MathTextParagraph(
                                text: q.contentBlocks.firstOrNull?.text ??
                                    q.contentBlocks.firstOrNull?.latex ??
                                    q.plainTextSearch,
                                fontSize: 14.5,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  );
                }),
              ],
            ),
    );
  }
}
