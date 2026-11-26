# NavDeck — Audit of Previously Queued Implementation Tasks

This document reports the exact implementation status of the four major incremental tasks executed on `D:\NavDeck`, verified directly against the Dart source code, SQLite database, automated tests, and running `Pixel_8` (`emulator-5554`) emulator.

---

## A. Out-of-Syllabus Question Handling

### 1. Implementation Status: **IMPLEMENTED & VERIFIED**
- **Database Support** ([`lib/data/app_database.dart`](../lib/data/app_database.dart) lines 34–68, 166):
  - Column `is_out_of_syllabus INTEGER NOT NULL DEFAULT 0` in the `questions` table, backed by index `idx_questions_oos ON questions(is_out_of_syllabus, is_archived)`.
  - Automatically added via idempotent migration in `_onUpgrade` (`oldVersion < 3`) and `_ensureV3Columns`.
- **Subtle UI Placement**:
  - **Not** shown on `HomeScreen`, `SubjectsChaptersScreen`, or `QuestionViewerScreen`.
  - Placed inside the 3-dot overflow menu (`PopupMenuButton<String>`) of each question row in [`LibraryManageScreen`](../lib/screens/library_manage_screen.dart) (lines 483–511) with a muted icon (`Icons.remove_Road_outlined` / `Icons.block_flipped`) and muted text `'Mark out of syllabus'`.
  - Also placed inside the question edit dialog under a subtle bottom row (`'Mark out of syllabus'`) in [`LibraryManageScreen`](../lib/screens/library_manage_screen.dart) (lines 900–924).
- **Confirmation Dialog**:
  - Uses [`ConfirmationDialog.show`](../lib/widgets/confirmation_dialog.dart) with exact title: `"Remove from study library?"` and message: `"This question may not belong to the current syllabus. It will be removed from normal practice and marked as out of syllabus. You can recover it from Recently Deleted if needed."` (`Cancel` / `Confirm`).
  - Cancelling leaves all database records and active sessions unchanged.
- **Exclusion from Normal Practice & Counts**:
  - Every normal query in [`StudyRepository`](../lib/data/study_repository.dart) (`getDashboardCounts`, `getAllChapterCounts`, `getMatchingQuestionIdsForPractice`, `queryQuestions` when `onlyOutOfSyllabus == false`) filters `is_out_of_syllabus = 0 AND is_archived = 0`.
  - When a question is marked Out of Syllabus, [`StudyRepository.setQuestionOutOfSyllabus`](../lib/data/study_repository.dart) (lines 684–748) also removes the `questionId` from any active incomplete `practice_sessions` queue (`ordered_question_ids_json` and `per_question_status_json`) and clamps `current_index` so an in-progress session never crashes or renders the excluded question.
- **Preservation of History & Restoration**:
  - Marking Out of Syllabus only flips `is_out_of_syllabus = 1` and `updated_at`; it **never** deletes rows from `solved_rounds`, nor does it clear `is_doubt`, `is_revision`, `is_bookmark`, or `solved_in_active_round`.
  - Toggling the `'Out of Syllabus'` filter chip at the top of `LibraryManageScreen` displays all excluded questions with an `"Out of Syllabus"` badge and a `'Restore to library'` action (`isOutOfSyllabus: false`), which immediately restores the question and all its prior tags/solved history.
- **Screenshot Evidence**:
  - `screenshots/out_of_syllabus/oos_overflow_menu.png`
  - `screenshots/out_of_syllabus/oos_confirmation_dialog.png`
  - `screenshots/out_of_syllabus/oos_filtered_list_and_restore.png`

---

## B. Content Pipeline, `.navdeck` Package Format & Source Metadata

### 1. Implementation Status: **IMPLEMENTED & VERIFIED**
- **Supported Import Formats** ([`lib/services/package_service.dart`](../lib/services/package_service.dart)):
  1. `.navdeck` or `.zip` archive (supports both direct `.navdeck` archives and outer wrapper `.zip` archives that contain an inner `.navdeck` file).
  2. Standalone `.json` question-bank file.
  3. Standalone `.pdf` file via [`PdfImportService`](../lib/services/pdf_import_service.dart) with candidate extraction, warning flags, and merge/split preview before commit.
