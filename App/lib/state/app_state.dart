import 'dart:typed_data';
import 'package:flutter/material.dart';
import '../data/study_repository.dart';
import '../models/models.dart';
import '../services/package_service.dart';
import '../services/sample_package_generator.dart';

class AppState extends ChangeNotifier {
  final StudyRepository repository;
  final PackageService packageService;

  ThemeMode _themeMode = ThemeMode.system;
  bool _isInitialized = false;

  List<SubjectModel> _subjects = [];
  List<ChapterModel> _chapters = [];
  List<QuestionBankModel> _banks = [];
  Map<String, int> _dashboardCounts = {
    'totalQuestions': 0,
    'solvedInCurrentRound': 0,
    'unsolvedInCurrentRound': 0,
    'doubts': 0,
    'revision': 0,
    'bookmarks': 0,
  };
  PracticeSessionModel? _activeSession;
  List<PracticeSessionModel> _recentSessions = [];

  // Difficulty filter selected on Home / Subjects (null = All)
  Difficulty? _selectedDifficultyFilter;
  Map<String, Map<String, int>> _chapterCounts = {};
  Map<String, Map<Difficulty, int>> _chapterDifficultyCounts = {};

  // Default study setup filter config
  PracticeFilterConfig _setupFilter = const PracticeFilterConfig();

  int _shellTab = 0;

  AppState({
    required this.repository,
    required this.packageService,
  });

  ThemeMode get themeMode => _themeMode;
  bool get isInitialized => _isInitialized;
  List<SubjectModel> get subjects => _subjects;
  List<ChapterModel> get chapters => _chapters;
  List<QuestionBankModel> get banks => _banks;
  Map<String, int> get dashboardCounts => _dashboardCounts;
  PracticeSessionModel? get activeSession => _activeSession;
  List<PracticeSessionModel> get recentSessions => _recentSessions;
  PracticeFilterConfig get setupFilter => _setupFilter;
  int get shellTab => _shellTab;

  Difficulty? get selectedDifficultyFilter => _selectedDifficultyFilter;
  Map<String, Map<String, int>> get chapterCounts => _chapterCounts;
  Map<String, Map<Difficulty, int>> get chapterDifficultyCounts => _chapterDifficultyCounts;

  void setSelectedDifficultyFilter(Difficulty? d) {
    _selectedDifficultyFilter = d;
    notifyListeners();
  }

  int questionCountForChapter(String chapterId, [Difficulty? diff]) {
    if (diff != null) {
      return _chapterDifficultyCounts[chapterId]?[diff] ?? 0;
    }
    return _chapterCounts[chapterId]?['totalQuestions'] ?? 0;
  }

  int difficultyQuestionCountForSubject(String subjectId, Difficulty diff) {
    final chList = chaptersForSubject(subjectId);
    int sum = 0;
    for (final c in chList) {
      sum += (_chapterDifficultyCounts[c.id]?[diff] ?? 0);
    }
    return sum;
  }

  void setShellTab(int index) {
    if (index >= 0 && index < 5 && _shellTab != index) {
      _shellTab = index;
      notifyListeners();
    }
  }

  List<ChapterModel> chaptersForSubject(String subjectId) {
    return _chapters.where((c) => c.subjectId == subjectId && !c.isArchived).toList();
  }

  Future<void> initialize() async {
    final savedTheme = await repository.getSetting('theme_mode');
    if (savedTheme == 'light') {
      _themeMode = ThemeMode.light;
    } else if (savedTheme == 'dark') {
      _themeMode = ThemeMode.dark;
    } else {
      _themeMode = ThemeMode.system;
    }

    await refreshAll();
    _isInitialized = true;
    notifyListeners();
  }

  Future<void> refreshAll() async {
    await repository.cleanupDuplicateOrEmptyChapters();
    _subjects = await repository.getSubjects(includeArchived: false);
    _chapters = await repository.getChapters(includeArchived: false);
    _chapterCounts = await repository.getAllChapterCounts();
    _chapterDifficultyCounts = await repository.getChapterDifficultyCounts();
    _banks = await repository.getQuestionBanks(includeArchived: false);
    _dashboardCounts = await repository.getDashboardCounts();
    _activeSession = await repository.getActivePracticeSession();
    _recentSessions = await repository.getRecentPracticeSessions(limit: 12);
    notifyListeners();
  }

  Future<void> setThemeMode(ThemeMode mode) async {
    _themeMode = mode;
    final val = mode == ThemeMode.light
        ? 'light'
        : (mode == ThemeMode.dark ? 'dark' : 'system');
    await repository.setSetting('theme_mode', val);
    notifyListeners();
  }

  void updateSetupFilter(PracticeFilterConfig config) {
    _setupFilter = config;
    notifyListeners();
  }

  void resetSetupFilter() {
    _setupFilter = const PracticeFilterConfig();
    notifyListeners();
  }

  /// Imports the bundled Class 10 Starter `.navdeck` package (Math, Science, Hindi)
  /// so Navya or a tester can immediately explore or preview a full package offline.
  Future<Map<String, int>> importBundledSamplePackage({
    String duplicateMode = 'update',
  }) async {
    final Uint8List bytes = SamplePackageGenerator.buildBundledClass10SamplePackageBytes();
    final parsed = await packageService.parsePackageBytes(
      bytes,
      fileName: 'class10_starter.navdeck',
    );
    final result = await repository.importQuestionBankTransactional(
      bank: parsed.bank,
      subjects: parsed.subjects,
      chapters: parsed.chapters,
      questions: parsed.questions,
      duplicateMode: duplicateMode,
    );
    await refreshAll();
    return result;
  }

  Future<PracticeSessionModel> startNewSession({
    required PracticeFilterConfig config,
    required String title,
  }) async {
    final session = await repository.createPracticeSession(
      config: config,
      title: title,
    );
    await refreshAll();
    return session;
  }

  Future<void> updateActiveSessionPosition(PracticeSessionModel session, int newIndex) async {
    final updated = session.copyWith(currentIndex: newIndex);
    await repository.savePracticeSession(updated);
    _activeSession = updated;
    notifyListeners();
  }

  Future<PracticeSessionModel?> toggleQuestionSolvedInSession({
    required String questionId,
    required bool isSolved,
    PracticeSessionModel? session,
  }) async {
    final updated = await repository.setQuestionSolvedForCurrentRound(
      questionId: questionId,
      isSolved: isSolved,
      session: session ?? _activeSession,
    );
    await refreshAll();
    return updated;
  }

  Future<void> toggleQuestionTag({
    required String questionId,
    bool? isDoubt,
    bool? isRevision,
    bool? isBookmark,
  }) async {
    await repository.updateQuestionTags(
      questionId: questionId,
      isDoubt: isDoubt,
      isRevision: isRevision,
      isBookmark: isBookmark,
    );
    await refreshAll();
  }

  Future<void> setQuestionOutOfSyllabus({
    required String questionId,
    required bool isOutOfSyllabus,
  }) async {
    await repository.setQuestionOutOfSyllabus(
      questionId: questionId,
      isOutOfSyllabus: isOutOfSyllabus,
    );
    await refreshAll();
  }

  Future<PracticeSessionModel> startFreshRoundAndSession({
    required List<String> chapterIds,
    required PracticeFilterConfig baseConfig,
    required String title,
  }) async {
    await repository.startFreshRoundForChapters(chapterIds);
    final freshSession = await repository.createPracticeSession(
      config: baseConfig.copyWith(unsolvedOnly: true),
      title: '$title (Fresh Round)',
    );
    await refreshAll();
    return freshSession;
  }
}
