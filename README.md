# NavDeck 🌷
### The Ultimate Offline Practice & Revision Companion for CBSE Class 10 (Session 2026–27)

[![Flutter](https://img.shields.io/badge/Flutter-3.x-02569B?style=for-the-badge&logo=flutter&logoColor=white)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.x-0175C2?style=for-the-badge&logo=dart&logoColor=white)](https://dart.dev)
[![Platform](https://img.shields.io/badge/Platform-Android-3DDC84?style=for-the-badge&logo=android&logoColor=white)](https://github.com/aryaprasad2501/NavDeck/releases)
[![CBSE](https://img.shields.io/badge/Curriculum-CBSE%20Class%2010%20(2026--27)-FF6F61?style=for-the-badge)](https://cbseacademic.nic.in)
[![Total Questions](https://img.shields.io/badge/Questions-3%2C474%20Verified%20Qs-success?style=for-the-badge)](#curriculum-coverage)

---

## 📲 Download the App

Get the latest release APK directly for your Android device:

👉 [**Download navdeck.apk (v2.1.0)**](https://github.com/aryaprasad2501/NavDeck/releases/download/v2.1.0/navdeck.apk)  
*(Backup Link: [Catbox Direct Download](https://files.catbox.moe/xntgup.apk))*

> **Zero Setup Required:** Upon first launch, all **3,474 questions across all 5 subjects** are instantly ready to practice completely offline without any manual import steps!

---

## ✨ Key Features

- **🌷 Tulip-Inspired Soft Aesthetics:** Custom botanical design featuring sage green, warm amber, muted rose, and lavender accents, fully supporting adaptive Dark and Light modes.
- **⚡ 100% Offline-First:** Bundled with a high-performance SQLite database (`navdeck_prebuilt_v2.db`). Zero network required for studying, reviewing formulas, or checking answers.
- **📂 Collapsible Subject Accordions:** Clean, uncluttered Home screen with interactive dropdown tiles displaying chapter counts, dynamic difficulty stats, and quick list navigation.
- **🎯 Universal Difficulty Filtering:**
  - Filter by `Easy`, `Medium`, `Hard`, and `Challenge (Extreme)` across Home Screen, Subjects & Chapters tab, and Study Setup.
  - No empty results: Every difficulty filter matches hundreds of carefully categorized board questions.
- **🔥 116 High-Order Challenge / HOTS Questions:** Hand-curated from previous years' toughest CBSE board papers and national Olympiads for Mathematics, Science, and Social Science with exhaustive step-by-step proofs and derivations.
- **📐 Mathematical & Chemical Rendering:** Native LaTeX rendering for complex algebraic equations, fractions, square roots, and chemical equilibrium equations.
- **🔄 Smart Practice Engine:**
  - Round-based spaced repetition tracking.
  - Practice by Chapter, Question Type (MCQ, Short Answer, Long Answer, Case-Based), or Marks (1M, 2M, 3M, 4M, 5M).
  - Shuffled queue with no immediate repeats.
- **📦 On-Device Package Import:** Import external `.navdeck` ZIP bundles or standalone PDF question banks directly from your phone's storage.

---

## 📊 Curriculum Coverage (3,474 Questions • 113 Chapters)

| Subject | Chapters | Questions | Challenge (HOTS) | Content & Solution Highlights |
| :--- | :---: | :---: | :---: | :--- |
| **Mathematics Standard** | 14 | 550 | 50 | Complete proofs, Apollonius' theorem, cyclic circles, upstream/downstream, trigonometric cloud reflections |
| **Science** | 15 | 610 | 35 | Multi-step salt analysis, chlor-alkali & thermite mechanisms, renal nephron physiology, ray optics numericals |
| **Social Science (SST)** | 21 | 914 | 31 | Mazzini vs Cavour, Poona Pact 1932, Great Depression distress gold, multi-purpose dam debates, federalism |
| **English Language & Lit.** | 37 | 750 | — | Unseen comprehension, analytical paragraphs, reported speech, literature extracts & character psychology |
| **Hindi Course A** | 26 | 650 | — | अपठित बोध (HOTS), रचना के आधार पर वाक्य, वाच्य, पद-परिचय, अलंकार, क्षितिज एवं कृतिका के विस्तृत उत्तर |
| **TOTAL** | **113** | **3,474** | **116** | **100% Complete with Detailed Marking Scheme Solutions** |

---

## 🏗️ Repository Structure

```text
NavDeck/
├── App/                             # Flutter Mobile Application Source Code
│   ├── lib/
│   │   ├── data/                   # SQLite database & repository layer (AppDatabase, StudyRepository)
│   │   ├── models/                 # Domain data models (QuestionModel, PracticeFilter, Difficulty)
│   │   ├── screens/                # UI screens (Home, Subjects, Study Setup, Question Viewer, Library)
│   │   ├── services/               # Package parser, ZIP extractor, sample generator
│   │   └── theme/                  # Tulip color palette & typography
│   ├── assets/
│   │   └── db/
│   │       └── navdeck_prebuilt_v2.db # Embedded 8 MB SQLite database (3,474 questions)
│   ├── test/                       # Comprehensive unit, widget, and QA test suites
│   └── pubspec.yaml                # Flutter project dependencies
│
├── Packages/                        # Standalone Question Bank Bundles (.navdeck / .zip)
│   ├── NavDeck_Maths_500.navdeck
│   ├── NavDeck_Science_575.navdeck
│   ├── NavDeck_SST_883.navdeck
│   ├── NavDeck_English_ImportReady_v2.0.0.navdeck
│   ├── NavDeck_HindiA_ImportReady_v2.0.0.navdeck
│   └── NavDeck_English_HindiA_ImportReady_v2.0.0.navdeck
│
├── Reports/                         # Comprehensive QA & Curriculum Audit Reports
│   ├── FINAL_RELEASE_AUDIT_REPORT.md
│   ├── FINAL_ENGLISH_HINDI_QA_AUDIT_REPORT.md
│   ├── SST_AUDIT_REPORT.md
│   ├── SCIENCE_AUDIT_REPORT.md
│   └── MATHS_500_AUDIT_REPORT.md
│
└── README.md
```

---

## 🚀 Getting Started for Developers

### Prerequisites
- [Flutter SDK](https://docs.flutter.dev/get-started/install) (`>= 3.2.0`)
- [Android Studio](https://developer.android.com/studio) or VS Code with Flutter extension
- Java JDK 17

### Installation & Run

1. **Clone the repository:**
   ```bash
   git clone https://github.com/aryaprasad2501/NavDeck.git
   cd NavDeck/App
   ```

2. **Get dependencies:**
   ```bash
   flutter pub get
   ```

3. **Run automated test suite:**
   ```bash
   flutter test test/prebuilt_5_subjects_qa_test.dart
   flutter test test/home_difficulty_and_dedup_test.dart
   ```

4. **Run the app on a connected device/emulator:**
   ```bash
   flutter run
   ```

5. **Build release APK:**
   ```bash
   flutter build apk --release
   ```

---

## 📜 License & Acknowledgements

Developed with ❤️ for student academic excellence in the CBSE Class 10 Board Examinations.  
Curriculum mapping adheres strictly to the official **CBSE 2026–27 Academic Curriculum** and **NCERT** guidelines.
