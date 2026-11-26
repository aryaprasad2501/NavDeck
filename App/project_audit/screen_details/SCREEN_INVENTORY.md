# NavDeck — Complete Screen Inventory

All screenshots listed below were captured from the live `com.navdeck.study` application running on `emulator-5554` (`Pixel_8`, Android `14` / API `34`, `1080×2400` resolution, `420dpi`).

---

## 1. Main Navigation Shell (`MainNavigationShell`)
- **Route**: Root (`home` of `MaterialApp`)
- **Source File**: [`lib/main.dart`](../../lib/main.dart) (lines 63–108), [`lib/widgets/tulip_motif.dart`](../../lib/widgets/tulip_motif.dart) (`FloatingWaveNavBar`)
- **Purpose**: Hosts the 5 top-level destinations inside an `IndexedStack` so scroll positions and filter states persist when switching tabs, and renders the floating wavy bottom pill (`FloatingWaveNavBar`).
- **Visible Components**: Active tab body + floating rounded pill bottom navigation bar with 5 tabs (`Home`, `Subjects`, `Practice`, `My Lists`, `Library`), gentle wavy top contour, and blush-pink active icon pill.
- **Actions**: Tap any of the 5 destinations to switch tabs; Android system Back button returns to `Home` (`index 0`) if on tabs `1..4`.
- **Confirmation Required**: None.
- **Light / Dark Behaviour**: Cream floating capsule (`#FFFCF8` $\rightarrow$ `#FBF2EE`) with blush ribbon wave in Light Mode; muted charcoal capsule (`#322E35` $\rightarrow$ `#262329`) with dusty-rose active badge in Dark Mode.

---

## 2. Home Screen (`HomeScreen`)
- **Route**: Tab `0` of `MainNavigationShell`
- **Source File**: [`lib/screens/home_screen.dart`](../../lib/screens/home_screen.dart)
- **Purpose**: Welcomes Navya, summarizes total questions and current-round completion, offers 1-tap `Resume Session` for the active practice session, displays global study list counts (`My Doubts`, `Needs Revision`, `Bookmarks`, `Solved Questions`), and provides quick navigation shortcuts.
- **Visible Components**:
  - Top `AppBar` with `NavDeckLogoIcon`, title `'NavDeck'`, and Settings gear button (`Icons.settings_outlined`).
  - **Welcome Hero Card**: `'Hello, Navya ✨'`, `'Your questions. Your practice.'`, `TulipBotanicalAccent` two-tulip illustration on top-right, `_HeroStatPill` for `Total Questions` (`48`) and `Round Completion` (`1 / 48 (2%)`), and progress bar.
  - **Continue Studying Card** (shown when `activeSession != null && !activeSession.isCompleted`): Session title, `'Question X of Y'`, solved/remaining count, and `'Resume Session'` primary button.
  - **My Study Lists (Global) 2×2 Grid**: Cards for `My Doubts`, `Needs Revision`, `Bookmarks`, and `Solved Questions`.
  - **Quick Study Actions**: Cards for `Start Mixed Practice`, `Browse Subjects & Chapters`, and `Manage Question Banks & Import`.
- **Data Sources & Calculations**: `AppState.dashboardCounts` (`StudyRepository.getDashboardCounts()`), `AppState.activeSession`, `completionRatio = solvedCurrentRound / totalQuestions`.
- **Loading / Empty / Error States**: Pull-to-refresh (`RefreshIndicator`); if `totalQuestions == 0`, renders `_buildEmptyLibraryCard` with buttons to import a `.navdeck` package or load the synthetic starter fixture.
- **Confirmation Required**: None on navigation; loading starter fixture or importing opens preview.
- **Screenshots**:
  - Light Mode (After Tulip Polish): [`screenshots/home/home_light.png`](../screenshots/home/home_light.png)
  - Light Mode (Before Tulip Polish): [`screenshots/home/home_before_tulip_polish.png`](../screenshots/home/home_before_tulip_polish.png)
  - Dark Mode: [`screenshots/dark_mode/home_dark.png`](../screenshots/dark_mode/home_dark.png)

---

