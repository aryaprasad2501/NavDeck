# NavDeck — Study Logic, Round System & Filtering Audit

This document describes how NavDeck's study sessions, round-based `Solved` tracking, study tags, and context filters actually work in the codebase ([`lib/data/study_repository.dart`](../lib/data/study_repository.dart), [`lib/state/app_state.dart`](../lib/state/app_state.dart), and [`lib/screens/question_viewer_screen.dart`](../lib/screens/question_viewer_screen.dart)).

---

## 1. Current Question Bank Inventory on Emulator (`48` Active Questions)

| Question Bank | Bank ID | Subject(s) | Chapters | Question Count | Answers / Solutions Included? |
|---|---|---|---|---:|---|
| **Synthetic Class 10 Development Fixture** | `synthetic-starter-v1` | `Mathematics` (`4`), `Science` (`2`), `Hindi` (`2`) | `7` chapters | `8` | Yes (`8/8` have sample answers/solutions) |
| **NavDeck Maths Question Bank — Batch 02** | `maths-batch-02` | `Mathematics Standard` (`40`) | `4` chapters (`10` each) | `40` | No (`includesAnswersAndSolutions: false`, `0/40`) |
| **Total Active Library** | — | **4 Subjects** | **11 Chapters** | **48 Questions** | `8` with answers/solutions, `40` questions-only |

### Breakdown by Subject & Chapter
1. **Mathematics (`subj_math`)** — `4` questions across `3` chapters:
   - `Quadratic Equations` (`ch_math_quad`): `2` questions
   - `Introduction to Trigonometry` (`ch_math_trig`): `1` question
   - `Statistics` (`ch_math_stat`): `1` question
2. **Mathematics Standard (`mathematics-standard`)** — `40` questions across `4` chapters:
   - `Some Applications of Trigonometry` (`mathematics-standard-some-applications-of-trigonometry`): `10` questions (`Q.1`–`Q.10`)
   - `Surface Areas and Volumes` (`mathematics-standard-surface-areas-and-volumes`): `10` questions (`Q.1`–`Q.10`)
   - `Statistics` (`mathematics-standard-statistics`): `10` questions (`Q.1`–`Q.10`)
   - `Probability` (`mathematics-standard-probability`): `10` questions (`Q.1`–`Q.10`)
3. **Science (`subj_science`)** — `2` questions across `2` chapters:
   - `Light – Reflection and Refraction` (`ch_sci_light`): `1` question
   - `Chemical Reactions and Equations` (`ch_sci_chem`): `1` question
4. **हिंदी एवं द्विभाषी अभ्यास (Hindi) (`subj_hindi`)** — `2` questions across `2` chapters:
   - `पदबंध और रचना के आधार पर वाक्य रूपांतरण` (`ch_hin_vyakaran`): `1` question
   - `गद्य खंड — साखी एवं पद` (`ch_hin_gadya`): `1` question

---

## 2. Dashboard Metrics Calculation

Implemented in [`StudyRepository.getDashboardCounts()`](../lib/data/study_repository.dart) (lines 239–282):
- Uses a single aggregated SQL query over `questions`:
  ```sql
  SELECT
    COUNT(*) AS total_q,
    SUM(CASE WHEN solved_in_active_round = 1 THEN 1 ELSE 0 END) AS solved_q,
    SUM(CASE WHEN is_doubt = 1 THEN 1 ELSE 0 END) AS doubt_q,
    SUM(CASE WHEN is_revision = 1 THEN 1 ELSE 0 END) AS rev_q,
    SUM(CASE WHEN is_bookmark = 1 THEN 1 ELSE 0 END) AS bm_q
  FROM questions
  WHERE is_archived = 0 AND is_out_of_syllabus = 0
  ```
- **Total Questions**: All non-archived, in-syllabus questions (`48` on the live emulator).
- **Round Completion**: `solvedInCurrentRound / totalQuestions` (`1 / 48 (2%)` on the live emulator).
- **Global Study List Cards**: Shows live counts for `My Doubts`, `Needs Revision`, `Bookmarks`, and `Solved Questions`.

---

## 3. Chapter Browsing vs. Mixed Practice Setup

### A. Selecting a Chapter (`SubjectsChaptersScreen`)
- Expanding a subject in [`SubjectsChaptersScreen`](../lib/screens/subjects_chapters_screen.dart) shows every chapter with its active round number and solved count (`e.g., 1 / 10 Solved (Round 1)`).
- Tapping a chapter opens `_ChapterDetailScreen` (`screenshots/chapter_selection/chapter_detail_modal.png`), which:
  1. Lists **all available in-syllabus questions** in that chapter (ordered by `source_question_number ASC`). Tapping any question opens `QuestionViewerScreen` directly at that question index across the full chapter list.
  2. Provides a **`Practice Unsolved`** button (starts a randomized session of unsolved questions in the current round for that chapter, or all chapter questions if the round is already solved).
  3. Provides a **`Fresh Round`** button (with confirmation dialog) to increment `active_round_number` for that chapter and reset `solved_in_active_round = 0` while preserving past-round history in `solved_rounds`.

