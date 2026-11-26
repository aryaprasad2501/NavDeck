# NavDeck — Database Architecture, Content Storage & Performance Audit

## 1. Database Technology & Schema (`Schema Version 3`)

- **Engine**: `sqflite` (`SQLite` on Android) + `sqflite_common_ffi` (for desktop/CLI seed generation and automated tests).
- **Database File**: `/data/data/com.navdeck.study/databases/navdeck_v1.db`
- **Source File**: [`lib/data/app_database.dart`](../lib/data/app_database.dart)
- **Initialization & Prebuilt Seed Copy**:
  - On first launch, if `navdeck_v1.db` does not exist on disk, `AppDatabase._initDb()` copies the prebuilt binary SQLite database [`assets/prebuilt/navdeck_seed_v1.db`](../assets/prebuilt/navdeck_seed_v1.db) (`8` synthetic starter questions across Maths, Science, and Hindi) directly to the device's database directory and runs `_ensureV3Columns` to guarantee all `v3` columns and indexes exist.
  - On subsequent launches, `navdeck_v1.db` is opened directly in `< 15 ms` without re-copying or re-importing the starter fixture.

### Tables (`6` Core Tables)
1. **`question_banks`**:
   - `id TEXT PRIMARY KEY`, `name TEXT NOT NULL`, `version TEXT NOT NULL`, `description TEXT`, `package_hash TEXT`, `source_file_name TEXT`, `question_count INTEGER NOT NULL DEFAULT 0`, `imported_at TEXT NOT NULL`, `is_starter INTEGER NOT NULL DEFAULT 0`
2. **`subjects`**:
   - `id TEXT PRIMARY KEY`, `name TEXT NOT NULL`, `color_hex TEXT NOT NULL`, `icon_name TEXT NOT NULL`, `display_order INTEGER NOT NULL DEFAULT 0`, `is_archived INTEGER NOT NULL DEFAULT 0`, `created_at TEXT NOT NULL`, `updated_at TEXT NOT NULL`
3. **`chapters`**:
   - `id TEXT PRIMARY KEY`, `subject_id TEXT NOT NULL`, `name TEXT NOT NULL`, `chapter_number INTEGER NOT NULL DEFAULT 1`, `active_round_number INTEGER NOT NULL DEFAULT 1`, `is_archived INTEGER NOT NULL DEFAULT 0`, `created_at TEXT NOT NULL`, `updated_at TEXT NOT NULL`
4. **`questions`**:
   - `id TEXT PRIMARY KEY`, `bank_id TEXT`, `subject_id TEXT NOT NULL`, `chapter_id TEXT NOT NULL`, `source_question_number TEXT NOT NULL`, `question_type TEXT NOT NULL`, `difficulty TEXT NOT NULL`, `marks INTEGER NOT NULL DEFAULT 1`, `content_blocks_json TEXT NOT NULL`, `answer_blocks_json TEXT NOT NULL DEFAULT '[]'`, `plain_text_search TEXT NOT NULL DEFAULT ''`, `tags_json TEXT NOT NULL DEFAULT '[]'`, `has_diagram INTEGER NOT NULL DEFAULT 0`, `has_extraction_warning INTEGER NOT NULL DEFAULT 0`, `extraction_warning_note TEXT`, `needs_review INTEGER NOT NULL DEFAULT 0`, `is_doubt INTEGER NOT NULL DEFAULT 0`, `is_revision INTEGER NOT NULL DEFAULT 0`, `is_bookmark INTEGER NOT NULL DEFAULT 0`, `active_round_number INTEGER NOT NULL DEFAULT 1`, `solved_in_active_round INTEGER NOT NULL DEFAULT 0`, `last_solved_at TEXT`, `is_archived INTEGER NOT NULL DEFAULT 0`, `is_out_of_syllabus INTEGER NOT NULL DEFAULT 0`, `provenance_json TEXT NOT NULL DEFAULT '{}'`, `content_hash TEXT`, `created_at TEXT NOT NULL`, `updated_at TEXT NOT NULL`
5. **`solved_rounds`**:
   - `id TEXT PRIMARY KEY`, `question_id TEXT NOT NULL`, `chapter_id TEXT NOT NULL`, `subject_id TEXT NOT NULL`, `round_number INTEGER NOT NULL DEFAULT 1`, `solved_at TEXT NOT NULL`