## 3. Subjects & Chapters Screen (`SubjectsChaptersScreen` & `_ChapterDetailScreen`)
- **Route**: Tab `1` of `MainNavigationShell` (and pushed `_ChapterDetailScreen` on chapter tap)
- **Source File**: [`lib/screens/subjects_chapters_screen.dart`](../../lib/screens/subjects_chapters_screen.dart)
- **Purpose**: Browse all subjects and their chapters, view per-chapter round progress (`e.g., 1 / 10 Solved (Round 1)`), reorder chapters, add/rename/archive/delete subjects and chapters, and open a chapter's full question list or start chapter practice.
- **Visible Components**:
  - `AppBar` with `'Subjects & Chapters'`, `'Archived'` toggle chip, and `'Add Subject'` icon button.
  - Search bar (`'Search subjects or chapters...'`).
  - Expandable subject cards with vector [`SubjectTulipIcon`](../../lib/widgets/tulip_motif.dart) leading badge (dusty rose for `Mathematics` / `Mathematics Standard`, soft lavender for `Science`, muted sage-green for `Hindi`), chapter count subtitle, and 3-dot subject overflow menu.
  - Chapter rows inside each expanded subject showing chapter name, `'X / Y Solved (Round N)'`, up/down reorder buttons, and 3-dot chapter menu.
  - **`_ChapterDetailScreen`** (pushed when tapping a chapter): Displays `'Round N Progress'` card, quick filter pills (`Doubts`, `Revision`, `Bookmarks`, `Solved`), `'Practice Unsolved'` button, `'Fresh Round'` button, and the complete ordered list of chapter questions rendered with `QuestionBlockRenderer`.
- **Data Sources**: `StudyRepository.getSubjects`, `getChapters`, `getAllChapterCounts`, `queryQuestions(filter: ContextFilter(chapterId: ...))`.
- **Loading / Empty States**: `CircularProgressIndicator` while loading; `TulipBotanicalAccent` + `'No subjects found'` when empty.
- **Confirmation Required**: Required via `ConfirmationDialog` before archiving/deleting a subject or chapter, and before starting a `Fresh Round`.
- **Screenshots**:
  - Light Mode Subjects List: [`screenshots/subjects/subjects_light.png`](../screenshots/subjects/subjects_light.png)
  - Before Tulip Polish: [`screenshots/subjects/subjects_before_tulip_polish.png`](../screenshots/subjects/subjects_before_tulip_polish.png)
  - Dark Mode Subjects List: [`screenshots/dark_mode/subjects_dark.png`](../screenshots/dark_mode/subjects_dark.png)
  - Mathematics Standard Expanded Chapters (`Batch 02`): [`screenshots/chapter_selection/mathematics_standard_chapters.png`](../screenshots/chapter_selection/mathematics_standard_chapters.png)
  - Chapter Detail Screen (`Quadratic Equations`): [`screenshots/chapter_selection/chapter_detail_modal.png`](../screenshots/chapter_selection/chapter_detail_modal.png)

---

## 4. Study Setup / Mixed Practice Screen (`StudySetupScreen`)
- **Route**: Tab `2` of `MainNavigationShell`
- **Source File**: [`lib/screens/study_setup_screen.dart`](../../lib/screens/study_setup_screen.dart)
- **Purpose**: Configure custom single-chapter, multi-chapter, or cross-subject randomized practice sessions with independent difficulty and question-type filters.
- **Visible Components**:
  - `AppBar` with `'Study Setup'` and `'Reset Filters'` button.
  - Section 1 (`'1. Subjects & Chapters'`): Expandable subject cards with tri-state `Checkbox`, `SubjectTulipIcon`, and per-chapter `CheckboxListTile` showing unsolved/total badges.
  - Section 2 (`'2. Difficulty Level'`): Filter chips (`All`, `Easy`, `Medium`, `Hard`, `Challenge`).
  - Section 3 (`'3. Question Format'`): Filter chips (`All`, `MCQ`, `Short Answer`, `Long Answer`, `Case-Based`, `Assertion-Reason`, `Very Short`).
  - Section 4 (`'4. Queue Options'`): Switches for `'Unsolved in current round only'` and `'Shuffle question order'`.
  - Sticky bottom summary bar showing live `'N Matching Questions'` count and `'Start Practice'` button.
- **Data Sources**: `StudyRepository.getMatchingQuestionIdsForPractice(config)`.
- **Confirmation Required**: None (starting practice is confirmation-free).
- **Screenshots**:
  - Light Mode: [`screenshots/practice_setup/study_setup_light.png`](../screenshots/practice_setup/study_setup_light.png)
  - Dark Mode: [`screenshots/dark_mode/practice_setup_dark.png`](../screenshots/dark_mode/practice_setup_dark.png)

---