- **`.navdeck` Schema & Structure (`schemaVersion: "1.0.0"`)**:
  - `manifest.json`: Package metadata (`bankId`/`bank_id`, `title`/`name`, `schemaVersion`, `subjectId`, `chapters`, `questionCount`, `includesAnswersAndSolutions`, `files`, `note`).
  - Optional `catalog.json`: Subject and chapter definitions with `slug`, `order`, `questionCount`, and `pdfFile` references.
  - `questions.json`: List of structured questions supporting both `snake_case` and `camelCase` keys (`id`, `subjectId`, `chapterId`, `questionNumber`, `questionType`, `difficulty`, `marks`, `stem`/`questionText`/`content_blocks`, `options`, `assertion`, `reason`, `casePassage`, `subparts`, `answer_blocks`/`answerText`, `provenance`/`source`).
  - Optional `assets/` directory for diagram images and optional printable PDFs, copied into `<appDocsDir>/navdeck_assets/<bankId>/` only after validation succeeds.
- **Source & Provenance Metadata** ([`QuestionProvenance` in `lib/models/models.dart`](../lib/models/models.dart) lines 113–211):
  - Stored in `questions.provenance_json` (`TEXT NOT NULL DEFAULT '{}'`).
  - Supports `SourceType` enum:
    - `official_previous_year_question` (`Official CBSE PYQ`)
    - `official_sample_paper` (`Official CBSE Sample Paper`)
    - `official_exemplar_or_board_bank` (`NCERT Exemplar / Board Bank`)
    - `original_cbse_pattern_practice` (`CBSE-Pattern Practice`)
    - `custom_user_added` (`Custom / User Added`)
    - `unverified_or_unspecified` (`Unverified / Unspecified`)
  - Tracks `sourceLabel`, `examBody`, `classLevel`, `year`, `session`, `paperCode`, `setNumber`, `section`, `officialQuestionNumber`, `verificationStatus` (`verified` vs `unverified`), `adaptationNotes`, and `pageNumber`.
  - **Strict Provenance Honesty**: Missing provenance defaults to `SourceType.unverifiedOrUnspecified` and `verificationStatus: 'unverified'`. The app never invents a board year or claims an unverified question is an official CBSE PYQ.
- **UI Presentation of Provenance**:
  - Kept off the main `QuestionViewerScreen` reading surface so equations and options remain uncluttered.
  - Accessible by tapping `Q.<N> ⓘ` at the top-right of the question card, opening `_showQuestionDetailsSheet` (`screenshots/question_viewer/question_details_provenance_batch02.png`).

---

## C. Batch 2 Import (`NavDeck_Maths_Batch02_Questions_Only.zip`) & End-to-End Validation

### 1. Implementation Status: **IMPLEMENTED & VERIFIED**
- **Archive Location & Structure**:
  - Found at `C:\Users\WORK\Downloads\NavDeck_Maths_Batch02_Questions_Only.zip` (`106,766` bytes).
  - Contains `NavDeck_Maths_Batch02.navdeck` (`56,203` bytes), `Question_Bank.pdf`, `manifest.json`, `catalog.json`, `questions.json`, `README.txt`, and 4 chapter printable PDFs (`01_Some_Applications_of_Trigonometry.pdf` through `04_Probability.pdf`).
- **Parser Compatibility Fix Applied During Batch 2 Task**:
  - Inspected `NavDeck_Maths_Batch02.navdeck` before importing and discovered that Batch 2 uses `camelCase` keys (`bankId`, `title`, `subjectId`, `chapterId`, `questionType`, `stem`, `casePassage`, `subparts`, `assertion`, `reason`, `source.type`) and wraps `NavDeck_Maths_Batch02.navdeck` inside the outer `.zip`.
  - Updated [`PackageService`](../lib/services/package_service.dart) to automatically unwrap nested `.navdeck` archives inside a `.zip` and convert `options` maps/lists, `assertion`/`reason` fields, `casePassage`, and `subparts` into structured `ContentBlock` items (`options` and `subparts` blocks) rendered natively by [`QuestionBlockRenderer`](../lib/widgets/question_block_renderer.dart).
