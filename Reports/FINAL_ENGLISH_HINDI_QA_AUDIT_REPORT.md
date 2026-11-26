# NavDeck Question Bank — Final QA, Content Expansion & Direct-Import Audit Report
**Release Version**: v2.0.0  
**Board & Curriculum**: Central Board of Secondary Education (CBSE) Class 10 (Session 2026–27)  
**Subjects Audited & Expanded**:
1. **English Language and Literature** (Subject Code: 184) — **750 Questions** (37 Chapters)
2. **Hindi Course A** (Subject Code: 002) — **650 Questions** (26 Chapters)
**Grand Total**: **1,400 Fully Audited & Syllabus-Aligned Practice Questions** across **63 Canonical Chapters**

---

## 1. Executive Summary & Deliverables

This audit, content expansion, and packaging release transforms the candidate English and Hindi question bundles into production-ready, standalone and combined packages engineered specifically for NavDeck's offline-first Android learning environment.

### Generated Deliverable Artifacts

| Deliverable File | Description | Size | SHA-256 Hash |
| :--- | :--- | :---: | :--- |
| `NavDeck_English_ImportReady_v2.0.0.zip` | Standalone English Language & Literature Release ZIP | 252,865 B | `a040a67ed2afbb5c37fc7757ca02e8b62ca4b974e5bde9550288e7a89213a8b7` |
| `NavDeck_English_ImportReady_v2.0.0.navdeck` | Direct-import `.navdeck` package for English | 126,371 B | `d5f4ef6bd8686d5c7f4eb637632c42457deb0a504b2c75d9a98226ff481b86f0` |
| `NavDeck_HindiA_ImportReady_v2.0.0.zip` | Standalone Hindi Course A Release ZIP | 256,484 B | `12e7cac3fd72bf1d250125602e6244daa5e7704da36a53aaee15f1ba74b7153a` |
| `NavDeck_HindiA_ImportReady_v2.0.0.navdeck` | Direct-import `.navdeck` package for Hindi Course A | 128,184 B | `a65484e23335c7b303400afbb0d784c419bd04a938be8eee79dd373867220eee` |
| `NavDeck_English_HindiA_ImportReady_v2.0.0.zip` | Combined Dual-Subject Release ZIP (1,400 items) | 511,351 B | `85e38eae860e6da159ad9bcbf43e419c96b60282da6abaf806c88d163ce0af41` |
| `NavDeck_English_HindiA_ImportReady_v2.0.0.navdeck` | Combined Dual-Subject `.navdeck` package | 255,622 B | `5944ff3c8789f1d6947bafbb2b625463fe187c74d593345810a8165c9efdd01b` |
| `NavDeck_Chapter_Coverage_Matrix.csv` | Granular chapter-wise question inventory across 63 chapters | — | Included in Bundle & Workspace |

---

## 2. Package Architecture & NavDeck Importer Compatibility

### Critical Root Placement Optimization
In NavDeck's `PackageService.parsePackageBytes`, incoming archive files are inspected via `path.basename(file.name)`. In previous candidate bundles, files nested inside subdirectories (e.g. `English/manifest.json` and `HindiA/manifest.json`) resulted in key collisions. 

**v2.0.0 Architecture Guarantee**:
1. Both `.zip` and `.navdeck` packages place `manifest.json`, `catalog.json`, and `questions.json` right at the root directory of the archive.
2. In the `.zip` bundles, the corresponding `.navdeck` file is also embedded alongside human-readable markdown summaries and coverage tables.
3. Users can select either `.navdeck` or `.zip` in the Android system file picker; NavDeck imports both seamlessly without requiring an APK rebuild.

### Hybrid Content Block Rendering Engine
Each question is equipped with both flat compatibility fields (`question`, `answer`, `solution`, `options`) and native structured block trees (`contentBlocks`, `answerBlocks`):
- **MCQ Radio Interaction**: Rendered via `ContentBlock.options` with discrete key-value maps (`[{"key": "A", "text": "..."}]`), providing interactive choice selection and instant feedback.
- **Answer Security**: In accordance with NavDeck's anti-spoilers architecture, clipboard export actions copy question stems and chapter tags, but redact answers and solution steps.
- **Devanagari Unicode Purity**: 100% of Hindi text strings are encoded in native UTF-8 without byte truncation, entity escaping (`\uXXXX`), or replacement characters (`\ufffd`).

---

## 3. Comprehensive Content QA & Syllabus Guardrails

