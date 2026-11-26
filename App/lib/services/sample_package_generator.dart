import 'dart:convert';
import 'dart:typed_data';
import 'package:archive/archive.dart';
import 'package:image/image.dart' as img;

class SamplePackageGenerator {
  /// Generates a complete, valid `.navdeck` ZIP archive in memory containing:
  /// - `manifest.json`
  /// - `questions.json` (Class 10 Mathematics, Science, and Hindi / सामाजिक विज्ञान)
  /// - `assets/right_triangle_trig.png` and `assets/convex_lens_ray.png`
  static Uint8List buildBundledClass10SamplePackageBytes() {
    final archive = Archive();

    final manifest = {
      'schemaVersion': '1.0',
      'bankId': 'navdeck_class10_starter_v1',
      'name': 'Synthetic Class 10 Development Fixture (Math, Science & Hindi)',
      'version': '1.0.0',
      'description':
          'Synthetic development fixture for pipeline testing (LaTeX equations, diagrams, subparts, and Hindi Unicode). Not official CBSE content.',
      'author': 'NavDeck Development Fixture',
    };

    final manifestBytes =
        utf8.encode(const JsonEncoder.withIndent('  ').convert(manifest));
    archive.addFile(
        ArchiveFile('manifest.json', manifestBytes.length, manifestBytes));

    // Generate two clean diagram PNGs using the pure-Dart `image` package
    final trigDiagramBytes = _createTrigDiagramPng();
    archive.addFile(ArchiveFile(
      'assets/right_triangle_trig.png',
      trigDiagramBytes.length,
      trigDiagramBytes,
    ));

    final lensDiagramBytes = _createLensDiagramPng();
    archive.addFile(ArchiveFile(
      'assets/convex_lens_ray.png',
      lensDiagramBytes.length,
      lensDiagramBytes,
    ));

    final questions = [
      // 1. Mathematics -> Quadratic Equations (Easy MCQ)
      {
        'id': 'q_math_quad_01',
        'subjectId': 'subj_mathematics',
        'subjectName': 'Mathematics',
        'chapterId': 'chap_math_quadratic',
        'chapterName': 'Quadratic Equations',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '1',
        'difficulty': 'Easy',
        'questionType': 'MCQ',
        'marks': 1,
        'schemaVersion': '1.0',
        'provenance': {
          'sourceType': 'original_cbse_pattern_practice',
          'sourceTitle': 'NavDeck Synthetic Development Fixture',
          'verificationStatus': 'synthetic_fixture',
          'adaptationNotes': 'Independently authored CBSE-pattern practice question for pipeline verification.',
        },
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'If the roots of the quadratic equation $2x^2 - kx + 8 = 0$ are real and equal, then the positive value of $k$ is:',
          },
          {
            'type': 'options',
            'options': [
              {'key': 'A', 'text': r'$4$'},
              {'key': 'B', 'text': r'$8$'},
              {'key': 'C', 'text': r'$16$'},
              {'key': 'D', 'text': r'$2\sqrt{2}$'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text': r'Correct Option: (B) $8$. For equal roots, discriminant $D = b^2 - 4ac = 0$.',
          },
          {
            'type': 'math',
            'latex': r'(-k)^2 - 4(2)(8) = 0 \implies k^2 = 64 \implies k = 8',
          },
        ],
      },

      // 2. Mathematics -> Quadratic Equations (Hard Long Answer with subparts)
      {
        'id': 'q_math_quad_02',
        'subjectId': 'subj_mathematics',
        'subjectName': 'Mathematics',
        'chapterId': 'chap_math_quadratic',
        'chapterName': 'Quadratic Equations',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '2',
        'difficulty': 'Hard',
        'questionType': 'Long Answer',
        'marks': 5,
        'schemaVersion': '1.0',
        'provenance': {
          'sourceType': 'adapted_practice',
          'sourceTitle': 'NavDeck Synthetic Algebra Fixture',
          'adaptationNotes': 'Adapted quadratic surd exercise with two-part verification.',
        },
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'Solve the following quadratic equation for $x$ using the quadratic formula and verify the sum and product of roots:',
          },
          {
            'type': 'math',
            'latex': r'x = \frac{-b \pm \sqrt{b^2 - 4ac}}{2a} \quad \text{for} \quad 3x^2 - 5\sqrt{2}x + 2 = 0',
          },
          {
            'type': 'subparts',
            'subparts': [
              {'label': '(i)', 'text': r'Find the discriminant $D = b^2 - 4ac$.'},
              {'label': '(ii)', 'text': r'Determine both roots $\alpha$ and $\beta$ in simplest surd form.'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'math',
            'latex': r'D = (-5\sqrt{2})^2 - 4(3)(2) = 50 - 24 = 26',
          },
          {
            'type': 'math',
            'latex': r'\alpha, \beta = \frac{5\sqrt{2} \pm \sqrt{26}}{6}',
          },
        ],
      },

      // 3. Mathematics -> Trigonometry (Medium Short Answer with Diagram)
      {
        'id': 'q_math_trig_01',
        'subjectId': 'subj_mathematics',
        'subjectName': 'Mathematics',
        'chapterId': 'chap_math_trigonometry',
        'chapterName': 'Introduction to Trigonometry',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '3',
        'difficulty': 'Medium',
        'questionType': 'Short Answer',
        'marks': 3,
        'schemaVersion': '1.0',
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'In right-angled $\triangle ABC$ right-angled at $B$, if $\tan A = \frac{3}{4}$, evaluate $\sin A \cos C + \cos A \sin C$ and verify the fundamental identity:',
          },
          {
            'type': 'math',
            'latex': r'\sin^2 \theta + \cos^2 \theta = 1',
          },
          {
            'type': 'image',
            'assetPath': 'assets/right_triangle_trig.png',
            'caption': 'Fig 1: Right-angled triangle ABC with base AB = 4k and perpendicular BC = 3k.',
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'By Pythagoras theorem, $AC = \sqrt{(3k)^2 + (4k)^2} = 5k$. Thus $\sin A = \frac{3}{5}, \cos A = \frac{4}{5}$, and $\sin A \cos C + \cos A \sin C = 1$.',
          },
        ],
      },