### B. Mixed Practice Setup (`StudySetupScreen`)
- Implemented in [`StudySetupScreen`](../lib/screens/study_setup_screen.dart) and [`StudyRepository.getMatchingQuestionIdsForPractice`](../lib/data/study_repository.dart) (lines 468–529):
  - Users can select **any combination of subjects and chapters** (multi-select checkboxes with tri-state subject checkboxes), or leave all unchecked to include all subjects and chapters.
  - **Difficulty Filter**: Independent multi-select filter chips (`All`, `Easy`, `Medium`, `Hard`, `Challenge`).
  - **Question Format Filter**: Independent multi-select filter chips (`All`, `MCQ`, `Assertion-Reason`, `Very Short Answer`, `Short Answer`, `Long Answer`, `Case-Based`).
  - **Queue Options**:
    - `Unsolved in current round only` (default `true`): excludes questions already marked `solved_in_active_round = 1`.
    - `Shuffle question order` (default `true`): shuffles the matching question IDs using Dart's `List.shuffle(Random())` when creating the `PracticeSessionModel`.
  - **No Repeats Within a Session**: `orderedQuestionIds` is a deduplicated list of matching question IDs persisted in `practice_sessions.ordered_question_ids_json`.

---

## 4. Round System, Completion & Persistence

- Each chapter has an `active_round_number` (starts at `1`).
- Each question caches `active_round_number` and `solved_in_active_round` (`0` or `1`) on the `questions` row for $O(1)$ indexed filtering, and also writes a permanent audit row into the `solved_rounds` table (`id`, `question_id`, `chapter_id`, `subject_id`, `round_number`, `solved_at`).
- **What happens when a question is marked `Solved`**:
  1. `questions.solved_in_active_round` is set to `1` and `last_solved_at` is updated.
  2. A record is inserted into `solved_rounds` for `(question_id, active_round_number)`.
  3. If an active `PracticeSessionModel` is open, `perQuestionStatus[questionId] = true` is saved to `practice_sessions`.
  4. The question is **immediately excluded from future unsolved practice queues** in the current round, while remaining accessible via **Previous/Next** within the current session and inside `My Lists -> Solved`.
- **Round Completion**:
  - When all questions in a session are marked `Solved` (`session.isCompleted == true`), `QuestionViewerScreen` displays the **Round Complete! 🎉** bottom sheet (`_showRoundCompletionSheet`, lines 278–344) offering:
    - `Start a Fresh Round (New Shuffled Order)` — increments `active_round_number` for the chapters (`Round 1 -> Round 2`), resets `solved_in_active_round = 0` so all questions re-enter the unsolved pool in a new shuffled order, and keeps all Round 1 records in `solved_rounds` (viewable under `My Lists -> Solved -> Past Rounds History` and `Progress & History`).
    - `Review Solved Questions in This Session`.

---

## 5. Independent Study Tags (`Doubt`, `Needs Revision`, `Bookmark`)

- Stored as independent boolean columns on `questions`: `is_doubt`, `is_revision`, `is_bookmark`.
- Any combination of `Solved`, `Doubt`, `Needs Revision`, and `Bookmark` can be active simultaneously on the same question (e.g., a question can be both `Solved (R1)` and `Doubt`, as verified in `screenshots/question_viewer/question_mcq_solved_doubt.png` and `screenshots/my_lists/my_lists_solved_light.png`).
- **Context Filtering in `MyListsScreen`**:
  - Every tab (`Doubts`, `Needs Revision`, `Bookmarks`, `Solved`, `Progress & History`) can be filtered by:
    - **Global** (`All Subjects (Global)`)
    - **Subject** (`Mathematics`, `Mathematics Standard`, `Science`, `Hindi`)
    - **Chapter** (any chapter within the selected subject)
    - **Difficulty** (`Easy`, `Medium`, `Hard`, `Challenge`)
    - **Question Type** (`MCQ`, `Assertion-Reason`, `Very Short`, `Short Answer`, `Long Answer`, `Case-Based`)
    - **Keyword / Question Number Search** (`plain_text_search LIKE %query%`)
  - Tapping **`Practice (N)`** in the top-right of `MyListsScreen` launches `QuestionViewerScreen` directly on the currently filtered study list.
