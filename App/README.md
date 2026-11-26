# NavDeck — Personal Offline-First Question-Practice Application

**Your questions. Your practice.**

NavDeck (`com.navdeck.study`) is a lightweight, offline-first Android study application built in Flutter & Dart for Class 10 question-bank practice. Rather than acting as a plain PDF viewer, NavDeck extracts and structures questions into a clean, chapter-wise study engine with LaTeX mathematics rendering, Hindi/Devanagari Unicode support, multi-subject randomized practice rounds, and independent study lists.

---

## 1. Architecture & Project Structure

```text
D:\NavDeck\
├── android\                      # Android app configuration (com.navdeck.study, portrait)
├── assets\
│   ├── db\navdeck_prebuilt_v2.db # Prebuilt versioned SQLite database initialized on first launch
│   ├── icons\app_icon.png        # Custom stacked-card study deck icon
│   └── samples\
│       ├── class10_starter.navdeck  # Bundled Class 10 example package
│       ├── right_triangle_trig.png  # Bundled starter diagram asset
│       └── convex_lens_ray.png      # Bundled starter diagram asset
├── lib\
│   ├── main.dart                 # Application entry point & bottom navigation shell
│   ├── data\
│   │   ├── app_database.dart     # Versioned SQLite database (v3) & migrations
│   │   └── study_repository.dart # Transactional CRUD, round engine & context-aware queries
│   ├── models\
│   │   └── models.dart           # Subject, Chapter, QuestionBank, ContentBlock, Session models
│   ├── services\
│   │   ├── package_service.dart  # .navdeck ZIP/JSON parser, exporter & full backup service
│   │   ├── pdf_import_service.dart      # Standalone PDF text extraction & page crop fallback
│   │   └── sample_package_generator.dart # Class 10 Math, Science & Hindi sample builder
│   ├── state\
│   │   └── app_state.dart        # Reactive ChangeNotifier coordinating study state & theme
│   ├── theme\
│   │   └── navdeck_theme.dart    # Warm Cream / Muted Rose / Lavender / Sage Green theme & logo
│   ├── widgets\
│   │   ├── confirmation_dialog.dart     # Reusable CRUD & Out-of-Syllabus confirmation dialog
│   │   └── question_block_renderer.dart # Structured block, LaTeX math, table & diagram renderer
│   └── screens\
│       ├── home_screen.dart              # Dashboard, Continue Studying & global shortcuts
│       ├── subjects_chapters_screen.dart # Subject/Chapter browser, reordering & safe CRUD
│       ├── study_setup_screen.dart       # Multi-subject/chapter filter & randomized session setup
│       ├── question_viewer_screen.dart   # Core question viewer, navigator & Fresh Round prompt
│       ├── my_lists_screen.dart          # Context-aware Doubts, Revision, Bookmarks, Solved & History
│       ├── library_manage_screen.dart    # Package/PDF import preview, editor & duplicate handler
│       └── settings_screen.dart          # Theme selector, backup/restore, storage & progress reset
├── test\
│   └── widget_test.dart          # Automated test suite verifying all 20 core requirements
└── tool\
    └── generate_assets.dart      # Generates sample .navdeck archive & launcher icons
```

---

## 2. Dependency Choices

| Package | Version | Purpose | License |
| :--- | :--- | :--- | :--- |
| `sqflite` | `^2.4.2` | Offline transactional SQLite storage with indexes & foreign keys | BSD-2-Clause |
| `flutter_math_fork` | `^0.7.4` | Bundled offline KaTeX rendering for inline `$...$` and display equations | Apache-2.0 / MIT |
| `pdfrx` | `^2.2.24` | Local PDF text extraction and high-DPI page-crop rendering during import | MIT |
| `archive` | `^4.0.9` | Reading/writing portable `.navdeck` ZIP packages and backup archives | MIT |
| `file_picker` | `^10.3.10` | Selecting `.navdeck`, `.json`, `.zip`, and `.pdf` files from device storage | MIT |
| `path_provider` & `path` | `^2.1.5` / `^1.9.1` | Managing app-private asset and backup directories | BSD-3-Clause |
| `provider` | `^6.1.5+1` | Lightweight reactive state management | MIT |
| `crypto` & `uuid` | `^3.0.0` / `^4.5.1` | Content hashing for duplicate/change detection and stable IDs | BSD-3-Clause / MIT |
| `image` | `^4.0.0` | Local diagram PNG encoding and verification | MIT |
| `share_plus` | `^12.0.2` | Exporting `.navdeck` banks and backup archives | BSD-3-Clause |
| `sqflite_common_ffi` | `^2.3.7+1` (dev) | Running automated SQLite integration tests on desktop/CI | BSD-2-Clause |

