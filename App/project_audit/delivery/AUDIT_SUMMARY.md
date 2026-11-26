# NavDeck — Executive Project Audit Summary

- **Project**: `D:\NavDeck` (`com.navdeck.study`)
- **Audit Date**: `2026-10-29`
- **Target Device Tested**: `Pixel_8` (`emulator-5554`, Android `14` / API `34`, `1080×2400` @ `420dpi`)
- **Static Analysis & Automated Tests**: `flutter analyze` $\rightarrow$ **`No issues found!`** | `flutter test` $\rightarrow$ **`14 / 14` test suites passed**

---

## 1. Confirmed Working Features

1. **Offline-First SQLite Architecture (`Schema v3`)**:
   - Prebuilt seed database (`assets/prebuilt/navdeck_seed_v1.db`) copied once on first launch; 6 tables and 10 indexes support fast filtering and pagination without loading the full question bank into memory.
2. **Floating Wavy Pill Bottom Navigation & Tulip Motif**:
   - [`FloatingWaveNavBar`](../../lib/widgets/tulip_motif.dart) sits slightly above the bottom edge with a gentle wavy top contour, soft blush interior ribbon, rose-pink active icon badge, and quiet inactive icons across all 5 destinations (`Home`, `Subjects`, `Practice`, `My Lists`, `Library`).
   - [`SubjectTulipIcon`](../../lib/widgets/tulip_motif.dart) displays consistent vector tulip icons in dusty rose (`#D98A9C`) for `Mathematics` / `Mathematics Standard`, soft lavender (`#9B8EC7`) for `Science`, and muted sage-green (`#7FA99B`) for `Hindi` across `SubjectsChaptersScreen`, `StudySetupScreen`, and `MyListsScreen`.
   - [`TulipBotanicalAccent`](../../lib/widgets/tulip_motif.dart) graces the top-right of the `"Hello, Navya ✨"` hero card on `HomeScreen` and empty-list states in both Light Mode and Dark Mode.
3. **Structured `.navdeck` Content Pipeline & Provenance Metadata**:
   - Imports `.navdeck`, `.zip` (including outer ZIPs wrapping inner `.navdeck` files), and `.json` packages transactionally with pre-commit preview and duplicate resolution (`Skip Duplicates`, `Update Existing`, `Keep Both`).
   - Persists structured `QuestionProvenance` (`SourceType`, `verificationStatus`, `year`, `paperCode`, `adaptationNotes`, etc.) and displays it on demand via the subtle `Q.<N> ⓘ` Question Details bottom sheet in `QuestionViewerScreen`.
4. **Batch 02 Maths Package (`40` Questions) Imported & Verified**:
   - All `40` questions from `NavDeck_Maths_Batch02_Questions_Only.zip` (`NavDeck_Maths_Batch02.navdeck`) are imported into `Mathematics Standard` across 4 chapters (`10` questions each), rendering MCQ options, Assertion-Reason blocks, and Case-Based passages/subparts cleanly.
5. **Round-Based Study System, Independent Tags & Out-of-Syllabus Handling**:
   - Marking a question `Solved` records it in `solved_rounds` for the chapter's `active_round_number`, excludes it from future unsolved queues in the current round, and triggers the `Round Complete! 🎉` sheet when a session finishes.
   - `Doubt`, `Needs Revision`, and `Bookmark` tags work independently of `Solved` and filter by Global, Subject, Chapter, Difficulty, Question Type, and keyword search.
   - `Mark out of syllabus` requires confirmation (`"Remove from study library?"`), excludes the question from normal practice and dashboard counts, prunes active session queues, and supports 1-tap restoration from the `Out of Syllabus` filter in `LibraryManageScreen` with all prior tags and round history preserved.

---

## 2. Implemented But Not Fully Tested Features

- **Physical Android Handset Release-Mode Profiling**:
  - Performance benchmarks (`2,000` questions in `flutter test`) and live runs on the `Pixel_8` (`x86_64`) emulator are verified, but profiling a `--release` arm64 build on Navya's physical Android phone has not yet been executed.
- **Full-Library ZIP Backup Restore on Large Multi-Batch Libraries**:
  - Tested in automated test suite #15 (`test/widget_test.dart`), but not yet stress-tested with hundreds of high-resolution diagram images on a physical device.

---

## 3. Incomplete or Broken Features

