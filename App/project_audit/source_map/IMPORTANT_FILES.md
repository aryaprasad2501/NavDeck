# NavDeck — Important Source Files Map

## 1. Entry Point & Theme
- [`lib/main.dart`](../../lib/main.dart) — Application bootstrap, prebuilt SQLite initialization, startup timing metric (`NAVDECK_METRIC startup_init_ms`), `NavDeckApp`, and `MainNavigationShell`.
- [`lib/theme/navdeck_theme.dart`](../../lib/theme/navdeck_theme.dart) — Warm Cream (`#FBF8F3`) and Blush Rose (`#C97387`) Light Theme, Calm Charcoal (`#1A171E`) Dark Theme, and color palette constants (`NavDeckColors`).

## 2. Data Layer & State Management
- [`lib/models/models.dart`](../../lib/models/models.dart) — Domain models: `QuestionBankModel`, `SubjectModel`, `ChapterModel`, `QuestionModel`, `QuestionProvenance`, `SourceType`, `ContentBlock`, `PracticeFilterConfig`, `PracticeSessionModel`, `SolvedRoundHistoryEntry`, `ContextFilter`.
- [`lib/data/app_database.dart`](../../lib/data/app_database.dart) — SQLite `v3` database manager, first-launch copy of `assets/prebuilt/navdeck_seed_v1.db`, schema migrations, and 10 indexes.
- [`lib/data/study_repository.dart`](../../lib/data/study_repository.dart) — Repository executing all indexed SQLite queries, transactional package imports, duplicate detection, round-based `Solved` updates, `Out of Syllabus` exclusion/restoration, and session queue management.
- [`lib/state/app_state.dart`](../../lib/state/app_state.dart) — `ChangeNotifier` state connecting UI screens to `StudyRepository` and `PackageService`.

## 3. Content Pipeline & Import Services
- [`lib/services/package_service.dart`](../../lib/services/package_service.dart) — `.navdeck` / `.zip` / `.json` package parser, nested `.navdeck` unwrapper, background isolate JSON parser, structured `options`/`subparts`/`assertion`/`reason` converter, and full backup/restore ZIP generator.
- [`lib/services/pdf_import_service.dart`](../../lib/services/pdf_import_service.dart) — Standalone PDF text extractor (`pdfrx`) with cancellation check and candidate question splitter.
- [`lib/services/sample_package_generator.dart`](../../lib/services/sample_package_generator.dart) — Generates the synthetic 8-question Class 10 development fixture (`synthetic-starter-v1`).

## 4. UI Screens & Shared Widgets
- [`lib/widgets/tulip_motif.dart`](../../lib/widgets/tulip_motif.dart) — `FloatingWaveNavBar`, `SubjectTulipIcon`, `SubjectTulipPalette`, and `TulipBotanicalAccent`.
- [`lib/widgets/question_block_renderer.dart`](../../lib/widgets/question_block_renderer.dart) — Structured question/equation/option/subpart/diagram/table renderer.
- [`lib/widgets/confirmation_dialog.dart`](../../lib/widgets/confirmation_dialog.dart) — Reusable confirmation dialog for CRUD and maintenance actions.
- [`lib/screens/home_screen.dart`](../../lib/screens/home_screen.dart) — Home dashboard.
- [`lib/screens/subjects_chapters_screen.dart`](../../lib/screens/subjects_chapters_screen.dart) — Subjects & chapters browser + `_ChapterDetailScreen`.
- [`lib/screens/study_setup_screen.dart`](../../lib/screens/study_setup_screen.dart) — Mixed practice filter & session builder.
- [`lib/screens/question_viewer_screen.dart`](../../lib/screens/question_viewer_screen.dart) — Distraction-free question viewer, 3-question sliding cache, jump grid, and provenance sheet.
- [`lib/screens/my_lists_screen.dart`](../../lib/screens/my_lists_screen.dart) — Global/Subject/Chapter `Doubts`, `Needs Revision`, `Bookmarks`, `Solved`, and `Progress & History`.
- [`lib/screens/library_manage_screen.dart`](../../lib/screens/library_manage_screen.dart) — Package import preview/commit, question CRUD, and Out-of-Syllabus management.
- [`lib/screens/settings_screen.dart`](../../lib/screens/settings_screen.dart) — Theme switcher, offline backup/restore, cache management, and progress reset.

## 5. Automated Tests & Build Tooling
- [`test/widget_test.dart`](../../test/widget_test.dart) — 14 end-to-end automated test suites (`1,194` lines).
- [`tool/generate_prebuilt_db.dart`](../../tool/generate_prebuilt_db.dart) — CLI generator for `assets/prebuilt/navdeck_seed_v1.db`.
