# NavDeck — Testing, Build & Emulator Validation Evidence

All tests and builds reported below were genuinely executed against `D:\NavDeck`. Raw logs are archived in [`evidence/test_logs/flutter_analyze_and_test.log`](./evidence/test_logs/flutter_analyze_and_test.log) and [`evidence/build_logs/apk_build_and_environment.log`](./evidence/build_logs/apk_build_and_environment.log).

---

## 1. Static Analysis (`flutter analyze`)

- **Command**:
  ```powershell
  Set-Location D:\NavDeck; flutter analyze
  ```
- **Test Type**: Dart / Flutter Static Analysis (`flutter_lints 5.0.0`)
- **Result**: **PASS (`Exit code 0`)**
- **Output Summary**:
  ```text
  Analyzing NavDeck...
  No issues found! (ran in 14.6s)
  ```
- **Evidence File**: [`evidence/test_logs/flutter_analyze_and_test.log`](./evidence/test_logs/flutter_analyze_and_test.log)

---

## 2. Automated Unit, Database, Pipeline & Widget Tests (`flutter test`)

- **Command**:
  ```powershell
  Set-Location D:\NavDeck; flutter test
  ```
- **Test Type**: Automated Integration, SQLite FFI Database, Package Parser, Performance Benchmark, and Widget Test Suite ([`test/widget_test.dart`](../test/widget_test.dart))
- **Result**: **PASS (`14 / 14` test suites passed in `4s`, `Exit code 0`)**
- **Executed Test Suites**:
  1. `0. Generate prebuilt SQLite database and bundled assets` — **PASS**
  2. `20. High-volume 2,000-question performance benchmark (session creation, filter count, pagination, solved & tag toggles)` — **PASS** (`import=1127ms, filterIds=4ms, createSession=18ms, windowNav3=5ms, paginated50=4ms, toggleSolvedAndTag=13ms`)
  3. `1. App launches cleanly with an empty library state` — **PASS**
  4. `2 & 3. Valid .navdeck package imports; invalid package fails safely without corruption` — **PASS**
  5. `4. Standalone PDF import parser detects boundaries, warnings, and supports merge/split` — **PASS**
  6. `5 & 19. Mathematical LaTeX expressions, Hindi Unicode, and long blocks render without overflow` — **PASS**
  7. `6, 7 & 8. Multi-subject/chapter selection, independent difficulty & type filters, and no duplicate questions in queue` — **PASS**
  8. `9, 10, 11 & 12. Round-based Solved behaviour, session persistence across restart, Fresh Round creation & history preservation` — **PASS**
  9. `13 & 14. Doubts, Revision, and Bookmarks work independently and filter by Global, Subject, and Chapter contexts` — **PASS**
  10. `15, 16, 17 & 18. CRUD persistence, duplicate import detection/review flag, backup & restore, and safe deletion` — **PASS**
  11. `21. Out-of-Syllabus confirmation cancellation, marking, active session refresh, filtering, and restoration with progress preservation` — **PASS**
  12. `22. Content Pipeline: Source & provenance metadata persistence, missing/unverified provenance, optional asset validation, safe import cancellation, offline incremental import, and Question Details sheet` — **PASS**
  13. `23. Batch 02 End-to-End Validation: 40 Maths questions across 4 chapters, structured rendering, filters, randomized practice, tags/Solved/Out-of-Syllabus, persistence across DB reopen, and safe duplicate re-import` — **PASS**
  14. `FloatingWaveNavBar & Tulip motifs render and switch tabs cleanly in Light & Dark modes` — **PASS**
- **Evidence File**: [`evidence/test_logs/flutter_analyze_and_test.log`](./evidence/test_logs/flutter_analyze_and_test.log)

---

## 3. Android APK Build Validation

- **Command**:
  ```powershell
  $env:GRADLE_USER_HOME="D:\GradleHome"
  Set-Location D:\NavDeck
  flutter build apk --debug --target-platform android-x64
  Set-Location D:\NavDeck\android
  .\gradlew.bat --stop
  ```
- **Test Type**: Android Gradle APK Compilation & Packaging
- **Result**: **PASS (`Exit code 0` in `40.5s`)**
- **Output Artifact**: `D:\NavDeck\build\app\outputs\flutter-apk\app-debug.apk`
- **Evidence File**: [`evidence/build_logs/apk_build_and_environment.log`](./evidence/build_logs/apk_build_and_environment.log)

---

## 4. Live Android Emulator End-to-End Tests (`Pixel_8` / `emulator-5554`)

- **Device**: `sdk_gphone64_x86_64` (`Pixel_8`), Android `14` (API `34`), Screen `1080×2400` (`420dpi`)
- **Procedures Executed**:
  1. Installed `com.navdeck.study` and verified initial prebuilt starter database (`8` questions across `Mathematics`, `Science`, `Hindi`).
  2. Pushed `NavDeck_Maths_Batch02.navdeck` (`40` questions) to `/sdcard/Download/`, selected it in the Android file picker via `LibraryManageScreen`, inspected the Import Preview dialog (`40` questions, `1` subject, `4` chapters), and committed the import.
  3. Verified `48` total questions on Home dashboard, `4` chapters (`10` questions each) under `Mathematics Standard`, and rendered MCQ, Assertion-Reason, and Case-Based questions with subparts and Question Details provenance sheet.
  4. Marked `Q.1` (`Some Applications of Trigonometry`) as `Solved` and `Doubt`; verified it appeared in `My Lists -> Doubts` and `My Lists -> Solved`.
  5. Tested `Mark out of syllabus` confirmation dialog, exclusion from active counts, `Out of Syllabus` filter chip in Library, and `Restore to library`.
  6. Force-stopped and relaunched `com.navdeck.study` and verified all `48` questions and study progress persisted.
  7. Verified Light Mode and Dark Mode across `Home`, `Subjects`, `Study Setup`, `Question Viewer`, `My Lists`, `Library`, and `Settings`.
- **Evidence Files**:
  - 34 genuine screenshots under [`screenshots/`](./screenshots/)
  - [`evidence/import_validation/batch02_package_inspection.txt`](./evidence/import_validation/batch02_package_inspection.txt)
  - [`evidence/database_checks/sqlite_schema_and_live_counts.txt`](./evidence/database_checks/sqlite_schema_and_live_counts.txt)