- **Answer/Solution Card Header Label When Answers Are Present (`QuestionViewerScreen` line 605)**:
  - Currently, whenever `q.answerBlocks.isNotEmpty`, the collapsible card header displays the hardcoded title `'Verified Answer / Solution'` even if `q.provenance.verificationStatus` is `'unverified'`. (Note: For all 40 Batch 02 questions, `q.answerBlocks` is empty, so no answer card is shown.)

---

## 4. Not Implemented Features (Specified for Next Phase)

1. **Separate Database Storage & Independent Verification Status for Answers vs. Step-by-Step Solutions**:
   - Currently stored together in `questions.answer_blocks_json` with a single question-level `provenance.verificationStatus`. Independent `correct_answer_blocks_json`, `solution_blocks_json`, `answer_verification_status`, and `solution_verification_status` columns and Accuracy-First UI badges are documented for implementation in [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md).
2. **Copy Question Action in `QuestionViewerScreen`**:
   - A 1-tap `Copy Question` button using `Clipboard.setData` to copy the question statement, options, case passage, subparts, and subject/chapter context (excluding answers/solutions) for pasting into ChatGPT is **NOT IMPLEMENTED** yet and is fully specified in [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md).

---

## 5. Known Bugs and Risks

1. **Hardcoded `'Verified Answer / Solution'` Header**: Risks presenting unverified answers/solutions as verified when `answerBlocks` is non-empty.
2. **Subject Split (`Mathematics` vs. `Mathematics Standard`)**: The synthetic starter fixture uses subject name `Mathematics` (`subj_math`, 4 questions), while Batch 02 uses `Mathematics Standard` (`mathematics-standard`, 40 questions). Deleting the synthetic starter bank from `LibraryManageScreen` once production batches are loaded removes the duplicate subject entry.
3. **Standalone PDF Extraction Limitations**: Heuristic text extraction via `pdfrx` cannot parse scanned image-only PDFs or complex 2-column math layouts without manual review; structured `.navdeck` packages remain the primary content pipeline.

---

## 6. Batch 2 Import Status

- **Source ZIP Found**: `C:\Users\WORK\Downloads\NavDeck_Maths_Batch02_Questions_Only.zip` (`106,766` bytes) containing `NavDeck_Maths_Batch02.navdeck` (`56,203` bytes).
- **Import Execution**: Imported both via the live `LibraryManageScreen` file picker & Import Preview dialog on `emulator-5554` and in automated test suite #23 (`test/widget_test.dart`).
- **Question Counts**: `40` expected, `40` imported, `40` verified (`0` missing, `0` duplicates).
- **Persistence & Re-Import**: Verified across app restart on `emulator-5554` and tested in `Update Existing` re-import mode (`inserted: 0, updated: 40`, preserving all user tags, solved rounds, and Out-of-Syllabus flags).

---

## 7. Current Subject, Chapter and Question Counts (Live Emulator DB)

- **Total Active Questions**: **`48`** (`40` from `NavDeck Maths Question Bank — Batch 02` + `8` from `Synthetic Class 10 Development Fixture`)
- **Subjects (`4`) & Chapters (`11`)**:
  1. **Mathematics Standard** (`40` questions across `4` chapters):
     - `Some Applications of Trigonometry`: `10` questions (`1` solved, `1` doubt in Round 1)
     - `Surface Areas and Volumes`: `10` questions
     - `Statistics`: `10` questions
     - `Probability`: `10` questions
  2. **Mathematics** (`4` questions across `3` chapters — synthetic starter fixture):
     - `Quadratic Equations` (`2`), `Introduction to Trigonometry` (`1`), `Statistics` (`1`)
  3. **Science** (`2` questions across `2` chapters — synthetic starter fixture):
     - `Light – Reflection and Refraction` (`1`), `Chemical Reactions and Equations` (`1`)
  4. **हिंदी एवं द्विभाषी अभ्यास (Hindi)** (`2` questions across `2` chapters — synthetic starter fixture):
     - `पदबंध और रचना के आधार पर वाक्य रूपांतरण` (`1`), `गद्य खंड — साखी एवं पद` (`1`)

---

## 8. Actual Chapter-Practice and Round Behaviour

- Selecting any chapter in `SubjectsChaptersScreen` opens `_ChapterDetailScreen`, which displays **all available in-syllabus questions** in that chapter and lets the user either tap any specific question or tap `Practice Unsolved` to start a shuffled round queue.
- Marking a question `Solved` excludes it from future unsolved queues in the current round while keeping it navigable via `Previous`/`Next` in the active session and visible under `My Lists -> Solved`.
- Starting a `Fresh Round` increments the chapter's `active_round_number` (`Round 1 -> Round 2`), resets `solved_in_active_round = 0` so all questions re-enter the practice pool in a fresh shuffled order, and retains all past-round completion records in `solved_rounds`.

