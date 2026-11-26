# Generator for First Flight Prose and Poems (151 questions)
import json, sys, os

def build_first_flight_items(add_mcq, add_open):
    # chap_eng_10: A Letter to God (9)
    c10 = ("chap_eng_10", "First Flight: A Letter to God")
    add_mcq(c10[0], c10[1], "Easy", 1, "Why did Lencho compare the raindrops to 'new coins'?",
            ["He intended to buy agricultural fertilizer with rain water.",
             "The rain promised a bountiful harvest that would bring prosperity.",
             "He found antique coins washed up by the rainfall.",
             "He believed rainwater contained silver deposits."], 1,
            "Lencho envisioned that a good shower would result in a rich harvest of ripe corn, translating directly into economic prosperity.")
    add_mcq(c10[0], c10[1], "Medium", 1, "What supreme irony characterizes Lencho's reaction upon counting the money from the post office?",
            ["He thanked God and praised the postmaster's generosity.",
             "He suspected the very postal employees who contributed their salaries of being 'a bunch of crooks'.",
             "He refused to accept the cash and returned it to the church.",
             "He realized his original faith was mistaken."], 1,
            "The dramatic irony lies in Lencho accusing the kind-hearted postal staff who sacrificed their own money of stealing thirty pesos.")
    add_mcq(c10[0], c10[1], "Medium", 1, "The hailstorm left the cornfield looking as though it were covered with:",
            ["Frost", "White salt", "Flour", "Snow powder"], 1,
            "The text specifies: 'The field was white, as if covered with salt.'")
    add_mcq(c10[0], c10[1], "Easy", 1, "How much money did Lencho demand from God, and how much did he receive?",
            ["Demanded 50 pesos, received 100", "Demanded 100 pesos, received 70 pesos", "Demanded 1000 pesos, received 500 pesos", "Demanded 70 pesos, received 100 pesos"], 1,
            "Lencho asked for 100 pesos to sow his field again, but the postmaster could only collect seventy pesos.")
    add_mcq(c10[0], c10[1], "Hard", 1, "What does the postmaster's decision to answer Lencho's letter reveal about his character?",
            ["He wished to mock superstitious peasants.",
             "He sought public recognition and promotion in the postal service.",
             "He possesses profound empathy and wanted to preserve an innocent man's unshakeable faith.",
             "He was afraid of divine retribution if he discarded the envelope."], 2,
            "The postmaster admired Lencho's pure faith and was moved by genuine goodwill to help without revealing his identity.")
    add_open(c10[0], c10[1], "Short Answer", "Medium", 2,
             "Describe the conflicting emotions experienced by Lencho during and immediately after the hailstorm.",
             "Initially, Lencho felt immense joy and relief watching the rain, but when hail began falling, anxiety set in. After the storm destroyed everything, his soul was filled with deep sorrow and fear of impending starvation.",
             "Award 1 mark for contrasting initial joy with rising dread, and 1 mark for the post-storm grief/fear of hunger.")
    add_open(c10[0], c10[1], "Short Answer", "Medium", 2,
             "Why did the postmaster sign the letter merely with the word 'God'?",
             "He signed it as 'God' so that Lencho's belief in direct divine intervention would remain intact and untarnished by the knowledge of human charity.",
             "Award 2 marks for explaining the preservation of Lencho's faith and the self-effacing nature of the postmaster's charity.")
    add_open(c10[0], c10[1], "Short Answer", "Medium", 3,
             "How does the author use nature as both a nurturer and a destroyer in 'A Letter to God'?",
             "Nature initially appears as a benevolent nurturer through refreshing raindrops that promise life to parched crops. Minutes later, the same natural forces transform into a merciless destroyer through violent hailstones that ravage the entire harvest.",
             "Award 1.5 marks for rain as life-giving nurturer and 1.5 marks for hailstorm as devastating force.")
    add_open(c10[0], c10[1], "Long Answer", "Hard", 5,
             "Lencho's absolute faith in God is remarkable, yet his suspicion of fellow human beings highlights a tragic flaw. Discuss.",
             "Lencho's unshakeable faith in divine justice sustains him through utter devastation, demonstrating spiritual resilience. However, this unquestioning trust is coupled with a cynical blindness toward human kindness. Instead of recognizing that seventy pesos arrived through the benevolence of the postmaster and his staff, he instantly brands them 'a bunch of crooks'. His tragedy is his inability to perceive the divine acting through human hands.",
             "Award 2 marks for analysis of unshakeable faith, 2 marks for critique of human mistrust/irony, and 1 mark for coherent expression.")

    # chap_eng_11: Nelson Mandela (9)
    c11 = ("chap_eng_11", "First Flight: Nelson Mandela: Long Walk to Freedom")
    add_mcq(c11[0], c11[1], "Medium", 1, "According to Nelson Mandela, what does courage truly mean?",
            ["The complete absence of personal fear",
             "The triumph over fear through moral determination",
             "Reckless disregard for physical danger",
             "Passive submission to political oppressors"], 1,
            "Mandela learned that courage was not the absence of fear, but the triumph over it; the brave man is not he who does not feel afraid, but he who conquers that fear.")
    add_mcq(c11[0], c11[1], "Medium", 1, "What are the 'twin obligations' that Mandela asserts every citizen possesses?",
            ["Obligation to financial wealth and obligation to military glory",
             "Obligation to one's family and obligation to one's community/country",
             "Obligation to personal pleasure and obligation to ancestral customs",
             "Obligation to international trade and obligation to legal compliance"], 1,
            "Mandela specifies twin obligations: first to his family, parents, wife and children; and second to his people, community and country.")
    add_mcq(c11[0], c11[1], "Hard", 1, "Why does Mandela state that the oppressor is as much an enslaved prisoner as the oppressed?",
            ["Because oppressors face economic bankruptcy during revolts.",
             "Because the oppressor is locked behind the bars of prejudice, hatred, and narrow-mindedness.",
             "Because international laws punish both parties equally.",
             "Because military service exhausts the ruling class."], 1,
            "Mandela writes that an oppressor is a prisoner of hatred, locked behind the bars of prejudice and narrow-mindedness; neither is truly free.")
    add_mcq(c11[0], c11[1], "Easy", 1, "On what historic date was Nelson Mandela sworn in as South Africa's first Black President?",
            ["10th May 1994", "15th August 1947", "26th January 1950", "1st January 2000"], 0,
            "The inauguration ceremony took place on 10th May 1994 in the Union Buildings amphitheatre in Pretoria.")
    add_mcq(c11[0], c11[1], "Medium", 1, "What military spectacle symbolized the armed forces' transition from apartheid loyalty to democratic respect?",
            ["Tank parades through the streets",
             "The display of Impala jets leaving a smoke trail of the new South African flag colors",
             "The dismissal of all senior white officers",
             "A silent march across the desert border"], 1,
            "South African jets and helicopters flew in formation, leaving a smoke trail of black, red, green, gold, and blue representing the new democratic flag.")
    add_open(c11[0], c11[1], "Short Answer", "Medium", 2,
             "How did Mandela's understanding of freedom evolve from childhood to adulthood?",
             "As a child, freedom meant running freely in the fields, swimming in clear streams, and roasting mealies under stars. As a youth, he realized his boyhood freedom was an illusion. In adulthood, freedom evolved into the yearning for dignity and liberty for all his oppressed people.",
             "Award 1 mark for boyhood transitory freedoms and 1 mark for mature collective political liberty.")
    add_open(c11[0], c11[1], "Short Answer", "Medium", 3,
             "Why did international dignitaries gather in unprecedented numbers in Pretoria on 10th May 1994?",
             "They assembled to pay homage to the triumph of human justice, peace, and dignity over institutionalized apartheid. Their presence signified global recognition of South Africa's non-racial democracy and reintegration into the international community.",
             "Award 1.5 marks for dismantling apartheid/celebrating human dignity and 1.5 marks for international reintegration.")
    add_open(c11[0], c11[1], "Short Answer", "Medium", 3,
             "What unintended effect did the decades of apartheid brutality produce in South Africa according to Mandela?",
             "The sheer oppression produced men of extraordinary courage, wisdom, and generosity such as Oliver Tambo, Walter Sisulu, and Chief Luthuli. Deep wounds of oppression required immense moral fortitude that forged heroic leadership.",
             "Award 1.5 marks for citing leaders of character and 1.5 marks for noting that oppression forged unparalleled moral resilience.")
    add_open(c11[0], c11[1], "Long Answer", "Hard", 5,
             "'To be free is not merely to cast off one's chains, but to live in a way that respects and enhances the freedom of others.' Elucidate Mandela's philosophy of universal liberation.",
             "Mandela's philosophy transcends personal liberation by asserting that freedom is indivisible. He recognized that the oppressor is as profoundly imprisoned by prejudice and bigotry as the oppressed is by physical chains. Stripping another person of their liberty diminishes the humanity of both. True freedom, therefore, requires dismantling the psychological apparatus of hatred and actively fostering an inclusive society where every individual's dignity is protected.",
             "Award 2 marks for analysis of shared imprisonment of oppressor and oppressed, 2 marks for universal/indivisible freedom, and 1 mark for fluency and textual support.")

    # chap_eng_12: Two Stories about Flying (9)
    c12 = ("chap_eng_12", "First Flight: Two Stories about Flying")
    add_mcq(c12[0], c12[1], "Easy", 1, "In 'His First Flight', what finally compelled the terrified young seagull to take flight?",
            ["A sudden gust of gale-force wind",
             "Intense hunger provoked by his mother tearing a piece of fish",
             "A predator attacking his rocky ledge",
             "His siblings pushing him off the cliff edge"], 1,
            "Maddened by hunger, the young seagull dived forward at the fish held by his mother, plunging into space and forcing his wings to flap.")
    add_mcq(c12[0], c12[1], "Medium", 1, "What did the young seagull feel when his belly touched the green sea water?",
            ["He sank to the ocean floor and suffocated.",
             "His belly touched the water, he sank no further, and he floated naturally.",
             "He flew straight back up to his rocky ledge.",
             "A fishing trawler scooped him aboard."], 1,
            "The text notes: 'His feet sank into the green sea, and then his belly touched it and he sank no further. He was floating on it.'")
    add_mcq(c12[0], c12[1], "Medium", 1, "In 'The Black Aeroplane', what mysterious phenomenon occurred when the pilot looked for his rescuer after landing?",
            ["The control room woman confirmed there were no other planes flying in the storm that night.",
             "The black aeroplane was parked right next to his old Dakota.",
             "The other pilot was having coffee in the airport cafeteria.",
             "The radar showed an entire squadron escorting him."], 0,
            "The woman in the control center looked at him strangely and informed him that no other planes were flying in the storm on the radar.")
    add_mcq(c12[0], c12[1], "Medium", 1, "Why did the pilot of the Dakota fly straight into the black storm clouds instead of returning to Paris?",
            ["His radio commanded him to proceed through the storm.",
             "He was desperately eager to reach England in time for a traditional English breakfast with his family.",
             "He lacked sufficient fuel to turn back to Paris.",
             "His compass instructed him to fly north into the storm."], 1,
            "He prioritized the longing to be home and have a hearty English breakfast over standard flight safety protocols.")
    add_mcq(c12[0], c12[1], "Hard", 1, "What does the mysterious black aeroplane most plausibly symbolize in the narrative?",
            ["A secret military espionage aircraft",
             "The pilot's subconscious survival instinct and inner willpower manifesting in crisis",
             "An extraterrestrial spacecraft",
             "A malfunction in the airport's radar receiver"], 1,
            "Literary analysis regards the black aeroplane without lights as a projection of the pilot's own focused concentration and calm inner navigational resilience.")
    add_open(c12[0], c12[1], "Short Answer", "Medium", 2,
             "How did the young seagull's parents use tough love to teach him to fly?",
             "They scolded him, threatened to let him starve on his ledge unless he flew, and withheld food until his hunger overcame his paralyzing fear of the precipice.",
             "Award 1 mark for withholding food/threatening starvation and 1 mark for forcing self-reliance through crisis.")
    add_open(c12[0], c12[1], "Short Answer", "Medium", 2,
             "Describe the conditions inside the storm cloud when the Dakota lost all instrument communication.",
             "Inside the pitch-black clouds, nothing could be seen outside; the plane jumped and twisted violently, the compass spun round and round dead, and the radio failed completely.",
             "Award 1 mark for zero visibility/erratic motion and 1 mark for total failure of compass and radio.")
    add_open(c12[0], c12[1], "Short Answer", "Medium", 3,
             "Compare the nature of fear experienced by the young seagull with that experienced by the pilot of the Dakota.",
             "The young seagull experienced anticipatory psychological fear of the unknown, believing his wings could never support his weight. The pilot experienced realistic crisis fear when stranded in an impenetrable storm with dead instruments and exhausted fuel reserves.",
             "Award 1.5 marks for seagull's subjective self-doubt and 1.5 marks for pilot's objective physical peril.")
    add_open(c12[0], c12[1], "Long Answer", "Hard", 5,
             "'Courage is not the absence of fear, but the ability to act when fear is overwhelming.' How is this truth demonstrated across both stories in 'Two Stories about Flying'?",
             "In 'His First Flight', the young seagull is trapped in terror, convinced of failure until hunger compels him to leap into the void. Once in flight, his instincts take over and fear dissolves into euphoric freedom. In 'The Black Aeroplane', the pilot faces complete instrumentation failure and near-certain doom inside storm clouds. By trusting a mysterious guiding presence—emblematic of inner fortitude—he executes blind obedience and survives. Both narratives prove that decisive action through terror unlocks hidden capability.",
             "Award 2 marks for analyzing the seagull's breakthrough, 2 marks for the pilot's survival, and 1 mark for unified thematic synthesis.")

    # chap_eng_13: From the Diary of Anne Frank (9)
    c13 = ("chap_eng_13", "First Flight: From the Diary of Anne Frank")
    add_mcq(c13[0], c13[1], "Medium", 1, "Why does Anne Frank famously observe that 'paper has more patience than people'?",
            ["Paper absorbs ink faster than human ears listen.",
             "She felt humans are often impatient, judgmental, or indifferent, whereas a diary listens silently without interruption.",
             "Paper was cheaper than making long-distance telephone calls.",
             "Her schoolteachers demanded daily written journals."], 1,
            "Anne felt she lacked a true intimate confidant who would listen to her deepest thoughts without judgment or boredom.")
    add_mcq(c13[0], c13[1], "Easy", 1, "What affectionate name did Anne bestow upon her diary?",
            ["Margot", "Kitty", "Moortje", "Sanne"], 1,
            "Anne named her diary 'Kitty' to treat it as an intimate, living friend.")
    add_mcq(c13[0], c13[1], "Medium", 1, "Why did Mr. Keesing, the math teacher, assign Anne extra essays on 'Chatterboxes'?",
            ["She repeatedly failed her mathematics examinations.",
             "She talked incessantly during his classes despite repeated warnings.",
             "He wanted to train her to become a professional writer.",
             "She refused to submit her homework on time."], 1,
            "Mr. Keesing was annoyed with Anne because she talked continuously during his mathematics lessons.")
    add_mcq(c13[0], c13[1], "Hard", 1, "How did Anne's final essay about the swan father and duckling children alter Mr. Keesing's attitude?",
            ["It infuriated him and led to her suspension.",
             "He appreciated her witty verse satire, shared the joke with classes, and permitted her to talk without penalties.",
             "He assigned her twenty additional mathematics equations.",
             "He refused to read the poem in front of the students."], 1,
            "The clever, humorous poem about a father swan biting noisy ducklings to death charmed Mr. Keesing, prompting him to embrace her humor.")
    add_mcq(c13[0], c13[1], "Medium", 1, "In her first essay, how did Anne logically justify her habit of talking?",
            ["She claimed her grandmother was a lawyer.",
             "She argued talking is a student's trait and that she inherited it from her talkative mother.",
             "She stated silence gave her severe headaches.",
             "She maintained she was teaching foreign languages to her classmates."], 1,
            "Anne humorously argued that talking was an innate trait inherited from her mother, against which she had no cure.")
    add_open(c13[0], c13[1], "Short Answer", "Medium", 2,
             "Why did Anne decide to write a diary even though she had loving parents and thirty acquaintances?",
             "Anne felt surrounded by people with whom she could only exchange superficial pleasantries. She lacked an intimate soulmate with whom she could confide her deepest vulnerabilities, leading her to treat Kitty as a true friend.",
             "Award 2 marks for contrasting superficial social acquaintances with the lack of an authentic confidant.")
    add_open(c13[0], c13[1], "Short Answer", "Medium", 2,
             "How did Anne's friend Sanne assist her in countering Mr. Keesing's third disciplinary assignment?",
             "Sanne, who was skilled in writing poetry, offered to help Anne compose the entire essay on 'Quack, Quack, Quack' in witty verse from beginning to end.",
             "Award 2 marks for mentioning Sanne's poetic talent and composing the assignment in clever rhyming verse.")
    add_open(c13[0], c13[1], "Short Answer", "Medium", 3,
             "What impression do you form of Anne Frank's character from her school diary entries?",
             "Anne emerges as remarkably observant, intellectually precocious, witty, and resilient. Despite underlying wartime anxieties, she exhibits sparkling humor, self-awareness, and profound emotional depth.",
             "Award 1.5 marks for humor and wit, and 1.5 marks for emotional maturity and sharp observation.")
    add_open(c13[0], c13[1], "Long Answer", "Hard", 5,
             "Humor and intellect can resolve confrontation far more effectively than rebellion. Discuss this in light of Anne Frank's interactions with Mr. Keesing.",
             "When repeatedly punished by Mr. Keesing with punitive essay topics ('A Chatterbox', 'An Incorrigible Chatterbox', 'Quack, Quack, Quack'), Anne did not sulk or mutiny. Instead, she used intellect and self-deprecating wit. She defended talking as an inherited biological trait in her first essay and culminated with a poetic fable of a father swan and ducklings. Rather than taking offense, Mr. Keesing recognized her brilliance and transformed into an approachable mentor. Anne turned punitive discipline into mutual respect through creative wit.",
             "Award 2 marks for detailing the three essays, 2 marks for Mr. Keesing's conversion through humor, and 1 mark for moral/pedagogical insight.")

    # chap_eng_14: Glimpses of India (9)
    c14 = ("chap_eng_14", "First Flight: Glimpses of India")
    add_mcq(c14[0], c14[1], "Medium", 1, "What traditional musical sound heralded the arrival of the Goan baker (Pader) each morning?",
            ["A ringing brass temple bell",
             "The 'jhang, jhang' sound of his specially made bamboo staff",
             "A loud brass horn attached to his bicycle",
             "A street whistle blown by his apprentice"], 1,
            "The baker announced his arrival with the musical 'jhang, jhang' produced by bamboo poles hitting the ground.")
    add_mcq(c14[0], c14[1], "Easy", 1, "Which distinctive traditional single-piece long frock was worn by Goan bakers in the Portuguese era?",
            ["Dhoti", "Kabai", "Kurta", "Kimono"], 1,
            "The traditional dress of the Goan baker was known as the 'kabai'.")
    add_mcq(c14[0], c14[1], "Medium", 1, "Why are the people of Coorg permitted to carry firearms without a license in India?",
            ["Because they serve as border guards for the nation.",
             "Because of their fierce independence, martial valor, and trustworthy reputation.",
             "Because dangerous wild animals roam residential streets.",
             "Because of an ancient treaty signed with British tea planters."], 1,
            "Kodavus are the only people in India permitted to carry firearms without a license due to their proud martial tradition and legendary bravery.")
    add_mcq(c14[0], c14[1], "Medium", 1, "What two legendary stories explain the historical origin of tea drinking in 'Tea from Assam'?",
            ["A Persian merchant story and an Arabian sailor tale",
             "A Chinese emperor boiling leaves blown into water, and Bodhidharma cutting off eyelids that sprouted tea plants",
             "A Roman emperor discovering herbs and an Indian king brewing river reeds",
             "An Egyptian pharaoh potion and a Greek herbal remedy"], 1,
            "Rajvir recounts the Chinese emperor whose boiling water caught wild tea leaves, and the Buddhist ascetic Bodhidharma whose discarded eyelids grew tea bushes.")
    add_mcq(c14[0], c14[1], "Hard", 1, "What distinctive similarity exists between Kodavu traditional attire ('Kuppia') and Arab costume?",
            ["Both are woven exclusively from fine golden silk.",
             "The embroidered waist-belt of the kuppia closely resembles the kuffia worn by Arabs and Kurds.",
             "Both feature bright red turbans with peacock feathers.",
             "Both are waterproof capes used during sea voyages."], 1,
            "Kodavus wear a black coat with an embroidered waist-belt called kuppia, resembling the kuffia worn by Arabs, supporting theories of Arab descent.")
    add_open(c14[0], c14[1], "Short Answer", "Medium", 2,
             "Why is a baker indispensable in a traditional Goan village celebration?",
             "Marriage gifts are meaningless without sweet bread called 'bol', parties lose charm without loaves, and mothers must prepare sandwiches and cakes for daughters' engagements and Christmas.",
             "Award 1 mark for marriage 'bol' and 1 mark for festive bread/cakes for engagements and Christmas.")
    add_open(c14[0], c14[1], "Short Answer", "Medium", 2,
             "Describe the wildlife and outdoor adventure sports available to visitors in Coorg.",
             "Coorg offers river rafting, canoeing, rappelling, rock climbing, and mountain biking. The forests host elephants, kingfishers, Malabar squirrels, langurs, and slender loris.",
             "Award 1 mark for river/rock sports and 1 mark for rich wildlife species.")
    add_open(c14[0], c14[1], "Short Answer", "Medium", 3,
             "How did Rajvir's preparation and passion for Assam tea estates contrast with Pranjol's casual attitude?",
             "Rajvir had read extensively about tea legends, botanical facts, and pruning periods before the trip, gazing in awe at the lush green plantations. Pranjol, having been born and raised on an estate, treated tea as ordinary routine and read detective fiction instead.",
             "Award 1.5 marks for Rajvir's research and wonder, and 1.5 marks for Pranjol's habituated indifference.")
    add_open(c14[0], c14[1], "Long Answer", "Hard", 5,
             "India's regional diversity is united by rich culinary, cultural, and ecological tapestries. Illustrate this using the three glimpses: Goa, Coorg, and Assam.",
             "The chapter presents three distinct snapshots of Indian heritage. In Goa, Portuguese colonial legacy survives through village bakers whose traditional ovens sustain communal festivities. In Coorg, mist-clad hills, fragrant coffee plantations, and the martial Kodavus reflect a proud warrior ethos and ecological paradise. In Assam, endless sea-like tea estates embody agricultural heritage intertwined with ancient oriental legends. Together, these glimpses celebrate India's vibrant pluralism.",
             "Award 1.5 marks for Goan heritage, 1.5 marks for Coorg, 1 mark for Assam, and 1 mark for synthesis of cultural pluralism.")

    # chap_eng_15: Mijbil the Otter (9)
    c15 = ("chap_eng_15", "First Flight: Mijbil the Otter")
    add_mcq(c15[0], c15[1], "Easy", 1, "Where did Gavin Maxwell acquire Mijbil the otter?",
            ["In the marshes of southern Iraq near Basra",
             "From a pet shop in London",
             "In the mountains of Scotland",
             "From a zoo in Cairo"], 0,
            "Maxwell traveled to Southern Iraq (Basra) where Arab acquaintances presented him with an otter pup in a sack.")
    add_mcq(c15[0], c15[1], "Medium", 1, "What was Mijbil's immediate reaction upon discovering water in the bathroom?",
            ["He trembled in terror and retreated under the bed.",
             "He went wild with joy, plunging, rolling, and splashing until the tub overflowed.",
             "He refused to enter the water without fish.",
             "He fell asleep in the warm water."], 1,
            "Otters possess an ecstatic obsession with water; Mijbil splashed, rolled, and played until every drop was scattered.")
    add_mcq(c15[0], c15[1], "Medium", 1, "What game did Mijbil invent on his own using a broken suitcase?",
            ["Rolling a ping-pong ball along the sloping lid so it would roll down for him to intercept",
             "Hiding food pellets inside zipper compartments",
             "Chewing the leather straps into strips",
             "Sliding down flights of stairs like a toboggan"], 0,
            "Mij invented a game of placing a ping-pong ball at the high end of the sloping damaged suitcase lid and sprinting to catch it.")
    add_mcq(c15[0], c15[1], "Hard", 1, "Why did the air hostess earn Maxwell's profound gratitude during the flight to Paris?",
            ["She upgraded his ticket to first class.",
             "She demonstrated immense kindness, understood animal distress, and allowed him to keep Mijbil on his knees.",
             "She provided fresh fish from the airline galley.",
             "She tranquilized the otter safely."], 1,
            "Maxwell described the air hostess as 'the very queen of her kind' for her gentle empathy when Mijbil escaped into the cabin.")
    add_mcq(c15[0], c15[1], "Medium", 1, "What hilarious London street guesses did passersby make regarding Mijbil's species?",
            ["A baby seal, a squirrel, a walrus, a beaver, a bear cub, and a brontosaur",
             "A domestic cat, a miniature bulldog, and a rabbit",
             "A fox terrier, a mongoose, and an armadillo",
             "A miniature kangaroo and a lemur"], 0,
            "Londoners, unfamiliar with otters, made wildly inaccurate guesses ranging from baby seal to hippopotamus and brontosaur.")
    add_open(c15[0], c15[1], "Short Answer", "Medium", 2,
             "Describe the traumatic scene at the Basra airport hotel when Maxwell returned to collect Mijbil's transport box.",
             "Maxwell discovered silent airholes dripping with blood; Mijbil had frantically shredded the zinc lining, cutting his nose and paws. He was exhausted, blood-spattered, and whimpering in distress.",
             "Award 1 mark for blood trickling from airholes and 1 mark for shredded zinc lining and injured otter.")
    add_open(c15[0], c15[1], "Short Answer", "Medium", 2,
             "What compulsive routine did Mijbil establish along the low wall outside the London primary school?",
             "On walks, Mijbil would suddenly veer, gallop along the thirty-yard low stone wall of the school, distracting pupils and teachers inside.",
             "Award 2 marks for describing the gallop along the school wall and disruption of classes.")
    add_open(c15[0], c15[1], "Short Answer", "Medium", 3,
             "How does Gavin Maxwell convey the unique personality and intelligence of otters in his narrative?",
             "Maxwell portrays Mijbil not as a wild brute, but as a playful, intelligent creature capable of inventing games with marbles and ping-pong balls, learning to turn taps, and forming deep emotional bonds.",
             "Award 1.5 marks for playful ingenuity (turning taps/inventing ball games) and 1.5 marks for affectionate bond with humans.")
    add_open(c15[0], c15[1], "Long Answer", "Hard", 5,
             "Owning an unconventional pet demands immense responsibility, empathy, and sacrifice. Evaluate Maxwell's stewardship of Mijbil.",
             "Maxwell's relationship with Mijbil exemplifies responsible and empathetic pet companionship. When his dog died, he sought a companion suitable for his Scottish home. In transporting Mijbil from Iraq to London, he endured bureaucratic hurdles and frantic emergencies on planes with patience and gentle reassurance. He accommodated the otter's natural aquatic instincts, patiently tolerated muddy bathroom floods, and devised street walks in London to satisfy Mijbil's boundless curiosity. His affection was matched by deep respect for the animal's innate behavioral needs.",
             "Award 2 marks for transport challenges/emergencies, 2 marks for accommodating otter's aquatic/playful nature, and 1 mark for empathy/responsibility.")

    # chap_eng_16: Madam Rides the Bus (9)
    c16 = ("chap_eng_16", "First Flight: Madam Rides the Bus")
    add_mcq(c16[0], c16[1], "Easy", 1, "What was eight-year-old Valli's strongest, overwhelming desire?",
            ["To purchase colorful village toys",
             "To ride the town bus that traveled past her village street",
             "To go to an urban cinema hall",
             "To attend an English-medium school"], 1,
            "Valli's deepest craving was to ride the bus traveling between her village and the nearest town.")
    add_mcq(c16[0], c16[1], "Medium", 1, "How did Valli gather the sixty paise necessary for her round-trip fare?",
            ["She asked her mother for festival pocket money.",
             "She painstakingly saved stray coins, resisting tempting treats like peppermints, toys, and merry-go-round rides.",
             "She borrowed the coins from an elder sister.",
             "The conductor gave her a free ticket."], 1,
            "Valli displayed exceptional self-control, saving every stray coin and resisting fairground temptations like the village merry-go-round.")
    add_mcq(c16[0], c16[1], "Medium", 1, "Why did Valli refuse the conductor's offer of a free cold drink at the town bus terminal?",
            ["She was allergic to sweet cold beverages.",
             "Her pride and self-respect prevented her from accepting favors or charity from strangers.",
             "The stall owner had run out of glasses.",
             "She feared missing her return bus."], 1,
            "Valli demonstrated mature self-respect and dignity, firmly declining treats she could not pay for herself.")
    add_mcq(c16[0], c16[1], "Hard", 1, "What sight on the return journey shattered Valli's carefree merriment and introduced her to mortality?",
            ["A broken-down village cart",
             "The young cow she had laughed at earlier, now lying dead and bloodied by the roadside",
             "A torrential monsoon storm",
             "Her mother waiting angrily at the bus stop"], 1,
            "The sight of the playful young cow lying dead by the roadside filled Valli with profound sadness and silenced her joyful mood.")
    add_mcq(c16[0], c16[1], "Medium", 1, "How did the jolly bus conductor address Valli, and why?",
            ["He called her 'Little Sister' out of familial affection.",
             "He teasingly addressed her as 'Madam' because of her proud, dignified, grown-up demeanor.",
             "He called her 'Troublemaker' because she refused to sit down.",
             "He called her 'Schoolgirl' due to her small stature."], 1,
            "Amused by her self-reliant, commanding attitude and refusal of adult assistance, the conductor jokingly called her 'Madam'.")
    add_open(c16[0], c16[1], "Short Answer", "Medium", 2,
             "How did Valli carefully calculate the timing of her bus excursion to evade her mother's notice?",
             "She knew her mother took a nap every afternoon between 1:00 PM and 4:00 PM. Taking the 1:00 PM bus allowed her to reach town by 1:45 PM and return home safely by 2:45 PM before her mother awoke.",
             "Award 2 marks for explaining the afternoon nap window and timetable synchronization.")
    add_open(c16[0], c16[1], "Short Answer", "Medium", 2,
             "Why did Valli find the elderly woman seated next to her on the bus repulsive?",
             "The woman had large gaping earlobe holes with ugly ornaments, was chewing betel nut with juice threatening to spill, and asked intrusive, condescending questions.",
             "Award 1 mark for unappealing betel-nut habits/earlobes and 1 mark for patronizing questions.")
    add_open(c16[0], c16[1], "Short Answer", "Medium", 3,
             "How does Valli's reaction to the dead cow illustrate the transition from childhood innocence to mature realization?",
             "On the journey out, the galloping cow elicited Valli's uncontrollable laughter and joy. On the return, seeing the same creature mangled and lifeless made her realize how quickly vitality turns into cold tragedy, dampening her spirits with the sober reality of death.",
             "Award 1.5 marks for contrast between outbound joy and inbound shock, and 1.5 marks for awakening to the fragility of life.")
    add_open(c16[0], c16[1], "Long Answer", "Hard", 5,
             "Valli's solo bus journey demonstrates that meticulous planning, determination, and dignity can transcend chronological age. Discuss.",
             "Though only eight years old, Valli acts with adult planning and maturity. She does not demand money from parents; instead, she quietly gathers logistical details from neighbors, calculates fare and timings, and practices immense financial self-restraint by foregoing festival treats. On the bus, she preserves her self-respect, firmly rejects adult condescension, and insists on paying her own fare. Her refusal to step into town without funds underscores prudence. Her adventure is a testament to youthful agency and dignity.",
             "Award 2 marks for meticulous logistical and financial preparation, 2 marks for self-respect/dignity on the bus, and 1 mark for thematic depth.")

    # chap_eng_17: The Sermon at Benares (9)
    c17 = ("chap_eng_17", "First Flight: The Sermon at Benares")
    add_mcq(c17[0], c17[1], "Easy", 1, "Why did Prince Siddhartha Gautama renounce his palace life at the age of twenty-five?",
            ["He lost a territorial battle against a rival monarch.",
             "Witnessing a sick man, an aged man, a funeral procession, and an ascetic monk opened his eyes to universal suffering.",
             "He was banished by his father for disobeying royal edicts.",
             "He wished to pursue international trade in foreign lands."], 1,
            "The four sights (sick man, old man, corpse, and monk) exposed him to human suffering and spurred his quest for enlightenment.")
    add_mcq(c17[0], c17[1], "Medium", 1, "What condition did the Buddha attach when asking Kisa Gotami to procure mustard seeds to revive her son?",
            ["The seeds had to be bought from a royal merchant.",
             "The seeds must come from a household where no one had ever lost a child, husband, parent, or friend.",
             "The seeds had to be roasted before midnight.",
             "The seeds had to be consecrated at a sacred riverbank."], 1,
            "The Buddha instructed her to fetch seeds from a house where death had never taken a loved one.")
    add_mcq(c17[0], c17[1], "Hard", 1, "What profound insight struck Kisa Gotami as she sat by the wayside watching city lights flicker and extinguish?",
            ["That city electricity was poorly maintained.",
             "That human lives flicker up and are extinguished just like the lights, making death universal and grief selfish.",
             "That she should seek shelter before nightfall.",
             "That her son's spirit was signaling to her through the lanterns."], 1,
            "Watching the flickering lights, she realized the fate of men: their lives flicker and go out, revealing her grief as selfish in a world where death spares none.")
    add_mcq(c17[0], c17[1], "Medium", 1, "According to the Buddha, how is the life of mortals compared to ripe earthen vessels?",
            ["Both are eternal and indestructible.",
             "Just as earthen vessels made by the potter end in being broken, so is the life of all mortals.",
             "Both can be mended repeatedly through prayer.",
             "Both become stronger with the passage of centuries."], 1,
            "The Buddha stated: 'As all earthen vessels made by the potter end in being broken, so is the life of mortals.'")
    add_mcq(c17[0], c17[1], "Medium", 1, "How does the Buddha counsel humans to overcome overwhelming grief?",
            ["By isolating oneself from society permanently",
             "By drawing out the arrow of lamentation, complaint, and grief to attain composure and peace of mind",
             "By performing expensive sacrifices to appeasing deities",
             "By denying that death exists at all"], 1,
            "The Buddha preached that weeping and grieving only increase bodily pain without restoring the dead; peace comes by pulling out the arrow of lamentation.")
    add_open(c17[0], c17[1], "Short Answer", "Medium", 2,
             "Why did Kisa Gotami go from house to house carrying her dead child?",
             "Overwhelmed by grief, she could not accept that her only son was dead; she desperately sought medicine from neighbors to restore him to life.",
             "Award 2 marks for explaining blinding maternal grief and refusal to accept mortality.")
    add_open(c17[0], c17[1], "Short Answer", "Medium", 2,
             "How did the Buddha's strategy differ from giving Kisa Gotami a theoretical lecture on death?",
             "Instead of preaching abstract philosophy, the Buddha gave her an experiential task that led her to discover firsthand that every household had lost loved ones, allowing realization to arise naturally within her.",
             "Award 2 marks for contrasting experiential discovery with abstract theological lecturing.")
    add_open(c17[0], c17[1], "Short Answer", "Medium", 3,
             "Explain the metaphor of ripe fruits used by the Buddha to illustrate human mortality.",
             "The Buddha explained that just as ripe fruits are in constant danger of falling early, so mortals, once born, are in constant danger of death. Death is inevitable and indiscriminate for both young and old, foolish and wise.",
             "Award 1.5 marks for the ripe fruit metaphor and 1.5 marks for the inevitability/universality of death.")
    add_open(c17[0], c17[1], "Long Answer", "Hard", 5,
             "'He who seeks peace should draw out the arrow of lamentation, and complaint, and grief.' Discuss the Buddha's teachings on detachment and mental serenity.",
             "The Buddha's sermon at Benares addresses the fundamental human condition of suffering caused by attachment. When loved ones die, wailing and sorrow cannot restore life; instead, excessive grief harms the body and clouds the intellect. By realizing that death is the universal law of existence, one overcomes selfish grief. True peace of mind is attained not through denial, but through acceptance and emotional detachment, drawing out the poisoned arrow of lamentation to achieve blessed serenity.",
             "Award 2 marks for analysis of grief as an arrow causing self-harm, 2 marks for universal mortality and acceptance, and 1 mark for coherence.")

    # chap_eng_18: The Proposal (9)
    c18 = ("chap_eng_18", "First Flight: The Proposal")
    add_mcq(c18[0], c18[1], "Medium", 1, "What was Lomov's primary motive in proposing marriage to Natalya Stepanovna?",
            ["He was passionately in love with her poetic nature.",
             "He was 35, suffered from palpitations and insomnia, and sought a respectable, stable, practical marriage.",
             "He wanted to seize all her family's agricultural machinery.",
             "His father had arranged a binding marriage contract."], 1,
            "Lomov rationally concluded that at thirty-five he needed a quiet, regular life; Natalya was educated, economical, and a good housekeeper.")
    add_mcq(c18[0], c18[1], "Easy", 1, "What trivial land boundary sparked the explosive first argument between Lomov and Natalya?",
            ["The Birch Woods", "The Oxen Meadows", "The Burnt Marsh", "The Sleepy Valley"], 1,
            "The initial farcical dispute erupted over ownership of the Oxen Meadows wedged between Birchwoods and the Burnt Marsh.")
    add_mcq(c18[0], c18[1], "Medium", 1, "How did Natalya react when her father informed her that Lomov had come to propose marriage?",
            ["She celebrated and immediately sent for the priest.",
             "She became hysterical, shrieked, and demanded that her father bring Lomov back immediately.",
             "She laughed dismissively and refused to see him.",
             "She called the local police to arrest him."], 1,
            "Upon learning he came to propose, Natalya forgot the bitter feud, fell into hysterics, and demanded Lomov's instant return.")
    add_mcq(c18[0], c18[1], "Medium", 1, "What became the subject of their fierce second argument after Lomov returned?",
            ["The value of agricultural wheat prices",
             "Whose hunting dog was superior: Lomov's Guess or Chubukov's Squeezer",
             "The wedding dress budget",
             "The repair of the meadow fences"], 1,
            "Their second quarrel erupted over the hunting prowess of Lomov's dog Guess versus Chubukov's dog Squeezer.")
    add_mcq(c18[0], c18[1], "Hard", 1, "Why does Anton Chekhov subtitle 'The Proposal' as a 'Farce'?",
            ["Because it features ghosts and supernatural magic",
             "Because it uses exaggerated caricatures, petty bickering, and absurd physical hypochondria to satirize commercial matrimonial alliances",
             "Because it is written entirely in rhyming sonnets",
             "Because it recounts a tragic military downfall"], 1,
            "Chekhov exaggerates petty aristocratic pride and hypochondria to satirize marriage as a financial transaction between landowners.")
    add_open(c18[0], c18[1], "Short Answer", "Medium", 2,
             "Describe Lomov's physical afflictions and hypochondriac symptoms as depicted in the play.",
             "Lomov constantly complains of palpitations, twitching eyebrows, throbbing temples, numbness in limbs, and sudden jumping spells whenever he tries to sleep.",
             "Award 2 marks for mentioning palpitations, twitching, and sleep-jumping symptoms.")
    add_open(c18[0], c18[1], "Short Answer", "Medium", 2,
             "How does Chubukov's attitude toward Lomov dramatically shift back and forth during the play?",
             "Chubukov initially embraces Lomov warmly as his 'darling' and 'angel'. During the Oxen Meadows argument, he insults him as an 'intriguer' and 'scarecrow'. When Lomov collapses, he frantically forces their hands together to seal the engagement.",
             "Award 2 marks for contrasting affectionate hypocrisy with violent insults and desperate reconciliation.")
    add_open(c18[0], c18[1], "Short Answer", "Medium", 3,
             "What social critique of 19th-century Russian landowning society does Chekhov present in 'The Proposal'?",
             "Chekhov exposes marriage as a cynical economic transaction designed to consolidate adjoining estates and social status, devoid of genuine romantic love, where petty material pride continually overpowers personal decency.",
             "Award 1.5 marks for marriage as economic property consolidation and 1.5 marks for petty aristocratic materialism.")
    add_open(c18[0], c18[1], "Long Answer", "Hard", 5,
             "'The Proposal' demonstrates how trivial egos can disrupt essential life decisions. Analyze the comedy and irony in the interactions between Lomov, Natalya, and Chubukov.",
             "Chekhov's one-act farce hinges on comic incongruity. Lomov arrives in formal evening dress to propose to Natalya, yet before he can utter his proposal, he and Natalya degenerate into vicious squabbling over worthless Oxen Meadows. Chubukov exacerbates the conflict with vulgar insults instead of mediating. Even when Lomov collapses from palpitations and the engagement is hastily consummated by Chubukov with champagne, the couple instantly resumes arguing over their hunting dogs. The humor lies in their chronic inability to restrain their combative egos even at the pinnacle of marital union.",
             "Award 2 marks for comic escalation in both quarrels, 2 marks for Chubukov's role and farcical climax, and 1 mark for analysis of bourgeois vanity.")

    # chap_eng_19: Poem: Dust of Snow (7)
    c19 = ("chap_eng_19", "Poem: Dust of Snow")
    add_mcq(c19[0], c19[1], "Medium", 1, "Why are the crow and the hemlock tree unconventional symbols in Robert Frost's 'Dust of Snow'?",
            ["Because they are universally associated with joy and sunshine.",
             "Crows are traditionally viewed as ominous harbingers of doom and hemlock is poisonous; Frost subverts these dark symbols to bring sudden joy.",
             "Frost invented these symbols from Scandinavian folklore.",
             "They represent royal wealth in pastoral poetry."], 1,
            "Frost deliberately uses ill-omened symbols (crow and poisonous hemlock) to show that nature's simplest elements can bestow unexpected blessings.")
    add_mcq(c19[0], c19[1], "Easy", 1, "What physical action of the crow alters the poet's mood?",
            ["The crow's harsh cawing",
             "Shaking down dust of snow from a hemlock tree onto the poet",
             "The crow flying away into the clouds",
             "The crow building a nest on the branch"], 1,
            "The crow shakes down fine particles of snow ('dust of snow') from the hemlock tree onto the passing poet.")
    add_mcq(c19[0], c19[1], "Medium", 1, "What had the poet done with a part of his day before this incident occurred?",
            ["He had spent it rejoicing with friends.",
             "He had held it in 'rued' regret and sorrow.",
             "He had worked diligently in his garden.",
             "He had written a celebrated book."], 1,
            "The poet states the incident 'saved some part / Of a day I had rued' (held in regret).")
    add_mcq(c19[0], c19[1], "Hard", 1, "What is the rhyme scheme of 'Dust of Snow'?",
            ["aabb ccdd", "abab cdcd", "abba cddc", "abcb defe"], 1,
            "Stanza 1: crow/snow (a/a), me/tree (b/b) -> abab; Stanza 2: heart/part (c/c), mood/rued (d/d) -> cdcd.")
    add_open(c19[0], c19[1], "Short Answer", "Medium", 2,
             "How does Frost convey that healing does not require grand spectacle?",
             "By demonstrating that a momentary flutter of snow shaken down by a common crow can dissolve deep depression and restore mental peace, proving simple natural moments possess profound restorative power.",
             "Award 2 marks for linking the ordinary minor natural gesture with profound emotional restoration.")
    add_open(c19[0], c19[1], "Short Answer", "Medium", 2,
             "Explain the dual meaning of 'Dust of Snow' in the context of the poem.",
             "Literally, it refers to the fine, powdery snow particles shaken from the branch. Metaphorically, it represents a fresh dusting or purification that sweeps away gloomy thoughts from the poet's heart.",
             "Award 1 mark for literal powdery snow and 1 mark for metaphorical emotional cleansing.")
    add_open(c19[0], c19[1], "Short Answer", "Medium", 3,
             "How does Robert Frost challenge conventional romantic nature poetry in 'Dust of Snow'?",
             "Traditional romantic poets celebrate nightingales, skylarks, and sweet blossoms. Frost intentionally chooses a harsh crow and a poisonous hemlock tree, demonstrating that beauty and spiritual solace reside outside conventional romantic aesthetic clichés.",
             "Award 1.5 marks for rejecting conventional romantic imagery and 1.5 marks for embracing unconventional natural catalysts.")

    # chap_eng_20: Poem: Fire and Ice (7)
    c20 = ("chap_eng_20", "Poem: Fire and Ice")
    add_mcq(c20[0], c20[1], "Medium", 1, "In Robert Frost's poem, what human passions are symbolized by 'fire' and 'ice' respectively?",
            ["Fire symbolizes intelligence; ice symbolizes stupidity",
             "Fire symbolizes fiery desire and greed; ice symbolizes cold hatred and indifference",
             "Fire symbolizes political revolution; ice symbolizes royal authority",
             "Fire symbolizes youthful courage; ice symbolizes elderly wisdom"], 1,
            "Frost aligns fire with burning human desire, lust, and greed, and ice with cold, callous hatred and emotional rigidity.")
    add_mcq(c20[0], c20[1], "Easy", 1, "With which opinion does the poet initially align himself regarding the world's destruction?",
            ["With those who favor ice",
             "With those who favor fire",
             "With those who believe the world is eternal",
             "With those who predict a water deluge"], 1,
            "Frost writes: 'From what I've tasted of desire / I hold with those who favor fire.'")
    add_mcq(c20[0], c20[1], "Hard", 1, "What does the line 'ice is also great / and would suffice' convey about hatred?",
            ["Hatred is a noble and heroic emotion.",
             "Hatred, though silent and cold, is just as lethally potent at destroying humanity as violent desire.",
             "Ice cannot harm civilized nations.",
             "Hatred will eventually melt into universal brotherhood."], 1,
            "The understated conclusion conveys that cold indifference and hatred are fully sufficient ('would suffice') to wipe out human civilization.")
    add_mcq(c20[0], c20[1], "Medium", 1, "What is the rhyme scheme of the nine-line poem 'Fire and Ice'?",
            ["aba abc bcb", "abb cdd eff", "aaa bbb ccc", "abc abc abc"], 0,
            "Rhyme scheme: fire/desire/fire (a/a/a), ice/twice/ice/suffice (b/b/b/b), hate/great (c/c) -> aba abc bcb.")
    add_open(c20[0], c20[1], "Short Answer", "Medium", 2,
             "How does Frost use understatement to deliver a apocalyptic warning in 'Fire and Ice'?",
             "Frost discusses cosmic and civilizational annihilation in a calm, conversational, detached tone, concluding with the restrained understatement that ice 'would suffice', amplifying the horror of unchecked human cruelty.",
             "Award 2 marks for explaining the contrast between conversational understatement and apocalyptic catastrophe.")
    add_open(c20[0], c20[1], "Short Answer", "Medium", 2,
             "Why is cold hatred depicted as potentially more insidious than fiery passion?",
             "Fiery passion is impulsive and visible, burning out quickly. Cold hatred is silent, calculated, unfeeling, and deeply entrenched, freezing human empathy until society is destroyed from within.",
             "Award 1 mark for visible passion vs 1 mark for silent, calcifying, pervasive hatred.")
    add_open(c20[0], c20[1], "Short Answer", "Medium", 3,
             "How does 'Fire and Ice' reflect contemporary global anxieties over human survival?",
             "Written in the aftermath of modern warfare, the poem serves as an allegory for human destructive instincts. Frost warns that weaponized greed (fire) and geopolitical hatred (ice) possess equal capacity to annihilate mankind.",
             "Award 1.5 marks for allegorical link to global conflict and 1.5 marks for inner emotional flaws driving global destruction.")

    # chap_eng_21: Poem: A Tiger in the Zoo (7)
    c21 = ("chap_eng_21", "Poem: A Tiger in the Zoo")
    add_mcq(c21[0], c21[1], "Easy", 1, "Where should the tiger be lurking according to the poet's natural vision?",
            ["In a steel enclosure entertaining visitors",
             "In shadowy jungle grass near the water hole waiting for plump deer",
             "On the roof of the circus tent",
             "In a deep cave hibernating through winter"], 1,
            "The poet envisions the tiger in his natural jungle habitat: lurking in shadows and sliding through long grass near the water hole.")
    add_mcq(c21[0], c21[1], "Medium", 1, "What poetic phrase captures the tiger's repressed, suppressed anger inside his cage?",
            ["Vivid stripes", "Quiet rage", "Velvet pads", "Brilliant eyes"], 1,
            "The oxymoronic phrase 'quiet rage' conveys the fierce beast's helpless, suppressed fury within confinement.")
    add_mcq(c21[0], c21[1], "Medium", 1, "How does the tiger treat the human visitors who come to view him at the zoo?",
            ["He roars angrily at them.",
             "He ignores their presence and stalks past with indifference.",
             "He begs them for meat.",
             "He performs athletic leaps to entertain them."], 1,
            "The poem explicitly states that he walks along his cage 'ignoring visitors' as insignificant intrusions.")
    add_mcq(c21[0], c21[1], "Hard", 1, "What contrast is highlighted in the final stanza through the imagery of the stars?",
            ["The caged tiger's brilliant eyes staring into the brilliant night stars, contrasting eternal freedom with unnatural cage confinement.",
             "The stars predicting the tiger's imminent escape.",
             "The zoo lights outshining celestial constellations.",
             "The tiger fearing the nocturnal chill."], 0,
            "The final lines contrast the tiger's confined existence with the infinite, unattainable freedom of the brilliant stars above.")
    add_open(c21[0], c21[1], "Short Answer", "Medium", 2,
             "Explain the poetic device in 'velvet quiet' and 'quiet rage'.",
             "'Velvet quiet' uses metaphor to describe the tiger's soft, silent paw pads. 'Quiet rage' is an oxymoron juxtaposing stillness with intense volcanic fury.",
             "Award 1 mark for metaphor of soft footfalls and 1 mark for oxymoron capturing repressed fury.")
    add_open(c21[0], c21[1], "Short Answer", "Medium", 2,
             "How does the tiger terrorize the jungle village when living in his wild state?",
             "He snarls around houses at the jungle's edge, baring his white fangs and claws, asserting majestic dominance without unprovoked slaughter.",
             "Award 2 marks for describing snarling around village borders and displaying fangs and claws.")
    add_open(c21[0], c21[1], "Short Answer", "Medium", 3,
             "Discuss the ethical critique of zoological confinement presented by Leslie Norris in 'A Tiger in the Zoo'.",
             "Norris portrays captivity as a cruel deprivation of dignity and natural instinct. By locking a majestic apex predator behind concrete and iron, humanity reduces a symbol of raw wilderness to a pathetic, bored exhibit, highlighting the cruelty of wildlife exploitation.",
             "Award 1.5 marks for deprivation of natural instincts and 1.5 marks for ethical indictment of human exploitation.")

    # chap_eng_22: Poem: How to Tell Wild Animals (7)
    c22 = ("chap_eng_22", "Poem: How to Tell Wild Animals")
    add_mcq(c22[0], c22[1], "Medium", 1, "What humorous criterion does Carolyn Wells suggest for identifying the Asian Lion?",
            ["He politely offers you afternoon tea.",
             "A large and tawny beast roars at you so terrifyingly that you die of fright while being eaten.",
             "He purrs gently like a domestic tabby.",
             "He displays bright purple spots on his fur."], 1,
            "The humorous advice says that if a large and tawny beast roars at you as you are dying of fear, you know it is the Asian Lion.")
    add_mcq(c22[0], c22[1], "Easy", 1, "How can one recognize the noble Bengal Tiger according to the poem?",
            ["By his spotted golden hide",
             "By his black stripes on a yellow ground as he eats you without hesitation",
             "By his gentle barking cry",
             "By his long curving tusks"], 1,
            "The Bengal Tiger has black stripes on a yellow ground and eats you the moment you encounter him.")
    add_mcq(c22[0], c22[1], "Medium", 1, "What human-like behaviors distinguish hyenas from crocodiles in the poem?",
            ["Hyenas build stone nests while crocodiles burrow underground.",
             "Hyenas come with merry smiles, while crocodiles weep false tears.",
             "Hyenas roar with laughter while crocodiles sing lullabies.",
             "Hyenas dance in circles while crocodiles applaud."], 1,
            "The poem uses popular folklore: 'Hyenas come with merry smiles; / But if they weep they’re Crocodiles.'")
    add_mcq(c22[0], c22[1], "Hard", 1, "What poetic license does Carolyn Wells employ in the line: 'A novice might nonplus'?",
            ["She invents a brand new Latin idiom.",
             "She uses the passive concept 'be nonplussed' in an incorrect active form 'might nonplus' to maintain the rhyme with 'thus'.",
             "She spells English words backwards for comical effect.",
             "She omits all punctuation marks entirely."], 1,
            "Poetic license: grammatically, it should be 'might be nonplussed', but the poet uses 'might nonplus' to rhyme with 'thus'.")
    add_open(c22[0], c22[1], "Short Answer", "Medium", 2,
             "How does Carolyn Wells distinguish between the leopard's behavior and that of other big cats?",
             "She explains with witty humor that if a beast leaps on you repeatedly ('lept and lept again'), no amount of roaring in pain will help; it will only 'lep and lep again'.",
             "Award 2 marks for noting the repeated leaping and humorous intentional misspelling of 'lep'.")
    add_open(c22[0], c22[1], "Short Answer", "Medium", 2,
             "How does the poet describe the chameleon to show it is a true lizard?",
             "The chameleon is described as a small lizard-like creature with no ears and not a single wing; if there is nothing on the tree, that is where the camouflaged chameleon sits.",
             "Award 2 marks for citing physical traits (no ears, no wings) and camouflage capability.")
    add_open(c22[0], c22[1], "Short Answer", "Medium", 3,
             "What role does humor play in transforming terrifying beasts of prey in 'How to Tell Wild Animals'?",
             "The poet defuses mortal terror by treating fatal attacks as casual identification tests. The irony of learning an animal's identity precisely when it is devouring or crushing you turns lethal wildlife encounters into playful, lighthearted comedy.",
             "Award 1.5 marks for treating fatal encounters as comic diagnostic tests and 1.5 marks for playful poetic tone.")

    # chap_eng_23: Poem: The Ball Poem (7)
    c23 = ("chap_eng_23", "Poem: The Ball Poem")
    add_mcq(c23[0], c23[1], "Medium", 1, "What does the lost ball fundamentally symbolize in John Berryman's poem?",
            ["A worthless rubber toy easily replaced with pocket money",
             "The boy's carefree childhood innocence and cherished early memories",
             "An expensive heirloom passed down by ancestors",
             "The boy's athletic aspirations"], 1,
            "The ball symbolizes the precious, irreplaceable innocence and memories of childhood that vanish forever.")
    add_mcq(c23[0], c23[1], "Medium", 1, "Why does the poet firmly resolve NOT to intrude on the weeping boy with money or replacement toys?",
            ["He was penniless and could not afford a dime.",
             "He understands that money is merely external; buying another ball cannot replace the emotional bond or teach the boy to confront loss.",
             "He felt the boy was spoiled and needed harsh punishment.",
             "The harbor was too dangerous to retrieve the ball."], 1,
            "Berryman observes that a dime is worthless here because money is external; the boy must independently experience and learn the epistemology of loss.")
    add_mcq(c23[0], c23[1], "Hard", 1, "What is meant by the phrase 'the epistemology of loss' in the poem?",
            ["The scientific study of ball manufacturing",
             "The psychological understanding of what it means to lose something precious and how to endure that grief",
             "The legal rules governing municipal lost-and-found property",
             "A religious ritual performed beside harbors"], 1,
            "Epistemology refers to the nature of knowledge; here it denotes learning the reality, pain, and acceptance of loss as part of human life.")
    add_mcq(c23[0], c23[1], "Easy", 1, "Where did the ball go when it bounced down the street?",
            ["Under a passing carriage", "Merrily bouncing into the harbor water", "Down a deep drain pipe", "Into a neighboring garden"], 1,
            "The poem describes the ball bouncing merrily down the street and then into the harbor water.")
    add_open(c23[0], c23[1], "Short Answer", "Medium", 2,
             "How does the boy's body react to the shock of losing his ball in the harbor?",
             "He stands rigid, trembling, staring down into the dark harbor water where his ball vanished, overwhelmed by grief as his childhood memories sink with it.",
             "Award 2 marks for citing physical rigidity, trembling, and staring into the harbor.")
    add_open(c23[0], c23[1], "Short Answer", "Medium", 2,
             "Explain the significance of the statement: 'Money is external.'",
             "Money can purchase material replacements, but it cannot repurchase lost innocence, cherished memories, or emotional attachments; the pain of loss must be borne spiritually.",
             "Award 2 marks for contrasting superficial material replacement with irreplaceable emotional value.")
    add_open(c23[0], c23[1], "Short Answer", "Medium", 3,
             "How does 'The Ball Poem' serve as a metaphor for the transition into adulthood?",
             "Losing the ball represents the child's first confrontation with human vulnerability. In a world of possessions, everyone must learn to lose people and things they love and still stand up, marking the painful threshold from naive childhood to mature adulthood.",
             "Award 1.5 marks for loss as the universal condition of growing up and 1.5 marks for resilience/standing up after grief.")

    # chap_eng_24: Poem: Amanda! (7)
    c24 = ("chap_eng_24", "Poem: Amanda!")
    add_mcq(c24[0], c24[1], "Medium", 1, "Why does Robin Klein place Amanda's daydreams inside parentheses throughout the poem?",
            ["They represent notes added by a schoolteacher.",
             "They represent Amanda's private, silent inner sanctuary shielded from her mother's ceaseless nagging.",
             "They were written in a foreign language.",
             "They represent dialogue spoken aloud to her pets."], 1,
            "The parentheses visually separate Amanda's rich, quiet imaginary retreat from the harsh external nagging of her adult caregiver.")
    add_mcq(c24[0], c24[1], "Easy", 1, "What does Amanda imagine herself to be in her sea fantasy?",
            ["A fierce pirate captain",
             "A solitary mermaid drifting blissfully in an emerald sea",
             "A deep-sea diver searching for treasure",
             "A dolphin leaping over waves"], 1,
            "Amanda envisions herself as the sole inhabitant of an emerald sea, a languid mermaid drifting blissfully.")
    add_mcq(c24[0], c24[1], "Medium", 1, "Why does Amanda paradoxically wish to be an orphan wandering the street?",
            ["She wants to beg for money.",
             "She craves complete silence and the freedom to trace patterns in the soft dust with bare feet without adult interruption.",
             "She hates her house furnishings.",
             "Her parents had disciplined her physically."], 1,
            "To Amanda, the silence of an orphan is golden and freedom is sweet, contrasting with constant nagging at home.")
    add_mcq(c24[0], c24[1], "Hard", 1, "In her Rapunzel fantasy, what vow does Amanda make regarding her hair?",
            ["She will dye her hair golden.",
             "She will never let down her bright hair, preserving her quiet solitude in the tranquil tower.",
             "She will cut off her hair to weave a rope ladder.",
             "She will allow a handsome prince to climb up."], 1,
            "Unlike the fairytale Rapunzel who let her hair down for rescue, Amanda vows never to let her hair down, treasuring tranquil isolation.")
    add_open(c24[0], c24[1], "Short Answer", "Medium", 2,
             "List three instructions or reprimands directed at Amanda by her mother in the poem.",
             "Biting her nails, hunching her shoulders, not finishing homework, not tidying her room, eating chocolate that causes acne, and sulking.",
             "Award 2 marks for mentioning any three distinct nagging directives.")
    add_open(c24[0], c24[1], "Short Answer", "Medium", 2,
             "Why is Amanda warned against eating chocolate?",
             "Her mother reprimands her that eating chocolates will cause acne breakouts on her face, prioritizing cosmetic appearance over Amanda's preferences.",
             "Award 2 marks for mentioning acne and superficial aesthetic policing.")
    add_open(c24[0], c24[1], "Short Answer", "Medium", 3,
             "How does 'Amanda!' capture the universal tension between parental control and adolescent yearning for autonomy?",
             "The poem juxtaposes rigid adult demands for societal conformity (posture, cleanliness, obedience) with an adolescent's desperate need for psychological space. Amanda retreats into fantasy (mermaid, orphan, Rapunzel) to escape emotional claustrophobia.",
             "Award 1.5 marks for parental over-regulation and 1.5 marks for adolescent psychological escapism.")

    # chap_eng_25: Poem: The Trees (7)
    c25 = ("chap_eng_25", "Poem: The Trees")
    add_mcq(c25[0], c25[1], "Medium", 1, "What unnatural condition characterizes the trees at the beginning of Adrienne Rich's poem?",
            ["They are blossoming with golden apples.",
             "They are confined indoors inside a domestic house rather than flourishing in the wild forest.",
             "They have been uprooted by a hurricane.",
             "They are artificial plastic decorations."], 1,
            "The trees have been imprisoned indoors as decorative domestic plants, leaving the forest empty of birds and insects.")
    add_mcq(c25[0], c25[1], "Medium", 1, "What struggle occurs all night inside the house as the trees prepare to escape?",
            ["Roots work to disengage from veranda floor cracks, leaves strain toward glass, and twigs stiffen with exertion.",
             "Insects chew through the wooden floorboards.",
             "Wind blows open the front doors.",
             "The poet chops down the walls with an axe."], 0,
            "The roots struggle all night to free themselves from cracks, small twigs stiffen, and long boughs move like newly discharged patients.")
    add_mcq(c25[0], c25[1], "Hard", 1, "What deeper feminist allegory is embedded within 'The Trees'?",
            ["The trees represent economic trade unions.",
             "The liberation of the trees from indoor confinement mirrors women breaking free from patriarchal domestic entrapment into public life.",
             "The poem promotes commercial forestry plantations.",
             "The trees represent European architectural styles."], 1,
            "Rich uses the trees breaking out of domestic interiors as an allegory for women emancipating themselves from domestic confinement.")
    add_mcq(c25[0], c25[1], "Easy", 1, "To what does the poet compare the moving branches in a famous simile?",
            ["To frightened school children",
             "To newly discharged patients, half-dazed, moving toward hospital clinic doors",
             "To marathon runners crossing the finish line",
             "To birds taking flight at dawn"], 1,
            "Rich uses the simile: 'like newly discharged patients / half-dazed, moving / to the clinic doors'.")
    add_open(c25[0], c25[1], "Short Answer", "Medium", 2,
             "Describe the ecological emptiness of the forest before the return of the trees.",
             "The forest was barren: no bird could sit on branches, no insect could hide, and no sun could bury its feet in cool shadow.",
             "Award 2 marks for mentioning the absence of birds, insects, and shadows.")
    add_open(c25[0], c25[1], "Short Answer", "Medium", 2,
             "How does the moon change its appearance when the tall oak tree reclaims the night sky?",
             "The full moon, which shone unbroken in the sky, appears shattered like a mirror into fragments caught in the crown of the tallest oak tree.",
             "Award 2 marks for the shattered mirror simile and the oak's crown crowning the night sky.")
    add_open(c25[0], c25[1], "Short Answer", "Medium", 3,
             "Why does the poet write that her letters 'scarcely mention the departure of the forest from the house'?",
             "The silent revolution of emancipation is so monumental and profound that conventional everyday social correspondence cannot encompass it; great historical transformations occur beneath polite surface domesticity.",
             "Award 1.5 marks for the inadequacy of formal social letters and 1.5 marks for the quiet, unstoppable momentum of liberation.")

    # chap_eng_26: Poem: Fog (7)
    c26 = ("chap_eng_26", "Poem: Fog")
    add_mcq(c26[0], c26[1], "Easy", 1, "What creature does Carl Sandburg compare the fog to in his celebrated miniature poem?",
            ["A silent hound", "A little cat", "A gentle dove", "A crawling lizard"], 1,
            "Sandburg opens with the famous extended metaphor: 'The fog comes / on little cat feet.'")
    add_mcq(c26[0], c26[1], "Medium", 1, "How does the fog observe the harbor and the city?",
            ["With loud angry thunder",
             "Sitting on silent haunches, looking over harbor and city, and then quietly moving on",
             "By blowing debris across the streets",
             "By pouring freezing hail onto ships"], 1,
            "The fog sits looking over harbor and city on silent haunches before quietly moving away.")
    add_mcq(c26[0], c26[1], "Hard", 1, "What poetic form and structure characterizes Carl Sandburg's 'Fog'?",
            ["A strict fourteen-line Italian sonnet with heroic couplets",
             "A concise six-line free-verse poem built around a single extended metaphor",
             "A traditional rhyming limerick",
             "A medieval narrative ballad with refrain"], 1,
            "The poem consists of six short lines of unrhymed free verse focused on a single unified extended metaphor.")
    add_mcq(c26[0], c26[1], "Medium", 1, "Which shared characteristic unites the fog and a cat in Sandburg's imagery?",
            ["Noisy aggression", "Silent stealth, softness of movement, and quiet sudden departure", "Bright predatory eyes", "Destructive power"], 1,
            "Both cat and fog arrive silently, sit quietly observant without causing disturbance, and vanish mysteriously.")
    add_open(c26[0], c26[1], "Short Answer", "Medium", 2,
             "Identify and explain the central figure of speech in Sandburg's 'Fog'.",
             "The central figure of speech is an extended metaphor comparing the weather phenomenon of fog to a cat arriving on little feet and sitting on silent haunches.",
             "Award 1 mark for identifying extended metaphor and 1 mark for explaining the cat-like attributes.")
    add_open(c26[0], c26[1], "Short Answer", "Medium", 2,
             "What visual impression does the phrase 'on silent haunches' create for the reader?",
             "It creates a vivid visual image of a cat crouching peacefully with folded hind legs, capturing the stillness of low-lying fog hovering over the harbor.",
             "Award 2 marks for explaining the crouching feline posture representing motionless hovering fog.")
    add_open(c26[0], c26[1], "Short Answer", "Medium", 3,
             "How does Sandburg's brevity in 'Fog' achieve powerful aesthetic impact?",
             "In just six lines and twenty-one words, Sandburg eschews elaborate description, capturing the mysterious essence, quiet stealth, and transitory nature of weather through a single unforgettable visual analogy.",
             "Award 1.5 marks for concise economy of language and 1.5 marks for sharp poetic imagery.")

    # chap_eng_27: Poem: The Tale of Custard the Dragon (7)
    c27 = ("chap_eng_27", "Poem: The Tale of Custard the Dragon")
    add_mcq(c27[0], c27[1], "Easy", 1, "What were the names of Belinda's four household pets in the ballad?",
            ["Ink the kitten, Blink the mouse, Mustard the dog, and Custard the dragon",
             "Rover, Whiskers, Fluffy, and Fang",
             "Tom, Jerry, Spike, and Tyke",
             "Spot, Stripes, Shadow, and Blaze"], 0,
            "Belinda lived with Ink (black kitten), Blink (gray mouse), Mustard (yellow dog), and Custard (cowardly dragon).")
    add_mcq(c27[0], c27[1], "Medium", 1, "Why did Belinda and her pets mockingly nickname the dragon 'Percival'?",
            ["Because he was a heroic knight in medieval legends",
             "Because unlike the mythical brave knight Percival, Custard was timid and cried for a nice safe cage",
             "Because he wore shiny armor",
             "Because he spoke with a royal accent"], 1,
            "They ironically nicknamed him Percival to mock his lack of chivalric bravery and constant whimpering for a safe cage.")
    add_mcq(c27[0], c27[1], "Medium", 1, "How did Belinda and her boastful pets react when an armed pirate broke into the house?",
            ["They formed a battle line and fought together bravely.",
             "Belinda paled and cried for help, Mustard fled yelping, Ink fled to the basement, and Blink escaped into his mouse hole.",
             "Mustard attacked the pirate while Blink disarmed him.",
             "They offered the pirate their treasure chest."], 1,
            "The boastful pets panicked immediately: Mustard fled yelping, Ink trickled down to the household bottom, and Blink dashed into his hole.")
    add_mcq(c27[0], c27[1], "Hard", 1, "What poetic genre does Ogden Nash utilize in 'The Tale of Custard the Dragon'?",
            ["Tragic heroic epic",
             "Mock-heroic narrative ballad utilizing playful rhyming and whimsical humor",
             "Pastoral elegy",
             "Spenserian stanza sonnet"], 1,
            "The poem is a mock-heroic ballad parodying traditional bravery tales with whimsical rhymes (e.g., 'realio, trulio').")
    add_open(c27[0], c27[1], "Short Answer", "Medium", 2,
             "Describe Custard the dragon's formidable physical appearance as detailed in the opening stanzas.",
             "Custard had big sharp teeth, spikes on top of him and scales underneath, a mouth like a fireplace, a chimney for a nose, and daggers on his toes.",
             "Award 2 marks for spikes, scales, fireplace mouth, chimney nose, and dagger toes.")
    add_open(c27[0], c27[1], "Short Answer", "Medium", 2,
             "How did Custard vanquish the pirate when all the other pets abandoned Belinda?",
             "Custard jumped up snorting like an engine, clashed his tail like irons in a dungeon, charged the pirate like a robin at a worm, and swallowed him whole.",
             "Award 2 marks for engine snorting, dungeon tail clashing, and swallowing the pirate whole.")
    add_open(c27[0], c27[1], "Short Answer", "Medium", 3,
             "How does the aftermath of the pirate encounter satirize human boasting and false bravado?",
             "Immediately after Custard saves their lives, Mustard, Ink, and Blink make excuses claiming they would have been twice as brave if not flustered. Modest Custard agrees that everyone is braver than him, exposing how hollow braggarts rationalize cowardice while true heroes remain humble.",
             "Award 1.5 marks for pets making empty excuses and 1.5 marks for Custard's genuine humility contrasting with shallow bravado.")

    # chap_eng_28: Poem: For Anne Gregory (7)
    c28 = ("chap_eng_28", "Poem: For Anne Gregory")
    add_mcq(c28[0], c28[1], "Medium", 1, "What physical feature of Anne Gregory causes young men to fall into despair?",
            ["Her sapphire blue eyes",
             "Her magnificent honey-colored hair falling over her ears like ramparts",
             "Her radiant singing voice",
             "Her tall athletic stature"], 1,
            "The speaker notes that young men are thrown into despair by those 'great honey-coloured / Ramparts at your ear'.")
    add_mcq(c28[0], c28[1], "Easy", 1, "How does Anne Gregory propose to test whether a lover truly loves her inner self?",
            ["By taking a vow of silence",
             "By dyeing her hair brown, black, or carrot so men may love her for herself alone and not her yellow hair",
             "By giving away all her wealth to charity",
             "By wearing a nun's habit permanently"], 1,
            "Anne asserts she can change her hair color with dye so that young men in despair love her for herself alone, not her yellow hair.")
    add_mcq(c28[0], c28[1], "Hard", 1, "What did an old religious man declare he discovered in a text the previous night?",
            ["That angels possess golden locks of hair",
             "That only God can love a human being for themselves alone, whereas mortals are invariably swayed by external physical beauty",
             "That changing one's hair color is a cardinal sin",
             "That beauty fades after twenty winters"], 1,
            "The old religious man found a text declaring that 'only God, my dear, / Could love you for yourself alone / And not your yellow hair.'")
    add_mcq(c28[0], c28[1], "Medium", 1, "What metaphor is created by the word 'ramparts' in the poem?",
            ["Fortress walls protecting a castle, comparing her voluminous hair framing her face to protective fortifications",
             "Steep river embankments overflowing with spring water",
             "Towering city ramparts illuminated by torches",
             "Military barricades during a siege"], 0,
            "Ramparts metaphorically depict her thick locks of hair framing her ears, shielding and concealing the inner person within.")
    add_open(c28[0], c28[1], "Short Answer", "Medium", 2,
             "What fundamental philosophical debate is staged between the two speakers in 'For Anne Gregory'?",
             "The debate centers on whether human love can ever be genuinely pure and directed at the spiritual inner soul, or whether mortals are inescapably ensnared by superficial physical appearance.",
             "Award 2 marks for contrasting inner spiritual worth with superficial physical allure.")
    add_open(c28[0], c28[1], "Short Answer", "Medium", 2,
             "Why does the poet claim that unconditional love is a divine attribute rather than a human capacity?",
             "Humans are visually driven creatures inherently influenced by outward aesthetics like golden hair. Divine love alone penetrates past physical appearances to cherish the soul unconditionally.",
             "Award 2 marks for contrasting human aesthetic bias with unconditional divine appreciation of the soul.")
    add_open(c28[0], c28[1], "Short Answer", "Medium", 3,
             "Discuss the significance of Anne Gregory's assertion: 'that young men in despair / May love me for myself alone'.",
             "Anne expresses the universal longing to be valued for one's intellect, character, and humanity rather than treated as an aesthetic trophy. Her willingness to dye her hair carrot or black symbolizes her rejection of objectification.",
             "Award 1.5 marks for longing for authentic recognition beyond cosmetics and 1.5 marks for rejecting superficial objectification.")