---

## 3. NavDeck Question-Bank Package Schema (`.navdeck` v1.0)

A `.navdeck` file is a portable, versioned ZIP archive containing:
- `manifest.json`
- `questions.json`
- `assets/` (optional directory for diagrams or cropped page images)
- Optional printable `.pdf` for reference

### Supported Source Types & Provenance Metadata (`provenance`)
Every question in `questions.json` may include an optional `provenance` (or `source`) object:
- **`sourceType`** (supported values):
  - `official_sample_paper` — Official Sample Paper
  - `official_previous_year_question` — Official Previous Year Question (PYQ)
  - `ncert_textbook` — NCERT Textbook
  - `ncert_exemplar` — NCERT Exemplar
  - `adapted_practice` — Adapted Practice
  - `original_cbse_pattern_practice` — Original CBSE-Pattern Practice
  - `unverified` — Unverified (default when `sourceType` is omitted)
- **Optional Provenance Fields** (omitted or `null` when unknown — NavDeck never invents missing provenance fields):
  - `sourceTitle` (`String?`): Source document or paper title
  - `year` (`int?`): Publication or examination year
  - `originalQuestionNumber` (`String?`): Question number in the original source paper
  - `paperCode` (`String?`): Paper set or code (e.g., `"30/1/1"`)
  - `sourceUrl` (`String?`): Official source URL
  - `verificationStatus` (`String?`): Verification state (e.g., `"verified_by_author"`, `"synthetic_fixture"`)
  - `adaptationNotes` (`String?`): Notes describing adaptations, where applicable

### `manifest.json` Example
```json
{
  "schemaVersion": "1.0",
  "bankId": "navdeck_class10_starter_v1",
  "name": "Synthetic Class 10 Development Fixture (Math, Science & Hindi)",
  "version": "1.0.0",
  "description": "Synthetic development & test fixture demonstrating LaTeX equations, diagrams, subparts, Hindi Unicode, and provenance metadata. Not official CBSE content."
}
```

### `questions.json` Example
```json
{
  "schemaVersion": "1.0",
  "bankId": "navdeck_class10_starter_v1",
  "questions": [
    {
      "id": "q_math_quad_01",
      "subjectId": "subj_mathematics",
      "subjectName": "Mathematics",
      "chapterId": "chap_math_quadratic",
      "chapterName": "Quadratic Equations",
      "sourceBankId": "navdeck_class10_starter_v1",
      "sourceQuestionNumber": "1",
      "difficulty": "Easy",
      "questionType": "MCQ",
      "marks": 1,
      "schemaVersion": "1.0",
      "contentBlocks": [
        {
          "type": "paragraph",
          "text": "If the roots of $2x^2 - kx + 8 = 0$ are real and equal, find $k$:"
        },
        {
          "type": "options",
          "options": [
            { "key": "A", "text": "$4$" },
            { "key": "B", "text": "$8$" }
          ]
        },
        {
          "type": "image",
          "assetPath": "assets/right_triangle_trig.png",
          "caption": "Optional verified diagram"
        }
      ],
      "answerBlocks": [
        {
          "type": "math",
          "latex": "(-k)^2 - 4(2)(8) = 0 \\implies k = 8"
        }
      ],
      "provenance": {
        "sourceType": "original_cbse_pattern_practice",
        "sourceTitle": "NavDeck Synthetic Practice Fixture",
        "originalQuestionNumber": "1",
        "verificationStatus": "synthetic_fixture",
        "adaptationNotes": "Synthetic CBSE-pattern quadratic discriminant MCQ created for development testing."
      }
    }
  ]
}
```

---

## 4. Setup, Testing, Import, Backup & Build Instructions

### Run Automated Tests & Static Analysis
```powershell
cd D:\NavDeck
flutter pub get
flutter analyze
flutter test
```

### Build the Android Debug APK
```powershell
cd D:\NavDeck
flutter build apk --debug
```
The compiled debug APK is generated at:
`D:\NavDeck\build\app\outputs\flutter-apk\app-debug.apk`