### CBSE Class 10 (Session 2026–27) Syllabus Alignment
- **English Language & Literature (184)**:
  - Reading Section: Discursive passages, case-based factual passages with inferential analysis.
  - Writing Skills: Formal Letter (Editor, Complaint, Enquiry, Order) and Analytical Paragraph (bar graphs, charts, tables, cues).
  - Grammar: Determiners, Tenses, Modals, Subject-Verb Concord, Reported Speech (Commands/Requests, Statements, Questions).
  - Literature: *First Flight* (all 9 prose chapters, 10 poems) and *Footprints Without Feet* (all 9 supplementary stories).
- **Hindi Course A (002)**:
  - अपठित बोध: अपठित गद्यांश एवं अपठित काव्यांश (चिंतन क्षमता एवं भावाभिव्यक्ति)।
  - व्यावहारिक व्याकरण: रचना के आधार पर वाक्य भेद (सरल, संयुक्त, मिश्र), वाच्य (कर्तृवाच्य, कर्मवाच्य, भाववाच्य), पद-परिचय, और अलंकार (श्लेष, उत्प्रेक्षा, अतिशयोक्ति, मानवीकरण)।
  - पाठ्यपुस्तक क्षितिज भाग-२: गद्य खंड (नेताजी का चश्मा, बालगोबिन भगत, लखनवी अंदाज़, एक कहानी यह भी, नौबतखाने में इबादत, संस्कृति) एवं काव्य खंड (सूरदास के पद, तुलसीदास/राम-लक्ष्मण-परशुराम संवाद, जयशंकर प्रसाद/आत्मकथ्य, सूर्यकांत त्रिपाठी 'निराला'/उत्साह व अट नहीं रही है, नागार्जुन/यह दंतुरित मुस्कान व फसल, मंगलेश डबराल/संगतकार)।
  - पूरक पुस्तिका कृतिका भाग-२: माता का अंचल, साना-साना हाथ जोड़ि, मैं क्यों लिखता हूँ?
  - रचनात्मक लेखन: अनुच्छेद लेखन, पत्र लेखन (औपचारिक/अनौपचारिक), ई-मेल लेखन, स्ववृत्त लेखन / संदेश लेखन, विज्ञापन लेखन।

### Excluded Content Guardrails (Strict Enforcement)
CBSE rationalized curricula have excluded specific chapters from Class 10 Hindi Course A:
- ❌ **कमलेश्वर: 'जॉर्ज पंचम की नाक'** (Removed from कृतिका भाग-२)
- ❌ **शिवप्रसाद मिश्र 'रुद्र': 'एही ठैयाँ झुलनी हेरानी हो रामा!'** (Removed from कृतिका भाग-२)
- ❌ **गिरिजाकुमार माथुर: 'छाया मत छूना'** & **ऋतुराज: 'कन्यादान'** (Removed from क्षितिज भाग-२)
- ❌ **सर्वेश्वर दयाल सक्सेना: 'मानवीय करुणा की दिव्य चमक'** & **महावीर प्रसाद द्विवेदी: 'स्त्री शिक्षा के विरोधी कुतर्कों का खंडन'** (Removed from क्षितिज भाग-२)

**Audit Verification**: Automated database scans confirmed **0 questions** exist from these deleted chapters.

---

## 4. Subject-Wise Chapter Coverage Breakdown

