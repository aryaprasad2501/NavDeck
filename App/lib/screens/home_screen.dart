import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/models.dart';
import '../state/app_state.dart';
import '../theme/navdeck_theme.dart';
import 'my_lists_screen.dart';
import 'question_viewer_screen.dart';
import 'settings_screen.dart';
import 'subjects_chapters_screen.dart';
import '../widgets/tulip_motif.dart';

class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onNavigateTab;

  const HomeScreen({super.key, required this.onNavigateTab});

  @override
  Widget build(BuildContext context) {
    final appState = context.watch<AppState>();
    final counts = appState.dashboardCounts;
    final totalQuestions = counts['totalQuestions'] ?? 0;
    final solvedCurrentRound = counts['solvedInCurrentRound'] ?? 0;
    final doubtsCount = counts['doubts'] ?? 0;
    final revisionCount = counts['revision'] ?? 0;
    final bookmarksCount = counts['bookmarks'] ?? 0;
    final activeSession = appState.activeSession;
    final completionRatio =
        totalQuestions == 0 ? 0.0 : solvedCurrentRound / totalQuestions;

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            NavDeckLogoIcon(size: 32),
            SizedBox(width: 10),
            Text('NavDeck'),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Settings & Backup',
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const SettingsScreen()),
              );
            },
            icon: const Icon(Icons.settings_outlined),
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => appState.refreshAll(),
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 28),
          children: [
            // Welcome Hero Card with Pastel Tulip Banner & Dynamic Motivational Quotes
            _HomeTulipHeroBanner(
              totalQuestions: totalQuestions,
              solvedCurrentRound: solvedCurrentRound,
              completionRatio: completionRatio,
            ),

            const SizedBox(height: 18),

            // Empty Library State OR Continue Studying Card
            if (totalQuestions == 0)
              _buildEmptyLibraryCard(context, appState)
            else ...[
              if (activeSession != null && !activeSession.isCompleted)
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 8, vertical: 3),
                                decoration: BoxDecoration(
                                  color: NavDeckColors.sageSoft,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: const Text(
                                  'CONTINUE STUDYING',
                                  style: TextStyle(
                                    fontSize: 11,
                                    fontWeight: FontWeight.w800,
                                    color: NavDeckColors.sageGreen,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              Text(
                                'Question ${(activeSession.currentIndex + 1).clamp(1, activeSession.totalCount == 0 ? 1 : activeSession.totalCount)} of ${activeSession.totalCount}',
                                style: const TextStyle(
                                  fontSize: 12.5,
                                  fontWeight: FontWeight.w600,
                                  color: NavDeckColors.inkMuted,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 10),
                          Text(
                            activeSession.title,
                            style: const TextStyle(
                              fontSize: 16.5,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${activeSession.solvedCount} solved • ${activeSession.remainingQuestionIds.length} remaining in queue',
                            style: const TextStyle(
                              fontSize: 13,
                              color: NavDeckColors.inkMuted,
                            ),
                          ),
                          const SizedBox(height: 14),
                          SizedBox(
                            width: double.infinity,
                            child: FilledButton.icon(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => QuestionViewerScreen(
                                      session: activeSession,
                                      title: activeSession.title,
                                    ),
                                  ),
                                );
                              },
                              icon: const Icon(Icons.play_arrow_rounded),
                              label: const Text('Resume Session'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              else
                Padding(
                  padding: const EdgeInsets.only(bottom: 18),
                  child: Card(
                    child: ListTile(
                      contentPadding: const EdgeInsets.all(16),
                      leading: CircleAvatar(
                        radius: 24,
                        backgroundColor: NavDeckColors.roseSoft,
                        child: const Icon(
                          Icons.shuffle_rounded,
                          color: NavDeckColors.mutedRose,
                        ),
                      ),
                      title: const Text(
                        'Start a Mixed Practice Round',
                        style: TextStyle(fontWeight: FontWeight.w800, fontSize: 15.5),
                      ),
                      subtitle: const Text(
                        'Combine chapters across subjects, filter by difficulty & question type',
                      ),
                      trailing: FilledButton(
                        onPressed: () => onNavigateTab(2), // Study Setup Tab
                        child: const Text('Setup'),
                      ),
                    ),
                  ),
                ),

              // Quick Study Lists Grid (My Doubts, Needs Revision, Bookmarks, Solved Questions)
              const Text(
                'My Study Lists (Global)',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
              ),
              const SizedBox(height: 10),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                mainAxisSpacing: 10,
                crossAxisSpacing: 10,
                childAspectRatio: 1.55,
                children: [
                  _StudyListShortcutCard(
                    title: 'My Doubts',
                    count: doubtsCount,
                    icon: Icons.help_outline_rounded,
                    accentColor: NavDeckColors.mutedRose,
                    softBg: NavDeckColors.roseSoft,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyListsScreen(initialTabIndex: 0),
                        ),
                      );
                    },
                  ),
                  _StudyListShortcutCard(
                    title: 'Needs Revision',
                    count: revisionCount,
                    icon: Icons.history_edu_rounded,
                    accentColor: NavDeckColors.warmAmber,
                    softBg: NavDeckColors.amberSoft,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyListsScreen(initialTabIndex: 1),
                        ),
                      );
                    },
                  ),
                  _StudyListShortcutCard(
                    title: 'Bookmarks',
                    count: bookmarksCount,
                    icon: Icons.bookmark_border_rounded,
                    accentColor: NavDeckColors.lavender,
                    softBg: NavDeckColors.lavenderSoft,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyListsScreen(initialTabIndex: 2),
                        ),
                      );
                    },
                  ),
                  _StudyListShortcutCard(
                    title: 'Solved Questions',
                    count: solvedCurrentRound,
                    icon: Icons.check_circle_outline_rounded,
                    accentColor: NavDeckColors.sageGreen,
                    softBg: NavDeckColors.sageSoft,
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const MyListsScreen(initialTabIndex: 3),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 20),

              // Difficulty Filter Card (Easy, Medium, Hard, Challenge / Extreme)
              Card(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.speed_rounded,
                            size: 20,
                            color: NavDeckColors.mutedRose,
                          ),
                          const SizedBox(width: 8),
                          const Text(
                            'Practice by Difficulty',
                            style: TextStyle(
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                          const Spacer(),
                          if (appState.selectedDifficultyFilter != null)
                            TextButton(
                              onPressed: () => appState.setSelectedDifficultyFilter(null),
                              style: TextButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                              ),
                              child: const Text('Reset', style: TextStyle(fontSize: 12)),
                            ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            FilterChip(
                              label: const Text('All'),
                              selected: appState.selectedDifficultyFilter == null,
                              onSelected: (_) => appState.setSelectedDifficultyFilter(null),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.sageGreen),
                              label: const Text('Easy'),
                              selected: appState.selectedDifficultyFilter == Difficulty.easy,
                              onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.easy : null),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.warmAmber),
                              label: const Text('Medium'),
                              selected: appState.selectedDifficultyFilter == Difficulty.medium,
                              onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.medium : null),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.mutedRose),
                              label: const Text('Hard'),
                              selected: appState.selectedDifficultyFilter == Difficulty.hard,
                              onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.hard : null),
                            ),
                            const SizedBox(width: 8),
                            FilterChip(
                              avatar: const Icon(Icons.circle, size: 10, color: NavDeckColors.lavender),
                              label: const Text('Challenge (Extreme)'),
                              selected: appState.selectedDifficultyFilter == Difficulty.challenge,
                              onSelected: (sel) => appState.setSelectedDifficultyFilter(sel ? Difficulty.challenge : null),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 16),

              // Subject & Chapter Shortcuts (Dropdown / Collapsible Accordion)
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Subjects & Chapters',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  TextButton(
                    onPressed: () => onNavigateTab(1),
                    child: const Text('Manage All'),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              ...appState.subjects.map((subj) {
                final chaps = appState.chaptersForSubject(subj.id);
                final diffFilter = appState.selectedDifficultyFilter;
                final diffCount = diffFilter != null
                    ? appState.difficultyQuestionCountForSubject(subj.id, diffFilter)
                    : 0;

                return Card(
                  margin: const EdgeInsets.only(bottom: 10),
                  child: ExpansionTile(
                    initiallyExpanded: false, // Collapsed dropdown by default
                    shape: const Border(),
                    collapsedShape: const Border(),
                    leading: SubjectTulipIcon(
                      subjectName: subj.name,
                      colorHex: subj.colorHex,
                      size: 34,
                    ),
                    title: Text(
                      subj.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                      ),
                    ),
                    subtitle: Text(
                      diffFilter == null
                          ? '${chaps.length} chapters • Tap to drop down'
                          : '${chaps.length} chapters • $diffCount ${diffFilter.label} Qs',
                      style: const TextStyle(
                        fontSize: 12.5,
                        color: NavDeckColors.inkMuted,
                      ),
                    ),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => MyListsScreen(
                                  initialSubjectId: subj.id,
                                ),
                              ),
                            );
                          },
                          style: TextButton.styleFrom(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            minimumSize: Size.zero,
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          ),
                          child: const Text(
                            'Lists',
                            style: TextStyle(fontSize: 12),
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Icon(Icons.expand_more_rounded),
                      ],
                    ),
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Divider(height: 1),
                            const SizedBox(height: 10),
                            if (chaps.isEmpty)
                              const Text(
                                'No chapters in this subject yet.',
                                style: TextStyle(fontSize: 13, color: NavDeckColors.inkMuted),
                              )
                            else
                              Wrap(
                                spacing: 8,
                                runSpacing: 8,
                                children: chaps.map((ch) {
                                  final qCount = diffFilter == null
                                      ? appState.questionCountForChapter(ch.id)
                                      : appState.questionCountForChapter(ch.id, diffFilter);

                                  final labelText = diffFilter != null
                                      ? '${ch.name} ($qCount ${diffFilter.label})'
                                      : (qCount > 0
                                          ? '${ch.name} ($qCount)'
                                          : '${ch.name} (R${ch.activeRound})');

                                  return ActionChip(
                                    label: Text(
                                      labelText,
                                      style: const TextStyle(fontSize: 12.5),
                                    ),
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) => ChapterDetailScreen(
                                            subject: subj,
                                            chapter: ch,
                                            initialDifficulty: diffFilter,
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }).toList(),
                              ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyLibraryCard(BuildContext context, AppState appState) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(22),
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: NavDeckColors.lavenderSoft,
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.library_books_outlined,
                size: 32,
                color: NavDeckColors.lavender,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Your Study Deck is Empty',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 8),
            const Text(
              'Import a structured .navdeck question bank package or a standalone PDF from your device, or load the bundled Class 10 Starter Deck to begin practicing immediately.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 13.5, color: NavDeckColors.inkMuted),
            ),
            const SizedBox(height: 18),
            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: () => onNavigateTab(4), // Library & Import tab
                icon: const Icon(Icons.file_upload_outlined),
                label: const Text('Import Question Bank'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Curated, offline collection of warm, encouraging motivational quotes for Navya.
class HomeMotivationalQuotes {
  static const List<String> all = [
    "Little by little, you're getting there.",
    "Every question makes you stronger.",
    "Your effort today is your progress tomorrow.",
    "One step closer to your goals.",
    "You don't need to be perfect. Just keep going.",
    "Small progress is still progress.",
    "Believe in yourself, one question at a time.",
    "You've got this, Navya!",
    "Keep growing, one chapter at a time.",
    "Your future self will thank you.",
    "A little practice goes a long way.",
    "Mistakes are part of learning.",
    "Take a breath. Then try again.",
    "Consistency beats perfection.",
    "You're capable of more than you think.",
    "Calm mind, steady progress.",
  ];

  /// Selects a random quote index guaranteed not to repeat [currentIndex]
  /// consecutively when [length] > 1.
  static int nextNonRepeatingIndex(int currentIndex, int length, Random rng) {
    if (length <= 1) return 0;
    final offset = 1 + rng.nextInt(length - 1);
    return (currentIndex + offset) % length;
  }
}

class _HomeTulipHeroBanner extends StatelessWidget {
  final int totalQuestions;
  final int solvedCurrentRound;
  final double completionRatio;

  const _HomeTulipHeroBanner({
    required this.totalQuestions,
    required this.solvedCurrentRound,
    required this.completionRatio,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final greetingColor = isDark
        ? const Color(0xFFEBA2B4)
        : const Color(0xFFB85A71);

    return Container(
      decoration: BoxDecoration(
        color: isDark ? NavDeckColors.darkCardAlt : NavDeckColors.roseSoft,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: isDark
              ? const Color(0xFF533E49)
              : NavDeckColors.mutedRose.withValues(alpha: 0.28),
          width: 1.1,
        ),
        boxShadow: [
          BoxShadow(
            color: isDark
                ? Colors.black.withValues(alpha: 0.26)
                : const Color(0xFFC97387).withValues(alpha: 0.09),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(21),
        child: Stack(
          children: [
            // Background tulip banner illustration positioned toward the right
            Positioned.fill(
              child: IgnorePointer(
                child: Image.asset(
                  'assets/images/navdeck_home_tulip_banner.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.centerRight,
                  filterQuality: FilterQuality.medium,
                  errorBuilder: (_, __, ___) => ColoredBox(
                    color: isDark
                        ? NavDeckColors.darkCardAlt
                        : NavDeckColors.roseSoft,
                  ),
                ),
              ),
            ),

            // Subtle adaptive readability veil (preserves right-side tulips while
            // keeping left-side quote text crisp in both Light and Dark mode)
            Positioned.fill(
              child: IgnorePointer(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      stops: const [0.0, 0.56, 1.0],
                      colors: isDark
                          ? [
                              const Color(0xFF231D27).withValues(alpha: 0.90),
                              const Color(0xFF28202B).withValues(alpha: 0.78),
                              const Color(0xFF2D222E).withValues(alpha: 0.44),
                            ]
                          : [
                              const Color(0xFFFFF8FA).withValues(alpha: 0.56),
                              const Color(0xFFFFF8FA).withValues(alpha: 0.22),
                              const Color(0xFFFFF8FA).withValues(alpha: 0.0),
                            ],
                    ),
                  ),
                ),
              ),
            ),

            // Foreground Flutter UI elements (greeting, dynamic quote, stats & progress bar)
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(right: 104),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Hello, Navya ✨',
                          style: TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w700,
                            color: greetingColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        const HomeMotivationalQuoteView(),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      _HeroStatPill(
                        label: 'Total Questions',
                        value: '$totalQuestions',
                      ),
                      const SizedBox(width: 10),
                      _HeroStatPill(
                        label: 'Round Completion',
                        value:
                            '$solvedCurrentRound / $totalQuestions (${(completionRatio * 100).round()}%)',
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      value: completionRatio,
                      minHeight: 7,
                      backgroundColor: isDark
                          ? Colors.white.withValues(alpha: 0.16)
                          : Colors.white.withValues(alpha: 0.72),
                      valueColor: AlwaysStoppedAnimation<Color>(
                        isDark
                            ? const Color(0xFFE39AAA)
                            : NavDeckColors.mutedRose,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Self-contained dynamic motivational quote widget that gently crossfades
/// between curated study quotes without rebuilding the rest of [HomeScreen].
class HomeMotivationalQuoteView extends StatefulWidget {
  final Duration rotationInterval;
  final int? initialQuoteIndex;

  const HomeMotivationalQuoteView({
    super.key,
    this.rotationInterval = const Duration(seconds: 9),
    this.initialQuoteIndex,
  });

  @override
  State<HomeMotivationalQuoteView> createState() =>
      _HomeMotivationalQuoteViewState();
}

class _HomeMotivationalQuoteViewState extends State<HomeMotivationalQuoteView> {
  final Random _rng = Random();
  late int _currentIndex;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    final quotes = HomeMotivationalQuotes.all;
    _currentIndex = widget.initialQuoteIndex != null
        ? widget.initialQuoteIndex!.clamp(0, quotes.length - 1)
        : _rng.nextInt(quotes.length);
    _startRotationTimer();
  }

  void _startRotationTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(widget.rotationInterval, (_) {
      if (!mounted) return;
      final reduceMotion =
          MediaQuery.maybeDisableAnimationsOf(context) ?? false;
      if (reduceMotion) return;
      rotateToNextQuote();
    });
  }

  /// Advances to a new non-repeating quote.
  void rotateToNextQuote() {
    final quotes = HomeMotivationalQuotes.all;
    setState(() {
      _currentIndex = HomeMotivationalQuotes.nextNonRepeatingIndex(
        _currentIndex,
        quotes.length,
        _rng,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final reduceMotion = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    final currentQuote = HomeMotivationalQuotes.all[_currentIndex];

    return ConstrainedBox(
      constraints: const BoxConstraints(minHeight: 54),
      child: Align(
        alignment: Alignment.centerLeft,
        child: AnimatedSwitcher(
          duration: reduceMotion
              ? Duration.zero
              : const Duration(milliseconds: 520),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (currentChild, previousChildren) {
            return Stack(
              alignment: Alignment.centerLeft,
              children: <Widget>[
                ...previousChildren,
                if (currentChild != null) currentChild,
              ],
            );
          },
          transitionBuilder: (child, animation) {
            return FadeTransition(
              opacity: animation,
              child: child,
            );
          },
          child: Text(
            currentQuote,
            key: ValueKey<int>(_currentIndex),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontSize: 19.5,
              height: 1.24,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.35,
              color: isDark ? NavDeckColors.darkInk : NavDeckColors.inkDark,
            ),
          ),
        ),
      ),
    );
  }
}

class _HeroStatPill extends StatelessWidget {
  final String label;
  final String value;

  const _HeroStatPill({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
        decoration: BoxDecoration(
          color: isDark
              ? NavDeckColors.darkSurface.withValues(alpha: 0.86)
              : Colors.white.withValues(alpha: 0.88),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.08)
                : NavDeckColors.mutedRose.withValues(alpha: 0.14),
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 11.5,
                color: isDark
                    ? NavDeckColors.darkInkMuted
                    : NavDeckColors.inkMuted,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              value,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _StudyListShortcutCard extends StatelessWidget {
  final String title;
  final int count;
  final IconData icon;
  final Color accentColor;
  final Color softBg;
  final VoidCallback onTap;

  const _StudyListShortcutCard({
    required this.title,
    required this.count,
    required this.icon,
    required this.accentColor,
    required this.softBg,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(7),
                    decoration: BoxDecoration(
                      color: softBg,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Icon(icon, size: 18, color: accentColor),
                  ),
                  Text(
                    '$count',
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.w800,
                      color: accentColor,
                    ),
                  ),
                ],
              ),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
