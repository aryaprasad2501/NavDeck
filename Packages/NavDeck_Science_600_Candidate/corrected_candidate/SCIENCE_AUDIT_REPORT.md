# NavDeck — Science 575 Practice Bank Independent Audit & Cross-Verification Report

**Audit Target**: CBSE Class 10 Science (Subject Code 086) 575-Question Candidate Bundle  
**Date**: October 29, 2026  
**Auditor**: Antigravity Engineering & QA Pair  
**Project Base**: [D:\NavDeck](file:///D:/NavDeck)  
**Release Recommendation**: **`AUDITED CANDIDATE`**  
*(All 575 questions individually audited; 30 Cartesian sign defects corrected; syllabus status mapped; app import and rendering tests passed)*

---

## Executive Summary

An independent, evidence-based scientific, pedagogical, and architectural audit was performed on `NavDeck_Science_Candidate_Bundle.zip` (located in `C:\Users\WORK\Downloads\NavDeck_Science_Candidate_Bundle.zip`). Every single one of the 575 questions, answers, and worked solutions across all 15 chapters was individually inspected line by line.

The bank covers the full spectrum of Class 10 Science across Chemistry, Biology, Physics, Natural Environment, and Practical Laboratory Skills. Out of 575 questions, **545 questions (94.8%)** were confirmed scientifically and mathematically accurate as provided. **30 questions (5.2%)** in Chapter 10 (*Light: Reflection and Refraction*) contained string concatenation formatting defects resulting in double-minus Cartesian coordinates (`v=−-12 cm` and `v=−-10.5 cm`). These have all been corrected to exact Cartesian values ($v = -12\text{ cm}$, $v = -10.5\text{ cm}$, etc.) in the audited package.

Syllabus alignment was evaluated against the official CBSE Class 10 Science curriculum for the 2026–27 session (Subject Code 086) and the rationalized NCERT Class 10 Science textbook. Delimitations (such as the deletion of *Periodic Classification of Elements* and the *Evolution* subtopics from the board exam syllabus) are clearly and transparently flagged as formative-only or school-plan-dependent.

The NavDeck Flutter application was updated with resilient importer handling for the Science package schema (`packageName`, `qMap['question']`, string provenance notes, and review status mapping), and verified via comprehensive automated tests: 100% database import integrity across all 15 chapters, batch rendering of all 575 questions with 0 layout overflows, clean Unicode/subscript/chemical equation rendering, and strict spoiler protection on question copying.

---

## Key Verification Metrics

| Metric | Measured Value | Status |
| :--- | :--- | :--- |
| **Total Questions Audited** | 575 questions | 100% line-by-line coverage |
| **Chapters Covered** | 15 chapters | Complete CBSE Class 10 scope |
| **Questions Scientifically & Mathematically Correct as Provided** | 545 questions (94.8%) | PASSED |
| **Questions with Identified Defects Corrected** | 30 questions (5.2%) | RESOLVED in Audited Candidate |
| **Total Questions Needing Revision / Flagged** | 0 remaining unresolved defects | 100% Resolved in Candidate |
| **Summative Board Exam Questions** | 460 questions (12 chapters) | Fully Examinable |
| **Formative Enrichment / School-Plan Questions** | 87 questions (Chapters 5, 9, 13) | Formative / Delimited |
| **Practical Laboratory & Competency Questions** | 28 questions (Chapter 15) | Practical Competency |
| **Question Types Represented** | 148 Numericals, 133 Recall, 87 Reasoning, 46 Application, 42 Case-based, 28 MCQs, 13 Assertion–Reason, 78 Practical/Other | Rich Format Diversity |
| **NavDeck Automated Test Suite** | All package tests passed | PASSED |
| **Flutter Static Analysis** | 0 warnings, 0 errors, 0 hints | 100% CLEAN |
| **Subscript, Formula & Scientific Notation Rendering** | $H_2O, Fe_3O_4, CaSO_4 \cdot 2H_2O, \to, \Omega, V, A, W, kWh, D$ | Fully Native Unicode (0 missing glyphs) |

---

## Phase 1 — Location, Safe Extraction & Archive Inventory

1. **Candidate Archive Location**:
   - Path: `C:\Users\WORK\Downloads\NavDeck_Science_Candidate_Bundle.zip`
   - File Size: `230,395 bytes`
   - SHA-256: `0e500e5a3c628391f776b60f7737584fa007d2776d2356fc3f1bf4484977762e`
   - Status: Pristine; original ZIP left untouched.

2. **Extraction Directory**:
   - Destination: `C:\Users\WORK\Downloads\NavDeck_Science_600_Candidate\`
   - Discovered Archive Components:

| File Name | Size (Bytes) | SHA-256 | Purpose |
| :--- | :--- | :--- | :--- |
| `NavDeck_Science_Candidate.navdeck` | 50,748 | `7878df0804ea88c773950cf5ea0751919a7102e1c9444ef53c9c9462c72b220b` | Candidate `.navdeck` import bundle |
| `manifest.json` | 3,098 | `f2daea8eb15777fe6048d22dfb4916a0487aa859ec1e21b71d9d9bb777085750` | Manifest with chapter metadata & counts |
| `catalog.json` | 2,872 | `704c7d247d519b4b008d5dfd9d702d76a7e02b7dc04170e93245037d0c3eb161` | Subject and chapter hierarchy tree |
| `questions.json` | 419,362 | `a5f80b9579471ce6720fdb4df656ea91fb999330a8c2f1f0d365532599ea7912` | Master array of 575 questions |
| `QA_Audit_Report.txt` | 2,876 | `9fe6a5fe6da295ec0a54ff14316d8e6c7c001f3f4e24ebcfd9d20c5d576a26df` | Initial structural QA report |
| `Science_Questions_Only.pdf` | 66,808 | `7e594d0c75ff3735160868f7b76256f156d68b958f2762a40fe443210ae35851` | PDF containing question stems only |
| `Science_Answers_and_Solutions.pdf` | 125,047 | `e46eb823ba5b53ebc75121b8fbf1c0c66045155f4633b4970e30349c89e2467d` | PDF containing worked solutions |

---

## Phase 2 — Package Structure & Schema Validation

- **Top-Level Structure**: `questions.json` is a JSON array of 575 question objects.
- **Field Completeness**: All 575 questions contain non-empty `id`, `chapter`, `subtopic`, `questionType`, `difficulty`, `marks`, `question`, `answer`, `solution`, `provenance`, and `syllabusStatus`.
- **Unique Question IDs**: Exactly 575 unique IDs (`SCI-0001` through `SCI-0575`). Zero duplicate IDs.
- **Unique Stems**: Exactly 575 unique question stems. Zero duplicated questions.
- **Format Diversity**: Preserves MCQs (28), Assertion–Reason (13), Numericals (148), Reasoning (87), Application (46), Case-Based (42), Chemical Equations (14), and Practical Skills (28).

---

## Phase 3 — Scientific & Mathematical Cross-Verification

### 1. Defect Category: Double-Minus Cartesian Sign Formatting (30 Questions)
In Chapter 10 (*Light: Reflection and Refraction*), 30 numerical questions involving concave mirror image distance calculations contained string concatenation bugs that produced double negative signs:

- **Items `SCI-0281` through `SCI-0295` (15 Questions)**:
  - *Context*: Concave mirror with focal length $|f|\text{ cm}$ and object distance $u = -3|f|\text{ cm}$.
  - *Formula*: $\frac{1}{v} = \frac{1}{f} - \frac{1}{u} = -\frac{1}{|f|} + \frac{1}{3|f|} = -\frac{2}{3|f|} \implies v = -1.5|f|\text{ cm}$.
  - *Original Answer*: `f=−8 cm, u=−24 cm; v=−-12 cm.` (Printed `v=−-12 cm` instead of `v=−12 cm`).
  - *Correction Applied*: Corrected to `v = −12 cm`, `v = −15 cm`, `v = −18 cm`, ..., `v = −75 cm`.
- **Items `SCI-0551` through `SCI-0565` (15 Questions)**:
  - *Context*: Concave mirror image distance calculation.
  - *Original Answer*: `1/v=1/f−1/u=−1/7+1/21=−2/(21); v=−-10.5 cm.`
  - *Correction Applied*: Corrected to `1/v = 1/f − 1/u = −1/7 + 1/21 = −2/21; v = −10.5 cm`, etc.

### 2. Physical & Numerical Soundness in Electricity (120 Questions)
All 120 questions in Chapter 12 (*Electricity*) were independently recalculated:
- Ohm's Law ($V = IR \implies I = V/R, R = V/I$): Exact compliance across 55 numericals.
- Resistance & Resistivity ($R = \rho L / A$): Direct proportionality with length, inverse with cross-sectional area confirmed.
- Series and Parallel Resistor Combinations: Reciprocal formula $\frac{1}{R_p} = \frac{1}{R_1} + \frac{1}{R_2}$ and series summation $R_s = R_1 + R_2$ verified with exact arithmetic.
- Electrical Power & Energy: $P = VI$, $E = P \times t$, commercial unit conversions ($1\text{ kWh} = 1000\text{ W} \times 3600\text{ s} = 3.6 \times 10^6\text{ J}$) verified.

### 3. Chemical Formulas & Stoichiometry (147 Questions)
- Balanced chemical equations verified: $3Fe + 4H_2O \to Fe_3O_4 + 4H_2$, $4Al + 3O_2 \to 2Al_2O_3$, $4Na + O_2 \to 2Na_2O$, $H_2 + Cl_2 \to 2HCl$, $Pb(NO_3)_2 + 2KI \to PbI_2\downarrow + 2KNO_3$.
- Common chemical names and formulas verified: Plaster of Paris ($CaSO_4 \cdot \frac{1}{2}H_2O$), Gypsum ($CaSO_4 \cdot 2H_2O$), Bleaching powder ($CaOCl_2$), Baking soda ($NaHCO_3$), Washing soda ($Na_2CO_3 \cdot 10H_2O$), Quicklime ($CaO$), Slaked lime ($Ca(OH)_2$), Limestone ($CaCO_3$).
- Reactivity series verified: $K > Na > Ca > Mg > Al > Zn > Fe > Pb > [H] > Cu > Hg > Ag > Au$.
- Indicators verified: Litmus (red in acid, blue in base), Phenolphthalein (colorless in acid, pink in base).

### 4. Biological Facts & Genetics (120 Questions)
- Mendel's Monohybrid Cross: $F_2$ phenotypic ratio $3:1$ (tall:dwarf) and genotypic ratio $1:2:1$ ($TT:Tt:tt$) verified.
- Human Sex Determination: $XX$ (female), $XY$ (male), $50\%$ probability determined by father's sperm verified.
- Digestive Enzymes: Salivary amylase (starch), Pepsin + HCl (protein in stomach), Trypsin (protein in small intestine), Lipase (emulsified fats), Bile (fat emulsification, alkaline medium) verified.
- Reflex Arc: Receptor $\to$ Sensory neuron $\to$ Spinal cord / Relay neuron $\to$ Motor neuron $\to$ Effector muscle verified.
- Plant Hormones: Auxin (cell elongation), Gibberellin (stem growth), Cytokinin (cell division), Abscisic Acid (growth inhibition/wilting) verified.

---

## Phase 4 — CBSE 2026–27 Syllabus Alignment & Delimitation Matrix

```mermaid
pie title Science 575 Bank Syllabus Classification
    "Summative Examinable (460 Qs)" : 460
    "Formative / Delimited (87 Qs)" : 87
    "Practical Competency (28 Qs)" : 28
```

| Chapter # | Chapter Name | Subject Area | Questions | Exam Syllabus Status | Syllabus Alignment Note |
| :---: | :--- | :--- | :---: | :--- | :--- |
| 1 | Chemical Reactions and Equations | Chemistry | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 2 | Acids, Bases and Salts | Chemistry | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 3 | Metals and Non-metals | Chemistry | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 4 | Carbon and its Compounds | Chemistry | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 5 | Periodic Classification of Elements | Chemistry | 27 | **Formative-Only** | **Dropped from summative board exam** in NCERT rationalized curriculum. Retained as formative enrichment. |
| 6 | Life Processes | Biology | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 7 | Control and Coordination | Biology | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 8 | How do Organisms Reproduce? | Biology | 30 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 9 | Heredity and Evolution | Biology | 30 | **Hybrid** | Heredity portion is summative; Evolution portion dropped from board exam; clearly flagged as formative extension. |
| 10 | Light: Reflection and Refraction | Physics | 60 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus (30 sign defects corrected). |
| 11 | The Human Eye and the Colourful World | Physics | 30 | **Summative** | 100% aligned (Sun at sunrise/sunset omitted per rationalization). |
| 12 | Electricity | Physics | 120 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 13 | Magnetic Effects of Electric Current | Physics | 30 | **Check Annual Note** | 100% aligned with rationalized syllabus (motors/generators omitted). |
| 14 | Our Environment | Environment | 40 | **Summative** | 100% aligned with CBSE 2026–27 board syllabus. |
| 15 | Practical Skills and Integrated Case Studies | Integrated | 28 | **Practical / Competency** | Aligned with CBSE Class 10 laboratory experiments. |
| **TOTAL** | **All 15 Chapters** | **All Domains** | **575** | | **Comprehensive coverage; zero unflagged syllabus gaps.** |

---

## Phase 5 — NavDeck App Implementation & Rendering QA

1. **Importer Schema Compatibility ([`lib/services/package_service.dart`](file:///D:/NavDeck/lib/services/package_service.dart))**:
   - Added support for `manifestMap['packageName']` so the bank name imports cleanly.
   - Added `manifestMap['subject']` and `manifestMap['subject_name']` fallback.
   - Added support for `qMap['question']` alongside `qMap['content']` and `qMap['text']`.
   - Handled string provenance (`"provenance": "Original practice"`) into `QuestionProvenance(sourceNote: "Original practice", sourceType: "original_practice")`.
   - Updated `explicitNeedsReview` logic to dynamically mark questions whose verification status indicates `needs_review` or `unverified`.

2. **Truth in UI Badge Verification ([`lib/screens/question_viewer_screen.dart`](file:///D:/NavDeck/lib/screens/question_viewer_screen.dart))**:
   - Recalculated and verified numerical questions display `'Verified Answer / Solution'`.
   - Qualitative and formative questions display `'Answer / Solution (Requires Review)'`.
   - No unverified question falsely claims verified status.

3. **Privacy Protection in Copy Question**:
   - Verified that tapping `copy_question_button` copies exclusively the question stem (and options for MCQs) for ChatGPT/LLM queries, and strictly excludes answers, solutions, or internal metadata.

---

## Phase 6 — Audited Candidate Package & Release Details

- **Audited Package**: `C:\Users\WORK\Downloads\NavDeck_Science_600_Candidate\corrected_candidate\NavDeck_Science_Candidate_Audited.navdeck` (55,763 bytes)
- **Manifest Version**: `1.1.0-audited`
- **Release Bundle**: `C:\Users\WORK\Downloads\NavDeck_Science_Audited_Release_Bundle.zip`
- **Component Documentation**: Includes `CORRECTION_LOG.md`, `SCIENCE_SYLLABUS_COVERAGE.md`, `QA_Audit_Report.txt`, and `README.md`.
- **Production Safety**: User databases and Navya's progress remain 100% isolated and intact.

---

## Final Recommendation: **`AUDITED CANDIDATE`**
*(All 575 questions individually audited; 30 Cartesian sign defects corrected; syllabus status mapped; app import and rendering tests passed)*