### Subject 1: English Language & Literature (Code: 184) — 750 Questions
- **Reading Skills: Unseen Passages** (`chap_eng_01` | Section A: Reading): **45 Questions**
- **Grammar: Determiners** (`chap_eng_02` | Section B: Grammar): **21 Questions**
- **Grammar: Tenses** (`chap_eng_03` | Section B: Grammar): **21 Questions**
- **Grammar: Modals** (`chap_eng_04` | Section B: Grammar): **20 Questions**
- **Grammar: Subject-Verb Concord** (`chap_eng_05` | Section B: Grammar): **20 Questions**
- **Grammar: Reported Speech** (`chap_eng_06` | Section B: Grammar): **26 Questions**
- **Grammar: Editing & Error Correction** (`chap_eng_07` | Section B: Grammar): **23 Questions**
- **Writing: Formal Letter** (`chap_eng_08` | Section B: Writing Skills): **20 Questions**
- **Writing: Analytical Paragraph** (`chap_eng_09` | Section B: Writing Skills): **20 Questions**
- **First Flight: A Letter to God** (`chap_eng_10` | First Flight (Prose)): **23 Questions**
- **First Flight: Nelson Mandela: Long Walk to Freedom** (`chap_eng_11` | First Flight (Prose)): **24 Questions**
- **First Flight: Two Stories about Flying** (`chap_eng_12` | First Flight (Prose)): **22 Questions**
- **First Flight: From the Diary of Anne Frank** (`chap_eng_13` | First Flight (Prose)): **22 Questions**
- **First Flight: Glimpses of India** (`chap_eng_14` | First Flight (Prose)): **23 Questions**
- **First Flight: Mijbil the Otter** (`chap_eng_15` | First Flight (Prose)): **20 Questions**
- **First Flight: Madam Rides the Bus** (`chap_eng_16` | First Flight (Prose)): **20 Questions**
- **First Flight: The Sermon at Benares** (`chap_eng_17` | First Flight (Prose)): **20 Questions**
- **First Flight: The Proposal** (`chap_eng_18` | First Flight (Prose)): **19 Questions**
- **Poem: Dust of Snow** (`chap_eng_19` | First Flight (Poems)): **18 Questions**
- **Poem: Fire and Ice** (`chap_eng_20` | First Flight (Poems)): **18 Questions**
- **Poem: A Tiger in the Zoo** (`chap_eng_21` | First Flight (Poems)): **18 Questions**
- **Poem: How to Tell Wild Animals** (`chap_eng_22` | First Flight (Poems)): **18 Questions**
- **Poem: The Ball Poem** (`chap_eng_23` | First Flight (Poems)): **18 Questions**
- **Poem: Amanda!** (`chap_eng_24` | First Flight (Poems)): **17 Questions**
- **Poem: The Trees** (`chap_eng_25` | First Flight (Poems)): **18 Questions**
- **Poem: Fog** (`chap_eng_26` | First Flight (Poems)): **17 Questions**
- **Poem: The Tale of Custard the Dragon** (`chap_eng_27` | First Flight (Poems)): **17 Questions**
- **Poem: For Anne Gregory** (`chap_eng_28` | First Flight (Poems)): **18 Questions**
- **Footprints: A Triumph of Surgery** (`chap_eng_29` | Footprints Without Feet): **18 Questions**
- **Footprints: The Thief’s Story** (`chap_eng_30` | Footprints Without Feet): **19 Questions**
- **Footprints: The Midnight Visitor** (`chap_eng_31` | Footprints Without Feet): **18 Questions**
- **Footprints: A Question of Trust** (`chap_eng_32` | Footprints Without Feet): **18 Questions**
- **Footprints: Footprints Without Feet** (`chap_eng_33` | Footprints Without Feet): **17 Questions**
- **Footprints: The Making of a Scientist** (`chap_eng_34` | Footprints Without Feet): **18 Questions**
- **Footprints: The Necklace** (`chap_eng_35` | Footprints Without Feet): **18 Questions**
- **Footprints: Bholi** (`chap_eng_36` | Footprints Without Feet): **20 Questions**
- **Footprints: The Book That Saved the Earth** (`chap_eng_37` | Footprints Without Feet): **18 Questions**

**Subtotal**: **750 Questions** across 37 chapters.

---