## 5. Question Viewer Screen (`QuestionViewerScreen`)
- **Route**: Pushed via `MaterialPageRoute` from `HomeScreen`, `SubjectsChaptersScreen`, `StudySetupScreen`, `MyListsScreen`, or `LibraryManageScreen`.
- **Source File**: [`lib/screens/question_viewer_screen.dart`](../../lib/screens/question_viewer_screen.dart)
- **Purpose**: Distraction-free reading and practice interface for solving questions, rendering LaTeX math, Devanagari text, MCQ options, Assertion-Reason blocks, Case-Based passages/subparts, toggling `Solved`/`Doubt`/`Needs Revision`/`Bookmark`, jumping between session questions, and inspecting source provenance.
- **Visible Components**:
  - `AppBar` with session title, `'Question X of Y • Round R'`, Jump Grid button (`Icons.grid_view_rounded`, `'X/Y'`), and thin sage-green progress bar.
  - Question card with `'Subject › Chapter'` breadcrumb, clickable `'Q.<N> ⓘ'` provenance trigger, metadata badges (`Difficulty`, `QuestionType`, `Marks`, `✓ Solved`), optional extraction warning banner, and `QuestionBlockRenderer`.
  - Collapsible `'Verified Answer / Solution'` card (shown only when `q.answerBlocks.isNotEmpty`).
  - Bottom sticky control bar with 4 tag/status buttons (`Solved`, `Doubt`, `Revision`, `Bookmark`) and `Previous` / `Jump Grid` / `Next` navigation row.
  - **Modals**:
    - **Session Question Navigator Sheet** (`_showNavigatorSheet`): 6-column grid of question numbers color-coded by current (rose), solved (sage), unsolved (cream), and tagged (amber dot).
    - **Question Details & Provenance Sheet** (`_showQuestionDetailsSheet`): Displays Source Type badge, Verification Status, Subject, Chapter, Question Number, Year, Paper Code, Adaptation Notes, and Stable Question ID.
    - **Round Complete! 🎉 Sheet** (`_showRoundCompletionSheet`): Appears when all questions in the session are marked `Solved`.
- **Known Gaps**:
  - Answer card header is hardcoded as `'Verified Answer / Solution'` when `q.answerBlocks.isNotEmpty` (see [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md)).
  - `Copy Question` button is **NOT IMPLEMENTED** yet (see [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md)).
- **Screenshots**:
  - MCQ Solved + Doubt State (`Batch 02 Q.1`): [`screenshots/question_viewer/question_mcq_solved_doubt.png`](../screenshots/question_viewer/question_mcq_solved_doubt.png)
  - Assertion-Reason Question (`Batch 02 Q.2`): [`screenshots/question_viewer/question_assertion_reason.png`](../screenshots/question_viewer/question_assertion_reason.png)
  - Case-Based Question with Subparts (`Batch 02 Q.6`): [`screenshots/question_viewer/question_case_based_subparts.png`](../screenshots/question_viewer/question_case_based_subparts.png)
  - Question Details & Provenance Sheet (`Batch 02 Q.6`): [`screenshots/question_viewer/question_details_provenance_batch02.png`](../screenshots/question_viewer/question_details_provenance_batch02.png)
  - Question Details & Provenance Sheet (`Official PYQ Fixture`): [`screenshots/question_viewer/question_details_provenance_fixture.png`](../screenshots/question_viewer/question_details_provenance_fixture.png)
  - LaTeX Question with Expanded Answer/Solution: [`screenshots/question_viewer/question_latex_answer_expanded.png`](../screenshots/question_viewer/question_latex_answer_expanded.png)
  - Session Question Jump Grid Sheet: [`screenshots/question_viewer/question_jump_grid.png`](../screenshots/question_viewer/question_jump_grid.png)
  - Dark Mode Question Viewer: [`screenshots/dark_mode/question_viewer_dark.png`](../screenshots/dark_mode/question_viewer_dark.png)

---

## 6. My Study Lists Screen (`MyListsScreen`)
- **Route**: Tab `3` of `MainNavigationShell` (or pushed with `initialTabIndex` / `initialSubjectId` / `initialChapterId`)
- **Source File**: [`lib/screens/my_lists_screen.dart`](../../lib/screens/my_lists_screen.dart)
- **Purpose**: View, search, filter, and practice tagged questions (`Doubts`, `Needs Revision`, `Bookmarks`, `Solved` in current or past rounds) and inspect round history (`Progress & History`).
- **Visible Components**:
  - `AppBar` with `'My Study Lists'`, `'Practice (N)'` button, and 5-tab `TabBar` (`Doubts`, `Needs Revision`, `Bookmarks`, `Solved`, `Progress & History`).
  - Context-aware filter bar: search box + horizontal filter chips (`All Subjects (Global)` with `SubjectTulipIcon` items, `All Chapters`, `Any Difficulty`, `Any Type`, `Clear Filters`).
  - On `Solved` tab: toggle chips for `'Current Round Solved'` vs `'Past Rounds History'`.
  - Paginated question cards (`50` per page) or `TulipBotanicalAccent` empty state.
