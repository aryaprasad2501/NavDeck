import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import '../widgets/tulip_motif.dart';
import 'question_viewer_screen.dart';

class StudySetupScreen extends StatefulWidget {
  final PracticeFilterConfig? initialConfig;
  final bool isStandaloneModal;

  const StudySetupScreen({
    super.key,
    this.initialConfig,
    this.isStandaloneModal = false,
  });

  @override
  State<StudySetupScreen> createState() => _StudySetupScreenState();
}

class _StudySetupScreenState extends State<StudySetupScreen> {
  final Set<String> _selectedSubjectIds = {};
  final Set<String> _selectedChapterIds = {};
  final Set<Difficulty> _selectedDifficulties = {}; // empty = All
  final Set<QuestionType> _selectedQuestionTypes = {}; // empty = All
  final Set<int> _selectedMarks = {}; // empty = All
  bool _unsolvedOnly = true;
  bool _randomize = true;

  List<String> _matchingQuestionIds = [];
  String _emptyExplanation = '';
  bool _isCounting = false;

  @override
  void initState() {
    super.initState();
    final cfg = widget.initialConfig ?? context.read<AppState>().setupFilter;
    _selectedSubjectIds.addAll(cfg.subjectIds);
    _selectedChapterIds.addAll(cfg.chapterIds);
    _selectedDifficulties.addAll(cfg.difficulties);
    _selectedQuestionTypes.addAll(cfg.questionTypes);
    _selectedMarks.addAll(cfg.marksList);
    _unsolvedOnly = cfg.unsolvedOnly;
    _randomize = cfg.randomize;
    WidgetsBinding.instance.addPostFrameCallback((_) => _recomputeMatches());
  }

  PracticeFilterConfig _buildConfig() {
    return PracticeFilterConfig(
      subjectIds: _selectedSubjectIds.toList(),
      chapterIds: _selectedChapterIds.toList(),
      difficulties: _selectedDifficulties.toList(),
      questionTypes: _selectedQuestionTypes.toList(),
      marksList: _selectedMarks.toList(),
      unsolvedOnly: _unsolvedOnly,
      randomize: _randomize,
    );
  }

  Future<void> _recomputeMatches() async {
    if (!mounted) return;
    setState(() => _isCounting = true);
    final appState = context.read<AppState>();
    final cfg = _buildConfig();
    appState.updateSetupFilter(cfg);

    final matches = await appState.repository.getMatchingQuestionIdsForPractice(cfg);
    String explanation = '';
    if (matches.isEmpty) {
      explanation = await appState.repository.explainEmptyMatch(cfg);
    }

    if (!mounted) return;
    setState(() {
      _matchingQuestionIds = matches;
      _emptyExplanation = explanation;
      _isCounting = false;
    });
  }

  void _toggleSubject(SubjectModel subject, List<ChapterModel> subjectChapters) {
    setState(() {
      if (_selectedSubjectIds.contains(subject.id)) {
        _selectedSubjectIds.remove(subject.id);
        for (final c in subjectChapters) {
          _selectedChapterIds.remove(c.id);
        }
      } else {
        _selectedSubjectIds.add(subject.id);
        for (final c in subjectChapters) {
          _selectedChapterIds.add(c.id);
        }
      }
    });
    _recomputeMatches();
  }

  void _toggleChapter(ChapterModel chapter) {
    setState(() {
      if (_selectedChapterIds.contains(chapter.id)) {
        _selectedChapterIds.remove(chapter.id);
      } else {
        _selectedChapterIds.add(chapter.id);
      }
    });
    _recomputeMatches();
  }

  void _clearAllFilters() {
    setState(() {
      _selectedSubjectIds.clear();
      _selectedChapterIds.clear();
      _selectedDifficulties.clear();
      _selectedQuestionTypes.clear();
      _selectedMarks.clear();
      _unsolvedOnly = true;
      _randomize = true;
    });
    _recomputeMatches();
  }