### Subject 2: Hindi Course A (Code: 002) — 650 Questions
- **अपठित बोध: गद्यांश एवं काव्यांश** (`chap_hin_01` | खंड क: अपठित बोध): **48 Questions**
- **व्याकरण: रचना के आधार पर वाक्य भेद** (`chap_hin_02` | खंड ख: व्यावहारिक व्याकरण): **42 Questions**
- **व्याकरण: वाच्य** (`chap_hin_03` | खंड ख: व्यावहारिक व्याकरण): **37 Questions**
- **व्याकरण: पद-परिचय** (`chap_hin_04` | खंड ख: व्यावहारिक व्याकरण): **37 Questions**
- **व्याकरण: अलंकार (श्लेष, उत्प्रेक्षा, अतिशयोक्ति, मानवीकरण)** (`chap_hin_05` | खंड ख: व्यावहारिक व्याकरण): **47 Questions**
- **क्षितिज (काव्य): सूरदास के पद** (`chap_hin_06` | क्षितिज भाग–2 (काव्य खंड)): **23 Questions**
- **क्षितिज (काव्य): राम-लक्ष्मण-परशुराम संवाद** (`chap_hin_07` | क्षितिज भाग–2 (काव्य खंड)): **23 Questions**
- **क्षितिज (काव्य): आत्मकथ्य** (`chap_hin_08` | क्षितिज भाग–2 (काव्य खंड)): **22 Questions**
- **क्षितिज (काव्य): उत्साह** (`chap_hin_09` | क्षितिज भाग–2 (काव्य खंड)): **22 Questions**
- **क्षितिज (काव्य): अट नहीं रही है** (`chap_hin_10` | क्षितिज भाग–2 (काव्य खंड)): **19 Questions**
- **क्षितिज (काव्य): यह दंतुरित मुसकान** (`chap_hin_11` | क्षितिज भाग–2 (काव्य खंड)): **20 Questions**
- **क्षितिज (काव्य): फसल** (`chap_hin_12` | क्षितिज भाग–2 (काव्य खंड)): **21 Questions**
- **क्षितिज (काव्य): संगतकार** (`chap_hin_13` | क्षितिज भाग–2 (काव्य खंड)): **21 Questions**
- **क्षितिज (गद्य): नेताजी का चश्मा** (`chap_hin_14` | क्षितिज भाग–2 (गद्य खंड)): **25 Questions**
- **क्षितिज (गद्य): बालगोबिन भगत** (`chap_hin_15` | क्षितिज भाग–2 (गद्य खंड)): **25 Questions**
- **क्षितिज (गद्य): लखनवी अंदाज़** (`chap_hin_16` | क्षितिज भाग–2 (गद्य खंड)): **25 Questions**
- **क्षितिज (गद्य): एक कहानी यह भी** (`chap_hin_17` | क्षितिज भाग–2 (गद्य खंड)): **23 Questions**
- **क्षितिज (गद्य): नौबतखाने में इबादत** (`chap_hin_18` | क्षितिज भाग–2 (गद्य खंड)): **24 Questions**
- **क्षितिज (गद्य): संस्कृति** (`chap_hin_19` | क्षितिज भाग–2 (गद्य खंड)): **22 Questions**
- **कृतिका: माता का अँचल** (`chap_hin_20` | कृतिका भाग–2): **26 Questions**
- **कृतिका: साना-साना हाथ जोड़ि** (`chap_hin_21` | कृतिका भाग–2): **25 Questions**
- **कृतिका: मैं क्यों लिखता हूँ** (`chap_hin_22` | कृतिका भाग–2): **25 Questions**
- **रचनात्मक लेखन: अनुच्छेद लेखन** (`chap_hin_23` | खंड घ: रचनात्मक लेखन): **10 Questions**
- **रचनात्मक लेखन: औपचारिक एवं अनौपचारिक पत्र** (`chap_hin_24` | खंड घ: रचनात्मक लेखन): **10 Questions**
- **रचनात्मक लेखन: स्ववृत्त एवं ई-मेल लेखन** (`chap_hin_25` | खंड घ: रचनात्मक लेखन): **13 Questions**
- **रचनात्मक लेखन: विज्ञापन एवं संदेश लेखन** (`chap_hin_26` | खंड घ: रचनात्मक लेखन): **15 Questions**

**Subtotal**: **650 Questions** across 26 chapters.

---

## 5. Automated QA Audit Metrics

| Metric | English (184) | Hindi A (002) | Combined Total | Acceptance Criteria | Result |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **Total Question Count** | 750 | 650 | 1,400 | Target: Eng 700-1000, Hin 600-900 | **PASS** |
| **Unique Question IDs** | 750 / 750 (100%) | 650 / 650 (100%) | 1,400 / 1,400 (100%) | 100% Unique | **PASS** |
| **Duplicate Question Stems** | 0 | 0 | 0 | 0 Duplicates | **PASS** |
| **MCQ 4-Option Consistency** | 298 / 298 (100%) | 263 / 263 (100%) | 561 / 561 (100%) | 4 Distinct Options | **PASS** |
| **Answer Key Validation** | 100% | 100% | 100% | Keys match Options | **PASS** |
| **Devanagari Unicode Health** | N/A | 0 Replacement Chars | 0 Replacement Chars | 0 Corrupted Chars | **PASS** |
| **Chapter Tree Integrity** | 37 Chapters | 26 Chapters | 63 Chapters | Aligned with CBSE SQP | **PASS** |
| **Excluded Syllabus Items** | 0 Found | 0 Found | 0 Found | Zero Excluded Topics | **PASS** |
| **Offline SQLite Import Test** | 100% Success | 100% Success | 100% Success | 0 Exceptions | **PASS** |

---

## 6. How to Import Into NavDeck on Android

1. Transfer the `.zip` or `.navdeck` file to your Android phone (Downloads folder).
2. Open **NavDeck**.
3. Tap the **Manage / Library** tab (or import icon on the home screen).
4. Tap **Import Package**.
5. Select `NavDeck_English_HindiA_ImportReady_v2.0.0.zip` (or the individual subject packages).
6. NavDeck will parse the package in <1 second, display the question count (1,400 questions across 63 chapters), and import all records transactionally into local SQLite storage.
7. Both **English Language and Literature** and **Hindi Course A** appear immediately on your Home screen ready for study and revision!
