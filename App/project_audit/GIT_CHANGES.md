# NavDeck — Git & Working Tree Status

## 1. Repository Status (`git status --short`)

- **Command Executed**:
  ```powershell
  Set-Location D:\NavDeck; git status --short
  ```
- **Actual Output**:
  ```text
  fatal: not a git repository (or any of the parent directories): .git
  ```
- **Explanation**:
  - `D:\NavDeck` was created directly as a standalone local Flutter project directory on `D:\` and has not had `git init` initialized yet.
  - Per the audit instructions (*"Do not commit, revert, reset or discard changes"*), no Git repository was initialized or modified during this audit.

---

## 2. Complete Project Source File Inventory (`D:\NavDeck`)

All application source files currently present in `D:\NavDeck` (excluding `build/`, `.dart_tool/`, and `project_audit/`):

| Relative Path | Last Modified | Size (Bytes) | Role |
|---|---|---:|---|
| `pubspec.yaml` | `2026-10-28` | `1,636` | Package configuration, dependencies, and bundled asset declarations |
| `README.md` | `2026-10-28` | `6,842` | Project setup, `.navdeck` package format spec, and architecture guide |
| `lib/main.dart` | `2026-10-29` | `2,980` | App entry point, startup metric logging, `NavDeckApp`, and `MainNavigationShell` |
| `lib/theme/navdeck_theme.dart` | `2026-10-28` | `9,814` | `NavDeckColors`, `NavDeckTheme` (Light & Dark), and `NavDeckLogoIcon` |
| `lib/models/models.dart` | `2026-10-28` | `23,145` | Core data models (`SubjectModel`, `ChapterModel`, `QuestionModel`, `QuestionProvenance`, `ContentBlock`, `PracticeSessionModel`, etc.) |
| `lib/data/app_database.dart` | `2026-10-28` | `8,920` | SQLite `v3` schema, prebuilt seed DB copy, migrations, and 10 indexes |
| `lib/data/study_repository.dart` | `2026-10-28` | `31,840` | All SQLite queries, transactional imports, round logic, Out-of-Syllabus, and session persistence |
| `lib/state/app_state.dart` | `2026-10-28` | `6,412` | `ChangeNotifier` state coordinating UI refreshes, theme mode, active sessions, and repository actions |
| `lib/services/package_service.dart` | `2026-10-29` | `29,480` | `.navdeck` / `.zip` / `.json` parser, validator, nested archive unwrapping, and backup/restore service |
| `lib/services/pdf_import_service.dart` | `2026-10-28` | `6,910` | Standalone PDF text extraction (`pdfrx`) and candidate question splitter |
| `lib/services/sample_package_generator.dart` | `2026-10-28` | `18,450` | Synthetic Class 10 development fixture generator (8 questions across Maths, Science, Hindi) |
| `lib/widgets/tulip_motif.dart` | `2026-10-29` | `16,890` | `FloatingWaveNavBar`, `SubjectTulipIcon`, `SubjectTulipPalette`, and `TulipBotanicalAccent` |
| `lib/widgets/question_block_renderer.dart` | `2026-10-29` | `14,620` | Structured renderer for `text`, `latex`, `hindi_text`, `image`, `table`, `case_passage`, `options`, and `subparts` blocks |
| `lib/widgets/confirmation_dialog.dart` | `2026-10-28` | `2,490` | Reusable CRUD confirmation dialog component |
| `lib/screens/home_screen.dart` | `2026-10-29` | `21,450` | Dashboard hero card with tulip accent, Continue Studying card, global study list cards, and quick actions |
| `lib/screens/subjects_chapters_screen.dart` | `2026-10-29` | `38,120` | Subject & chapter browser with tulip subject icons, chapter detail modal, round reset, and subject/chapter CRUD |
| `lib/screens/study_setup_screen.dart` | `2026-10-29` | `20,890` | Multi-subject/chapter practice builder with difficulty, format, unsolved-only, and shuffle controls |
| `lib/screens/question_viewer_screen.dart` | `2026-10-28` | `32,640` | Distraction-free question viewer, 3-question window loader, tags, solved toggle, jump grid, and provenance sheet |
| `lib/screens/my_lists_screen.dart` | `2026-10-29` | `27,910` | Paginated `Doubts`, `Needs Revision`, `Bookmarks`, `Solved` (current & past rounds), and `Progress & History` |
| `lib/screens/library_manage_screen.dart` | `2026-10-28` | `46,320` | Package/PDF import with preview & cancellation, question CRUD, Out-of-Syllabus toggle/filter/restore |
| `lib/screens/settings_screen.dart` | `2026-10-28` | `12,480` | Theme selector (`System`, `Warm Cream`, `Calm Dark`), full ZIP backup/restore, cache cleanup, and progress reset |
| `test/widget_test.dart` | `2026-10-29` | `46,190` | 14 comprehensive automated test suites covering DB, performance, Out-of-Syllabus, provenance, Batch 02, and Tulip UI |
| `tool/generate_prebuilt_db.dart` | `2026-10-28` | `2,810` | Offline tool to generate `assets/prebuilt/navdeck_seed_v1.db` |