- **Verified Counts & Chapter Mapping**:
  - **Expected vs Imported**: `40` expected, `40` imported (`0` missing, `0` duplicates, `40` distinct stable IDs).
  - **Subject**: `Mathematics Standard` (`id: mathematics-standard`).
  - **Chapters (`4` chapters, `10` questions each)**:
    1. `Some Applications of Trigonometry` (`10` questions: `b02-q01` .. `b02-q10`)
    2. `Surface Areas and Volumes` (`10` questions: `b02-q01` .. `b02-q10`)
    3. `Statistics` (`10` questions: `b02-q01` .. `b02-q10`)
    4. `Probability` (`10` questions: `b02-q01` .. `b02-q10`)
  - **Question Types (`40` total)**: `4` MCQ, `4` Assertion-Reason, `12` Very Short Answer (`2M`), `8` Short Answer (`3M`), `8` Long Answer (`5M`), `4` Case-Based (`4M` with `(i)`, `(ii)`, `(iii)(a)`, `(iii)(b)` subparts).
  - **Provenance**: All 40 questions carry `sourceType: originalCbsePatternPractice` (`CBSE-Pattern Practice`), `verificationStatus: 'unverified'`, and `includesAnswersAndSolutions: false` (`0` answers/solutions in Batch 02).
- **Persistence & Re-Import Verification**:
  - Imported via the live `LibraryManageScreen` preview & transactional commit flow on `emulator-5554` (`screenshots/library_import/import_preview_batch02.png` and `library_after_batch02_import.png`).
  - Force-stopped and restarted `com.navdeck.study` on `emulator-5554`: all `48` total questions (`8` starter + `40` Batch 02) and solved/doubt tags persisted in SQLite.
  - Tested duplicate re-import in `Update Existing` mode (`test/widget_test.dart` test #23): `inserted: 0, updated: 40`, with existing `Solved`, `Doubt`, `Revision`, `Bookmark`, and `Out of Syllabus` states preserved.

---

## D. Refined Tulip-Inspired UI Polish & Floating Navigation

### 1. Implementation Status: **IMPLEMENTED & VERIFIED**
- **Floating Wavy Pill Bottom Navigation** ([`FloatingWaveNavBar` in `lib/widgets/tulip_motif.dart`](../lib/widgets/tulip_motif.dart)):
  - Replaces the full-width `NavigationBar` in [`MainNavigationShell`](../lib/main.dart).
  - Features a floating rounded pill silhouette (`height: 68`, `SafeArea` margin `14, 2, 14, 10`) with a subtle organic top wave crest aligned over the selected tab, a soft internal blush wave ribbon, and a rose-pink active icon capsule.
- **Subject Tulip Icons & Home Greeting Botanical Accent**:
  - [`SubjectTulipIcon`](../lib/widgets/tulip_motif.dart) renders a vector 3-petal tulip icon in dusty rose (`#D98A9C`) for `Mathematics` / `Mathematics Standard`, soft lavender (`#9B8EC7`) for `Science`, and muted sage-green (`#7FA99B`) for `Hindi` across `SubjectsChaptersScreen`, `StudySetupScreen`, and `MyListsScreen`.
  - [`TulipBotanicalAccent`](../lib/widgets/tulip_motif.dart) renders a delicate two-tulip spray on the right side of the `"Hello, Navya ✨"` hero card on `HomeScreen` and in empty-list states.
  - Verified in both Light Mode (`screenshots/home/home_light.png`, `screenshots/subjects/subjects_light.png`) and Dark Mode (`screenshots/dark_mode/home_dark.png`, `screenshots/dark_mode/subjects_dark.png`).
