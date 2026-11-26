import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import '../widgets/question_block_renderer.dart';
import '../widgets/tulip_motif.dart';
import 'question_viewer_screen.dart';

class MyListsScreen extends StatefulWidget {
  final int initialTabIndex;
  final String? initialSubjectId;
  final String? initialChapterId;

  const MyListsScreen({
    super.key,
    this.initialTabIndex = 0,
    this.initialSubjectId,
    this.initialChapterId,
  });

  @override
  State<MyListsScreen> createState() => _MyListsScreenState();
}

class _MyListsScreenState extends State<MyListsScreen>
    with SingleTickerProviderStateMixin {
  static const int _pageSize = 50;
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  String? _selectedSubjectId;
  String? _selectedChapterId;
  Difficulty? _selectedDifficulty;
  QuestionType? _selectedQuestionType;
  bool _showPastRoundsInSolved = false;

  List<QuestionModel> _currentList = [];
  List<SolvedRoundEntry> _pastSolvedEntries = [];
  bool _isLoading = true;
  bool _isLoadingMore = false;
  bool _hasMore = false;

  static const List<String> _tabKeys = [
    'doubt',
    'revision',
    'bookmark',
    'solved',
    'history',
  ];

  @override
  void initState() {
    super.initState();
    _selectedSubjectId = widget.initialSubjectId;
    _selectedChapterId = widget.initialChapterId;
    _tabController = TabController(
      length: 5,
      vsync: this,
      initialIndex: widget.initialTabIndex.clamp(0, 4),
    );
    _tabController.addListener(() {
      if (!_tabController.indexIsChanging) {
        _reloadCurrentTab();
      }
    });
    _scrollController.addListener(_onScroll);
    WidgetsBinding.instance.addPostFrameCallback((_) => _reloadCurrentTab());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    context.watch<AppState>();
    _reloadCurrentTab();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
            _scrollController.position.maxScrollExtent - 250 &&
        !_isLoading &&
        !_isLoadingMore &&
        _hasMore &&
        _tabController.index < 4 &&
        !(_tabController.index == 3 && _showPastRoundsInSolved)) {
      _loadNextPage();
    }
  }

  Future<void> _loadNextPage() async {
    if (_isLoadingMore || !_hasMore) return;
    setState(() => _isLoadingMore = true);
    final appState = context.read<AppState>();
    final tabKey = _tabKeys[_tabController.index];
    final filter = _buildContextFilter();

    final more = await appState.repository.queryQuestions(
      listType: tabKey,
      filter: filter,
      limit: _pageSize,
      offset: _currentList.length,
    );
    if (!mounted) return;
    setState(() {
      _currentList.addAll(more);
      _hasMore = more.length == _pageSize;
      _isLoadingMore = false;
    });
  }

  ContextFilter _buildContextFilter() {
    return ContextFilter(
      subjectId: _selectedSubjectId,
      chapterId: _selectedChapterId,
      difficulty: _selectedDifficulty,
      questionType: _selectedQuestionType,
      searchQuery: _searchController.text,
    );
  }

  Future<void> _reloadCurrentTab() async {
    if (!mounted) return;
    setState(() => _isLoading = true);

    final appState = context.read<AppState>();
    final tabKey = _tabKeys[_tabController.index];
    final filter = _buildContextFilter();

    if (tabKey == 'history') {
      final past = await appState.repository.getSolvedRoundHistory(
        subjectId: _selectedSubjectId,
        chapterId: _selectedChapterId,
      );
      if (!mounted) return;
      setState(() {
        _pastSolvedEntries = past;
        _isLoading = false;
      });
      return;
    }

    if (tabKey == 'solved' && _showPastRoundsInSolved) {
      final past = await appState.repository.getSolvedRoundHistory(
        subjectId: _selectedSubjectId,
        chapterId: _selectedChapterId,
        pastRoundsOnly: true,
      );
      if (!mounted) return;
      setState(() {
        _pastSolvedEntries = past;
        _currentList = past
            .where((e) => e.question != null)
            .map((e) => e.question!)
            .toList();
        _isLoading = false;
      });
      return;
    }

    final rows = await appState.repository.queryQuestions(
      listType: tabKey,
      filter: filter,
      limit: _pageSize,
      offset: 0,
    );

    if (!mounted) return;
    setState(() {
      _currentList = rows;
      _hasMore = rows.length == _pageSize;
      _isLoading = false;
    });
  }

  void _clearContextFilters() {
    setState(() {
      _selectedSubjectId = null;
      _selectedChapterId = null;
      _selectedDifficulty = null;
      _selectedQuestionType = null;
      _searchController.clear();
      _showPastRoundsInSolved = false;
    });
    _reloadCurrentTab();
  }

  Future<void> _practiceThisList() async {
    if (_currentList.isEmpty) return;
    final tabKey = _tabKeys[_tabController.index];
    final title = switch (tabKey) {
      'doubt' => 'My Doubts Practice',
      'revision' => 'Needs Revision Practice',
      'bookmark' => 'Bookmarks Practice',
      'solved' => 'Solved Questions Review',
      _ => 'Custom List Practice',
    };

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => QuestionViewerScreen(
          staticQuestions: _currentList,
          initialIndex: 0,
          title: title,
        ),
      ),
    );
    await _reloadCurrentTab();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final subjects = appState.subjects;
    final chaptersForSelectedSubject = _selectedSubjectId != null
        ? appState.chaptersForSubject(_selectedSubjectId!)
        : appState.chapters;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Study Lists'),
        actions: [
          if (_currentList.isNotEmpty && _tabController.index < 4)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: FilledButton.tonalIcon(
                onPressed: _practiceThisList,
                icon: const Icon(Icons.play_arrow_rounded, size: 18),
                label: Text('Practice (${_currentList.length})'),
              ),
            ),
        ],
        bottom: TabBar(
          controller: _tabController,
          isScrollable: true,
          tabAlignment: TabAlignment.start,
          labelColor: NavDeckColors.mutedRose,
          indicatorColor: NavDeckColors.mutedRose,
          tabs: const [
            Tab(text: 'Doubts'),
            Tab(text: 'Needs Revision'),
            Tab(text: 'Bookmarks'),
            Tab(text: 'Solved'),
            Tab(text: 'Progress & History'),
          ],
        ),
      ),
      body: Column(
        children: [
          // Reusable Context-Aware Filter Bar (Global / Subject / Chapter + Search + Metadata)
          Container(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              border: const Border(
                bottom: BorderSide(color: NavDeckColors.borderSubtle),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Search Bar
                TextField(
                  controller: _searchController,
                  onChanged: (_) => _reloadCurrentTab(),
                  decoration: InputDecoration(
                    hintText: 'Search questions, keywords, or Q number...',
                    prefixIcon: const Icon(Icons.search_rounded, size: 20),
                    suffixIcon: _searchController.text.isNotEmpty
                        ? IconButton(
                            onPressed: () {
                              _searchController.clear();
                              _reloadCurrentTab();
                            },
                            icon: const Icon(Icons.close_rounded, size: 18),
                          )
                        : null,
                  ),
                ),
                const SizedBox(height: 8),
                // Context Filter Pills Row
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      // Subject dropdown chip
                      _buildDropdownChip<String?>(
                        label: _selectedSubjectId == null
                            ? 'All Subjects (Global)'
                            : (subjects
                                    .where((s) => s.id == _selectedSubjectId)
                                    .firstOrNull
                                    ?.name ??
                                'Subject'),
                        isActive: _selectedSubjectId != null,
                        items: [
                          const PopupMenuItem<String?>(
                            value: null,
                            child: Text('All Subjects (Global)'),
                          ),
                          ...subjects.map(
                            (s) => PopupMenuItem<String?>(
                              value: s.id,
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SubjectTulipIcon(
                                    subjectName: s.name,
                                    colorHex: s.colorHex,
                                    size: 20,
                                    showBadgeBackground: false,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(s.name),
                                ],
                              ),
                            ),
                          ),
                        ],
                        onSelected: (val) {
                          setState(() {
                            _selectedSubjectId = val;
                            _selectedChapterId = null;
                          });
                          _reloadCurrentTab();
                        },
                      ),
                      const SizedBox(width: 8),
                      // Chapter dropdown chip
                      _buildDropdownChip<String?>(
                        label: _selectedChapterId == null
                            ? 'All Chapters'
                            : (chaptersForSelectedSubject
                                    .where((c) => c.id == _selectedChapterId)
                                    .firstOrNull
                                    ?.name ??
                                'Chapter'),
                        isActive: _selectedChapterId != null,
                        items: [
                          const PopupMenuItem<String?>(
                            value: null,
                            child: Text('All Chapters'),
                          ),
                          ...chaptersForSelectedSubject.map(
                            (c) => PopupMenuItem<String?>(
                              value: c.id,
                              child: Text(c.name),
                            ),
                          ),
                        ],
                        onSelected: (val) {
                          setState(() => _selectedChapterId = val);
                          _reloadCurrentTab();
                        },
                      ),
                      const SizedBox(width: 8),
                      // Difficulty dropdown chip
                      _buildDropdownChip<Difficulty?>(
                        label: _selectedDifficulty == null
                            ? 'Any Difficulty'
                            : _selectedDifficulty!.label,
                        isActive: _selectedDifficulty != null,
                        items: [
                          const PopupMenuItem<Difficulty?>(
                            value: null,
                            child: Text('Any Difficulty'),
                          ),
                          ...Difficulty.values.map(
                            (d) => PopupMenuItem<Difficulty?>(
                              value: d,
                              child: Text(d.label),
                            ),
                          ),
                        ],
                        onSelected: (val) {
                          setState(() => _selectedDifficulty = val);
                          _reloadCurrentTab();
                        },
                      ),
                      const SizedBox(width: 8),
                      // Question Type dropdown chip
                      _buildDropdownChip<QuestionType?>(
                        label: _selectedQuestionType == null
                            ? 'Any Type'
                            : _selectedQuestionType!.label,
                        isActive: _selectedQuestionType != null,
                        items: [
                          const PopupMenuItem<QuestionType?>(
                            value: null,
                            child: Text('Any Question Type'),
                          ),
                          ...QuestionType.values.map(
                            (qt) => PopupMenuItem<QuestionType?>(
                              value: qt,
                              child: Text(qt.label),
                            ),
                          ),
                        ],
                        onSelected: (val) {
                          setState(() => _selectedQuestionType = val);
                          _reloadCurrentTab();
                        },
                      ),
                      if (_selectedSubjectId != null ||
                          _selectedChapterId != null ||
                          _selectedDifficulty != null ||
                          _selectedQuestionType != null ||
                          _searchController.text.isNotEmpty) ...[
                        const SizedBox(width: 8),
                        TextButton.icon(
                          onPressed: _clearContextFilters,
                          icon: const Icon(Icons.filter_alt_off_rounded, size: 16),
                          label: const Text('Clear Filters'),
                        ),
                      ],
                    ],
                  ),
                ),
                // Solved Tab Round Filter Toggle (Active Round vs Past Rounds)
                if (_tabController.index == 3) ...[
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      ChoiceChip(
                        label: const Text('Current Round Solved'),
                        selected: !_showPastRoundsInSolved,
                        onSelected: (v) {
                          if (v) {
                            setState(() => _showPastRoundsInSolved = false);
                            _reloadCurrentTab();
                          }
                        },
                      ),
                      const SizedBox(width: 8),
                      ChoiceChip(
                        label: const Text('Past Rounds History'),
                        selected: _showPastRoundsInSolved,
                        onSelected: (v) {
                          if (v) {
                            setState(() => _showPastRoundsInSolved = true);
                            _reloadCurrentTab();
                          }
                        },
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // Main Content Area
          Expanded(
            child: _isLoading
                ? const Center(child: CircularProgressIndicator())
                : _tabController.index == 4
                    ? _buildProgressAndHistoryTab(appState)
                    : _buildQuestionListTab(),
          ),
        ],
      ),
    );
  }

  Widget _buildQuestionListTab() {
    if (_currentList.isEmpty) {
      final tabKey = _tabKeys[_tabController.index];
      final emptyMsg = switch (tabKey) {
        'doubt' => 'No Doubts found for the selected context.',
        'revision' => 'No questions marked for Needs Revision in this context.',
        'bookmark' => 'No Bookmarked questions in this context.',
        'solved' => _showPastRoundsInSolved
            ? 'No past-round solved records yet. Complete a round and start a Fresh Round to see archived round history here.'
            : 'No questions solved in the current active round for this context.',
        _ => 'No matching questions found.',
      };

      return Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const TulipBotanicalAccent(
                width: 68,
                height: 64,
              ),
              const SizedBox(height: 12),
              Text(
                emptyMsg,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 15,
                  color: NavDeckColors.inkMuted,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return ListView.separated(
      controller: _scrollController,
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      itemCount: _currentList.length + (_isLoadingMore ? 1 : 0),
      separatorBuilder: (_, __) => const SizedBox(height: 10),
      itemBuilder: (context, index) {
        if (index >= _currentList.length) {
          return const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator(strokeWidth: 2)),
          );
        }
        final q = _currentList[index];
        return RepaintBoundary(
          child: Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => QuestionViewerScreen(
                    staticQuestions: _currentList,
                    initialIndex: index,
                    title: 'Question View',
                  ),
                ),
              );
              await _reloadCurrentTab();
            },
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          '${q.subjectName ?? 'Subject'} › ${q.chapterName ?? 'Chapter'}',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: NavDeckColors.mutedRose,
                          ),
                        ),
                      ),
                      Text(
                        'Q.${q.sourceQuestionNumber} • ${q.marks}M',
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: NavDeckColors.inkMuted,
                        ),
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
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 6,
                    runSpacing: 6,
                    children: [
                      _miniPill(q.difficulty.label, NavDeckColors.blueSoft, NavDeckColors.calmBlue),
                      _miniPill(q.questionType.label, NavDeckColors.lavenderSoft, NavDeckColors.lavender),
                      if (q.isSolvedInActiveRound)
                        _miniPill(
                          'Solved (R${q.activeRoundNumber})',
                          NavDeckColors.sageSoft,
                          NavDeckColors.sageGreen,
                        ),
                      if (q.isDoubt)
                        _miniPill('Doubt', NavDeckColors.roseSoft, NavDeckColors.mutedRose),
                      if (q.isRevision)
                        _miniPill('Revision', NavDeckColors.amberSoft, NavDeckColors.warmAmber),
                      if (q.isBookmark)
                        _miniPill('Bookmark', NavDeckColors.lavenderSoft, NavDeckColors.lavender),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}

  Widget _buildProgressAndHistoryTab(AppState appState) {
    final sessions = appState.recentSessions;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
      children: [
        const Text(
          'Recent Practice Sessions',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        if (sessions.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'No practice sessions started yet.',
                style: TextStyle(color: NavDeckColors.inkMuted),
              ),
            ),
          )
        else
          ...sessions.map((s) {
            final solved = s.solvedCount;
            final total = s.totalCount;
            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                child: ListTile(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: CircleAvatar(
                    backgroundColor: s.isCompleted
                        ? NavDeckColors.sageSoft
                        : NavDeckColors.roseSoft,
                    child: Icon(
                      s.isCompleted
                          ? Icons.check_circle_rounded
                          : Icons.play_circle_outline_rounded,
                      color: s.isCompleted
                          ? NavDeckColors.sageGreen
                          : NavDeckColors.mutedRose,
                    ),
                  ),
                  title: Text(
                    s.title,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
                  ),
                  subtitle: Text(
                    'Solved $solved of $total • ${s.isCompleted ? 'Completed' : 'At Q.${(s.currentIndex + 1).clamp(1, total == 0 ? 1 : total)}'}',
                    style: const TextStyle(fontSize: 12.5),
                  ),
                  trailing: OutlinedButton(
                    onPressed: () async {
                      await Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => QuestionViewerScreen(
                            session: s,
                            title: s.title,
                          ),
                        ),
                      );
                      await _reloadCurrentTab();
                    },
                    child: Text(s.isCompleted ? 'Review' : 'Resume'),
                  ),
                ),
              ),
            );
          }),
        const SizedBox(height: 16),
        const Text(
          'Solved Questions Log Across Rounds',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        if (_pastSolvedEntries.isEmpty)
          const Card(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Questions you mark Solved in any round will appear here with their round number.',
                style: TextStyle(color: NavDeckColors.inkMuted),
              ),
            ),
          )
        else
          ..._pastSolvedEntries.map((entry) {
            final q = entry.question;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: ListTile(
                  title: Text(
                    q != null
                        ? '${q.subjectName} › ${q.chapterName} (Q.${q.sourceQuestionNumber})'
                        : 'Question ${entry.questionId}',
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                  ),
                  subtitle: Text(
                    q?.plainTextSearch ?? '',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  trailing: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: NavDeckColors.sageSoft,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      'Round ${entry.roundNumber}',
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: NavDeckColors.sageGreen,
                      ),
                    ),
                  ),
                  onTap: q == null
                      ? null
                      : () async {
                          await Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => QuestionViewerScreen(
                                staticQuestions: [q],
                                initialIndex: 0,
                                title: 'Solved Round ${entry.roundNumber}',
                              ),
                            ),
                          );
                          await _reloadCurrentTab();
                        },
                ),
              ),
            );
          }),
      ],
    );
  }

  Widget _buildDropdownChip<T>({
    required String label,
    required bool isActive,
    required List<PopupMenuEntry<T>> items,
    required ValueChanged<T> onSelected,
  }) {
    return PopupMenuButton<T>(
      onSelected: onSelected,
      itemBuilder: (_) => items,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(
          color: isActive ? NavDeckColors.roseSoft : NavDeckColors.warmCardAlt,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: isActive ? NavDeckColors.mutedRose : NavDeckColors.borderSubtle,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 12.5,
                fontWeight: isActive ? FontWeight.w700 : FontWeight.w600,
                color: isActive ? NavDeckColors.mutedRose : NavDeckColors.inkDark,
              ),
            ),
            const SizedBox(width: 4),
            Icon(
              Icons.arrow_drop_down_rounded,
              size: 18,
              color: isActive ? NavDeckColors.mutedRose : NavDeckColors.inkMuted,
            ),
          ],
        ),
      ),
    );
  }

  Widget _miniPill(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: fg),
      ),
    );
  }
}