  Future<void> _startSession() async {
    if (_matchingQuestionIds.isEmpty) return;
    final appState = context.read<AppState>();
    final cfg = _buildConfig();

    String sessionTitle = 'Mixed Practice';
    if (_selectedChapterIds.length == 1) {
      final ch = appState.chapters.where((c) => c.id == _selectedChapterIds.first).firstOrNull;
      if (ch != null) sessionTitle = ch.name;
    } else if (_selectedChapterIds.length > 1) {
      sessionTitle = '${_selectedChapterIds.length} Chapters Practice';
    } else if (_selectedSubjectIds.length == 1) {
      final s = appState.subjects.where((sub) => sub.id == _selectedSubjectIds.first).firstOrNull;
      if (s != null) sessionTitle = '${s.name} Practice';
    }

    final session = await appState.startNewSession(
      config: cfg,
      title: sessionTitle,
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
    await _recomputeMatches();
  }

  Future<void> _startFreshRoundForSelected() async {
    final appState = context.read<AppState>();
    final targetChapters = _selectedChapterIds.isNotEmpty
        ? _selectedChapterIds.toList()
        : appState.chapters.map((c) => c.id).toList();
    if (targetChapters.isEmpty) return;

    await appState.repository.startFreshRoundForChapters(targetChapters);
    await appState.refreshAll();
    await _recomputeMatches();
  }

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final subjects = appState.subjects;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Study Setup'),
        actions: [
          TextButton.icon(
            onPressed: _clearAllFilters,
            icon: const Icon(Icons.restart_alt_rounded, size: 18),
            label: const Text('Reset Filters'),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
              children: [
                // 1. Subjects & Multi-Chapter Picker
                _buildSectionHeader(
                  '1. Subjects & Chapters',
                  subtitle: _selectedChapterIds.isEmpty && _selectedSubjectIds.isEmpty
                      ? 'All subjects & chapters included'
                      : '${_selectedChapterIds.length} chapter(s) selected',
                ),
                const SizedBox(height: 8),
                if (subjects.isEmpty)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        'No subjects in your library yet. Import a question bank from Home or Library.',
                        style: TextStyle(color: Theme.of(context).hintColor),
                      ),
                    ),
                  )
                else
                  ...subjects.map((subject) {
                    final chList = appState.chaptersForSubject(subject.id);
                    final selectedInSubj =
                        chList.where((c) => _selectedChapterIds.contains(c.id)).length;
                    final allSelected =
                        chList.isNotEmpty && selectedInSubj == chList.length;

                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Card(
                        child: ExpansionTile(
                          shape: const Border(),
                          collapsedShape: const Border(),
                          leading: Checkbox(
                            value: allSelected
                                ? true
                                : (selectedInSubj > 0 ? null : false),
                            tristate: true,
                            activeColor: NavDeckColors.mutedRose,
                            onChanged: (_) => _toggleSubject(subject, chList),
                          ),
                          title: Row(
                            children: [
                              SubjectTulipIcon(
                                subjectName: subject.name,
                                colorHex: subject.colorHex,
                                size: 32,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  subject.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.w700,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          subtitle: Text(
                            selectedInSubj == 0
                                ? '${chList.length} chapters'
                                : '$selectedInSubj of ${chList.length} selected',
                            style: const TextStyle(
                              fontSize: 12.5,
                              color: NavDeckColors.inkMuted,
                            ),
                          ),
                          children: chList.map((ch) {
                            final isSelected = _selectedChapterIds.contains(ch.id);
                            return CheckboxListTile(
                              dense: true,
                              controlAffinity: ListTileControlAffinity.leading,
                              activeColor: NavDeckColors.mutedRose,
                              value: isSelected,
                              onChanged: (_) => _toggleChapter(ch),
                              title: Text(
                                ch.name,
                                style: const TextStyle(fontSize: 14),
                              ),
                              secondary: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 2),
                                decoration: BoxDecoration(
                                  color: NavDeckColors.warmCardAlt,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Text(
                                  'Round ${ch.activeRound}',
                                  style: const TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w600,
                                    color: NavDeckColors.inkMuted,
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                      ),
                    );
                  }),

                const SizedBox(height: 14),

                // 2. Difficulty Filter (Independent)
                _buildSectionHeader(
                  '2. Difficulty Level',
                  subtitle: _selectedDifficulties.isEmpty
                      ? 'All difficulties'
                      : _selectedDifficulties.map((d) => d.label).join(', '),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedDifficulties.isEmpty,
                      onSelected: (_) {
                        setState(() => _selectedDifficulties.clear());
                        _recomputeMatches();
                      },
                    ),
                    ...Difficulty.values.map((d) {
                      final selected = _selectedDifficulties.contains(d);
                      return FilterChip(
                        label: Text(d.label),
                        selected: selected,
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              _selectedDifficulties.add(d);
                            } else {
                              _selectedDifficulties.remove(d);
                            }
                          });
                          _recomputeMatches();
                        },
                      );
                    }),
                  ],
                ),

                const SizedBox(height: 18),

                // 3. Question Type Filter (Independent)
                _buildSectionHeader(
                  '3. Question Format',
                  subtitle: _selectedQuestionTypes.isEmpty
                      ? 'All question types'
                      : _selectedQuestionTypes.map((qt) => qt.label).join(', '),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedQuestionTypes.isEmpty,
                      onSelected: (_) {
                        setState(() => _selectedQuestionTypes.clear());
                        _recomputeMatches();
                      },
                    ),
                    ...QuestionType.values.map((qt) {
                      final selected = _selectedQuestionTypes.contains(qt);
                      return FilterChip(
                        label: Text(qt.label),
                        selected: selected,
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              _selectedQuestionTypes.add(qt);
                            } else {
                              _selectedQuestionTypes.remove(qt);
                            }
                          });
                          _recomputeMatches();
                        },
                      );
                    }),
                  ],
                ),

                const SizedBox(height: 18),

                // 4. Marks Filter
                _buildSectionHeader(
                  '4. Marks Selection',
                  subtitle: _selectedMarks.isEmpty
                      ? 'All marks (1–5)'
                      : _selectedMarks.map((m) => '${m}M').join(', '),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    FilterChip(
                      label: const Text('All'),
                      selected: _selectedMarks.isEmpty,
                      onSelected: (_) {
                        setState(() => _selectedMarks.clear());
                        _recomputeMatches();
                      },
                    ),
                    for (final m in [1, 2, 3, 4, 5])
                      FilterChip(
                        label: Text('$m ${m == 1 ? 'Mark' : 'Marks'}'),
                        selected: _selectedMarks.contains(m),
                        onSelected: (val) {
                          setState(() {
                            if (val) {
                              _selectedMarks.add(m);
                            } else {
                              _selectedMarks.remove(m);
                            }
                          });
                          _recomputeMatches();
                        },
                      ),
                  ],
                ),

                const SizedBox(height: 18),

                // 5. Practice Mode Toggles
                _buildSectionHeader('5. Practice Queue Behaviour'),
                const SizedBox(height: 8),
                Card(
                  child: Column(
                    children: [
                      SwitchListTile(
                        title: const Text(
                          'Unsolved questions only',
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                        ),
                        subtitle: const Text(
                          'Exclude questions already marked Solved in the current round',
                          style: TextStyle(fontSize: 12.5),
                        ),
                        activeThumbColor: NavDeckColors.mutedRose,
                        value: _unsolvedOnly,
                        onChanged: (val) {
                          setState(() => _unsolvedOnly = val);
                          _recomputeMatches();
                        },
                      ),
                      const Divider(height: 1),
                      SwitchListTile(
                        title: const Text(
                          'Mixed randomized order',
                          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14.5),
                        ),
                        subtitle: const Text(
                          'Shuffle matching questions without repetition',
                          style: TextStyle(fontSize: 12.5),
                        ),
                        activeThumbColor: NavDeckColors.mutedRose,
                        value: _randomize,
                        onChanged: (val) {
                          setState(() => _randomize = val);
                          _recomputeMatches();
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Sticky Bottom Match Summary & Start Action
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
            decoration: BoxDecoration(
              color: Theme.of(context).cardTheme.color,
              border: const Border(top: BorderSide(color: NavDeckColors.borderSubtle)),
            ),
            child: SafeArea(
              top: false,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (_matchingQuestionIds.isEmpty && !_isCounting)
                    Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: NavDeckColors.amberSoft,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(
                                Icons.info_outline_rounded,
                                size: 18,
                                color: NavDeckColors.warmAmber,
                              ),
                              const SizedBox(width: 8),
                              Expanded(
                                child: Text(
                                  _emptyExplanation,
                                  style: const TextStyle(
                                    fontSize: 12.5,
                                    color: NavDeckColors.inkDark,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          if (_emptyExplanation.contains('already been Solved')) ...[
                            const SizedBox(height: 8),
                            Wrap(
                              spacing: 8,
                              children: [
                                TextButton.icon(
                                  onPressed: _startFreshRoundForSelected,
                                  icon: const Icon(Icons.refresh_rounded, size: 16),
                                  label: const Text('Start Fresh Round'),
                                ),
                                TextButton(
                                  onPressed: () {
                                    setState(() => _unsolvedOnly = false);
                                    _recomputeMatches();
                                  },
                                  child: const Text('Include Solved Questions'),
                                ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              _isCounting
                                  ? 'Calculating...'
                                  : '${_matchingQuestionIds.length} Matching Questions',
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                                fontSize: 16,
                              ),
                            ),
                            Text(
                              _randomize
                                  ? 'Shuffled queue • No repeats'
                                  : 'Ordered by chapter & number',
                              style: const TextStyle(
                                fontSize: 12,
                                color: NavDeckColors.inkMuted,
                              ),
                            ),
                          ],
                        ),
                      ),
                      FilledButton.icon(
                        onPressed:
                            _matchingQuestionIds.isEmpty ? null : _startSession,
                        icon: const Icon(Icons.play_arrow_rounded),
                        label: const Text('Start Practice'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, {String? subtitle}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 15,
          ),
        ),
        if (subtitle != null)
          Flexible(
            child: Text(
              subtitle,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontSize: 12.5,
                color: NavDeckColors.mutedRose,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
      ],
    );
  }
}