---

## 9. Build and Test Status

- `flutter analyze`: **PASS (`No issues found!`)**
- `flutter test`: **PASS (`14 / 14` test suites passed)**
- `flutter build apk --debug --target-platform android-x64`: **PASS (`build\app\outputs\flutter-apk\app-debug.apk`)**

---

## 10. UI Screenshot Coverage (`34` Genuine Emulator Screenshots)

Captured across all 11 subfolders under [`screenshots/`](../screenshots/):
- `home/`: `home_light.png`, `home_before_tulip_polish.png`
- `subjects/`: `subjects_light.png`, `subjects_before_tulip_polish.png`
- `chapter_selection/`: `mathematics_standard_chapters.png`, `subjects_and_chapters_overview.png`, `chapter_detail_modal.png`
- `practice_setup/`: `study_setup_light.png`
- `question_viewer/`: `question_mcq_solved_doubt.png`, `question_assertion_reason.png`, `question_case_based_subparts.png`, `question_details_provenance_batch02.png`, `question_details_provenance_fixture.png`, `question_latex_answer_expanded.png`, `question_jump_grid.png`
- `my_lists/`: `my_lists_doubts_light.png`, `my_lists_empty_revision_light.png`, `my_lists_solved_light.png`
- `library_import/`: `library_manage_light.png`, `import_preview_batch02.png`, `library_after_batch02_import.png`
- `out_of_syllabus/`: `oos_overflow_menu.png`, `oos_confirmation_dialog.png`, `oos_filtered_list_and_restore.png`
- `settings/`: `settings_light.png`, `settings_dark.png`
- `dark_mode/`: `home_dark.png`, `subjects_dark.png`, `practice_setup_dark.png`, `question_viewer_dark.png`, `settings_dark.png`
- `dialogs_and_states/`: `empty_list_tulip_state.png`, `oos_confirmation_dialog.png`, `question_jump_grid_sheet.png`

---

## 11. Answer and Solution Storage / Verification Status

- **Current Schema**: Combined in `questions.answer_blocks_json` with question-level `provenance.verificationStatus`.
- **Batch 02 Status**: `includesAnswersAndSolutions: false` (`0/40` questions have answers or solutions; answer card is hidden on all 40 Batch 02 questions).
- **Starter Fixture Status**: `8/8` synthetic questions include sample `answerBlocks` which currently display under the `'Verified Answer / Solution'` header.
- **Required Next Step**: Separate `correct_answer_blocks_json` and `solution_blocks_json` with independent `answer_verification_status` and `solution_verification_status` as specified in [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md).

---

## 12. Copy Question Implementation Status

- **Status**: **NOT IMPLEMENTED**.
- **Required Next Step**: Add a 1-tap `Copy Question` action in `QuestionViewerScreen` using `Clipboard.setData` that copies Subject, Chapter, Question Statement, Options, Case Passage, and Subparts (excluding answers and solutions) for pasting into ChatGPT, as specified in [`ANSWER_AND_COPY_REQUIREMENTS.md`](../ANSWER_AND_COPY_REQUIREMENTS.md).

---

## 13. Recommended Next Steps in Priority Order

1. **Implement Separate Answer vs. Solution Storage & Accuracy-First Verification UI (Schema `v4`)**:
   - Add `correct_answer_blocks_json`, `solution_blocks_json`, `answer_verification_status`, and `solution_verification_status` to `questions`, update `PackageService`, and update `QuestionViewerScreen` so `'Verified Answer'` and `'Verified Step-by-Step Solution'` only appear when their respective verification status is `'verified'`.
2. **Implement the 1-Tap `Copy Question` Action in `QuestionViewerScreen`**:
   - Add `QuestionModel.toClipboardPromptText()` and a `Copy` button near the question header in `QuestionViewerScreen` with `Clipboard.setData` and `SnackBar` confirmation.
3. **Import Verified Answer Keys for Batch 02 (and Subsequent Subject Batches)**:
   - Once separate answer verification is in place, import the Batch 02 answer key update package in `Update Existing` mode and remove the synthetic 8-question starter fixture bank so only real Class 10 batches remain in Navya's library.