      // 4. Mathematics -> Statistics (Challenge Case-Based with Table)
      {
        'id': 'q_math_stat_01',
        'subjectId': 'subj_mathematics',
        'subjectName': 'Mathematics',
        'chapterId': 'chap_math_statistics',
        'chapterName': 'Statistics',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '4',
        'difficulty': 'Challenge',
        'questionType': 'Case-Based',
        'marks': 4,
        'schemaVersion': '1.0',
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                'A Class 10 study group recorded the daily self-study hours of 50 students during board exam preparation:',
          },
          {
            'type': 'table',
            'headers': ['Class Interval (Hours)', '0–2', '2–4', '4–6', '6–8', '8–10'],
            'rows': [
              ['Number of Students (f_i)', '6', '14', '18', '8', '4'],
            ],
          },
          {
            'type': 'math',
            'latex': r'\bar{x} = a + \left(\frac{\sum f_i d_i}{\sum f_i}\right)',
          },
          {
            'type': 'subparts',
            'subparts': [
              {'label': '(a)', 'text': 'Identify the modal class of the distribution.'},
              {'label': '(b)', 'text': r'Calculate the mean study hours $\bar{x}$ using the assumed mean method.'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text': r'(a) Modal class is 4–6 (highest frequency = 18). (b) Mean $\bar{x} = 4.6$ hours.',
          },
        ],
      },

