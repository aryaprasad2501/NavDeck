# Generator for Grammar and Writing items (92 questions)
import json, sys, os

def build_grammar_writing_items(add_mcq, add_open):
    # chap_eng_02: Determiners (10)
    c2 = ("chap_eng_02", "Grammar: Determiners")
    det_mcqs = [
        ("Fill in the blank: There is ________ milk left in the jug to prepare tea for both of us.", ["a few", "enough", "many", "every"], 1, "'Enough' indicates adequate quantity for an uncountable noun like milk."),
        ("Identify the correct determiner: Could you please lend me ________ money until tomorrow?", ["some", "any", "many", "few"], 0, "In polite requests, 'some' is used even with interrogative structure."),
        ("Fill in the blank: ________ student in the auditorium received a commemorative badge.", ["Every", "All", "Many", "Few"], 0, "'Every' takes a singular noun ('student') and singular verb ('received')."),
        ("Select the correct option: He had ________ knowledge of classical Greek, so he struggled with the inscription.", ["little", "a little", "many", "few"], 0, "'Little' has a negative meaning indicating almost no knowledge."),
        ("Fill in the blank: ________ of the two candidates was found suitable for the editorial post.", ["Neither", "None", "Both", "All"], 0, "'Neither' refers to not one nor the other of two items/persons."),
        ("Choose the correct determiner: She displayed ________ remarkable courage during the crisis.", ["much", "many", "few", "each"], 0, "'Courage' is an abstract uncountable noun taking 'much'."),
        ("Fill in the blank: Were there ________ participants from foreign schools at the conference?", ["any", "much", "little", "every"], 0, "In questions with countable plural nouns, 'any' is standard.")
    ]
    for q, opts, a, s in det_mcqs:
        add_mcq(c2[0], c2[1], "Easy", 1, q, opts, a, s)
    
    det_open = [
        ("Complete the sentence with an appropriate determiner: We have ________ time left before the train departs, so let us hurry.", "little", "Accept 'very little' or 'little' showing shortage of uncountable time."),
        ("Identify and correct the determiner error: 'She does not have many patience with disruptive students.'", "Error: many -> Correction: much", "Patience is uncountable and requires 'much', not 'many'."),
        ("Rewrite using 'few' correctly: There were hardly any apples on the tree.", "There were few apples on the tree.", "Full marks for substituting 'hardly any' with negative 'few'.")
    ]
    for q, a, s in det_open:
        add_open(c2[0], c2[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_03: Tenses (10)
    c3 = ("chap_eng_03", "Grammar: Tenses")
    tense_mcqs = [
        ("Fill in the blank with the correct tense: By the time the doctor arrived, the patient ________.", ["died", "has died", "had died", "was died"], 2, "Past perfect ('had died') represents an action completed before another past event ('arrived')."),
        ("Select the correct option: Neha ________ in this school for seven years before moving to Pune.", ["has taught", "had been teaching", "is teaching", "was taught"], 1, "Past perfect continuous conveys an ongoing activity up to a specific past moment."),
        ("Choose the correct tense: Look at those dense black clouds; it ________ to rain soon.", ["is going", "will have gone", "rained", "had rained"], 0, "'Is going to' indicates imminent prediction based on present visual evidence."),
        ("Fill in the blank: Whenever uncle visits our town, he ________ us gifts.", ["brings", "is bringing", "has brought", "was brought"], 0, "Present simple ('brings') denotes habitual or recurring actions."),
        ("Choose the correct tense: While the technicians ________ the server, the power abruptly failed.", ["were repairing", "repaired", "have repaired", "had repaired"], 0, "Past continuous describes a background action in progress when interrupted by a simple past event."),
        ("Fill in the blank: The scientist ________ three research monographs so far this year.", ["published", "has published", "is publishing", "had published"], 1, "Present perfect ('has published') connects actions occurring within an unexpired time period ('so far this year')."),
        ("Select the correct option: If they ________ earlier, they would have caught the morning express.", ["started", "had started", "start", "were starting"], 1, "Third conditional uses past perfect in the if-clause ('had started') and 'would have + past participle' in main clause.")
    ]
    for q, opts, a, s in tense_mcqs:
        add_mcq(c3[0], c3[1], "Medium", 1, q, opts, a, s)
    
    tense_open = [
        ("Fill in the blank with the appropriate form of verb: I ________ (not see) my cousin since last Diwali.", "have not seen", "Present perfect with 'since' indicates a period leading to the present."),
        ("Identify the error and provide the correction: 'Scientists discover gravity centuries ago.'", "Error: discover -> Correction: discovered", "A historical point in past time ('centuries ago') requires simple past tense."),
        ("Transform into future perfect tense: 'The architect finishes the blueprint by Friday.'", "The architect will have finished the blueprint by Friday.", "Future perfect requires 'will have + past participle' ('will have finished').")
    ]
    for q, a, s in tense_open:
        add_open(c3[0], c3[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_04: Modals (10)
    c4 = ("chap_eng_04", "Grammar: Modals")
    modal_mcqs = [
        ("Choose the correct modal to express moral obligation: Citizens ________ respect the cultural heritage of their nation.", ["ought to", "might", "may", "could"], 0, "'Ought to' expresses moral duty and ethical obligation."),
        ("Select the modal indicating past capability: In his youth, my grandfather ________ swim across this river.", ["could", "may", "must", "should"], 0, "'Could' expresses general ability in the past."),
        ("Fill in the blank: Visitors ________ not feed animals inside the wildlife sanctuary; it is strictly prohibited.", ["must", "might", "could", "would"], 0, "'Must not' expresses strict negative prohibition by law or regulation."),
        ("Choose the modal expressing weak possibility: Take an umbrella; the weather forecast says it ________ drizzle in the afternoon.", ["might", "must", "should", "will definitely"], 0, "'Might' indicates a tentative or weaker degree of possibility than 'may'."),
        ("Fill in the blank for formal polite request: ________ you please sign on the dotted line?", ["Would", "Must", "Should", "Need"], 0, "'Would' or 'Could' is standard for polite formal requests."),
        ("Select the correct modal: You ________ submit the assignment today; the deadline has been extended to next Monday.", ["need not", "must not", "ought not", "shall not"], 0, "'Need not' expresses lack of necessity or absence of obligation."),
        ("Fill in the blank: She worked tirelessly so that her family ________ live comfortably.", ["might", "must", "should", "ought"], 0, "'Might' follows past purpose clauses introduced by 'so that'.")
    ]
    for q, opts, a, s in modal_mcqs:
        add_mcq(c4[0], c4[1], "Medium", 1, q, opts, a, s)
    
    modal_open = [
        ("Fill in the blank with a modal expressing logical deduction: The lights are on, so someone ________ be in the laboratory.", "must", "'Must' indicates strong logical deduction based on clear evidence."),
        ("Identify and correct the modal error: 'You may pay your tax on time, or you will face penalties.'", "Error: may -> Correction: must / should", "'Must' is required because timely tax payment is a legal necessity."),
        ("Rewrite using 'used to': He was in the habit of walking four miles every dawn.", "He used to walk four miles every dawn.", "'Used to' expresses a discontinued past habitual action.")
    ]
    for q, a, s in modal_open:
        add_open(c4[0], c4[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_05: Subject-Verb Concord (10)
    c5 = ("chap_eng_05", "Grammar: Subject-Verb Concord")
    svc_mcqs = [
        ("Fill in the blank: The captain, along with his entire crew, ________ praised for their bravery.", ["was", "were", "are", "have been"], 0, "When subjects are joined by 'along with', the verb agrees with the primary subject ('captain' -> 'was')."),
        ("Select the correct verb: Neither the principal nor the teachers ________ present at the evening briefing.", ["were", "was", "is", "has been"], 0, "With 'neither...nor', the verb agrees with the nearer subject ('teachers' -> plural 'were')."),
        ("Choose the correct option: Ten kilometers ________ a grueling distance to trek on rocky terrain.", ["is", "are", "were", "have been"], 0, "A quantity or measurement viewed as a single unit takes a singular verb ('is')."),
        ("Fill in the blank: The jury ________ divided in their opinions regarding the verdict.", ["were", "was", "is", "has been"], 0, "A collective noun acting as individual members with divergent opinions takes a plural verb ('were')."),
        ("Select the correct verb: Bread and butter ________ his daily breakfast throughout college.", ["was", "were", "are", "have been"], 0, "Two nouns expressing a single unified concept take a singular verb ('was')."),
        ("Fill in the blank: Either the dog or the cats ________ responsible for knocking over the vase.", ["were", "was", "has been", "is"], 0, "With 'either...or', the verb agrees with the closer noun ('cats' -> 'were')."),
        ("Select the correct verb: A bouquet of white orchids ________ presented to the chief guest.", ["was", "were", "are", "have been"], 0, "The head noun of the prepositional subject phrase is singular ('bouquet' -> 'was').")
    ]
    for q, opts, a, s in svc_mcqs:
        add_mcq(c5[0], c5[1], "Medium", 1, q, opts, a, s)
    
    svc_open = [
        ("Correct the subject-verb concord error: 'One of my friends have opened an organic cafe.'", "Correction: have -> has", "'One of' followed by a plural noun takes a singular verb ('has')."),
        ("Fill in the blank with correct form of 'be': Physics ________ always been my favorite subject.", "has", "Names of academic disciplines ending in 's' take singular verbs."),
        ("Identify error and correction: 'Each of the participants were awarded a silver medal.'", "Error: were -> Correction: was", "'Each' is an indefinite singular pronoun requiring a singular verb.")
    ]
    for q, a, s in svc_open:
        add_open(c5[0], c5[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_06: Reported Speech (12)
    c6 = ("chap_eng_06", "Grammar: Reported Speech")
    rs_mcqs = [
        ("Change to indirect speech: The teacher said to Rohan, 'Why are you submitting the journal late?'",
         ["The teacher asked Rohan why was he submitting the journal late.",
          "The teacher asked Rohan why he was submitting the journal late.",
          "The teacher enquired Rohan that why he is submitting the journal late.",
          "The teacher told Rohan why he had submitted the journal late."], 1,
         "In indirect questions, the reporting verb becomes 'asked', wh-word functions as connector, and word order becomes affirmative ('why he was submitting')."),
        ("Select the reported form: Mother said to Aman, 'Do not play near the open well.'",
         ["Mother told Aman that do not play near the open well.",
          "Mother forbade Aman from playing near the open well.",
          "Mother ordered Aman to not play near the open well.",
          "Mother warned Aman if he plays near the open well."], 1,
         "'Forbade' correctly replaces 'said not to' without double negation."),
        ("Convert to indirect speech: Tarun said, 'Hurrah! Our project won the state award.'",
         ["Tarun exclaimed with joy that their project had won the state award.",
          "Tarun said joyfully that our project won the state award.",
          "Tarun told that his project has won the state award.",
          "Tarun exclaimed that their project wins the state award."], 0,
         "Exclamatory reporting changes 'Hurrah' into 'exclaimed with joy' and past simple 'won' shifts to past perfect 'had won'."),
        ("Change to indirect speech: Priya said to me, 'Can you deliver this package to the post office?'",
         ["Priya asked me if I could deliver that package to the post office.",
          "Priya requested me that can I deliver this package to the post office.",
          "Priya asked me whether could I deliver that package to the post office.",
          "Priya told me to deliver this package to the post office."], 0,
         "Yes/no question shifts with 'if/whether', modal 'can' becomes 'could', and demonstrative 'this' shifts to 'that'."),
        ("Choose the correct direct speech for: The doctor advised the patient to avoid oily snacks.",
         ["The doctor said to the patient, 'Avoid oily snacks.'",
          "The doctor told the patient, 'You are avoiding oily snacks.'",
          "The doctor asked the patient, 'Did you avoid oily snacks?'",
          "The doctor said to the patient, 'Oily snacks are avoided.'"], 0,
         "Imperative advice in direct speech uses base verb 'Avoid oily snacks.'"),
        ("Convert to reported form: The stranger asked, 'Where is the nearest automated teller machine?'",
         ["The stranger enquired where the nearest automated teller machine was.",
          "The stranger asked that where was the nearest automated teller machine.",
          "The stranger enquired where was the nearest automated teller machine.",
          "The stranger said where the nearest automated teller machine is."], 0,
         "The wh-clause follows statement order: subject ('the nearest automated teller machine') + verb ('was')."),
        ("Select the indirect form: The officer said, 'I have inspected the site today.'",
         ["The officer said that he had inspected the site that day.",
          "The officer said that I had inspected the site today.",
          "The officer told that he inspected the site that day.",
          "The officer said that he has inspected the site today."], 0,
         "'I' -> 'he', 'have inspected' -> 'had inspected', and time expression 'today' -> 'that day'.")
    ]
    for q, opts, a, s in rs_mcqs:
        add_mcq(c6[0], c6[1], "Medium", 1, q, opts, a, s)
    
    rs_open = [
        ("Report the dialogue: Kavita: 'I am planning to visit my grandparents this weekend.'",
         "Kavita said that she was planning to visit her grandparents that weekend.",
         "Pronouns change (I->she, my->her), tense shifts (am planning->was planning), and time shifts (this->that)."),
        ("Convert into reported speech: 'Please pass the salt,' the dinner guest said to the waiter.",
         "The dinner guest requested the waiter to pass the salt.",
         "Polite imperative 'Please' converts into 'requested ... to pass'."),
        ("Report the command: The commander shouted to the platoon, 'Halt!'",
         "The commander commanded the platoon to halt.",
         "Military command transforms into 'commanded/ordered ... to halt'."),
        ("Rewrite in direct speech: Sahil asked me if I would accompany him to the library.",
         "Sahil said to me, 'Will you accompany me to the library?'",
         "Restores interrogative structure with inverted auxiliary and first-person pronoun."),
        ("Report the statement: Ananya said, 'Water boils at 100 degrees Celsius.'",
         "Ananya said that water boils at 100 degrees Celsius.",
         "Universal scientific facts do not shift tense in reported speech.")
    ]
    for q, a, s in rs_open:
        add_open(c6[0], c6[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_07: Editing & Error Correction (10)
    c7 = ("chap_eng_07", "Grammar: Editing & Error Correction")
    edit_mcqs = [
        ("Identify the error in the sentence: 'Exercise is more better than medication for lifestyle ailments.'",
         ["more (Correction: omit 'more')", "than (Correction: then)", "for (Correction: to)", "ailments (Correction: ailment)"], 0,
         "Double comparatives are incorrect in English; 'better' is already comparative."),
        ("Spot the error: 'He has lived in Chennai since four years.'",
         ["has lived (Correction: is living)", "since (Correction: for)", "in (Correction: at)", "years (Correction: year)"], 1,
         "A duration of time ('four years') requires preposition 'for', whereas 'since' denotes a specific starting point."),
        ("Identify the error: 'The police has arrested the burglar from his hideout.'",
         ["has (Correction: have)", "from (Correction: at)", "burglar (Correction: burglary)", "hideout (Correction: hideouts)"], 0,
         "'Police' is a plural noun taking the plural auxiliary 'have'."),
        ("Locate the incorrect word: 'She walked into the room quiet so as not to wake the infant.'",
         ["quiet (Correction: quietly)", "into (Correction: in)", "so (Correction: such)", "wake (Correction: woke)"], 0,
         "An adverb of manner ('quietly') is needed to modify the verb 'walked'."),
        ("Find the error: 'Neither of the boys were ready to confess their guilt.'",
         ["were (Correction: was)", "ready (Correction: readily)", "confess (Correction: confessing)", "guilt (Correction: guilty)"], 0,
         "'Neither of' takes a singular verb ('was')."),
        ("Spot the mistake: 'He gave me an useful piece of advice before the interview.'",
         ["an (Correction: a)", "piece (Correction: pieces)", "of (Correction: for)", "before (Correction: prior)"], 0,
         "'Useful' begins with a consonant sound /juː/, requiring indefinite article 'a'."),
        ("Identify the error: 'Despite of his severe fever, he wrote the examination.'",
         ["Despite of (Correction: Despite / In spite of)", "severe (Correction: severely)", "wrote (Correction: write)", "the (Correction: a)"], 0,
         "'Despite' does not take 'of'; 'in spite of' takes 'of'.")
    ]
    for q, opts, a, s in edit_mcqs:
        add_mcq(c7[0], c7[1], "Medium", 1, q, opts, a, s)
    
    edit_open = [
        ("In the following sentence, identify the error and write the correction:\n'The climate of Shimla is cooler than Delhi.'",
         "Error: than Delhi -> Correction: than that of Delhi",
         "Faulty comparison: Shimla's climate must be compared to Delhi's climate ('that of Delhi'), not Delhi itself."),
        ("Correct the sentence: 'Scarcely had I reached the station than the train departed.'",
         "Scarcely had I reached the station when the train departed.",
         "'Scarcely' is paired with 'when', not 'than'."),
        ("Identify and correct the prepositional error: 'She is proficient at French and German.'",
         "Error: proficient at -> Correction: proficient in",
         "The adjective 'proficient' collocates with the preposition 'in' for languages/skills.")
    ]
    for q, a, s in edit_open:
        add_open(c7[0], c7[1], "Short Answer", "Medium", 1, q, a, s)

    # chap_eng_08: Writing Formal Letter (15)
    c8 = ("chap_eng_08", "Writing: Formal Letter")
    let_mcqs = [
        ("In a formal letter to the editor, what is the most appropriate subscription closing?",
         ["Yours affectionately", "Yours faithfully / Yours sincerely", "Yours friendly", "Best regards always"], 1,
         "Formal letters conventionally close with 'Yours faithfully' or 'Yours sincerely'."),
        ("Which of the following serves as the ideal opening phrase in a letter to the editor?",
         ["Through the columns of your esteemed daily, I wish to draw the attention...",
          "Hey editor, listen to this urgent problem...",
          "I am writing this quick note because you published nonsense...",
          "This is to command you to print my grievance immediately..."], 0,
         "Standard CBSE formal opening for letters to the editor."),
        ("Where should the sender's address be positioned in modern formal letter format?",
         ["Top left corner without punctuation", "Top right corner centered", "Bottom left after signature", "Directly beneath the receiver's designation"], 0,
         "Modern CBSE formal block format positions the sender's address at the top left margin."),
        ("What is the primary function of the 'Subject' line in a business or official letter?",
         ["To provide decorative typography", "To convey the concise essence and purpose of the communication at a glance", "To state the writer's complete biographical background", "To list the recipient's personal qualifications"], 1,
         "The subject line succinctly conveys the primary purpose to ensure swift official routing."),
        ("In a letter placing an order, which element is indispensable in the body?",
         ["A detailed personal family history", "A tabulated item specification list including quantities and catalog codes", "An argumentative essay on market economics", "A polite request for a free vacation"], 1,
         "Commercial order letters require structured tabular data showing items, models, and quantities.")
    ]
    for q, opts, a, s in let_mcqs:
        add_mcq(c8[0], c8[1], "Medium", 1, q, opts, a, s)
    
    let_open = [
        ("Write a formal letter (100–120 words) to the Municipal Commissioner complaining about irregular garbage collection in your neighborhood.",
         "A complete response features sender's address, date, receiver's title/address, concise subject, body detailing accumulated trash and sanitary risks, polite demand for regular pickup, formal sign-off.",
         "Format (1), Content (2), Organization & Expression (1), Accuracy (1)."),
        ("Write a letter to the Editor of a national daily voicing concern over the rising addiction to mobile screen-time among school children.",
         "Valid response outlines negative impacts on eyesight, social skills, and attention span, proposes school digital detox workshops, and urges parental regulation.",
         "Assesses format, logical cause-and-effect structuring, formal tone, and linguistic precision."),
        ("Draft a letter of enquiry to 'Apex Sports Academy' inquiring about weekend swimming coaching for high school students.",
         "Letter contains sender details, clear subject, inquiries regarding batch timings, fee structure, coach qualifications, and safety measures.",
         "Format (1), Relevant queries (2), Politeness & clarity (2)."),
        ("Write a letter placing an order for 25 sets of laboratory glassware for your school's chemistry department with Modern Scientific Supplies.",
         "Response includes formal opening, tabulated requirements (beakers, test tubes, pipettes), reference to institutional discount, and payment terms.",
         "Format (1), Tabular order specifications (2), Commercial conditions (2)."),
        ("Write a letter of complaint to a consumer electronics manager regarding a newly purchased laptop that exhibits continuous screen flicker.",
         "Includes bill/invoice number, date of purchase, exact defect description, warranty citation, and request for replacement or repair.",
         "Format (1), Evidence/details (2), Firm yet courteous tone (2)."),
        ("State three structural conventions of the modern block-style formal letter.",
         "Left-aligned margins without indentation, date in expanded format (e.g., 29 October 2026), and clear single-line spacing between sections.",
         "Award 1 mark each for left alignment, expanded date format, and clean section spacing."),
        ("Explain why emotional threats or aggressive language must be avoided in official letters.",
         "Official communications demand professional, objective, and courteous discourse; aggressive phrasing undermines credibility and impedes constructive administrative action.",
         "Full marks for identifying professionalism, legal decorum, and effective communication."),
        ("Draft the opening and closing paragraphs for a letter addressing reckless e-rickshaw driving near school zones.",
         "Opening: 'Through the columns of your esteemed newspaper, I wish to highlight the perilous hazard posed by reckless e-rickshaw drivers...'\nClosing: 'I urge traffic authorities to enforce strict speed restrictions and pedestrian crossings before a tragedy occurs.'",
         "Award 1.5 marks for formal opening and 1.5 marks for action-oriented closing."),
        ("Differentiate between 'Yours faithfully' and 'Yours sincerely' in formal correspondence.",
         "'Yours faithfully' is used when the recipient's name is unknown (addressed to 'Dear Sir/Madam'), whereas 'Yours sincerely' is used when addressed to a named recipient (e.g., 'Dear Mr. Sharma').",
         "Award 2 marks for clear distinction based on named vs unnamed salutation."),
        ("Draft a concise subject line for a letter regarding urgent repair of a damaged water pipeline causing street flooding.",
         "Subject: Urgent repair of ruptured drinking water pipeline on MG Road.",
         "Award 2 marks for conciseness, clarity, and official tone.")
    ]
    for q, a, s in let_open:
        add_open(c8[0], c8[1], "Long Answer" if "Write" in q else "Short Answer", "Hard" if "Write" in q else "Medium", 5 if "Write" in q else 2, q, a, s)

    # chap_eng_09: Writing Analytical Paragraph (15)
    c9 = ("chap_eng_09", "Writing: Analytical Paragraph")
    ana_mcqs = [
        ("What is the essential objective of an analytical paragraph based on visual data?",
         ["To invent imaginary personal stories",
          "To objectively evaluate, compare, and summarize data trends into a coherent analysis",
          "To copy all raw numerical figures without interpretation",
          "To argue emotional opinions unrelated to the chart"], 1,
         "Analytical paragraphs require objective analysis, synthesis of data trends, and rational deduction."),
        ("Which transition phrase is ideal for contrasting two contrasting data points?",
         ["Similarly", "In sharp contrast", "Furthermore", "In addition"], 1,
         "'In sharp contrast' clearly introduces opposing or contrasting data trends."),
        ("What must be included in the concluding statement of an analytical paragraph?",
         ["A new set of unrelated predictions", "A concise overarching synthesis summarizing the dominant pattern or trend", "A humorous joke", "A complaint against data collectors"], 1,
         "The conclusion should provide an overarching summary of major patterns without introducing external assumptions."),
        ("When describing a bar graph showing fluctuating figures, which term is most precise?",
         ["Plummeted steadily", "Remained erratic with noticeable peaks and troughs", "Stayed absolutely motionless", "Disappeared completely"], 1,
         "'Erratic with peaks and troughs' accurately describes fluctuating trend lines."),
        ("Why should personal pronouns ('I', 'me', 'we') be avoided in analytical writing?",
         ["They waste valuable word count", "They undermine the objective, third-person analytical tone expected in academic writing", "They are forbidden by grammar rules", "They cause computational errors"], 1,
         "Academic and analytical writing requires an impersonal, objective, third-person perspective.")
    ]
    for q, opts, a, s in ana_mcqs:
        add_mcq(c9[0], c9[1], "Medium", 1, q, opts, a, s)
    
    ana_open = [
        ("Write an analytical paragraph (100–120 words) analyzing a survey on student study preferences showing 60% favoring digital interactive modules, 25% preferring traditional textbooks, and 15% using peer study circles.",
         "Paragraph features introductory overview, analysis of digital dominance, comparison with traditional textbooks and peer circles, deduction regarding tech-assisted learning, and a synthesizing conclusion.",
         "Introductory overview (1), Trend comparison & numerical backing (2), Concluding insight (1), Coherence & language (1)."),
        ("Write an analytical paragraph interpreting a bar chart showing a 40% decline in single-use plastic consumption across a municipal ward over two years following a community awareness campaign.",
         "Analysis contrasts pre-campaign and post-campaign figures, highlights civic participation, notes residual usage challenges, and concludes on the effectiveness of grassroots environmental campaigns.",
         "Content (2), Logical progression (2), Grammatical accuracy (1)."),
        ("Describe how data trends showing a surge in public transport ridership and a corresponding fall in private car usage on weekdays should be structured in an analytical paragraph.",
         "Begin with a thematic topic sentence, compare weekday ridership metrics, analyze environmental/traffic implications, and conclude with a summary of urban commuter shifts.",
         "Award 2 marks for logical structural explanation (topic sentence, comparative analysis, conclusion)."),
        ("Write an analytical paragraph examining a table depicting youth volunteering hours: Animal Shelters (45%), Literacy Drives (35%), Elderly Care (20%).",
         "Candidate summarizes the proportional distribution, emphasizes strong affinity for animal welfare, evaluates literacy engagement, and concludes on youth civic commitment.",
         "Evaluates data synthesis, comparative vocabulary ('majority', 'followed by', 'least represented'), and concluding summary."),
        ("State the three fundamental components of an effective analytical paragraph.",
         "An introductory statement paraphrasing the input, a body paragraph detailing comparisons and key trends, and a concluding overview summarizing the main takeaway.",
         "Award 1 mark each for introduction/overview, body with comparisons, and conclusion."),
        ("Explain why quoting exact percentages without explanatory commentary results in lower marks in analytical writing.",
         "Merely listing numbers is descriptive copying; analytical writing requires interpreting what the numbers signify, establishing comparisons, and synthesizing trends.",
         "Full marks for contrasting descriptive list-making with genuine analytical synthesis."),
        ("Draft a model introductory sentence for a chart illustrating electricity consumption patterns across residential, commercial, and industrial sectors.",
         "'The provided chart illustrates the sectoral distribution of electricity consumption, comparing demands across residential, commercial, and industrial domains over a five-year period.'",
         "Award 2 marks for clear topic sentence clearly stating the subject and comparative scope."),
        ("Write a model concluding sentence for an analytical paragraph depicting steady decline in river water pollution levels after effluent plant commissioning.",
         "'In conclusion, the data demonstrates that strict enforcement of industrial effluent standards directly correlates with the measurable restoration of riverine water quality.'",
         "Award 2 marks for a strong synthesizing conclusion linking cause to outcome."),
        ("List four comparative transition words useful in writing analytical paragraphs.",
         "'Whereas', 'Conversely', 'In comparison with', 'On the other hand'.",
         "Award 0.5 marks per appropriate comparative connective."),
        ("Why is speculating on unmentioned external causes penalized in analytical paragraph assessment?",
         "Because analytical writing must remain strictly grounded in the given visual data; unverified external speculations violate factual objectivity.",
         "Award 2 marks for emphasizing evidence-based analysis over unsupported conjecture.")
    ]
    for q, a, s in ana_open:
        add_open(c9[0], c9[1], "Long Answer" if "Write an" in q else "Short Answer", "Hard" if "Write an" in q else "Medium", 5 if "Write an" in q else 2, q, a, s)
