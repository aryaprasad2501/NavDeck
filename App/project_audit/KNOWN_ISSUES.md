# NavDeck — Known Issues, Gaps & Architectural Risks

This document records all genuine limitations, schema/UI mismatches against upcoming requirements, and operational risks identified during the audit of `D:\NavDeck`.

---

## 1. Gaps Against Newly Specified Requirements (Not Yet Implemented)

### A. Answer and Solution Storage & Verification UI (See [`ANSWER_AND_COPY_REQUIREMENTS.md`](./ANSWER_AND_COPY_REQUIREMENTS.md))
1. **Single Combined Column (`answer_blocks_json`)**:
   - In [`lib/data/app_database.dart`](../lib/data/app_database.dart) (line 154) and [`lib/models/models.dart`](../lib/models/models.dart) (line 228), `QuestionModel.answerBlocks` stores both the short answer key (`answerText` / `correct_answer`) and worked step-by-step solutions (`solutionText` / `solution_blocks`) inside a single JSON list (`answer_blocks_json`).
   - There are no separate columns for `correct_answer` vs `solution_blocks`, nor separate `answer_verification_status` vs `solution_verification_status` fields (only a single question-level `provenance.verificationStatus`).
2. **Hardcoded `'Verified Answer / Solution'` Card Title**:
   - In [`lib/screens/question_viewer_screen.dart`](../lib/screens/question_viewer_screen.dart) (lines 585–638), whenever `q.answerBlocks.isNotEmpty`, the collapsible card header displays the hardcoded string `'Verified Answer / Solution'` even if `q.provenance.verificationStatus` is `'unverified'`.
   - Note: For `NavDeck_Maths_Batch02.navdeck` (`40` questions), `q.answerBlocks` is empty (`includesAnswersAndSolutions: false`), so this card is hidden on all 40 Batch 02 questions. However, on questions that do have unverified answers or manually entered answers, displaying `'Verified Answer / Solution'` violates the new Accuracy-First policy.

### B. Copy Question Action in Question Viewer (See [`ANSWER_AND_COPY_REQUIREMENTS.md`](./ANSWER_AND_COPY_REQUIREMENTS.md))
- **Status**: **NOT IMPLEMENTED**.
- `QuestionViewerScreen` does not yet have a `Copy Question` icon/button or `Clipboard.setData` integration to copy the formatted question statement, options, case passage, subparts, and subject/chapter header for pasting into ChatGPT.

---

## 2. Subject Naming Split Between Starter Fixture and Batch 02

- The bundled synthetic starter fixture (`synthetic-starter-v1`) uses subject ID `subj_math` (`"Mathematics"`), whereas `NavDeck_Maths_Batch02.navdeck` (`maths-batch-02`) uses subject ID `mathematics-standard` (`"Mathematics Standard"`).
- As a result, when both the synthetic starter fixture (`8` questions) and Batch 02 (`40` questions) are loaded simultaneously, both `Mathematics` (`3` chapters, `4` questions) and `Mathematics Standard` (`4` chapters, `40` questions) appear as separate subjects in `SubjectsChaptersScreen` and `StudySetupScreen`.
- **Mitigation**: Users can delete the synthetic starter fixture bank (`Synthetic Class 10 Development Fixture`) from `LibraryManageScreen` once real production batches are imported, or future `.navdeck` packages can standardize on `mathematics-standard`.

---

## 3. Emulator Storage Constraint During Full 4-ABI Debug Installs

- On `emulator-5554` (`Pixel_8`), the `/data` partition has `~604 MB` free space. Building a default 4-ABI fat debug APK (`~198 MB`) can trigger `INSTALL_FAILED_INSUFFICIENT_STORAGE` during in-place `adb install -r`.
- **Workaround Used**: Building with `--target-platform android-x64` for the `x86_64` emulator (or `--split-per-abi` for physical arm64 devices) and running `adb shell cmd package uninstall -k com.navdeck.study` (which preserves `/data/data/com.navdeck.study/databases/navdeck_v1.db`) before `adb install -r` succeeds reliably every time.

---

## 4. Standalone PDF Extraction Heuristics

- [`PdfImportService`](../lib/services/pdf_import_service.dart) extracts text from selectable PDFs using `pdfrx` and splits candidate questions using regex patterns (`Q.1`, `1.`, `प्रश्न 1`).
- Scanned image-only PDFs without an embedded text layer or PDFs with complex two-column mathematical layouts cannot be parsed into structured LaTeX automatically and are flagged with `hasExtractionWarning = true` (`needsReview = true`) in the Import Preview screen. That is why `.navdeck` structured packages are the primary recommended pipeline.