      // 5. Science -> Light: Reflection and Refraction (Medium Short Answer with Diagram)
      {
        'id': 'q_sci_light_01',
        'subjectId': 'Science',
        'subjectName': 'Science',
        'chapterId': 'chap_Science_light_reflection_and_refraction',
        'chapterName': 'Light: Reflection and Refraction',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '5',
        'difficulty': 'Medium',
        'questionType': 'Short Answer',
        'marks': 3,
        'schemaVersion': '1.0',
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'An object 5 cm in height is placed at a distance of 25 cm from a converging lens of focal length $f = +10\text{ cm}$. Use the lens formula to find the position, size, and nature of the image formed:',
          },
          {
            'type': 'math',
            'latex': r'\frac{1}{v} - \frac{1}{u} = \frac{1}{f} \quad \text{and} \quad m = \frac{h^\prime}{h} = \frac{v}{u}',
          },
          {
            'type': 'image',
            'assetPath': 'assets/convex_lens_ray.png',
            'caption': 'Fig 2: Ray diagram for convex lens with object beyond 2F1.',
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text':
                r'Given $u = -25\text{ cm}, f = +10\text{ cm}$. $\frac{1}{v} = \frac{1}{10} - \frac{1}{25} = \frac{3}{50} \implies v = +16.67\text{ cm}$. Real and inverted image of height $-3.33\text{ cm}$.',
          },
        ],
      },

      // 6. Science -> Chemical Reactions and Equations (Easy Assertion–Reason)
      {
        'id': 'q_sci_chem_01',
        'subjectId': 'Science',
        'subjectName': 'Science',
        'chapterId': 'chap_Science_chemical_reactions_and_equations',
        'chapterName': 'Chemical Reactions and Equations',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '6',
        'difficulty': 'Easy',
        'questionType': 'Assertion–Reason',
        'marks': 1,
        'schemaVersion': '1.0',
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                'Assertion (A): Respiration is an exothermic process.\nReason (R): During respiration, glucose combines with oxygen in the cells of our body and releases energy.',
          },
          {
            'type': 'math',
            'latex': r'\text{C}_6\text{H}_{12}\text{O}_6 + 6\text{O}_2 \rightarrow 6\text{CO}_2 + 6\text{H}_2\text{O} + \text{Energy}',
          },
          {
            'type': 'options',
            'options': [
              {'key': 'A', 'text': 'Both A and R are true and R is the correct explanation of A.'},
              {'key': 'B', 'text': 'Both A and R are true but R is not the correct explanation of A.'},
              {'key': 'C', 'text': 'A is true but R is false.'},
              {'key': 'D', 'text': 'A is false but R is true.'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text': 'Correct Answer: (A) Both A and R are true and R is the correct explanation of A.',
          },
        ],
      },

      // 7. Hindi / सामाजिक विज्ञान & गणित (Hindi Unicode + Math verification)
      {
        'id': 'q_hin_math_01',
        'subjectId': 'subj_hindi_medium',
        'subjectName': 'हिंदी एवं द्विभाषी अभ्यास (Hindi)',
        'chapterId': 'chap_hin_algebra',
        'chapterName': 'द्विघात समीकरण और समतल ज्यामिति',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '7',
        'difficulty': 'Medium',
        'questionType': 'Short Answer',
        'marks': 3,
        'schemaVersion': '1.0',
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                'यदि किसी द्विघात समीकरण के मूल समान हैं, तो विविक्तकर (Discriminant) का मान लिखिए तथा निम्नलिखित समीकरण को हल कीजिए:',
          },
          {
            'type': 'math',
            'latex': r'b^2 - 4ac = 0 \implies x^2 - 6x + 9 = 0',
          },
          {
            'type': 'subparts',
            'subparts': [
              {'label': '(क)', 'text': 'विविक्तकर का सूत्र लिखिए।'},
              {'label': '(ख)', 'text': r'समीकरण के दोनों मूल $\alpha$ तथा $\beta$ ज्ञात कीजिए।'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text': r'(क) विविक्तकर $D = b^2 - 4ac = 0$। (ख) $(x - 3)^2 = 0 \implies x = 3, 3$।',
          },
        ],
      },

      // 8. Hindi Literature -> पद और गद्य (Easy MCQ in Devanagari Unicode)
      {
        'id': 'q_hin_lit_01',
        'subjectId': 'subj_hindi_medium',
        'subjectName': 'हिंदी एवं द्विभाषी अभ्यास (Hindi)',
        'chapterId': 'chap_hin_kshitij',
        'chapterName': 'क्षितिज – काव्य एवं गद्य खंड',
        'sourceBankId': 'navdeck_class10_starter_v1',
        'sourceQuestionNumber': '8',
        'difficulty': 'Easy',
        'questionType': 'MCQ',
        'marks': 1,
        'schemaVersion': '1.0',
        'provenance': {
          'sourceType': 'original_cbse_pattern_practice',
          'sourceTitle': 'NavDeck Synthetic Development Fixture',
          'verificationStatus': 'synthetic_fixture',
          'adaptationNotes': 'Independently authored CBSE-pattern practice question for pipeline verification.',
        },
        'contentBlocks': [
          {
            'type': 'paragraph',
            'text':
                '‘नेताजी का चश्मा’ पाठ के आधार पर बताइए कि कस्बे के चौराहे पर सुभाषचंद्र बोस की संगमरमर की मूर्ति किसने लगवाई थी?',
          },
          {
            'type': 'options',
            'options': [
              {'key': 'क', 'text': 'हालदार साहब ने'},
              {'key': 'ख', 'text': 'नगरपालिका के किसी उत्साही बोर्ड या प्रशासनिक अधिकारी ने'},
              {'key': 'ग', 'text': 'कैप्टन चश्मेवाले ने'},
              {'key': 'घ', 'text': 'पानवाले ने'},
            ],
          },
        ],
        'answerBlocks': [
          {
            'type': 'paragraph',
            'text': 'सही उत्तर: (ख) नगरपालिका के किसी उत्साही बोर्ड या प्रशासनिक अधिकारी ने।',
          },
        ],
      },
    ];

    final questionsPayload = {
      'schemaVersion': '1.0',
      'bankId': 'navdeck_class10_starter_v1',
      'questions': questions,
    };

    final qBytes =
        utf8.encode(const JsonEncoder.withIndent('  ').convert(questionsPayload));
    archive.addFile(ArchiveFile('questions.json', qBytes.length, qBytes));

    return Uint8List.fromList(ZipEncoder().encode(archive));
  }

  static Uint8List _createTrigDiagramPng() {
    final canvas = img.Image(width: 420, height: 240);
    // Warm cream background
    img.fill(canvas, color: img.ColorRgb8(253, 249, 243));
    // Soft rose border
    img.drawRect(
      canvas,
      x1: 4,
      y1: 4,
      x2: 415,
      y2: 235,
      color: img.ColorRgb8(217, 138, 156),
      thickness: 2,
    );
    // Draw right triangle B at (90, 190), A at (330, 190), C at (90, 50)
    final lineColor = img.ColorRgb8(68, 56, 74);
    img.drawLine(canvas, x1: 90, y1: 190, x2: 330, y2: 190, color: lineColor, thickness: 3);
    img.drawLine(canvas, x1: 90, y1: 190, x2: 90, y2: 50, color: lineColor, thickness: 3);
    img.drawLine(canvas, x1: 90, y1: 50, x2: 330, y2: 190, color: lineColor, thickness: 3);
    // Right angle square at B
    img.drawRect(
      canvas,
      x1: 90,
      y1: 170,
      x2: 110,
      y2: 190,
      color: img.ColorRgb8(127, 169, 155),
      thickness: 2,
    );
    return Uint8List.fromList(img.encodePng(canvas));
  }

  static Uint8List _createLensDiagramPng() {
    final canvas = img.Image(width: 420, height: 220);
    img.fill(canvas, color: img.ColorRgb8(253, 249, 243));
    img.drawRect(
      canvas,
      x1: 4,
      y1: 4,
      x2: 415,
      y2: 215,
      color: img.ColorRgb8(155, 142, 199),
      thickness: 2,
    );
    // Principal axis
    img.drawLine(
      canvas,
      x1: 20,
      y1: 110,
      x2: 400,
      y2: 110,
      color: img.ColorRgb8(120, 120, 130),
      thickness: 2,
    );
    // Convex lens vertical axis
    img.drawLine(
      canvas,
      x1: 210,
      y1: 35,
      x2: 210,
      y2: 185,
      color: img.ColorRgb8(110, 152, 194),
      thickness: 4,
    );
    // Ray 1 parallel to axis then through F2
    final rayColor = img.ColorRgb8(217, 138, 156);
    img.drawLine(canvas, x1: 80, y1: 60, x2: 210, y2: 60, color: rayColor, thickness: 2);
    img.drawLine(canvas, x1: 210, y1: 60, x2: 340, y2: 145, color: rayColor, thickness: 2);
    // Ray 2 through optical centre
    img.drawLine(
      canvas,
      x1: 80,
      y1: 60,
      x2: 340,
      y2: 145,
      color: img.ColorRgb8(127, 169, 155),
      thickness: 2,
    );
    return Uint8List.fromList(img.encodePng(canvas));
  }
}
