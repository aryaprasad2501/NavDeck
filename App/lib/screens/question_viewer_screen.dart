import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import '../widgets/question_block_renderer.dart';
import '../widgets/tulip_motif.dart';

class QuestionViewerScreen extends StatefulWidget {
  final PracticeSessionModel? session;
  final List<QuestionModel>? staticQuestions;
  final List<String>? questionIds;
  final int initialIndex;
  final String title;
  final int navIndex;

  const QuestionViewerScreen({
    super.key,
    this.session,
    this.staticQuestions,
    this.questionIds,
    this.initialIndex = 0,
    this.title = 'Practice Session',
    this.navIndex = 2,
  });

  @override
  State<QuestionViewerScreen> createState() => _QuestionViewerScreenState();
}

class _QuestionViewerScreenState extends State<QuestionViewerScreen> {
  PracticeSessionModel? _session;
  List<String> _queueIds = [];
  final Map<String, QuestionModel> _questionCache = {};
  final Set<String> _taggedCacheIds = {};
  int _currentIndex = 0;
  bool _isLoading = true;
  bool _showSolution = false;

  @override
  void initState() {
    super.initState();
    _session = widget.session;
    _currentIndex = widget.session?.currentIndex ?? widget.initialIndex;
    _initQueue();
  }

  Future<void> _initQueue() async {
    if (_session != null) {
      _queueIds = List<String>.from(_session!.orderedQuestionIds);
    } else if (widget.questionIds != null) {
      _queueIds = List<String>.from(widget.questionIds!);
    } else if (widget.staticQuestions != null) {
      _queueIds = widget.staticQuestions!.map((q) => q.id).toList();
      for (final q in widget.staticQuestions!) {
        _questionCache[q.id] = q;
      }
    }

    if (_currentIndex >= _queueIds.length) {
      _currentIndex = _queueIds.isEmpty ? 0 : _queueIds.length - 1;
    }

    await _loadQuestionWindow(_currentIndex);
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  /// Loads only the current question and its immediate neighbors (`index - 1`, `index`, `index + 1`)
  /// into [_questionCache], keeping memory footprint tiny and navigation instantaneous even on a
  /// 10,000-question practice session.
  Future<void> _loadQuestionWindow(int centerIndex, {bool forceRefreshCurrent = false}) async {
    if (_queueIds.isEmpty) return;
    final repo = context.read<AppState>().repository;
    final idsToFetch = <String>[];

    for (var i = centerIndex - 1; i <= centerIndex + 1; i++) {
      if (i >= 0 && i < _queueIds.length) {
        final id = _queueIds[i];
        if ((i == centerIndex && forceRefreshCurrent) || !_questionCache.containsKey(id)) {
          idsToFetch.add(id);
        }
      }
    }

    if (idsToFetch.isNotEmpty) {
      final fetched = await repo.getQuestionsByIds(idsToFetch);
      for (final q in fetched) {
        _questionCache[q.id] = q;
        if (q.isDoubt || q.isRevision || q.isBookmark) {
          _taggedCacheIds.add(q.id);
        } else {
          _taggedCacheIds.remove(q.id);
        }
      }
    }

    // Evict distant cached questions if cache exceeds 30 entries to bound memory
    if (_questionCache.length > 30) {
      final keepIds = <String>{};
      for (var i = centerIndex - 5; i <= centerIndex + 5; i++) {
        if (i >= 0 && i < _queueIds.length) {
          keepIds.add(_queueIds[i]);
        }
      }
      _questionCache.removeWhere((key, _) => !keepIds.contains(key));
    }
  }

  QuestionModel? get _currentQuestion {
    if (_queueIds.isEmpty || _currentIndex < 0 || _currentIndex >= _queueIds.length) {
      return null;
    }
    return _questionCache[_queueIds[_currentIndex]];
  }

  Future<void> _goToIndex(int index) async {
    if (index < 0 || index >= _queueIds.length) return;
    final navWatch = Stopwatch()..start();
    await _loadQuestionWindow(index);
    if (!mounted) return;
    setState(() {
      _currentIndex = index;
      _showSolution = false;
    });
    if (_session != null) {
      final appState = context.read<AppState>();
      await appState.updateActiveSessionPosition(_session!, index);
      _session = _session!.copyWith(currentIndex: index);
    }
    navWatch.stop();
    debugPrint('NAVDECK_METRIC question_nav_ms=${navWatch.elapsedMilliseconds}');
  }

  Future<void> _toggleSolved() async {
    final q = _currentQuestion;
    if (q == null) return;
    final nextSolved = !q.isSolvedInActiveRound;
    final appState = context.read<AppState>();

    final updatedSession = await appState.toggleQuestionSolvedInSession(
      questionId: q.id,
      isSolved: nextSolved,
      session: _session,
    );

    if (updatedSession != null) {
      _session = updatedSession;
    }
    await _loadQuestionWindow(_currentIndex, forceRefreshCurrent: true);
    if (!mounted) return;
    setState(() {});

    if (_session != null && _session!.isCompleted && nextSolved) {
      _showRoundCompletionSheet();
    }
  }

  Future<void> _toggleTag({bool? doubt, bool? revision, bool? bookmark}) async {
    final q = _currentQuestion;
    if (q == null) return;
    await context.read<AppState>().toggleQuestionTag(
          questionId: q.id,
          isDoubt: doubt,
          isRevision: revision,
          isBookmark: bookmark,
        );
    await _loadQuestionWindow(_currentIndex, forceRefreshCurrent: true);
    if (!mounted) return;
    setState(() {});
  }

  void _showNavigatorSheet() {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Session Question Navigator (${_currentIndex + 1} of ${_queueIds.length})',
                  style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 6),
                const Text(
                  'Tap any question number in this session to jump directly to it.',
                  style: TextStyle(fontSize: 13, color: NavDeckColors.inkMuted),
                ),
                const SizedBox(height: 16),
                Flexible(
                  child: GridView.builder(
                    shrinkWrap: true,
                    itemCount: _queueIds.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 6,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 1.1,
                    ),
                    itemBuilder: (context, idx) {
                      final qId = _queueIds[idx];
                      final cachedQ = _questionCache[qId];
                      final isCurrent = idx == _currentIndex;
                      final isSolved = (cachedQ?.isSolvedInActiveRound ?? false) ||
                          (_session?.perQuestionStatus[qId] ?? false);
                      final hasTag = _taggedCacheIds.contains(qId) ||
                          (cachedQ != null &&
                              (cachedQ.isDoubt || cachedQ.isRevision || cachedQ.isBookmark));

                      Color bg = NavDeckColors.warmCardAlt;
                      Color fg = NavDeckColors.inkDark;
                      if (isCurrent) {
                        bg = NavDeckColors.mutedRose;
                        fg = Colors.white;
                      } else if (isSolved) {
                        bg = NavDeckColors.sageSoft;
                        fg = NavDeckColors.sageGreen;
                      }

                      return InkWell(
                        borderRadius: BorderRadius.circular(12),
                        onTap: () {
                          Navigator.pop(ctx);
                          _goToIndex(idx);
                        },
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: bg,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isCurrent
                                  ? NavDeckColors.mutedRose
                                  : NavDeckColors.borderSubtle,
                              width: isCurrent ? 2 : 1,
                            ),
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${idx + 1}',
                                style: TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: fg,
                                  fontSize: 13,
                                ),
                              ),
                              if (hasTag)
                                Container(
                                  margin: const EdgeInsets.only(top: 2),
                                  width: 5,
                                  height: 5,
                                  decoration: BoxDecoration(
                                    color: isCurrent
                                        ? Colors.white
                                        : NavDeckColors.warmAmber,
                                    shape: BoxShape.circle,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showRoundCompletionSheet() {
    showModalBottomSheet(
      context: context,
      isDismissible: true,
      showDragHandle: true,
      builder: (ctx) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 64,
                  height: 64,
                  decoration: BoxDecoration(
                    color: NavDeckColors.sageSoft,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Icon(
                    Icons.workspace_premium_rounded,
                    size: 36,
                    color: NavDeckColors.sageGreen,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Round Complete! 🎉',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 8),
                Text(
                  'You have solved all ${_queueIds.length} eligible questions in this practice session. What would you like to do next?',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 14, color: NavDeckColors.inkMuted),
                ),
                const SizedBox(height: 20),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      Navigator.pop(ctx);
                      await _startFreshRoundFromCompletion();
                    },
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Start a Fresh Round (New Shuffled Order)'),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () {
                      Navigator.pop(ctx);
                      _goToIndex(0);
                    },
                    icon: const Icon(Icons.visibility_outlined),
                    label: const Text('Review Solved Questions in This Session'),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _startFreshRoundFromCompletion() async {
    if (_queueIds.isEmpty) return;
    final appState = context.read<AppState>();
    final chapterIds = _session?.filterConfig.chapterIds.isNotEmpty == true
        ? _session!.filterConfig.chapterIds
        : appState.chapters.map((c) => c.id).toList();
    final baseConfig = _session?.filterConfig ??
        PracticeFilterConfig(
          chapterIds: chapterIds,
          unsolvedOnly: true,
          randomize: true,
        );

    final freshSession = await appState.startFreshRoundAndSession(
      chapterIds: chapterIds,
      baseConfig: baseConfig,
      title: widget.title,
    );

    if (!mounted) return;
    setState(() {
      _session = freshSession;
      _queueIds = List<String>.from(freshSession.orderedQuestionIds);
      _questionCache.clear();
      _currentIndex = 0;
      _isLoading = true;
    });
    await _loadQuestionWindow(0, forceRefreshCurrent: true);
    if (!mounted) return;
    setState(() => _isLoading = false);
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: const Center(child: CircularProgressIndicator()),
      );
    }

    final q = _currentQuestion;
    if (_queueIds.isEmpty || q == null) {
      return Scaffold(
        appBar: AppBar(title: Text(widget.title)),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.inbox_outlined, size: 48, color: NavDeckColors.inkMuted),
                const SizedBox(height: 12),
                const Text(
                  'No questions in this queue.',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Back'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    final solvedCount = _session != null
        ? _session!.solvedCount
        : _questionCache.values.where((item) => item.isSolvedInActiveRound).length;
    final progressValue =
        _queueIds.isEmpty ? 0.0 : solvedCount / _queueIds.length;

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
            Text(
              'Question ${_currentIndex + 1} of ${_queueIds.length} • Round ${q.activeRoundNumber}',
              style: const TextStyle(fontSize: 12, color: NavDeckColors.inkMuted),
            ),
          ],
        ),
        actions: [
          TextButton.icon(
            onPressed: _showNavigatorSheet,
            icon: const Icon(Icons.grid_view_rounded, size: 18),
            label: Text('${_currentIndex + 1}/${_queueIds.length}'),
          ),
          const SizedBox(width: 6),
        ],
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(6),
          child: LinearProgressIndicator(
            value: progressValue,
            minHeight: 5,
            backgroundColor: NavDeckColors.borderSubtle,
            valueColor: const AlwaysStoppedAnimation<Color>(NavDeckColors.sageGreen),
          ),
        ),
      ),
      body: SafeArea(
        bottom: false,
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Context & Metadata Header Card
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${q.subjectName ?? 'Subject'}  ›  ${q.chapterName ?? 'Chapter'}',
                                    style: const TextStyle(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w700,
                                      color: NavDeckColors.mutedRose,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Tooltip(
                                  message: 'Copy question for ChatGPT',
                                  child: InkWell(
                                    key: const Key('copy_question_button'),
                                    borderRadius: BorderRadius.circular(8),
                                    onTap: () => _copyQuestion(q),
                                    child: const Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 6,
                                        vertical: 2,
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Icon(
                                            Icons.copy_rounded,
                                            size: 14,
                                            color: NavDeckColors.inkMuted,
                                          ),
                                          SizedBox(width: 4),
                                          Text(
                                            'Copy',
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.w600,
                                              color: NavDeckColors.inkMuted,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 4),
                                InkWell(
                                  borderRadius: BorderRadius.circular(8),
                                  onTap: () => _showQuestionDetailsSheet(q),
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 6,
                                      vertical: 2,
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          'Q.${q.sourceQuestionNumber}',
                                          style: const TextStyle(
                                            fontSize: 12,
                                            fontWeight: FontWeight.w600,
                                            color: NavDeckColors.inkMuted,
                                          ),
                                        ),
                                        const SizedBox(width: 4),
                                        const Icon(
                                          Icons.info_outline_rounded,
                                          size: 15,
                                          color: NavDeckColors.inkMuted,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 6,
                              children: [
                                _buildBadge(
                                  q.difficulty.label,
                                  _difficultyBg(q.difficulty),
                                  _difficultyFg(q.difficulty),
                                ),
                                _buildBadge(
                                  q.questionType.label,
                                  NavDeckColors.lavenderSoft,
                                  NavDeckColors.lavender,
                                ),
                                _buildBadge(
                                  '${q.marks} ${q.marks == 1 ? 'Mark' : 'Marks'}',
                                  NavDeckColors.blueSoft,
                                  NavDeckColors.calmBlue,
                                ),
                                if (q.isSolvedInActiveRound)
                                  _buildBadge(
                                    '✓ Solved (Round ${q.activeRoundNumber})',
                                    NavDeckColors.sageSoft,
                                    NavDeckColors.sageGreen,
                                  ),
                              ],
                            ),
                            if (q.hasExtractionWarning || q.needsReview) ...[
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: NavDeckColors.amberSoft,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.warning_amber_rounded,
                                      size: 18,
                                      color: NavDeckColors.warmAmber,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        q.extractionWarningNote ??
                                            'Please review this question for updated content or formatting.',
                                        style: const TextStyle(
                                          fontSize: 12.5,
                                          color: NavDeckColors.inkDark,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                            const Divider(height: 24),
                            QuestionBlockRenderer(
                              blocks: q.contentBlocks,
                              fontSize: 16.5,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 14),

                    if (q.answerBlocks.isNotEmpty)
                      Card(
                        child: Padding(
                          padding: const EdgeInsets.all(14),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                borderRadius: BorderRadius.circular(10),
                                onTap: () => setState(() => _showSolution = !_showSolution),
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.lightbulb_outline_rounded,
                                      size: 20,
                                      color: NavDeckColors.sageGreen,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        _formatSolutionHeader(q),
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w700,
                                          fontSize: 14.5,
                                        ),
                                      ),
                                    ),
                                    Text(
                                      _showSolution ? 'Hide' : 'Show',
                                      style: const TextStyle(
                                        fontWeight: FontWeight.w700,
                                        color: NavDeckColors.sageGreen,
                                      ),
                                    ),
                                    Icon(
                                      _showSolution
                                          ? Icons.keyboard_arrow_up_rounded
                                          : Icons.keyboard_arrow_down_rounded,
                                      color: NavDeckColors.sageGreen,
                                    ),
                                  ],
                                ),
                              ),
                              if (_showSolution) ...[
                                const Divider(height: 20),
                                QuestionBlockRenderer(
                                  blocks: q.answerBlocks,
                                  fontSize: 15.5,
                                ),
                              ],
                            ],
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            ),

            Container(
              padding: const EdgeInsets.fromLTRB(14, 10, 14, 12),
              decoration: BoxDecoration(
                color: Theme.of(context).cardTheme.color,
                border: const Border(
                  top: BorderSide(color: NavDeckColors.borderSubtle),
                ),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _ActionChipButton(
                          label: q.isSolvedInActiveRound ? 'Solved' : 'Solved',
                          icon: q.isSolvedInActiveRound
                              ? Icons.check_circle_rounded
                              : Icons.radio_button_unchecked_rounded,
                          isSelected: q.isSolvedInActiveRound,
                          activeColor: NavDeckColors.sageGreen,
                          activeBg: NavDeckColors.sageSoft,
                          onTap: _toggleSolved,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _ActionChipButton(
                          label: 'Doubt',
                          icon: q.isDoubt ? Icons.help_rounded : Icons.help_outline_rounded,
                          isSelected: q.isDoubt,
                          activeColor: NavDeckColors.mutedRose,
                          activeBg: NavDeckColors.roseSoft,
                          onTap: () => _toggleTag(doubt: !q.isDoubt),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _ActionChipButton(
                          label: 'Revision',
                          icon: q.isRevision ? Icons.auto_awesome_rounded : Icons.history_edu_rounded,
                          isSelected: q.isRevision,
                          activeColor: NavDeckColors.warmAmber,
                          activeBg: NavDeckColors.amberSoft,
                          onTap: () => _toggleTag(revision: !q.isRevision),
                        ),
                      ),
                      const SizedBox(width: 6),
                      Expanded(
                        child: _ActionChipButton(
                          label: 'Bookmark',
                          icon: q.isBookmark
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          isSelected: q.isBookmark,
                          activeColor: NavDeckColors.lavender,
                          activeBg: NavDeckColors.lavenderSoft,
                          onTap: () => _toggleTag(bookmark: !q.isBookmark),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _currentIndex > 0
                              ? () => _goToIndex(_currentIndex - 1)
                              : null,
                          icon: const Icon(Icons.chevron_left_rounded),
                          label: const Text('Previous'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      IconButton.outlined(
                        tooltip: 'Jump to Question',
                        onPressed: _showNavigatorSheet,
                        icon: const Icon(Icons.dialpad_rounded, size: 20),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _currentIndex < _queueIds.length - 1
                              ? () => _goToIndex(_currentIndex + 1)
                              : null,
                          iconAlignment: IconAlignment.end,
                          icon: const Icon(Icons.chevron_right_rounded),
                          label: const Text('Next'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: FloatingWaveNavBar(
        selectedIndex: widget.navIndex,
        onDestinationSelected: (idx) {
          if (idx != widget.navIndex) {
            context.read<AppState>().setShellTab(idx);
            Navigator.of(context).pop();
          }
        },
      ),
    );
  }

  String _formatSolutionHeader(QuestionModel q) {
    if (q.needsReview) {
      return 'Answer / Solution (Requires Review)';
    }
    final status = q.provenance.verificationStatus?.toLowerCase() ?? '';
    if (status.contains('incorrect') || status.contains('unresolved')) {
      return 'Answer / Solution (Flagged)';
    }
    if (status.contains('independent') || status == 'verified') {
      return 'Verified Answer / Solution';
    }
    return 'Answer / Worked Solution';
  }

  Future<void> _copyQuestion(QuestionModel q) async {
    try {
      final promptText = q.toClipboardPromptText();
      await Clipboard.setData(ClipboardData(text: promptText));
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Row(
            children: [
              Icon(Icons.check_circle_outline_rounded, color: Colors.white, size: 18),
              SizedBox(width: 8),
              Expanded(
                child: Text(
                  'Question copied to clipboard (ready for ChatGPT)',
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
                ),
              ),
            ],
          ),
          duration: const Duration(seconds: 2),
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        ),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Failed to copy: $e'),
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  Widget _buildBadge(String text, Color bg, Color fg) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.w700,
          color: fg,
        ),
      ),
    );
  }

  void _showQuestionDetailsSheet(QuestionModel q) {
    final prov = q.provenance;
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (ctx) {
        Widget detailRow(String label, String value) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 140,
                  child: Text(
                    label,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                      color: NavDeckColors.inkMuted,
                    ),
                  ),
                ),
                Expanded(
                  child: SelectableText(
                    value,
                    style: const TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Question Details & Source',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 14),
                detailRow('Question Number', 'Q.${q.sourceQuestionNumber}'),
                detailRow('Question ID', q.id),
                if (q.bankName != null && q.bankName!.isNotEmpty)
                  detailRow('Question Bank', q.bankName!),
                detailRow(
                  'Source Type',
                  '${prov.sourceType.label} (${prov.sourceType.code})',
                ),
                if (prov.sourceTitle != null)
                  detailRow('Source Title', prov.sourceTitle!),
                if (prov.year != null) detailRow('Year', prov.year!),
                if (prov.originalQuestionNumber != null)
                  detailRow('Original Q#', prov.originalQuestionNumber!),
                if (prov.paperCode != null)
                  detailRow('Paper Set / Code', prov.paperCode!),
                if (prov.verificationStatus != null)
                  detailRow('Verification Status', prov.verificationStatus!),
                if (prov.sourceUrl != null)
                  detailRow('Official Source URL', prov.sourceUrl!),
                if (prov.adaptationNotes != null)
                  detailRow('Adaptation Notes', prov.adaptationNotes!),
              ],
            ),
          ),
        );
      },
    );
  }

  Color _difficultyBg(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return NavDeckColors.sageSoft;
      case Difficulty.medium:
        return NavDeckColors.blueSoft;
      case Difficulty.hard:
        return NavDeckColors.amberSoft;
      case Difficulty.challenge:
        return NavDeckColors.roseSoft;
    }
  }

  Color _difficultyFg(Difficulty d) {
    switch (d) {
      case Difficulty.easy:
        return NavDeckColors.sageGreen;
      case Difficulty.medium:
        return NavDeckColors.calmBlue;
      case Difficulty.hard:
        return NavDeckColors.warmAmber;
      case Difficulty.challenge:
        return NavDeckColors.mutedRose;
    }
  }
}

class _ActionChipButton extends StatelessWidget {
  final String label;
  final IconData icon;
  final bool isSelected;
  final Color activeColor;
  final Color activeBg;
  final VoidCallback onTap;

  const _ActionChipButton({
    required this.label,
    required this.icon,
    required this.isSelected,
    required this.activeColor,
    required this.activeBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 140),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: isSelected
              ? activeBg
              : (isDark ? NavDeckColors.darkCardAlt : NavDeckColors.warmCardAlt),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? activeColor
                : (isDark ? NavDeckColors.darkBorder : NavDeckColors.borderSubtle),
            width: isSelected ? 1.5 : 1,
          ),
        ),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                size: 16,
                color: isSelected
                    ? activeColor
                    : (isDark ? NavDeckColors.darkInkMuted : NavDeckColors.inkMuted),
              ),
              const SizedBox(width: 4),
              Text(
                label,
                style: TextStyle(
                  fontSize: 12.5,
                  fontWeight: isSelected ? FontWeight.w700 : FontWeight.w600,
                  color: isSelected
                      ? activeColor
                      : (isDark ? NavDeckColors.darkInk : NavDeckColors.inkDark),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
