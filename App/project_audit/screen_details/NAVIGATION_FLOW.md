# NavDeck — Navigation Flow & Route Architecture

## 1. High-Level Navigation Topology

```mermaid
flowchart TD
    Shell["MainNavigationShell (FloatingWaveNavBar)"]
    Home["Tab 0: HomeScreen"]
    Subjects["Tab 1: SubjectsChaptersScreen"]
    Setup["Tab 2: StudySetupScreen"]
    Lists["Tab 3: MyListsScreen"]
    Library["Tab 4: LibraryManageScreen"]

    Settings["SettingsScreen (Pushed Route)"]
    ChapterDetail["_ChapterDetailScreen (Pushed Route)"]
    Viewer["QuestionViewerScreen (Pushed Route)"]
    JumpSheet["Session Question Navigator Sheet"]
    DetailsSheet["Question Details & Provenance Sheet"]
    RoundSheet["Round Complete! Sheet"]
    PreviewDialog["Package / PDF Import Preview Dialog"]
    OosDialog["Out-of-Syllabus ConfirmationDialog"]

    Shell --> Home
    Shell --> Subjects
    Shell --> Setup
    Shell --> Lists
    Shell --> Library

    Home -- "Top-right Gear Icon" --> Settings
    Home -- "Resume Session Card" --> Viewer
    Home -- "Global Study List Cards" --> Lists
    Home -- "Quick Actions" --> Setup
    Home -- "Quick Actions" --> Subjects
    Home -- "Quick Actions" --> Library

    Subjects -- "Tap Chapter Row" --> ChapterDetail
    Subjects -- "Subject 3-Dot -> Subject Lists" --> Lists
    ChapterDetail -- "Practice Unsolved / Tap Question" --> Viewer

    Setup -- "Start Practice Button" --> Viewer
    Lists -- "Tap Question / Practice (N)" --> Viewer

    Library -- "Import .navdeck / JSON / PDF" --> PreviewDialog
    Library -- "Question 3-Dot -> Open in Viewer" --> Viewer
    Library -- "Question 3-Dot -> Mark out of syllabus" --> OosDialog

    Viewer -- "Top-right Grid / Bottom Dialpad" --> JumpSheet
    Viewer -- "Tap Q.<N> ⓘ" --> DetailsSheet
    Viewer -- "All Session Questions Solved" --> RoundSheet
```

---

## 2. Tab Switching & Back-Button Behaviour

1. **Bottom Navigation (`FloatingWaveNavBar`)**:
   - Hosted inside [`MainNavigationShell`](../../lib/main.dart) using an `IndexedStack` of the 5 root screens (`HomeScreen`, `SubjectsChaptersScreen`, `StudySetupScreen`, `MyListsScreen`, `LibraryManageScreen`).
   - Switching tabs updates `_selectedIndex` in `MainNavigationShell` without destroying state in the other tabs.
2. **System Back Navigation (`PopScope`)**:
   - When `_selectedIndex != 0`, pressing the Android Back button intercepts the pop and returns to `HomeScreen` (`_selectedIndex = 0`).
   - When `_selectedIndex == 0`, pressing Back exits the app normally.
3. **Pushed Detail Routes**:
   - `QuestionViewerScreen`, `_ChapterDetailScreen`, `SettingsScreen`, and context-filtered `MyListsScreen` instances are pushed onto the root `Navigator` stack via `MaterialPageRoute`, hiding the bottom navigation bar so `QuestionViewerScreen` has full vertical space for equations and bottom study controls.
   - When returning (`Navigator.pop`) from `QuestionViewerScreen`, the calling screen refreshes its counts (`appState.refreshAll()` / `_reloadCurrentTab()` / `_loadData()`).