6. **`practice_sessions`**:
   - `id TEXT PRIMARY KEY`, `title TEXT NOT NULL`, `filter_config_json TEXT NOT NULL`, `ordered_question_ids_json TEXT NOT NULL`, `per_question_status_json TEXT NOT NULL`, `current_index INTEGER NOT NULL DEFAULT 0`, `is_completed INTEGER NOT NULL DEFAULT 0`, `started_at TEXT NOT NULL`, `updated_at TEXT NOT NULL`

### Indexes (`10` Indexes for Fast Filtering & Pagination)
- `idx_chapters_subject ON chapters(subject_id, is_archived, chapter_number)`
- `idx_questions_chapter ON questions(chapter_id, is_archived)`
- `idx_questions_subject ON questions(subject_id, is_archived)`
- `idx_questions_solved ON questions(solved_in_active_round, is_archived)`
- `idx_questions_doubt ON questions(is_doubt, is_archived)`
- `idx_questions_revision ON questions(is_revision, is_archived)`
- `idx_questions_bookmark ON questions(is_bookmark, is_archived)`
- `idx_questions_meta ON questions(difficulty, question_type, is_archived)`
- `idx_questions_oos ON questions(is_out_of_syllabus, is_archived)`
- `idx_solved_rounds_q ON solved_rounds(question_id, round_number)`

---

## 2. CRUD Confirmation Rules vs. Confirmation-Free Study Flow

| User Action | Confirmation Dialog Required? | Implementation Details |
|---|---|---|
| **Browse subjects, chapters, questions, Next/Previous, Jump Grid** | **No (Confirmation-Free)** | Immediate navigation in `SubjectsChaptersScreen` and `QuestionViewerScreen`. |
| **Toggle `Solved`, `Doubt`, `Needs Revision`, `Bookmark`** | **No (Confirmation-Free)** | Immediate 1-tap toggle in `QuestionViewerScreen` for frictionless study flow. |
| **Create / Rename Subject or Chapter** | **Explicit Form Save** | Modal form dialog with `Cancel` and `Save`. |
| **Archive or Delete Subject / Chapter** | **Yes (`ConfirmationDialog`)** | Shows affected question count and offers safe **Archive** vs permanent **Delete**. |
| **Save Edited Question** | **Yes (`ConfirmationDialog`)** | Confirm before overwriting question statement/metadata in `LibraryManageScreen`. |
| **Delete Question or Question Bank** | **Yes (`ConfirmationDialog`, destructive)** | Requires explicit confirmation before deleting records. |
| **Mark Question Out of Syllabus** | **Yes (`ConfirmationDialog`)** | Exact prompt: `"Remove from study library?"` (`Cancel` / `Confirm`). |
| **Start Fresh Round / Reset Study Progress** | **Yes (`ConfirmationDialog`)** | Confirms incrementing the round number or resetting progress. |
| **Import `.navdeck` / `.json` / `.pdf` Package** | **Yes (Import Preview & Duplicate Mode Dialog)** | Shows package title, version, subject/chapter/question counts, warnings, and duplicate resolution mode (`Skip Duplicates`, `Update Existing`, `Keep Both`) before transactional SQLite commit. |

---

## 3. Performance Architecture & Measured Benchmarks

1. **Bounded Memory in `QuestionViewerScreen`**:
   - Stores only lightweight `List<String> _queueIds` for the session queue and fetches full `QuestionModel` records only for `[currentIndex - 1, currentIndex, currentIndex + 1]` (`_loadQuestionWindow`, lines 69–105), evicting distant entries when cache size exceeds `30`.
2. **Paginated Study Lists & Library Management**:
   - `MyListsScreen` and `LibraryManageScreen` fetch `50` questions per page (`LIMIT 50 OFFSET N`) as the user scrolls, wrapping list items in `RepaintBoundary`.
3. **Background Isolate Parsing**:
   - `PackageService` parses large `questions.json` payloads on a background isolate via Flutter's `compute(_parseQuestionsIsolate, ...)` when payload size exceeds `20 KB`.
4. **Measured 2,000-Question Benchmark (`test/widget_test.dart` Test #20)**:
   - Transactional import of `2,000` questions: **`1,127 ms`**
   - Filter matching question IDs across `2,000` questions: **`4 ms`**
   - Shuffled practice session creation: **`18 ms`**
   - 3-question sliding window fetch (`windowNav3`): **`5 ms`**
   - Paginated 50-row query (`paginated50`): **`4 ms`**
   - Toggle `Solved` + study tag (`toggleSolvedAndTag`): **`13 ms`**
   - Cold startup initialization on `emulator-5554` (`startup_init_ms`): **`~65–110 ms`**
   - Question Next/Previous navigation on `emulator-5554` (`question_nav_ms`): **`1–4 ms`**