### Importing Question Banks in the App
1. **Bundled Starter Deck**: On the **Home** screen (or **Library** tab), tap **Load Class 10 Starter Sample Deck** to preview and publish 8 verified Class 10 questions across Mathematics, Science, and Hindi (`हिंदी एवं द्विभाषी अभ्यास`).
2. **Structured `.navdeck` / `.json` Package**: Open the **Library** tab → tap **Import .navdeck / JSON** → review the parsed questions and duplicate-handling mode (`Update & preserve progress`, `Skip`, or `Import as distinct copy`) → tap **Confirm & Publish**.
3. **Standalone PDF**: Open the **Library** tab → tap **Import Standalone PDF** → select any PDF file → review automatically segmented questions, merge/split boundaries, edit text, or tap **Attach Page Diagram / Crop** to render a high-resolution crop of any PDF page region before publishing.
4. **Out-of-Syllabus Question Maintenance**: Inside **Library & Question Banks**, open a bank (or edit a question) → tap the subtle three-dot menu (`⋯`) on a question (or expand **More actions** in Edit Question) → select **Mark out of syllabus**. Confirmed questions are excluded from practice queues and counts while retaining all content, IDs, tags, and solved history, and can be restored anytime via the **Out of Syllabus** filter.

### Offline Backup & Restore
- Open **Settings** (top-right gear icon on Home) → **Create Full Backup Archive** to export all SQLite tables and private image assets into a single `.zip` backup file.
- Tap **Restore Backup Archive** to restore all question banks, diagrams, tags, and round histories offline.

---

## 5. Performance Architecture & Measured Benchmarks

NavDeck is engineered for instant startup, smooth rendering, and zero-lag navigation even with thousands of questions:

1. **Prebuilt Versioned SQLite Database (`assets/db/navdeck_prebuilt_v2.db`)**:
   - On first launch, `AppDatabase` atomically copies the bundled SQLite database via a temporary `.tmp` file rename and materializes bundled diagram PNGs into app-private storage without running slow JSON/ZIP re-imports.
   - Single-flight database initialization (`Completer<Database>`) prevents concurrent initialization races.
2. **Sliding-Window Question Viewer (`QuestionViewerScreen`)**:
   - Never loads the entire practice queue into memory. Only `List<String> _queueIds` is held in memory while a bounded 3-question sliding window (`currentIndex - 1` to `currentIndex + 1`, capped at 30 cached questions) loads full question blocks on demand.
3. **Indexed SQL Queries & Paginated Lists (`StudyRepository` & `MyListsScreen`)**:
   - `StudySetupScreen` uses `getMatchingQuestionIdsForPractice()` to count and select matching question IDs using composite SQLite indexes (`idx_questions_chapter_diff_type`) without decoding JSON content blocks.
   - `SubjectsChaptersScreen` aggregates all chapter progress counts in a single `GROUP BY q.chapter_id` query instead of N+1 queries.
   - `MyListsScreen` uses `LIMIT 50 OFFSET N` pagination with lazy scroll loading and `RepaintBoundary` isolation.
4. **Background Isolate Processing & SHA-256 Asset Deduplication**:
   - `.navdeck` ZIP extraction runs off the main UI thread via `compute(_decodeZipIsolate, bytes)`.
   - Imported diagram assets are content-addressed by SHA-256 hash (`<sha256_prefix16>_<sanitized_name>`) to eliminate duplicate image files on disk.
   - Standalone PDF imports provide live page-by-page progress feedback, cooperative cancellation (`PdfImportCancelToken`), and automatic cleanup of temporary crops on cancellation.

### Measured 2,000-Question Benchmark Timings (`test/widget_test.dart`)

| Operation (2,000 Questions Across 5 Chapters) | Measured Time |
| :--- | :--- |
| Transactional batch import of 2,000 questions | **1,064 ms** (`0.53 ms` / question) |
| Indexed multi-filter ID lookup (`getMatchingQuestionIdsForPractice`) | **4 ms** |
| Randomized Fisher–Yates session creation & persistence | **17 ms** |
| Sliding-window fetch for Previous/Next navigation (3 questions) | **4 ms** |
| Paginated list query (`LIMIT 50 OFFSET 0`) | **3 ms** |
| Marking Solved + updating Doubt tag + persisting session state | **12 ms** |

### Measured Release-Mode Timings on Android (`Pixel_8` API 36)

| Runtime Scenario (`app-release.apk`) | Measured Time |
| :--- | :--- |
| First-launch cold start (atomic prebuilt DB copy + asset setup + UI ready) | **809 ms** (`startup_init_ms`) / **2,844 ms** (`Displayed`) |
| Subsequent cold start (prebuilt SQLite DB already initialized) | **511–640 ms** (`startup_init_ms`) / **1,156–1,477 ms** (`Displayed`) |
| Warm start (returning from Home/Recents) | **18 ms** (`WaitTime`) |
| Question Viewer `Next` / `Previous` sliding-window navigation | **14–32 ms** (`question_nav_ms`) |


