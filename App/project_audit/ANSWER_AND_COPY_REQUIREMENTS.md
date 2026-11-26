# NavDeck — Answer/Solution Data Policy & Copy Question Requirements

> **Note**: This document audits the **current implementation** in `D:\NavDeck` and specifies the **exact requirements for future implementation** of (1) separate answer vs. step-by-step solution storage/verification and (2) the **Copy Question** action for ChatGPT. Per audit rules, no source code or database schema was altered during this audit.

---

## Part 1 — Separate Answer & Solution Storage and Accuracy-First Policy

### 1. Audit of Current Implementation

#### A. Current Database Schema ([`lib/data/app_database.dart`](../lib/data/app_database.dart))
In the `questions` table (schema `v3`, lines 144–172):
- **Question Statement & Options**: Stored in `content_blocks_json TEXT NOT NULL` as a JSON array of [`ContentBlock`](../lib/models/models.dart) items (`text`, `latex`, `hindi_text`, `image`, `table`, `case_passage`, `options`, `subparts`).
- **Answers & Solutions**: Stored in a **single combined column** `answer_blocks_json TEXT NOT NULL DEFAULT '[]'`.
- **Provenance & Verification**: Stored in `provenance_json TEXT NOT NULL DEFAULT '{}'` ([`QuestionProvenance` in `lib/models/models.dart`](../lib/models/models.dart) lines 113–211), which has a single question-level field `verificationStatus` (`'verified'` or `'unverified'`).

#### B. Current Package Parser Behaviour ([`lib/services/package_service.dart`](../lib/services/package_service.dart))
When importing a `.navdeck` or `.json` package (`_parseQuestionRow`, lines 398–432):
- If `answer_blocks` or `solution_blocks` is present, those blocks are added to `answerBlocks`.
- If `answer_text` / `answerText` / `correct_answer` is present, it is appended to `answerBlocks`.
- If `solution_text` / `solutionText` is present, it is also appended to the **same** `answerBlocks` list.
- Consequently, the short answer key and the step-by-step worked solution are merged into a single list (`QuestionModel.answerBlocks`) at import time.

#### C. Current UI Presentation ([`lib/screens/question_viewer_screen.dart`](../lib/screens/question_viewer_screen.dart))
In `QuestionViewerScreen` (lines 585–638):
- When `q.answerBlocks.isEmpty` (which is true for all `40` questions in `NavDeck_Maths_Batch02.navdeck` because `includesAnswersAndSolutions: false`), no answer/solution card is shown at all.
- When `q.answerBlocks.isNotEmpty` (such as the `8` synthetic starter fixture questions), a single collapsible card is rendered with the hardcoded header:
  ```dart
  Text('Verified Answer / Solution')
  ```
- Tapping `Show` expands all blocks in `q.answerBlocks` at once.

#### D. Mismatches Between Current Implementation and the New Accuracy-First Policy

| Requirement | Current Implementation Status | Gap / Mismatch |
|---|---|---|
| **1. Store `correctAnswer` and `solutionBlocks` separately** | **NOT IMPLEMENTED** | Both are merged into `answer_blocks_json` (`QuestionModel.answerBlocks`). |
| **2. Store `answerVerificationStatus` and `solutionVerificationStatus` independently** | **NOT IMPLEMENTED** | Only a single `provenance.verificationStatus` exists for the entire question. |
| **3. Display "Verified Answer" only after the answer is actually checked** | **MISMATCH** | `QuestionViewerScreen` line 605 hardcodes `'Verified Answer / Solution'` whenever `q.answerBlocks.isNotEmpty`, without checking verification status. |
| **4. Display step-by-step solutions only if those specific steps are independently verified** | **NOT IMPLEMENTED** | Cannot verify or gate `solutionBlocks` independently from `correctAnswer`. |
| **5. If answer is verified but solution is missing/unverified, show only the answer** | **PARTIAL** | If solution is omitted from JSON, only answer renders; if an unverified solution is included in JSON, it renders alongside the answer. |
| **6. Keep solution fields optional so question banks work without solutions** | **IMPLEMENTED** | `answer_blocks_json` defaults to `'[]'`; all 40 Batch 02 questions work with empty answers/solutions. |
| **7. Preserve ability to add verified answers/solutions later via update import** | **IMPLEMENTED (Combined)** | Re-importing a package in `Update Existing` mode updates `answer_blocks_json` while preserving user tags and solved round history. |

---

### 2. Required Future Schema & UI Specification (Schema `v4`)

When implementing this requirement in the next phase:

1. **Database Schema Additions (`questions` table, Schema `v4`)**:
   - `correct_answer_blocks_json TEXT NOT NULL DEFAULT '[]'` — Stores the concise answer key (e.g., `"Option (B): 30°"` or final numeric/algebraic value, or subpart answers `(i) ..., (ii) ...`).
   - `solution_blocks_json TEXT NOT NULL DEFAULT '[]'` — Stores the optional step-by-step worked derivation independently from the answer key.
   - `answer_verification_status TEXT NOT NULL DEFAULT 'unverified'` — Allowed values: `'none'`, `'unverified'`, `'verified'`.
   - `solution_verification_status TEXT NOT NULL DEFAULT 'unverified'` — Allowed values: `'none'`, `'unverified'`, `'verified'`.

2. **Package Format (`.navdeck` / `questions.json`) Mapping**:
   - Support independent fields on each question object:
     - `correctAnswer` / `answerText` / `answerBlocks` $\rightarrow$ `correctAnswerBlocks`
     - `solutionText` / `solutionBlocks` $\rightarrow$ `solutionBlocks`
     - `answerVerificationStatus` (default `'unverified'`)
     - `solutionVerificationStatus` (default `'unverified'`)
   - Never auto-promote `'unverified'` to `'verified'`.

3. **Question Viewer UI Rules (`QuestionViewerScreen`)**:
   - **Case 1 — No answer and no solution**: Show no answer card (or a subtle muted note `"Answer key not added yet"` if requested).
   - **Case 2 — Answer is `verified`, Solution is missing or `unverified`**:
     - Show collapsible card titled **`"Verified Answer"`** (with a sage-green check badge).
     - Do **not** display unverified step-by-step solution blocks as verified steps.
   - **Case 3 — Both Answer and Solution are `verified`**:
     - Show **`"Verified Answer"`** and **`"Verified Step-by-Step Solution"`** (either as two clean sections or independent toggles).
   - **Case 4 — Answer is present but `unverified`**:
     - Label the section **`"Answer (Unverified)"`** with a neutral/amber indicator. **Never** display the word `"Verified"` when `answerVerificationStatus != 'verified'`.

---

## Part 2 — Copy Question Action (for ChatGPT)

### 1. Audit of Current Implementation
- **Current Status**: **NOT IMPLEMENTED**.
- Inspected [`lib/screens/question_viewer_screen.dart`](../lib/screens/question_viewer_screen.dart) and [`lib/widgets/question_block_renderer.dart`](../lib/widgets/question_block_renderer.dart):
  - Neither `Clipboard.setData` (`package:flutter/services.dart`) nor any `"Copy"` icon/button exists on `QuestionViewerScreen`.
  - No claim of working clipboard copy functionality is made.

---

### 2. Required Future Specification for Copy Question

1. **UI Placement in `QuestionViewerScreen`**:
   - Place a compact, clearly accessible **`Copy`** button (`Icons.content_copy_rounded`, tooltip/label `'Copy Question'`) in the question metadata header row of `QuestionViewerScreen` (right next to `Q.<N> ⓘ` at lines 484–513 of [`lib/screens/question_viewer_screen.dart`](../lib/screens/question_viewer_screen.dart)).
   - Keep it one tap away without requiring a confirmation dialog.

2. **Exact Clipboard Payload Formatting (`QuestionModel.toClipboardPromptText()`)**:
   - Must assemble a clean, human- and ChatGPT-readable plain-text / LaTeX block containing:
     1. **Context Header**:
        ```text
        Subject: Mathematics Standard
        Chapter: Some Applications of Trigonometry
        Question: Q.1 (MCQ • 1 Mark • Easy)
        ```
     2. **Case Passage** (if `case_passage` block is present):
        ```text
        Case Study:
        <passage text>
        ```
     3. **Question Statement** (all `text`, `latex`, `hindi_text`, and `table` blocks in reading order, preserving LaTeX expressions such as `$20\sqrt{3}\text{ m}$` and Markdown/ASCII tables).
     4. **Assertion / Reason or MCQ Options** (if `options` block is present):
        ```text
        Options:
        (A) 30°
        (B) 45°
        (C) 60°
        (D) 90°
        ```
     5. **Case-Based Subparts** (if `subparts` block is present):
        ```text
        Subparts:
        (i) [1 Mark] ...
        (ii) [1 Mark] ...
        (iii)(a) [2 Marks] ...
        OR
        (iii)(b) [2 Marks] ...
        ```
   - **Strict Exclusion Rule**: Do **NOT** include `answerBlocks`, `correctAnswer`, or `solutionBlocks` in the default copied text so Navya can paste the question into ChatGPT for hints, explanations, or step-by-step guidance without spoiling or biasing the prompt.

3. **Platform Clipboard API & Feedback**:
   - Call `await Clipboard.setData(ClipboardData(text: formattedQuestionText))` from `package:flutter/services.dart`.
   - Show a concise, non-intrusive `SnackBar` (`"Question copied to clipboard"`), and handle any clipboard exception with a clear error `SnackBar`.
