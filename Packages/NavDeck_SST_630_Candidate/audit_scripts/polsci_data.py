# -*- coding: utf-8 -*-
"""
Audited content and verified corrections for Political Science (Chapters 1 to 5)
Provides refined Short Answer prompts, authentic Case vignettes, and verified Assertion-Reason pairs.
"""

POLSCI_CONCEPTS = {
    # -------------------------------------------------------------
    # Chapter 1: Power-sharing
    # -------------------------------------------------------------
    ("power-sharing", 1): {
        "concept": "why power-sharing",
        "sa_stem": "Why is power-sharing desirable in a democracy? Give one prudential reason and one moral reason in support of your answer.",
        "sa_ans": "1. Prudential reason: Power-sharing helps reduce the possibility of conflict between different social groups, preventing social unrest, violence, and political instability.\n2. Moral reason: Power-sharing is the very spirit of democracy; a democratic rule involves sharing power with those affected by its exercise and who have to live with its effects; citizens have a fundamental right to be consulted on how they are governed.",
        "case_stem": "Context: In a democracy, people are the source of all political power. In a good democratic government, due respect is given to diverse groups and views that exist in a society. Everyone has a voice in the shaping of public policies.\n\nQuestion: Distinguish between 'prudential' and 'moral' arguments for power-sharing using contemporary democratic governance examples.",
        "case_ans": "1. Prudential arguments focus on tangible outcomes: sharing power prevents civil war, communal rioting, and political chaos, protecting national stability and economic growth.\n2. Moral arguments emphasize intrinsic legitimacy: democracy is inherently meaningless if a ruler acts autocratically without sharing authority with citizen stakeholders.",
        "ar_assertion": "Power-sharing is the very spirit of democracy.",
        "ar_reason": "A democratic government derives its legitimacy from the consent of the governed, where diverse social groups have a voice in shaping public policies.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the moral justification of power-sharing in a democracy."
    },
    ("power-sharing", 2): {
        "concept": "belgium",
        "sa_stem": "Describe the complex ethnic composition of Belgium. How did the Belgian leaders accommodate this diversity between 1970 and 1993?",
        "sa_ans": "1. Ethnic composition: 59% live in the Flemish region and speak Dutch; 40% live in the Wallonia region and speak French; 1% speak German. In the capital Brussels, 80% speak French and 20% speak Dutch.\n2. Accommodation: The Belgian Constitution was amended four times (1970-1993) to provide equal numbers of Dutch and French ministers in the central government, state governments not subordinate to the center, equal representation in Brussels, and a separate 'Community Government'.",
        "case_stem": "Context: The constitution of Belgium prescribes that the number of Dutch and French-speaking ministers shall be equal in the central government. Some special laws require the support of a majority of members from each linguistic group. Thus, no single community can make decisions unilaterally.\n\nQuestion: Why did the French-speaking population accept equal representation in the central government, and why did the Dutch accept equal representation in Brussels?",
        "case_ans": "1. The French minority accepted equal representation in the central government because the Dutch-speaking majority accepted equal representation in the capital Brussels (where the French were the local majority).\n2. Mutual accommodation and reciprocal concession prevented the partition of the country along linguistic lines.",
        "ar_assertion": "Between 1970 and 1993, the Belgian leaders amended their constitution four times.",
        "ar_reason": "They wanted to work out an innovative arrangement that would enable Dutch and French linguistic communities to live together peacefully within the same country.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Preventing ethnic conflict was the sole motivation for the constitutional amendments."
    },
    ("power-sharing", 3): {
        "concept": "sri lanka",
        "sa_stem": "Describe the demographic composition of Sri Lanka. Name the two major social groups and their religious affiliations.",
        "sa_ans": "1. Major groups: Sinhala speakers (74%) and Tamil speakers (18%).\n2. Sub-groups & Religions: Most Sinhala speakers are Buddhists. Tamils are divided into Sri Lankan Tamils (13% in north and east, mostly Hindus or Muslims) and Indian Tamils (5%, descendants of colonial plantation laborers). About 7% are Christians who belong to both Sinhala and Tamil communities.",
        "case_stem": "Context: Sri Lanka emerged as an independent country in 1948. The leaders of the Sinhala community sought to secure dominance over government by virtue of their majority, adopting majoritarian measures.\n\nQuestion: Why did the Tamil minority in Sri Lanka feel alienated after Independence? State two specific grievances.",
        "case_ans": "1. The 1956 Official Language Act made Sinhala the sole official language, completely disregarding Tamil.\n2. Preferential state policies favored Sinhala applicants for university admissions and government jobs, while a new constitutional clause mandated the state to protect and foster Buddhism.",
        "ar_assertion": "The democratically elected government in Sri Lanka adopted a series of majoritarian measures after 1948.",
        "ar_reason": "The leaders of the Sinhala community sought to establish permanent political supremacy over the Tamil minority by virtue of their numerical majority.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Majoritarianism was consciously adopted to institutionalize Sinhala hegemony."
    },
    ("power-sharing", 4): {
        "concept": "majoritarianism",
        "sa_stem": "What is 'Majoritarianism'? Explain the disastrous consequences of majoritarian policies in Sri Lanka.",
        "sa_ans": "1. Definition: A belief that the majority community should be able to rule a country in whichever way it wants, by disregarding the wishes, rights, and interests of the minority.\n2. Consequences: Deep alienation among Tamils led to demands for an independent Tamil Eelam; relations between the communities strained, culminating in a catastrophic 25-year Civil War that killed thousands, ruined the economy, and created thousands of refugees.",
        "case_stem": "Context: In 1956, an Act was passed to recognize Sinhala as the only official language of Sri Lanka. The governments followed preferential policies that favored Sinhala applicants for university positions and government jobs. A new constitution stipulated that the state shall protect and foster Buddhism.\n\nQuestion: How did majoritarianism in Sri Lanka undermine national unity, unlike the power-sharing model in Belgium? State two contrasting outcomes.",
        "case_ans": "1. In Sri Lanka, majoritarian refusal to share power caused alienation, violent ethnic insurgency, economic devastation, and a brutal civil war.\n2. In Belgium, power-sharing, mutual respect, and cultural accommodation prevented ethnic violence, maintained national unity, and made Brussels the proud headquarters of the European Union.",
        "ar_assertion": "Majoritarian policies adopted by the Sri Lankan government resulted in a protracted and destructive civil war.",
        "ar_reason": "Denying political and cultural power-sharing to the Tamil minority created profound alienation and fueled demands for a separate state (Tamil Eelam).",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Refusal to share power drove the minority into armed rebellion."
    },
    ("power-sharing", 5): {
        "concept": "horizontal distribution",
        "sa_stem": "Explain the concept of 'Horizontal Distribution of Power'. Why is this system also referred to as a system of 'checks and balances'?",
        "sa_ans": "1. Definition: Power is shared among different organs of government, such as the legislature, executive, and judiciary, placed at the same level to exercise different powers.\n2. Checks and balances: None of the organs can exercise unlimited power; each organ checks the other, creating a balance of power among various institutions (e.g., judges appointed by the executive can check the functioning of the executive and laws made by the legislature).",
        "case_stem": "Context: In India, ministers and government officials exercise power, but they are responsible to the Parliament or State Assemblies. Similarly, although judges are appointed by the executive, they can strike down laws passed by Parliament if they violate the basic structure of the Constitution.\n\nQuestion: How does the system of checks and balances protect citizen liberties and prevent autocratic dictatorship in a constitutional democracy?",
        "case_ans": "1. It ensures that no single organ of state power acquires unchecked monopoly or absolute supremacy.\n2. If the legislature or executive overreaches its constitutional boundaries or passes arbitrary laws, an independent judiciary steps in to nullify unconstitutional acts and protect fundamental rights.",
        "ar_assertion": "The horizontal division of power among legislature, executive, and judiciary is called a system of checks and balances.",
        "ar_reason": "Each organ of government checks the actions of the other organs, ensuring that no single branch exercises unlimited power.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Mutual oversight between equal organs is the definition of checks and balances."
    },
    ("power-sharing", 6): {
        "concept": "vertical distribution",
        "sa_stem": "What is 'Vertical Distribution of Power' (Federal Division of Power)? Give an example of vertical power-sharing in the Indian Constitution.",
        "sa_ans": "1. Definition: Power is shared among governments at different vertical levels—a general government for the entire country (Central/Union Government) and governments at the regional or sub-national level (State/Provincial Government and Local Bodies).\n2. Indian example: The Indian Constitution clearly demarcates sovereign powers between the Union Government in New Delhi, 28 State Governments, and local Panchayats and Municipalities through three distinct legislative lists.",
        "case_stem": "Context: Power can be divided between a general government for the entire country and governments at the regional or sub-national level. Such a general government for the entire country is usually called federal government. In India, we refer to it as the Central or Union Government.\n\nQuestion: Why is vertical distribution of power considered an effective tool for deepening democracy to the grassroots level? State two reasons.",
        "case_ans": "1. Decentralizing authority to state and local governments allows policy solutions to be tailored to local geographic and cultural realities.\n2. It brings governance directly to citizens, enabling local communities to participate directly in decision-making through village panchayats and municipal councils.",
        "ar_assertion": "The division of power between the Central government, State governments, and Local self-governments is called vertical division of power.",
        "ar_reason": "Power is distributed downwards across higher and lower tiers of government rather than horizontally across organs at the same level.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why hierarchical tiers of governance are classified as vertical power-sharing."
    },
    ("power-sharing", 7): {
        "concept": "community government",
        "sa_stem": "Explain the concept and composition of 'Community Government' in Belgium. What specific domains does it govern?",
        "sa_ans": "1. Concept & Composition: A third tier of government elected by people belonging to one language community—Dutch, French, and German-speaking—no matter where they live in Belgium.\n2. Domains: It has exclusive power regarding cultural, educational, and language-related issues, ensuring linguistic minorities have autonomy over their cultural heritage.",
        "case_stem": "Context: Apart from the Central and the State Government, there is a third kind of government in Belgium. This 'community government' is elected by people belonging to one language community. This arrangement might seem complicated, but it has worked well so far.\n\nQuestion: Why was the creation of 'Community Government' a brilliant institutional solution for preventing linguistic conflict in Belgium? State two reasons.",
        "case_ans": "1. It removed contentious cultural, schooling, and linguistic issues from the realm of political horse-trading in the national parliament.\n2. It guaranteed that even tiny linguistic minorities (such as the 1% German-speaking population) exercised sovereign control over their cultural and educational institutions.",
        "ar_assertion": "The Community Government in Belgium is elected by people belonging to one language community—Dutch, French, and German—regardless of where they live.",
        "ar_reason": "It has the power regarding cultural, educational, and language-related matters.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why cultural jurisdiction was assigned to the community tier of government."
    },
    ("power-sharing", 8): {
        "concept": "coalition government",
        "sa_stem": "What is a 'Coalition Government'? How does a coalition government embody power-sharing among different political parties?",
        "sa_ans": "1. Definition: A government formed by an alliance of two or more political parties when no single party secures an absolute majority in the legislature.\n2. Power-sharing embodiment: Parties negotiate a Common Minimum Programme, share ministerial portfolios in the cabinet, and jointly participate in executive decision-making, ensuring that diverse regional interests and ideological viewpoints are represented.",
        "case_stem": "Context: When two or more parties form an alliance to contest elections and their alliance is elected, they form a coalition government and thus share power. In a contemporary democracy, power-sharing among political parties takes the form of coalition governance.\n\nQuestion: How does coalition governance prevent authoritarian one-party dominance and promote consensus-based decision making? Give two arguments.",
        "case_ans": "1. The prime minister or chief minister cannot act unilaterally or autocratically, because government survival depends on keeping coalition partners satisfied.\n2. Regional parties representing specific states or marginalized communities secure cabinet berths, ensuring that regional development priorities cannot be ignored.",
        "ar_assertion": "A coalition government is a clear manifestation of power-sharing among different political parties.",
        "ar_reason": "In a coalition, two or more parties share ministerial portfolios, policy compromises, and executive authority on the basis of a negotiated common minimum programme.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Joint executive governance between parties defines coalition power-sharing."
    },
    ("power-sharing", 9): {
        "concept": "pressure groups",
        "sa_stem": "Explain how interest groups, pressure groups, and social movements share in governmental power and influence public policy in a democracy.",
        "sa_ans": "1. Direct participation: Through participation in governmental advisory committees and consultative commissions (e.g., trade union and industry federation representatives).\n2. Indirect influence: By bringing influence on decision-making through public interest litigation, memorandum submissions, strikes, media campaigns, and peaceful demonstrations that compel governments to modify bills or regulations.",
        "case_stem": "Context: In a democracy, we find interest groups such as those of traders, businessmen, industrialists, farmers, and industrial workers. They also have a share in governmental power, either through participation in governmental committees or bringing influence on the decision-making process.\n\nQuestion: Why is the influence of pressure groups and interest groups considered healthy for democracy rather than disruptive? State two points.",
        "case_ans": "1. It ensures that the government does not cater solely to powerful wealthy elites, enabling ordinary farmers, consumers, and workers to articulate collective grievances.\n2. Continuous feedback from diverse occupational associations prevents the government from passing unviable, detached economic legislation.",
        "ar_assertion": "Pressure groups and social movements have a share in democratic power-sharing.",
        "ar_reason": "They participate in governmental consultative committees and exert pressure on decision-makers through lobbying, campaigns, and mass mobilization.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Formal consultative roles and citizen lobbying represent legitimate democratic power-sharing."
    },
    ("power-sharing", 10): {
        "concept": "democratic stability",
        "sa_stem": "Summarize how power-sharing among linguistic, religious, and ethnic social groups strengthens national integration and political stability.",
        "sa_ans": "1. Prevents alienation: Giving minority communities an assured constitutional share in power prevents feelings of marginalisation, second-class citizenship, and secessionist rebellion.\n2. Ensures enduring unity: Accommodating diversity creates shared ownership of national institutions, proving that national unity is safe only when the interests of all communities are respected.",
        "case_stem": "Context: In some countries, there are constitutional and legal arrangements whereby socially weaker sections and women are represented in the legislatures and administration. In India, this takes the form of 'reserved constituencies' in assemblies and the parliament.\n\nQuestion: How does the system of 'reserved constituencies' in India exemplify power-sharing among diverse social groups? State two benefits.",
        "case_ans": "1. It guarantees that historically oppressed communities (Scheduled Castes and Scheduled Tribes) have fair legislative representation that cannot be denied by the dominant majority.\n2. It integrates disadvantaged communities into mainstream political governance, strengthening social harmony and preventing revolutionary alienation.",
        "ar_assertion": "The system of reserved constituencies in India gives minority communities a fair share in legislative power.",
        "ar_reason": "Reserving seats ensures that socially disadvantaged groups are not excluded from state administration and law-making bodies.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Social equity in legislative bodies is the core intent of reserved constituencies."
    },

    # -------------------------------------------------------------
    # Chapter 2: Federalism
    # -------------------------------------------------------------
    ("federalism", 1): {
        "concept": "federalism definition",
        "sa_stem": "Define 'Federalism'. Distinguish between a 'Unitary System' and a 'Federal System' of government.",
        "sa_ans": "1. Definition: A system of government in which political power is divided between a central authority and various constituent units of the country (states/provinces).\n2. Distinction: Under the unitary system, either there is only one level of government or sub-units are subordinate to the central government (the centre can pass orders to provincial authorities); under the federal system, the state government has sovereign powers of its own for which it is not answerable to the central government, and both are separately accountable to the citizens.",
        "case_stem": "Context: Federalism is a system of government in which the power is divided between a central authority and various constituent units of the country. Usually, a federation has two levels of government. Both these levels of governments enjoy their power independent of the other.\n\nQuestion: Name two countries with unitary systems and two countries with federal systems. Explain why federalism is necessary in large diverse countries.",
        "case_ans": "1. Unitary: United Kingdom and Sri Lanka (or France, Japan). Federal: India and the United States (or Canada, Australia, Belgium).\n2. Necessity: In large, multi-lingual, and multi-cultural nations, a unitary government cannot efficiently address regional aspirations or administer diverse local needs without sparking regional alienation.",
        "ar_assertion": "Under the federal system, the state government has constitutional powers of its own for which it is not answerable to the central government.",
        "ar_reason": "In a federation, constitutional authority is derived independently by both central and state governments directly from the supreme constitution.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Independent constitutional derivation of power defines a true federation."
    },
    ("federalism", 2): {
        "concept": "two objectives",
        "sa_stem": "What are the dual objectives of a federal system? State the two routes through which federations are historically formed with one example of each.",
        "sa_ans": "1. Dual objectives: To safeguard and promote the unity of the country, while at the same time accommodating regional diversity.\n2. Two routes:\n   - 'Coming Together' Federations: Independent sovereign states come together on their own to pool sovereignty and retain identity to increase security (Examples: USA, Switzerland, Australia).\n   - 'Holding Together' Federations: A large country decides to divide its power between the constituent states and the national government; the central government tends to be more powerful (Examples: India, Spain, Belgium).",
        "case_stem": "Context: The exact balance of power between the central and the state government varies from one federation to another. This balance depends mainly on the historical context in which the federation was formed. There are two kinds of routes through which federations have been formed.\n\nQuestion: Compare 'Coming Together' federations with 'Holding Together' federations with respect to the status of constituent states vis-a-vis the federal centre.",
        "case_ans": "1. In 'Coming Together' federations (like the USA), all constituent states usually have equal sovereign powers and are as powerful as the federal centre.\n2. In 'Holding Together' federations (like India), the central government is constitutionally more powerful, and unequal powers are often granted to different units (special status for border/tribal states, Union Territories).",
        "ar_assertion": "India, Spain, and Belgium are examples of 'holding together' federations.",
        "ar_reason": "In these countries, a large nation decided to divide its sovereign powers between the national government and constituent state units to preserve national unity.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Dividing power from a single sovereign entity defines a 'holding together' federation."
    },
    ("federalism", 3): {
        "concept": "union and state lists",
        "sa_stem": "Describe the division of legislative powers between the Union and the States under the Indian Constitution. Mention three subjects included in the Union List and three in the State List.",
        "sa_ans": "1. Union List: Includes subjects of national importance where uniform national policy is necessary; only the Union Parliament can make laws (Subjects: Defence, Foreign Affairs, Banking, Communications, Currency).\n2. State List: Contains subjects of state and local importance; the State Legislative Assembly has exclusive power to make laws (Subjects: Police, Trade, Commerce, Agriculture, Irrigation).",
        "case_stem": "Context: The Constitution of India clearly provided a three-fold distribution of legislative powers between the Union Government and the State Governments. Thus, it contains three lists: Union List, State List, and Concurrent List.\n\nQuestion: Why are subjects like Defence and Currency placed exclusively in the Union List, while Police and Agriculture are placed in the State List?",
        "case_ans": "1. Defence and Currency require single, uniform policy, central command, and monetary stability across the entire country, which would collapse if fragmented into 28 state policies.\n2. Police and Agriculture deal with local geography, local crime patterns, soil types, and district-level irrigation administration, managed most effectively by state authorities.",
        "ar_assertion": "Only the Union Parliament has the legislative authority to make laws on subjects included in the Union List.",
        "ar_reason": "Subjects like Defence, Foreign Affairs, and Banking require a uniform national policy across all states of the country.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why uniform national interest dictates exclusive central legislative jurisdiction."
    },
    ("federalism", 4): {
        "concept": "concurrent list",
        "sa_stem": "What is the 'Concurrent List' under the Seventh Schedule of the Indian Constitution? What happens if there is a conflict between a central law and a state law on a concurrent subject?",
        "sa_ans": "1. Concurrent List: Includes subjects of common interest to both the Union Government and State Governments (Subjects: Education, Forest, Trade Unions, Marriage, Adoption, Succession).\n2. Conflict resolution: Both the Union and State governments can make laws; however, if their laws conflict with each other, the law made by the Union Government prevails (under Article 254).",
        "case_stem": "Context: The Concurrent List contains subjects of common interest to both the Union Government as well as the State Governments, such as education, forest, trade unions, marriage, adoption, and succession. Both the Union as well as the State Governments can make laws on the subjects mentioned in this list.\n\nQuestion: Why did the framers of the Constitution grant supremacy to central legislation in cases of conflict on Concurrent List subjects?",
        "case_ans": "1. To ensure legal harmony and national consistency, preventing judicial chaos when state regulations directly contradict national legislation.\n2. To uphold the foundational constitutional principle of a strong Union capable of maintaining national standards in education, environmental forestry, and civil law.",
        "ar_assertion": "If there is a conflict between a Central law and a State law on a subject in the Concurrent List, the Central law prevails.",
        "ar_reason": "The Indian Constitution establishes a strong Union to maintain national integrity and legal consistency on shared subjects.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the constitutional principle of Union paramountcy in the Concurrent sphere."
    },
    ("federalism", 5): {
        "concept": "residuary powers",
        "sa_stem": "What are 'Residuary Subjects'? Which level of government has the power to legislate on residuary subjects in India? Give two examples.",
        "sa_ans": "1. Definition: Subjects that do not fall in any of the three lists (Union, State, or Concurrent), including new subjects that emerged after the Constitution came into effect.\n2. Power to legislate: The Union Parliament has the exclusive power to legislate on residuary matters (under Article 248).\n3. Examples: Cyber laws, computer software/information technology, e-commerce, space exploration, and artificial intelligence.",
        "case_stem": "Context: What about subjects that do not fall in any of the three lists? Or subjects like computer software that came up after the constitution was made? According to our constitution, the Union Government has the power to legislate on these 'residuary' subjects.\n\nQuestion: Compare the allocation of residuary powers in India with that in the United States. What does this reveal about India's federal structure?",
        "case_ans": "1. In India, residuary powers belong exclusively to the Central Parliament; in the United States, residuary powers belong to the constituent States.\n2. This demonstrates that India is a 'holding together' federation with a strong constitutional tilt toward central authority, designed to protect national unity.",
        "ar_assertion": "The Union Government has the power to make laws on 'residuary' subjects like Cyber Laws and Computer Software.",
        "ar_reason": "Residuary subjects are new areas of legislation that did not exist when the Constitution of India was drafted in 1949.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why these modern subjects fall under residuary central jurisdiction."
    },
    ("federalism", 6): {
        "concept": "linguistic states",
        "sa_stem": "Explain the significance of the creation of Linguistic States in India after 1947. How did this policy disprove initial fears of national disintegration?",
        "sa_ans": "1. Creation: In 1956, based on the States Reorganisation Commission (SRC) report, the boundaries of several old states were redrawn to ensure people speaking the same language lived in the same state (e.g., Andhra Pradesh, Maharashtra, Gujarat).\n2. Disproved fears: National leaders initially feared linguistic states would lead to national disintegration and secession; however, experience proved that linguistic reorganization made the country more united, preserved regional languages, and made administration far more efficient.",
        "case_stem": "Context: The creation of linguistic States was the first and a major test for democratic politics in our country. Many national leaders feared that it would lead to the disintegration of the country. The Central Government resisted linguistic States for some time.\n\nQuestion: Why did the redrawing of state boundaries on linguistic lines actually strengthen Indian federalism and administrative efficiency? State two reasons.",
        "case_ans": "1. Conducting state administration, schooling, and court proceedings in the regional mother tongue made governance accessible and transparent to common rural citizens.\n2. Granting linguistic dignity satisfied regional sub-nationalist aspirations within the Indian Union, extinguishing violent secessionist movements.",
        "ar_assertion": "The creation of linguistic states in India made the country more united and administration easier.",
        "ar_reason": "Recognizing regional linguistic identities accommodated cultural diversity and satisfied sub-national aspirations within the constitutional framework.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Accommodation of linguistic identity reinforced national integration."
    },
    ("federalism", 7): {
        "concept": "language policy",
        "sa_stem": "Describe the Language Policy of India as enshrined in the Constitution. Why was Hindi not declared the sole national language?",
        "sa_ans": "1. Policy: India has no single 'national language'; Hindi was identified as the official language, but Hindi is the mother tongue of only about 40% of Indians. The Constitution recognizes 22 languages as 'Scheduled Languages' in the Eighth Schedule.\n2. Why not sole national language: Declaring Hindi the sole national language would impose linguistic hegemony on non-Hindi speaking southern and northeastern states, provoking violent resistance (like the anti-Hindi agitations in Tamil Nadu in 1965); the flexibility of retaining English alongside Hindi preserved national unity.",
        "case_stem": "Context: A second test for Indian federation is the language policy. Our Constitution did not give the status of national language to any one language. Hindi was identified as the official language. Beside Hindi, there are 21 other languages recognized as Scheduled Languages by the Constitution.\n\nQuestion: How does the flexibility of India's language policy provide a model of unity in diversity, unlike Sri Lanka's Sinhala-only policy?",
        "case_ans": "1. India accommodated its linguistic minorities by granting 22 languages official scheduled recognition and allowing central competitive exams to be answered in any scheduled tongue.\n2. Sri Lanka imposed Sinhala as the sole official language, triggering ethnic civil war, whereas India's multi-lingual pragmatism preserved democratic peace and national unity.",
        "ar_assertion": "The Constitution of India did not declare any single language as the national language of India.",
        "ar_reason": "Hindi is the mother tongue of only about 40% of Indians, and leaders sought to protect non-Hindi speaking states from linguistic imposition.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Protecting diverse linguistic identities guided India's language policy."
    },
    ("federalism", 8): {
        "concept": "decentralisation",
        "sa_stem": "What is 'Decentralisation'? State the primary rationale behind transferring power from Central and State governments to Local self-governments in India.",
        "sa_ans": "1. Definition: When power is taken away from Central and State governments and given to local government (Panchayats and Municipalities).\n2. Rationale:\n   (i) Vast number of problems and issues are best settled at the local level; local people have better knowledge of local problems (water supply, roads, sanitation).\n   (ii) They know where to spend money and manage resources more efficiently.\n   (iii) Inculcates a habit of democratic participation directly at the grassroots level.",
        "case_stem": "Context: A major step towards decentralisation was taken in 1992. The Constitution was amended to make the third-tier of democracy more powerful and effective. Prior to 1992, local bodies were directly under the control of state governments and elections were not held regularly.\n\nQuestion: Compare the status of local self-government institutions in India before 1992 and after the 73rd and 74th Constitutional Amendments. State two changes.",
        "case_ans": "1. Before 1992, local body elections were erratic, controlled by state executive discretion, and local bodies had no independent resources or revenue powers.\n2. After 1992, regular elections became constitutionally mandatory, an independent State Election Commission was created, and states were required to share revenues and powers with local bodies.",
        "ar_assertion": "The 73rd and 74th Constitutional Amendments of 1992 made local self-government in India more powerful and effective.",
        "ar_reason": "The 1992 amendments made regular local body elections constitutionally mandatory and established an independent State Election Commission.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Mandatory elections and independent oversight empowered the third tier."
    },
    ("federalism", 9): {
        "concept": "panchayati raj",
        "sa_stem": "Describe the three-tier structure of Rural Local Government (Panchayati Raj) in India. Mention one constitutional provision ensuring women's empowerment in these bodies.",
        "sa_ans": "1. Three-tier structure:\n   (i) Village level: Gram Panchayat (headed by the Sarpanch, supervised by the Gram Sabha comprising all adult voters).\n   (ii) Block/Mandal level: Panchayat Samiti (formed by grouping a few Gram Panchayats; elected by all panchayat members in that area).\n   (iii) District level: Zilla Parishad (apex body covering the entire district; headed by the Zilla Parishad Chairperson; MPs and MLAs are members).\n2. Women's empowerment: At least one-third (33%) of all seats in rural and urban local bodies and chairperson positions are constitutionally reserved for women.",
        "case_stem": "Context: Rural local government is popularly known by the name Panchayati Raj. Each village, or a group of villages in some States, has a Gram Panchayat. This is a council consisting of several ward members, often called panch, and a president or sarpanch. It works under the overall supervision of the Gram Sabha.\n\nQuestion: Explain the role and significance of the 'Gram Sabha' in functioning as a direct deliberative democracy in rural India.",
        "case_ans": "1. The Gram Sabha consists of all adult registered voters in the village; it must meet at least twice or thrice a year to approve the annual budget of the Gram Panchayat.\n2. It reviews the performance of elected panchayat representatives, inspects social audit registers, and prevents corruption, serving as direct citizen democracy.",
        "ar_assertion": "At least one-third of all positions in rural and urban local government bodies in India are reserved for women.",
        "ar_reason": "Constitutional reservation ensures women's active political participation and leadership in grassroots local decision-making.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the transformative social intent behind the 33% reservation for women."
    },
    ("federalism", 10): {
        "concept": "federal success",
        "sa_stem": "Explain two factors that have contributed to the real success of federalism in India beyond mere constitutional provisions.",
        "sa_ans": "1. Democratic political culture: The real success of federalism in India can be attributed to the nature of democratic politics; respect for diversity, spirit of accommodation, and desire for living together became shared national ideals.\n2. Rise of Coalition Era (post-1990): The emergence of powerful regional political parties in several states ended the era of single-party central dominance; national parties had to form alliances, ushering in genuine respect for state autonomy.",
        "case_stem": "Context: Constitutional provisions are necessary for the success of federalism but these are not sufficient. If the federal experiment has succeeded in India, it is not merely because of the clearly laid out constitutional powers. The real success of federalism can be attributed to the nature of democratic politics in our country.\n\nQuestion: How did the post-1990 era of coalition governments transform Centre-State relations in India? Give two points.",
        "case_ans": "1. The Centre could no longer arbitrarily dismiss state governments led by rival parties under Article 356 (President's Rule), as coalition partners guarded state autonomy.\n2. A landmark Supreme Court ruling in the S.R. Bommai case (1994) made it difficult for the Central Government to dismiss state governments in an arbitrary manner.",
        "ar_assertion": "The era of coalition governments after 1990 significantly strengthened federal autonomy in India.",
        "ar_reason": "Since no single national party secured an absolute majority in the Lok Sabha, national parties had to partner with regional parties that championed state rights.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains how multi-party coalition dynamics reinforced federalism in practice."
    },

    # -------------------------------------------------------------
    # Chapter 3: Gender, Religion and Caste
    # -------------------------------------------------------------
    ("gender-religion-caste", 1): {
        "concept": "sexual division of labour",
        "sa_stem": "What is the 'sexual division of labour'? Explain how it restricts women's participation in public life and politics.",
        "sa_ans": "1. Definition: A system in which all work inside the home is either done by the women of the family or organized by them through domestic helpers, while men do all the work outside the home.\n2. Public life restriction: Because women's immense domestic labor (cooking, cleaning, child care) is unpaid and socially devalued, women are confined to the private household sphere, resulting in their minimal presence in public decision-making, professional careers, and political offices.",
        "case_stem": "Context: Boys and girls are brought up to believe that the main responsibility of women is house-work and bringing up children. This is reflected in a sexual division of labour in most families: women do all work inside the home while men work outside to earn income.\n\nQuestion: Why is women's household domestic labour described as 'invisible and unpaid' in conventional national economic accounting? State two points.",
        "case_ans": "1. Household domestic and care work is not marketed or exchanged for monetary wages, so it is excluded from official Gross Domestic Product (GDP) calculations.\n2. Social patriarchal norms treat women's domestic toil as a natural familial duty rather than productive economic labor.",
        "ar_assertion": "The sexual division of labour is not based on biology but on socially constructed gender stereotypes.",
        "ar_reason": "Society socializes boys and girls to believe that domestic care is the natural duty of women, while breadwinning belongs to men.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Social conditioning, not biological capacity, creates gendered domestic labor."
    },
    ("gender-religion-caste", 2): {
        "concept": "feminist movements",
        "sa_stem": "What are 'Feminist Movements'? State two radical demands raised by feminist activists to achieve gender equality.",
        "sa_ans": "1. Definition: Radical or organized social and political movements that advocate equal rights, opportunities, and justice for women on par with men.\n2. Radical demands:\n   (i) Equal political representation, voting rights, and equal legal rights in marriage, divorce, and inheritance.\n   (ii) Equality in educational opportunities, workplace careers, equal pay for equal work, and autonomy over personal and family life.",
        "case_stem": "Context: More radical women's movements aimed at equality in personal and family life as well. These movements are called feminist movements. Political mobilization on this question helped to improve women's role in public life.\n\nQuestion: How did feminist movements succeed in transforming women's presence in professional careers and public leadership worldwide? State two achievements.",
        "case_ans": "1. They compelled states to pass equal wage laws, criminalize domestic violence and sexual harassment, and open higher university education to women.\n2. Women entered professional careers historically monopolized by men—becoming scientists, doctors, engineers, corporate executives, and national political leaders.",
        "ar_assertion": "Feminist movements have played a crucial role in improving women's status in public and professional life.",
        "ar_reason": "Feminist agitation demanded equal educational access, equal voting rights, workplace protections, and enhanced political representation for women.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Grassroots feminist political pressure secured these statutory advancements."
    },
    ("gender-religion-caste", 3): {
        "concept": "political representation",
        "sa_stem": "Examine the status of women's political representation in India's Parliament and State Assemblies. What landmark constitutional reform guaranteed 33% reservation in local bodies?",
        "sa_ans": "1. Status: Highly inadequate; the percentage of elected women MPs in the Lok Sabha has touched only about 14-15%, and in State Legislative Assemblies it is less than 5%, placing India among the bottom countries globally.\n2. Landmark reform: The 73rd and 74th Constitutional Amendment Acts of 1992 legally reserved one-third (33%) of all seats in rural Panchayats and urban Municipalities for women, bringing over 10 lakh elected women into grassroots governance.",
        "case_stem": "Context: No society can achieve true democracy unless women have a fair share in political power. In India, the proportion of women in legislature has been very low. The central government introduced the Women's Reservation Act (Nari Shakti Vandan Adhiniyam) to reserve 33% seats in Lok Sabha and State Assemblies.\n\nQuestion: Why is statutory reservation of legislative seats considered the only effective mechanism to ensure adequate women's political empowerment in India? Give two arguments.",
        "case_ans": "1. Political parties are dominated by patriarchal gatekeepers who consistently refuse to field women candidates in winnable constituencies unless legally mandated.\n2. Guaranteed legislative seats ensure that women's issues (maternal healthcare, safety, sanitation, equal wages) become central to the legislative agenda.",
        "ar_assertion": "Women's representation in India's national parliament and state legislative assemblies has historically been very low.",
        "ar_reason": "Patriarchal biases within political parties prevent women from receiving party nominations for winnable legislative seats.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Party patriarchal gatekeeping keeps female legislative presence low."
    },
    ("gender-religion-caste", 4): {
        "concept": "communalism",
        "sa_stem": "What is 'Communalism' in politics? Describe three forms that communalism can take in everyday political life.",
        "sa_ans": "1. Definition: A belief that religion is the principal basis of social and political community; followers of one religion are assumed to have identical political interests distinct from and antagonistic to followers of other religions.\n2. Three forms:\n   (i) Everyday beliefs: Prejudices, religious stereotypes, and belief in the superiority of one's own religion over others.\n   (ii) Political mobilization: Use of sacred religious symbols, religious leaders' appeals, emotional appeals, and plain fear to bring followers together in the political arena.\n   (iii) Communal violence: Communal riots, pogroms, and massacres (e.g., during Partition of India in 1947).",
        "case_stem": "Context: Communal politics is based on the idea that religion is the principal basis of social community. Communalism involves thinking along the following lines: The followers of a particular religion must belong to one community. Their fundamental interests are the same. Any difference that they may have is irrelevant.\n\nQuestion: Why is the fundamental premise of communalism sociologically flawed and dangerous to democratic nationhood? State two reasons.",
        "case_ans": "1. People of the same religion do not have identical economic or social interests; an impoverished farmer and a wealthy industrialist sharing the same faith have deeply conflicting priorities.\n2. Demanding that religious identity override civic identity fractures the multi-cultural social fabric, leading to sectarian hostility and civil war.",
        "ar_assertion": "Communalism becomes dangerous when religion is expressed in politics in exclusive and partisan terms.",
        "ar_reason": "Communal thinking presumes that people of different religions cannot live as equal citizens within the same nation and that one group must dominate the others.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Exclusive partisan religious mobilization breeds majoritarian tyranny or separatism."
    },
    ("gender-religion-caste", 5): {
        "concept": "secular state",
        "sa_stem": "Explain four constitutional provisions that make India a 'Secular State'.",
        "sa_ans": "1. No official religion: There is no official state religion for the Indian State (unlike Buddhism in Sri Lanka, Islam in Pakistan, or Christianity in England).\n2. Freedom of religion: The Constitution provides to all individuals and communities freedom to profess, practice, and propagate any religion, or not to follow any (Articles 25-28).\n3. Non-discrimination: The Constitution prohibits discrimination on grounds of religion in matters of state employment and public facilities (Articles 15 and 16).\n4. State intervention for equality: The Constitution authorizes the state to intervene in religious affairs to ensure equality (e.g., banning untouchability under Article 17).",
        "case_stem": "Context: Communalism was and continues to be one of the major challenges to democracy in our country. The makers of our Constitution were aware of this challenge. That is why they chose the model of a secular state.\n\nQuestion: How does Indian secularism differ from the strict Western model of secularism? State two key distinctions.",
        "case_ans": "1. Western secularism strictly separates church and state, prohibiting any state intervention in religious practices under any circumstance.\n2. Indian secularism practices 'principled distance'—the state treats all religions with equal respect, but retains the constitutional right to intervene to eliminate regressive social practices (like banning untouchability, sati, and triple talaq).",
        "ar_assertion": "The Constitution of India prohibits discrimination on grounds of religion.",
        "ar_reason": "The framers of the Constitution chose the model of a secular state to protect religious diversity and prevent majoritarian tyranny.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Anti-discrimination provisions were established precisely to enforce secularism."
    },
    ("gender-religion-caste", 6): {
        "concept": "caste inequality",
        "sa_stem": "What is the caste system? Mention two historical factors that have led to the breaking down of rigid caste boundaries in modern India.",
        "sa_ans": "1. Definition: An ancient social division based on ritual hierarchy, hereditary occupational specialization, sanctioned by traditional social customs, and enforced through untouchability and marriage within the caste.\n2. Factors breaking it down:\n   (i) Socio-economic changes: Large-scale urbanisation, growth of modern literacy and education, occupational mobility, and the weakening of the position of landlords in the villages.\n   (ii) Constitutional & reform efforts: Work of social reformers (Jyotirao Phule, Gandhiji, Dr. B.R. Ambedkar, Periyar) and constitutional prohibition of caste discrimination.",
        "case_stem": "Context: Unlike gender and religion, caste division is special to India. All societies have some kind of social inequality and some form of division of labour. In most societies, occupations are passed on from one generation to another. Caste system is an extreme form of this.\n\nQuestion: Despite modern urbanisation, in what two aspects does caste hierarchy continue to persist in contemporary Indian society?",
        "case_ans": "1. Endogamy remains deeply entrenched—even modern, educated urban families overwhelmingly marry within their own caste community.\n2. Centuries of historical caste advantage or deprivation continue to manifest in stark economic inequality, with upper castes dominating elite wealth and universities while Dalits and Adivasis remain disproportionately poor.",
        "ar_assertion": "Caste hierarchy in India has weakened significantly over the past century.",
        "ar_reason": "Rapid urbanisation, modern education, occupational mobility, and the constitutional ban on untouchability have undermined traditional caste practices.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Socio-economic modernization and legal rights dismantled traditional caste barriers."
    },
    ("gender-religion-caste", 7): {
        "concept": "caste in politics",
        "sa_stem": "Explain how caste can take various forms in democratic politics. Mention two ways in which caste is politicized during elections.",
        "sa_ans": "1. Party nominations: When parties choose candidates in elections, they keep in mind the caste composition of the electorate and nominate candidates from different castes to muster necessary voting strength.\n2. Appeals to caste sentiment: Political parties and candidates make appeals to caste sentiment to mobilize support, projecting some castes as their loyal 'vote banks'.\n3. Caste-based appointments: When governments are formed, political parties ensure that representatives of different castes and tribes find a place in the council of ministers.",
        "case_stem": "Context: Caste can take various forms in politics. When political parties choose candidates, they consider caste composition. Political parties often project themselves as champions of specific caste groups.\n\nQuestion: Why is it an exaggeration to claim that Indian elections are all about caste and nothing else? Give two arguments to counter this claim.",
        "case_ans": "1. No single parliamentary constituency in India has a clear single-caste majority; every candidate must win the trust of other caste groups to secure a majority.\n2. No party wins the votes of all voters belonging to a caste; sitting MPs and MLAs frequently lose elections, proving voters judge governance, corruption, and economic delivery.",
        "ar_assertion": "Caste plays an important role in candidate selection during Indian elections.",
        "ar_reason": "Political parties calculate the caste demographics of constituencies to nominate candidates who can maximize ethnic vote consolidation.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Demographic calculation is the core driver of caste-based party nominations."
    },
    ("gender-religion-caste", 8): {
        "concept": "politics in caste",
        "sa_stem": "Explain how politics also influences the caste system. What is meant by the phrase 'politics gets caste-ridden, but caste gets politicized'?",
        "sa_ans": "1. Meaning: The relationship between caste and politics is not one-way; just as caste influences political parties, politics forces caste groups to modernize and reform.\n2. How caste gets politicized:\n   (i) Each caste group tries to become bigger by incorporating neighbouring sub-castes which were earlier excluded.\n   (ii) Various caste groups form broad political coalitions with other castes and negotiate power (e.g., 'backward' and 'forward' caste alliances).\n   (iii) New political identities emerge like 'Dalit', 'OBC', and 'Mahadalit' to demand democratic representation and developmental resources.",
        "case_stem": "Context: Politics too influences the caste system and caste identities by bringing them into the political arena. Thus, it is not politics that gets caste-ridden, it is the caste that gets politicised. This takes several forms.\n\nQuestion: How has political competition given marginalized castes a powerful voice in decision-making? State two positive democratic outcomes.",
        "case_ans": "1. It has enabled Dalits and Other Backward Classes (OBCs) to demand dignified treatment, government jobs, land rights, and educational reservations through their own political parties.\n2. Universal adult franchise forced upper-caste political elites to reach out to marginalized castes and seek their votes with humility, dismantling ancient social deference.",
        "ar_assertion": "In Indian democracy, caste identities have themselves become politicized.",
        "ar_reason": "Caste groups incorporate sub-castes and form political coalitions with other communities to negotiate access to state power and developmental resources.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains how political democracy transforms traditional caste groups into modern bargaining coalitions."
    },
    ("gender-religion-caste", 9): {
        "concept": "social differences",
        "sa_stem": "Distinguish between 'Overlapping Social Differences' and 'Cross-Cutting Social Differences'. Which of the two poses a greater threat to social peace and national unity?",
        "sa_ans": "1. Overlapping differences: Occur when some social differences become deep social divisions; one difference reinforces another (e.g., Northern Ireland: Catholics are both poorer and have suffered discrimination, overlapping class and religion).\n2. Cross-cutting differences: Occur when social differences do not coincide; people of one group share common interests on other issues (e.g., Netherlands: Catholics and Protestants are equally likely to be rich or poor).\n3. Threat to unity: Overlapping differences pose a far greater threat because they produce deep social divisions, mutual hatred, and potential civil war, whereas cross-cutting differences are easier to accommodate.",
        "case_stem": "Context: Social divisions take place when some social difference overlaps with other differences. In our country, Dalits tend to be poor and landless. They often face discrimination and injustice. Situations of this kind produce social divisions, when one kind of social difference becomes more important than the other.\n\nQuestion: Explain why overlapping social differences generated violent civil unrest in Northern Ireland, while cross-cutting differences kept the Netherlands peaceful.",
        "case_ans": "1. In Northern Ireland, class and religion overlapped—Catholics were systematically poorer and suffered discrimination by dominant Protestants, generating decades of violent civil war.\n2. In the Netherlands, class and religion cross-cut each other—Catholics and Protestants were equally distributed among rich and poor, preventing the formation of rigid antagonistic social blocs.",
        "ar_assertion": "Overlapping social differences create deep social divisions and political instability.",
        "ar_reason": "When multiple social disadvantages (such as poverty, discrimination, and minority religious status) coincide, people feel that they belong to an oppressed and alienated group.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Cumulative disadvantages generate explosive social alienation."
    },
    ("gender-religion-caste", 10): {
        "concept": "constitutional equality",
        "sa_stem": "Highlight two constitutional provisions that guarantee equality and social justice to Scheduled Castes, Scheduled Tribes, and Women in India.",
        "sa_ans": "1. Article 15: Prohibits discrimination against any citizen on grounds only of religion, race, caste, sex, or place of birth; authorizes the State to make special affirmative provisions for women, children, and socially and educationally backward classes.\n2. Article 17: Abolishes 'Untouchability' and forbids its practice in any form; the enforcement of any disability arising out of Untouchability is made a punishable criminal offence by law.",
        "case_stem": "Context: The Constitution of India was designed to dismantle thousands of years of institutional caste oppression and gender subjugation. It provides for affirmative action (reservations in education and government jobs) for Scheduled Castes and Scheduled Tribes.\n\nQuestion: Why is affirmative action (reservation) in public education and government employment compatible with the fundamental right to equality under Article 14? Give two arguments.",
        "case_ans": "1. True equality cannot exist among unequals; treating historically marginalized groups with centuries of systemic deprivation as equal to privileged classes without support only perpetuates injustice.\n2. Affirmative action provides substantive equality (equality of opportunity) by bridging structural gaps and ensuring diverse representation in public governance.",
        "ar_assertion": "Article 17 of the Indian Constitution abolished the practice of untouchability in any form.",
        "ar_reason": "The framers of the Constitution sought to establish substantive civic equality and eliminate caste-based discrimination from Indian society.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Abolishing untouchability was a cornerstone of constitutional social equality."
    },

    # -------------------------------------------------------------
    # Chapter 4: Political Parties
    # -------------------------------------------------------------
    ("political-parties", 1): {
        "concept": "party definition",
        "sa_stem": "Define a 'Political Party'. Name the three essential components that comprise a political party.",
        "sa_ans": "1. Definition: A group of people who come together to contest elections and hold power in the government; they agree on some policies and programmes for the society with a view to promote the collective good.\n2. Three components:\n   (i) The leaders.\n   (ii) The active members.\n   (iii) The followers.",
        "case_stem": "Context: A political party is an organized association of citizens that seeks to control the government through constitutional means. Parties reflect fundamental political divisions in a society. A party is known by which part it stands for, which policies it supports, and whose interests it upholds.\n\nQuestion: Explain what is meant by 'partisanship' in politics. How does partisanship influence political debate?",
        "case_ans": "1. Partisanship is a strong, passionate commitment to a particular party, faction, or ideology, often leading to an inability to take a balanced view on national issues.\n2. Partisanship sharpens political debate by clarifying policy alternatives, but can polarize society when parties attack each other blindly regardless of national merit.",
        "ar_assertion": "A political party is an organized group of citizens that contests elections to hold government power.",
        "ar_reason": "Political parties mobilize voters around specific ideological policies and programmes designed to promote their vision of the collective good.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why political parties organize and contest democratic elections."
    },
    ("political-parties", 2): {
        "concept": "functions",
        "sa_stem": "Describe three key functions performed by political parties in a modern representative democracy.",
        "sa_ans": "1. Contest elections: In most democracies, elections are fought mainly among the candidates put forward by political parties.\n2. Formulate policies and programmes: Parties put forward different policies and programmes, and the voters choose from them; they reduce a vast multitude of opinions into a few basic policy directions.\n3. Making laws and running government: Parties play a decisive role in making laws through the legislature; parties recruit leaders, train them, and make them ministers to run the government.",
        "case_stem": "Context: In a democracy, a large number of similar opinions have to be grouped together to provide a direction in which policies can be formulated by the government. This is what the parties do. A party reduces a vast multitude of opinions into a few basic positions which it supports.\n\nQuestion: Explain the role of political parties in shaping public opinion. State two methods they employ.",
        "case_ans": "1. Parties raise and highlight issues; they have lakhs of party workers spread all over the country who articulate public grievances through rallies, press conferences, and door-to-door outreach.\n2. They launch mass movements, signature campaigns, and television debates to mobilize public sentiment on inflation, corruption, or national security.",
        "ar_assertion": "Political parties play a decisive role in making laws for a country.",
        "ar_reason": "Most legislative bills are debated and passed by party legislators who vote according to the direction of their party leadership rather than their personal opinion.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Party whips enforce legislative discipline in passing laws."
    },
    ("political-parties", 3): {
        "concept": "necessity",
        "sa_stem": "Why are political parties an indispensable necessity for modern representative democracies? What would happen if political parties did not exist?",
        "sa_ans": "1. Necessity: Modern democracies are large representative democracies; individual citizens cannot manage state administration directly; parties aggregate diverse opinions, form coherent governments, and provide an accountable opposition.\n2. Without parties:\n   (i) Every candidate in elections would be independent, unable to make promise of any major policy change to the people.\n   (ii) The government may be formed, but its utility will remain uncertain; elected representatives will be accountable only to their local constituency, with no one responsible for running the country as a whole.",
        "case_stem": "Context: We can understand the necessity of political parties by imagining a situation without parties. Every candidate in the elections will be independent. So no one will be able to make any promises to the people about any major policy changes. The government may be formed, but its utility will remain ever uncertain.\n\nQuestion: How do political parties serve as an essential link between the ordinary citizen and the vast state apparatus? State two points.",
        "case_ans": "1. For an ordinary citizen, it is much easier to approach a local party activist or leader than a distant government bureaucrat to get welfare cards or access public facilities.\n2. Parties are responsive to local needs because they know that if they ignore citizen complaints, voters will reject them in the next election.",
        "ar_assertion": "Modern representative democracies cannot function without political parties.",
        "ar_reason": "Without political parties, no elected representative would be accountable for the national administration of the country as a whole.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). National programmatic accountability requires political parties."
    },
    ("political-parties", 4): {
        "concept": "one-party system",
        "sa_stem": "What is a 'One-Party System'? Give an example of a country with a one-party system and explain why it is not considered a democratic option.",
        "sa_ans": "1. Definition: A political system where only one political party is legally permitted to control and run the government.\n2. Example: China, where only the Communist Party of China (CPC) is allowed to rule.\n3. Not democratic: Democracy requires that voters have a genuine, meaningful choice between at least two competing political parties with a fair chance of competing and replacing the ruling party; a one-party monopoly denies free electoral competition.",
        "case_stem": "Context: In China, only the Communist Party is allowed to rule. Although legally people are free to form political parties, it does not happen because the electoral system does not permit free competition for power. We cannot consider a one-party system as a good option because this is not a democratic option.\n\nQuestion: Explain why freedom to form political parties is an essential test of democratic constitutionalism. State two arguments.",
        "case_ans": "1. A genuine democracy must offer voters a meaningful choice between competing programmatic alternatives and leadership teams.\n2. Freedom of association allows marginalized groups and political opponents to mobilize peacefully and replace an incompetent or corrupt incumbent government.",
        "ar_assertion": "A one-party system cannot be considered a democratic option.",
        "ar_reason": "A democratic system must allow at least two parties to compete in elections and provide a fair chance for the competing parties to come to power.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Free and fair inter-party competition is the litmus test of democracy."
    },
    ("political-parties", 5): {
        "concept": "two-party system",
        "sa_stem": "What is a 'Two-Party System'? Name two democratic countries that have a two-party system and state one advantage and one disadvantage of this system.",
        "sa_ans": "1. Definition: A political system where power usually alternates between two major, dominant political parties; several other parties may exist and win a few seats, but only the two main parties have a serious chance of forming the government.\n2. Examples: United States of America (Democrats and Republicans) and United Kingdom (Labour and Conservatives).\n3. Advantage: Ensures stable government with clear majorities, avoiding frequent coalition collapses.\n4. Disadvantage: Restricts voter choice to two political platforms, marginalizing regional and ideological minority viewpoints.",
        "case_stem": "Context: In some countries, power usually changes between two main parties. Several other parties may exist, contest elections and win a few seats in the national legislatures. But only the two main parties have a serious chance of winning majority of seats to form government.\n\nQuestion: Compare the governance stability of a two-party system with the ideological inclusiveness of a multi-party system. State two observations.",
        "case_ans": "1. A two-party system delivers decisive single-party executive majorities that can pass policies without coalition compromises, but forces diverse citizens into two rigid ideological camps.\n2. A multi-party system reflects complex social diversity and regional interests, but can suffer from cabinet instability and opportunistic political horse-trading.",
        "ar_assertion": "The United States and the United Kingdom have a two-party system.",
        "ar_reason": "In these nations, only two dominant political parties have a serious chance of securing a parliamentary majority and forming the national government.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Real electoral duopoly defines a two-party system."
    },
    ("political-parties", 6): {
        "concept": "multiparty system",
        "sa_stem": "What is a 'Multi-Party System'? Why has India evolved a multi-party system?",
        "sa_ans": "1. Definition: A political system in which more than two parties have a reasonable chance of coming to power, either on their own strength or in coalition with others.\n2. Why in India: India has evolved a multi-party system because the vast social, linguistic, and geographical diversity of a subcontinent with 1.4 billion people cannot easily be absorbed by two or three parties; multi-party competition allows diverse regional and social groups to have a voice in national governance.",
        "case_stem": "Context: If several parties compete for power, and more than two parties have a reasonable chance of coming to power either on their own strength or in alliance with others, we call it a multi-party system. Thus in India, we have a multi-party system.\n\nQuestion: Why is a party system not something any country can choose at will? Explain how historical and social factors shape a country's party system.",
        "case_ans": "1. A party system evolves naturally over time, conditioned by the nature of society, its social and regional divisions, its history of politics, and its system of elections.\n2. These social realities cannot be changed overnight by legislation; a country's party system reflects its underlying social plurality and political history.",
        "ar_assertion": "India has evolved a multi-party system rather than a two-party system.",
        "ar_reason": "The vast social and geographical diversity of India cannot be represented or absorbed by just two or three political parties.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). India's sociological diversity naturally generated its multi-party system."
    },
    ("political-parties", 7): {
        "concept": "national and state parties",
        "sa_stem": "State the quantitative criteria laid down by the Election Commission of India for a political party to be recognized as (i) a State Party, and (ii) a National Party.",
        "sa_ans": "1. State Party: A party that secures at least 6% of the total votes in an election to the Legislative Assembly of a State and wins at least 2 seats in that Legislative Assembly.\n2. National Party: A party that secures at least 6% of the total votes in Lok Sabha elections or Assembly elections in four States, and wins at least 4 seats in the Lok Sabha.",
        "case_stem": "Context: Every party in the country has to register with the Election Commission. While the Commission treats all parties equally, it offers some special facilities to large and established parties. These parties are given a unique election symbol and are called 'recognized political parties'.\n\nQuestion: Explain the vital role played by regional 'State Parties' in strengthening federalism and national politics in India over the past three decades.",
        "case_ans": "1. Regional parties (like DMK, TMC, AAP, JMM) articulate distinct regional aspirations, preventing the central government from neglecting state development.\n2. Since 1996, almost every regional party has participated in national coalition cabinets, democratizing central policy and cementing federal power-sharing.",
        "ar_assertion": "To be recognized as a National Party in India, a party must win at least four seats in the Lok Sabha.",
        "ar_reason": "It must also secure at least six per cent of the total votes in Lok Sabha elections or Assembly elections in four States.",
        "ar_correct": "Option (b)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, but Reason (R) is a co-condition of the Election Commission criteria rather than a causal explanation of Assertion (A)."
    },
    ("political-parties", 8): {
        "concept": "challenges",
        "sa_stem": "Explain four major challenges faced by political parties in contemporary democracies.",
        "sa_ans": "1. Lack of internal democracy: Power concentrates in the hands of one or a few top leaders; parties do not hold regular organizational elections or maintain membership registers.\n2. Dynastic succession: Top positions are controlled by members of one family or their close loyalists, denying talented grassroots workers a chance to rise.\n3. Growing role of money and muscle power: Parties focus on winning at all costs, nominating wealthy candidates or criminals who can fund campaigns.\n4. Lack of a meaningful choice: Major parties often share similar economic and foreign policies, offering voters no genuine ideological alternative.",
        "case_stem": "Context: The first challenge is lack of internal democracy within parties. All over the world there is a tendency in political parties towards the concentration of power in one or few leaders at the top. Parties do not keep membership registers, do not hold organizational meetings, and do not conduct internal elections regularly.\n\nQuestion: How does the growing influence of 'money and muscle power' in political parties undermine democratic equality? State two consequences.",
        "case_ans": "1. Wealthy corporate donors and rich candidates buy party nominations, skewing government economic policies in favor of wealthy financiers after winning.\n2. Criminal elements intimidate voters and political rivals, corrupting the rule of law and turning elections into armed contests.",
        "ar_assertion": "Dynastic succession is a major challenge faced by political parties in India.",
        "ar_reason": "In many parties, top leadership positions are continuously occupied by members of a particular family, denying hardworking grassroots activists opportunities to lead.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Family monopoly over party hierarchy defines dynastic succession."
    },
    ("political-parties", 9): {
        "concept": "reforms",
        "sa_stem": "Describe three institutional and legal reforms introduced in India to curb corruption, defection, and criminalization in political parties.",
        "sa_ans": "1. Anti-Defection Law: The Constitution was amended to prevent elected MLAs and MPs from changing parties after elections; if an elected representative defects, they lose their seat in the legislature.\n2. Affidavit of assets and criminal cases: The Supreme Court passed an order making it mandatory for every candidate contesting elections to file an affidavit disclosing their assets and pending criminal cases.\n3. Mandatory income tax and organizational elections: The Election Commission passed an order making it necessary for political parties to hold regular organizational elections and file annual income tax returns.",
        "case_stem": "Context: The Constitution was amended to prevent elected MLAs and MPs from changing parties. This was done because many elected representatives were indulging in DEFECTION in order to become ministers or for cash rewards. Now the law says that if any MLA or MP changes parties, he or she will lose the seat in the legislature.\n\nQuestion: Suggest two additional electoral reforms that can strengthen internal democracy within political parties in India.",
        "case_ans": "1. Enact a statutory law making it legally mandatory for political parties to maintain verified membership registers and hold supervised internal secret-ballot elections.\n2. State funding of elections: The government should give parties support in kind (petrol, paper, free broadcast time) or cash based on votes secured to eliminate corporate corruption.",
        "ar_assertion": "The Anti-Defection Law was enacted by amending the Constitution of India.",
        "ar_reason": "It was designed to prevent elected MPs and MLAs from opportunistically switching political parties for cash rewards or ministerial positions.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Curtailing opportunistic political switching was the sole objective of the law."
    },
    ("political-parties", 10): {
        "concept": "role of opposition",
        "sa_stem": "Explain the vital role played by the 'Opposition Party' in a parliamentary democracy. Why is a vigilant opposition considered the safeguard of freedom?",
        "sa_ans": "1. Voice different views: Parties that lose elections play the role of opposition by voicing different views, scrutinizing bills, and criticizing government for its failures and wrong policies.\n2. Safeguard of freedom: An active opposition prevents the ruling party from becoming dictatorial, mobilizes public opinion against unconstitutional acts, and uses parliamentary debates to ensure government transparency and accountability to the people.",
        "case_stem": "Context: Those parties that lose in the elections play the role of opposition to the parties in power, by voicing different views and criticising government for its failures or wrong policies. Opposition parties also mobilise opposition to the government.\n\nQuestion: How does the Opposition use parliamentary instruments (like Question Hour, No-Confidence Motions, and Standing Committees) to hold the government accountable?",
        "case_ans": "1. Question Hour allows opposition MPs to force ministers to answer factual queries about corruption, infrastructure delays, and policy failures on the record.\n2. Parliamentary Standing Committees review proposed legislation clause-by-clause with non-partisan scrutiny, while No-Confidence Motions test the ruling party's legislative majority.",
        "ar_assertion": "The Opposition party is as important to a healthy democracy as the ruling party.",
        "ar_reason": "The Opposition questions government actions, exposes administrative failures, and prevents the ruling party from exercising tyrannical, unchecked power.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Systematic checks on government power make the opposition indispensable."
    },

    # -------------------------------------------------------------
    # Chapter 5: Outcomes of Democracy
    # -------------------------------------------------------------
    ("outcomes-of-democracy", 1): {
        "concept": "accountability",
        "sa_stem": "Explain what makes a democratic government an 'Accountable Government'. What procedural mechanisms ensure this accountability?",
        "sa_ans": "1. Accountable government: In a democracy, rulers are chosen by the people and are answerable to the citizens for their decisions, policies, and expenditures.\n2. Mechanisms:\n   (i) Regular, free, and fair elections where citizens can vote out an irresponsible government.\n   (ii) Open public debates on major policies and legislation in Parliament and the media.\n   (iii) Citizens' legal right to information (e.g., RTI Act 2005) to inspect government records and decision-making processes.",
        "case_stem": "Context: In a democracy, we are most concerned with ensuring that people will have the right to choose their rulers and people will have control over the rulers. Whenever possible and necessary, citizens should be able to participate in decision making, that affects them all.\n\nQuestion: Distinguish between 'decision-making in a democracy' and 'decision-making in a dictatorship' with respect to speed and citizen acceptability.",
        "case_ans": "1. A dictatorship can take decisions very quickly because it does not have to worry about parliamentary debates or public consensus; however, quick decisions may be unaccepted by the people and provoke rebellion.\n2. A democracy follows procedures and norms, taking more time; however, because decisions follow deliberation and consensus, they are more acceptable and effective in the long run.",
        "ar_assertion": "A democratic government is fundamentally an accountable government.",
        "ar_reason": "Citizens have the constitutional right to choose their leaders through regular elections and hold them answerable through freedom of information.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Free elections and institutional scrutiny create accountability."
    },
    ("outcomes-of-democracy", 2): {
        "concept": "responsive government",
        "sa_stem": "Is democratic government attentive and responsive to the needs and expectations of the citizens? Discuss one strength and one common criticism.",
        "sa_ans": "1. Strength: A democratic government cannot permanently ignore the basic demands of the majority because failure to respond results in electoral defeat; public protests and media scrutiny force policy course-corrections.\n2. Common criticism: Democracies often frustrate the hopes of citizens; they are frequently slow to respond to public demands, and routine corruption and bureaucratic apathy continue to plague public administration.",
        "case_stem": "Context: A democracy is expected to produce a government that is attentive to the needs and demands of the people and is largely free of corruption. The record of democracies is not impressive on these two counts. Democracies often frustrate the needs of the people and often ignore the demands of a majority of its population.\n\nQuestion: Why is a democracy, despite bureaucratic delays and corruption, still superior to non-democratic alternatives? State two reasons.",
        "case_ans": "1. In a democracy, corruption can be investigated, reported by a free press, and punished by independent courts, whereas dictatorships conceal corruption through total state censorship.\n2. Citizens can replace non-responsive rulers at the ballot box, ensuring that institutional power ultimately belongs to the people.",
        "ar_assertion": "Democratic governments are generally more responsive to the needs of the people than non-democratic regimes.",
        "ar_reason": "In a democracy, political leaders depend on citizen votes in periodic elections to retain power, forcing them to address public demands.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Electoral dependence compels democratic responsiveness."
    },
    ("outcomes-of-democracy", 3): {
        "concept": "legitimate government",
        "sa_stem": "Why is a democratic government regarded as a 'Legitimate Government', even when it may be slow, inefficient, and not always clean?",
        "sa_ans": "1. Legitimacy: A democratic government is legitimate because it is the people's own government; it rules by virtue of the mandate and constitutional consent of the citizens rather than armed conquest.\n2. Overwhelming global preference: Evidence from South Asia and across the world shows that people overwhelmingly prefer democracy over any alternative rule (dictatorship, military rule, or religious oligarchy) because people wish to be ruled by representatives elected by themselves.",
        "case_stem": "Context: There is one respect in which democratic government is certainly better than its alternatives: democratic government is legitimate government. It may be slow, less efficient, not always very clean. But a democratic government is people's own government.\n\nQuestion: Explain why democratic legitimacy generates deep popular support across rich and poor nations alike. State two reasons.",
        "case_ans": "1. Citizens feel that their personal vote counts equally in deciding the fate of the nation, granting moral authority to constitutional laws.\n2. Democracy possesses an internal self-correcting mechanism—mistakes made by the government can be debated openly and reversed through constitutional amendments and elections.",
        "ar_assertion": "Democratic government is certainly a legitimate government.",
        "ar_reason": "It is people's own government, formed by representatives chosen by the citizens through universal adult suffrage.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Popular sovereignty through free voting is the source of democratic legitimacy."
    },
    ("outcomes-of-democracy", 4): {
        "concept": "economic growth",
        "sa_stem": "Examine the relationship between democracy and economic growth. Why cannot democracy be treated as a guarantee of economic development?",
        "sa_ans": "1. Empirical evidence: Data shows that between 1950 and 2000, dictatorships had slightly higher rates of economic growth than democracies; however, the difference is negligible, especially when comparing poor democracies and poor dictatorships.\n2. Why not a guarantee: Economic development depends on several factors: a country's population size, global situation, cooperation from other countries, economic priorities adopted, and domestic savings/investments; democracy guarantees political equality and civic rights, not automated economic riches.",
        "case_stem": "Context: If we consider all democracies and all dictatorships for the fifty years between 1950 and 2000, dictatorships have slightly higher rate of economic growth. The inability of democracy to achieve higher economic development worries us. But this alone cannot be reason to reject democracy.\n\nQuestion: Why should the slight lag in economic growth not be a justification for choosing dictatorship over democracy? Give two arguments.",
        "case_ans": "1. Economic growth under dictatorships is accompanied by catastrophic loss of human rights, political imprisonment, censorship, and zero freedom of speech.\n2. Economic growth in dictatorships is often unequally concentrated in the hands of the dictator's crony elite, while democracies provide public health, education, and social welfare safety nets.",
        "ar_assertion": "Economic development cannot be guaranteed solely by establishing a democratic form of government.",
        "ar_reason": "Economic growth depends on multiple variables such as population size, global trade conditions, capital investment, natural resources, and sound policy choices.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Democracy is a political framework, not the sole determinant of economic output."
    },
    ("outcomes-of-democracy", 5): {
        "concept": "inequality",
        "sa_stem": "Explain the paradox between political equality and economic inequality in modern democracies. Why do democracies often struggle to reduce economic disparities?",
        "sa_ans": "1. Political equality vs Economic inequality: Democracies are based on political equality—every citizen has one vote, and every vote has equal value; but alongside this political equality, we find growing economic inequalities where a tiny ultra-rich minority enjoys a disproportionate share of national wealth while the bottom 50% struggle for basic food, clothing, and shelter.\n2. Why struggle: Although the poor constitute a large proportion of voters, democratic governments often hesitate to tax the ultra-wealthy heavily or redistribute land for fear of flight of capital and pressure from corporate campaign donors.",
        "case_stem": "Context: Democracies are based on political equality. All individuals have equal weight in electing representatives. Parallel to the process of bringing individuals into the political arena on an equal footing, we find growing economic inequalities.\n\nQuestion: In countries like Bangladesh and South Africa, how do acute economic inequalities threaten the democratic quality of life for the poorest citizens? State two observations.",
        "case_ans": "1. More than half the population in some developing democracies lives in acute poverty, lacking access to quality nutrition, healthcare, and education, making political rights hollow.\n2. The extreme poor are vulnerable to vote-buying, clientelism, and political intimidation by wealthy landlord-politicians during elections.",
        "ar_assertion": "Democracies have not been very successful in reducing economic inequalities.",
        "ar_reason": "A small number of ultra-rich citizens enjoy a highly disproportionate share of wealth and income, while the bottom section struggles for basic subsistence.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) accurately describes the stark economic disparity that persists within democratic regimes."
    },
    ("outcomes-of-democracy", 6): {
        "concept": "social diversity",
        "sa_stem": "How do democracies successfully accommodate social diversity? What two conditions must a democracy fulfill to achieve this outcome?",
        "sa_ans": "1. Accommodation: Democracy provides peaceful, constitutional mechanisms to negotiate social differences, conduct dialogues between competing groups, and prevent ethnic conflicts from turning violent.\n2. Two essential conditions:\n   (i) The majority must always work with the minority so that governments function to represent the general view.\n   (ii) Rule by majority must not become rule by a majority community in terms of religion, race, or linguistic group; every citizen must have a chance of being in the majority at some point of time.",
        "case_stem": "Context: No society can fully and permanently resolve conflicts among different groups. But we can certainly learn to respect these differences and we can also evolve mechanisms to negotiate the differences. Democracy is best suited to produce this outcome. Non-democratic regimes often turn a blind eye to or suppress internal social differences.\n\nQuestion: Distinguish between 'rule by majority opinion' and 'rule by majority community'. Why is the latter fatal to democracy?",
        "case_ans": "1. Rule by majority opinion means decisions are supported by a fluctuating majority of citizens on specific policies; voters change majorities from election to election based on performance.\n2. Rule by majority community means one religious or ethnic group rules permanently; this destroys democracy by condemning minority communities to permanent subjugation.",
        "ar_assertion": "Democracy is best suited to accommodate social diversities and resolve internal social conflicts.",
        "ar_reason": "Democracy develops constitutional procedures and consultative norms for competitive dialogue and peaceful negotiation among diverse social groups.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Peaceful negotiation mechanisms are unique to democratic governance."
    },
    ("outcomes-of-democracy", 7): {
        "concept": "conflict resolution",
        "sa_stem": "Why are non-democratic regimes generally unable to resolve internal social conflicts peacefully? How does democracy offer a superior mechanism?",
        "sa_ans": "1. Non-democratic regimes: Dictatorships and military juntas suppress internal dissent by brute military force, censorship, and arbitrary detention; this drives grievances underground, eventually exploding into armed revolutions, civil war, or violent separatism.\n2. Democratic superiority: Democracy provides open legal forums—independent courts, human rights commissions, free press, and legislative debates—allowing marginalized groups to air grievances peacefully and negotiate power-sharing settlements.",
        "case_stem": "Context: The ability to handle social differences, divisions, and conflict is thus a definite plus point of democratic regimes. But the example of Sri Lanka reminds us that a democracy must fulfill two conditions in order to achieve this outcome.\n\nQuestion: What critical lesson does the Sri Lankan ethnic tragedy offer to multi-cultural democracies regarding conflict resolution? State two points.",
        "case_ans": "1. Majoritarian suppression of minority linguistic and religious rights destroys national unity and inevitably drives oppressed groups into armed insurgency.\n2. Genuine conflict resolution requires institutional power-sharing, mutual respect, and constitutional guarantees of minority autonomy.",
        "ar_assertion": "Non-democratic regimes often turn a blind eye to or suppress internal social differences.",
        "ar_reason": "Autocratic rulers view political opposition and social diversity as threats to their unchecked authority and national stability.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Fear of losing control drives autocratic suppression of social differences."
    },
    ("outcomes-of-democracy", 8): {
        "concept": "dignity and freedom",
        "sa_stem": "Explain how democracy stands much superior to any other form of government in promoting the dignity and freedom of the individual. Cite the examples of women and disadvantaged castes.",
        "sa_ans": "1. Superiority: The passion for respect and freedom are the basis of democracy; democracy recognizes every individual as a citizen with equal moral worth, providing a legal basis for struggling against discrimination.\n2. Women's dignity: Long struggles by women have created sensitivity that respect and equal treatment are necessary ingredients of democracy; once the principle is recognized, it becomes easier for women to wage legal and moral battles.\n3. Disadvantaged castes: Democracy in India has strengthened the claims of the disadvantaged and discriminated castes for equal status and equal opportunity through fundamental rights and affirmative action.",
        "case_stem": "Context: Take the case of dignity of women. Most societies across the world were historically male dominated societies. Long struggles by women have created some sensitivity today that respect to and equal treatment of women are necessary ingredients of a democratic society.\n\nQuestion: Why is a legal and moral principle easier to fight for in a democracy than in an autocratic regime? Give two explanations.",
        "case_ans": "1. In a democracy, equality and freedom are enshrined in the Supreme Constitution, giving citizens a legitimate legal right to challenge unjust customs in courts of law.\n2. In a dictatorship, rulers do not accept the principle of individual equality, making public protest an act of treason punishable by imprisonment or death.",
        "ar_assertion": "Democracy stands much superior to any other form of government in promoting the dignity and freedom of the individual.",
        "ar_reason": "Democracy enshrines the constitutional principles of individual liberty, moral equality, and non-discrimination as foundational legal rights.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Constitutional entrenchment of equal dignity is the hallmark of democracy."
    },
    ("outcomes-of-democracy", 9): {
        "concept": "evaluation criteria",
        "sa_stem": "Why is the fact that people are constantly complaining and demanding more from democracy considered a testimony to the success of democracy rather than its failure?",
        "sa_ans": "1. Testimony to success: The most distinctive thing about democracy is that its examination never gets over; as democracy passes one test, it produces another test; as people get some benefits, they ask for more and want to make democracy even better.\n2. Transformation of subjects into citizens: When people complain, it shows that they have developed awareness and the ability to expect and look critically at power holders and the high and mighty; it transforms people from submissive 'subjects' into active, dignified 'citizens'.",
        "case_stem": "Context: A public expression of dissatisfaction with democracy shows the success of the democratic project: it transforms people from the status of a subject into that of a citizen. Most individuals today believe that their vote makes a difference to the way the government is run and to their own self-interest.\n\nQuestion: Explain the profound democratic transformation that occurs when an ordinary villager realizes that their vote holds the power to make or unmake a national government. State two insights.",
        "case_ans": "1. It destroys ancient psychological feelings of helplessness, giving marginalized citizens a sense of personal agency and sovereign dignity.\n2. It compels political rulers and wealthy elites to knock on poor voters' doors with folded hands, proving that ultimate sovereignty resides with the people.",
        "ar_assertion": "Public dissatisfaction and constant complaints against democracy are proof of the success of democracy.",
        "ar_reason": "Constant public questioning demonstrates that citizens have developed critical political awareness and refuse to accept power holders uncritically.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Active civic scrutiny is the ultimate sign of mature democratic consciousness."
    },
    ("outcomes-of-democracy", 10): {
        "concept": "citizen participation",
        "sa_stem": "Summarize how universal adult franchise and active citizen participation transform the nature of sovereignty in a constitutional democracy.",
        "sa_ans": "1. Universal adult franchise: Grants every adult citizen—regardless of gender, religion, caste, or wealth—an equal vote of equal value, establishing legal political equality.\n2. Active participation: Citizens participate not just during elections, but continuously through public debate, petitions, civil society organizations, and holding representatives accountable, ensuring that government remains by the people, for the people.",
        "case_stem": "Context: Most individuals today believe that their vote makes a difference to the way the government is run and to their own self-interest. In South Asia, an overwhelming majority across Bangladesh, India, Nepal, Pakistan, and Sri Lanka express deep faith in the democratic process.\n\nQuestion: Why do people across South Asia support democracy even when their governments suffer from poverty, inequality, and administrative inefficiency? State two reasons.",
        "case_ans": "1. They recognize that democracy guarantees personal dignity, religious freedom, and equality before law, which no dictatorship or military regime can provide.\n2. They value the constitutional power to vote out incompetent leaders peacefully, securing self-rule without bloodshed.",
        "ar_assertion": "People in South Asia overwhelmingly prefer democracy over any form of authoritarian rule.",
        "ar_reason": "They believe that democracy is suitable for their country and that elected representative government protects their fundamental rights and personal dignity.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Widespread faith in democratic self-rule drives popular support across South Asia."
    }
}