- **Screenshots**:
  - `Doubts` Tab (Light Mode): [`screenshots/my_lists/my_lists_doubts_light.png`](../screenshots/my_lists/my_lists_doubts_light.png)
  - `Needs Revision` Empty State with Tulip Accent: [`screenshots/my_lists/my_lists_empty_revision_light.png`](../screenshots/my_lists/my_lists_empty_revision_light.png)
  - `Solved` Tab (`Current Round Solved`): [`screenshots/my_lists/my_lists_solved_light.png`](../screenshots/my_lists/my_lists_solved_light.png)

---

## 7. Library & Question Bank Management Screen (`LibraryManageScreen`)
- **Route**: Tab `4` of `MainNavigationShell`
- **Source File**: [`lib/screens/library_manage_screen.dart`](../../lib/screens/library_manage_screen.dart)
- **Purpose**: Import `.navdeck` / `.json` packages or standalone PDFs with pre-commit preview and duplicate handling, manage installed question banks, add/edit/delete individual questions, and mark/restore `Out of Syllabus` questions.
- **Visible Components**:
  - `AppBar` with `'Library & Question Banks'`, `'Out of Syllabus'` filter chip, and `'Archived'` filter chip.
  - `'Import Question Bank'` card with `'Import .navdeck / JSON'`, `'Import Standalone PDF'`, and `'Load Synthetic Starter Fixture'` buttons.
  - `'Your Local Question Banks (2)'` list showing `NavDeck Maths Question Bank — Batch 02` (`40 Questions`) and `Synthetic Class 10 Development Fixture` (`8 Questions`).
  - Searchable, filterable, paginated Question Browser (`50` per page) with `+ Add Question` button and 3-dot question overflow menu (`Open in Viewer`, `Edit Question`, `Archive / Unarchive`, `Delete Permanently`, and subtle `Mark out of syllabus` / `Restore to library`).
- **Confirmation Required**: Required for package import commit, question edit save, question/bank delete, and marking Out of Syllabus.
- **Screenshots**:
  - Library Screen (Light Mode): [`screenshots/library_import/library_manage_light.png`](../screenshots/library_import/library_manage_light.png)
  - Batch 02 Import Preview Dialog: [`screenshots/library_import/import_preview_batch02.png`](../screenshots/library_import/import_preview_batch02.png)
  - Library After Batch 02 Import: [`screenshots/library_import/library_after_batch02_import.png`](../screenshots/library_import/library_after_batch02_import.png)
  - Out-of-Syllabus Overflow Menu: [`screenshots/out_of_syllabus/oos_overflow_menu.png`](../screenshots/out_of_syllabus/oos_overflow_menu.png)
  - Out-of-Syllabus Confirmation Dialog: [`screenshots/out_of_syllabus/oos_confirmation_dialog.png`](../screenshots/out_of_syllabus/oos_confirmation_dialog.png)
  - Out-of-Syllabus Filtered View & Restore: [`screenshots/out_of_syllabus/oos_filtered_list_and_restore.png`](../screenshots/out_of_syllabus/oos_filtered_list_and_restore.png)

---

## 8. Settings & Backup Screen (`SettingsScreen`)
- **Route**: Pushed via `MaterialPageRoute` from the gear icon on `HomeScreen`
- **Source File**: [`lib/screens/settings_screen.dart`](../../lib/screens/settings_screen.dart)
- **Purpose**: Configure theme (`System`, `Warm Cream`, `Calm Dark`), create/restore full offline ZIP backups, inspect and clean local app-private storage, reset practice filters, or reset study progress.
- **Confirmation Required**: Required before restoring a backup or resetting study progress.
- **Screenshots**:
  - Settings (Light Mode): [`screenshots/settings/settings_light.png`](../screenshots/settings/settings_light.png)
  - Settings (Dark Mode): [`screenshots/settings/settings_dark.png`](../screenshots/settings/settings_dark.png)
