# Generator for Footprints Without Feet items (63 questions)
import json, sys, os

def build_footprints_items(add_mcq, add_open):
    # chap_eng_29: A Triumph of Surgery (7)
    c29 = ("chap_eng_29", "Footprints: A Triumph of Surgery")
    add_mcq(c29[0], c29[1], "Easy", 1, "What was the fundamental cause of Tricki's severe illness in 'A Triumph of Surgery'?",
            ["A bacterial infection from contaminated street water",
             "Mrs. Pumphrey's excessive overfeeding with rich foods and lack of physical exercise",
             "A genetic bone defect common in Pekinese dogs",
             "Accidental poisoning from garden fertilizers"], 1,
            "Dr. Herriot identified Tricki's only fault as greed; Mrs. Pumphrey indulged him with malt, cod-liver oil, and chocolates without exercise.")
    add_mcq(c29[0], c29[1], "Medium", 1, "What medical treatment did Dr. Herriot prescribe for Tricki during his initial days at the surgery?",
            ["Complex abdominal surgery under general anesthesia",
             "Plentiful water, strict fasting for two days, and no medicinal drugs",
             "Daily vitamin injections and expensive imported tonics",
             "Bed rest inside an oxygen chamber"], 1,
            "Dr. Herriot administered no medicine; he simply kept Tricki on a strict water diet for two days, letting natural hunger return.")
    add_mcq(c29[0], c29[1], "Hard", 1, "Why did Dr. Herriot feel a strong temptation to keep Tricki as a permanent boarder at the surgery?",
            ["He had fallen deeply in love with the little dog.",
             "Mrs. Pumphrey sent daily baskets of fresh eggs, bottles of wine, and brandy meant for Tricki, which the doctor and his staff enjoyed.",
             "He wanted to charge exorbitant boarding fees indefinitely.",
             "He feared Tricki would attack other neighborhood pets."], 1,
            "Mrs. Pumphrey's lavish food supplies (fresh eggs, wine, and brandy) created a luxurious daily feast for Herriot and his partners.")
    add_mcq(c29[0], c29[1], "Medium", 1, "Why did Mrs. Pumphrey exclaim in tears that Tricki's recovery was 'a triumph of surgery'?",
            ["She saw complex surgical scars on Tricki's belly.",
             "In her wealthy ignorance, she attributed his cure to miraculous surgical science rather than simple sensible diet and exercise.",
             "Dr. Herriot handed her an enormous medical hospital bill.",
             "Tricki had undergone blood transfusions."], 1,
            "Unaware that Tricki had simply been dieted and exercised among other dogs, she grandly proclaimed it a triumph of surgery.")
    add_open(c29[0], c29[1], "Short Answer", "Medium", 2,
             "How did the pack of household dogs at Dr. Herriot's clinic initially react to Tricki's arrival?",
             "They sniffed round the motionless, dull-eyed little bundle on the floor for a few seconds, decided he was an uninteresting object, and ignored him.",
             "Award 2 marks for describing them sniffing him and dismissing him as an uninteresting object.")
    add_open(c29[0], c29[1], "Short Answer", "Medium", 2,
             "How did physical socialization transform Tricki during the second week of his stay?",
             "He became an accepted member of the pack, competing for food, hunting rats in the old hen-house at night, and regaining lean, hard muscle.",
             "Award 2 marks for pack integration, active food scuffles, rat hunting, and muscular recovery.")
    add_open(c29[0], c29[1], "Short Answer", "Medium", 3,
             "Evaluate Mrs. Pumphrey's character. Is she a cruel owner or an over-indulgent guardian?",
             "Mrs. Pumphrey is deeply affectionate but foolishly over-indulgent. Her pampering borders on emotional negligence, mistaking gluttony for love. She treats Tricki as a human child with luxurious treats, blinding her to the medical harm of obesity until Herriot intervenes.",
             "Award 1.5 marks for affectionate over-indulgence and 1.5 marks for lack of practical restraint leading to physical harm.")

    # chap_eng_30: The Thief’s Story (7)
    c30 = ("chap_eng_30", "Footprints: The Thief’s Story")
    add_mcq(c30[0], c30[1], "Easy", 1, "Why did the young narrator adopt a new false name every month?",
            ["He enjoyed role-playing as famous historical figures.",
             "To stay ahead of the police and his previous employers whom he had robbed.",
             "His original birth name was unpronounceable.",
             "It was an ancient superstition of pickpockets."], 1,
            "Hari Singh took a new name every month to evade police detection and former victims.")
    add_mcq(c30[0], c30[1], "Medium", 1, "What distinguished Anil from Hari Singh's previous employers?",
            ["Anil was exceptionally wealthy and guarded his safe with armed watchmen.",
             "Anil was easygoing, kind, simple, and placed complete, unreserved trust in Hari Singh without checking his spending.",
             "Anil paid him a fixed monthly salary of five thousand rupees.",
             "Anil forced him to attend a formal boarding school."], 1,
            "Anil's easygoing, careless, and completely trusting disposition disarmed Hari Singh; he even gave him the key to the door.")
    add_mcq(c30[0], c30[1], "Medium", 1, "What stopped Hari Singh from boarding the 10:30 Lucknow Express after stealing Anil's 600 rupees?",
            ["The railway police checked tickets at the boarding gate.",
             "His conscience awoke; he realized that losing Anil's trust and the chance to become an educated, respected man was far costlier than money.",
             "He dropped the money bundle on the railway platform tracks.",
             "The train was delayed by heavy flooding."], 1,
            "His inner conscience and longing for education stopped him; stealing was easy, but learning to read and write was the only path to genuine respect.")
    add_mcq(c30[0], c30[1], "Hard", 1, "How did Hari Singh know that Anil was fully aware of the theft the following morning?",
            ["Anil reported the incident to the local police.",
             "Anil handed him a fifty-rupee note that was still damp from the previous night's torrential rain, yet said nothing.",
             "Anil deducted the stolen amount from his wages.",
             "Anil locked the kitchen cupboard."], 1,
            "Anil gave him a fifty-rupee note still wet from the rain; by maintaining calm silence, Anil gave Hari a second chance through silent forgiveness.")
    add_open(c30[0], c30[1], "Short Answer", "Medium", 2,
             "Why did Hari Singh find it difficult to rob a careless man like Anil?",
             "He observed that it is easy to rob a greedy man because he can afford it, but robbing a careless man who doesn't even notice the loss takes all the pleasure out of the work.",
             "Award 2 marks for contrasting the ease of robbing the greedy with the lack of satisfaction in robbing the trustingly careless.")
    add_open(c30[0], c30[1], "Short Answer", "Medium", 2,
             "What did Anil promise to teach Hari Singh besides cooking?",
             "Anil promised to teach Hari to write his name, compose complete sentences, and calculate numbers.",
             "Award 2 marks for writing complete sentences and adding numbers.")
    add_open(c30[0], c30[1], "Short Answer", "Medium", 3,
             "How does 'The Thief’s Story' demonstrate that compassion and trust reform criminals better than penal punishment?",
             "Anil never locked his room, gave Hari the key, and taught him to read. Even upon discovering the wet stolen notes, Anil did not rebuke him or call the police. His silent, gracious forgiveness touched Hari's conscience, permanently redeeming him from a life of petty theft.",
             "Award 1.5 marks for Anil's unconditional trust/forgiveness and 1.5 marks for inner moral reform over punitive coercion.")

    # chap_eng_31: The Midnight Visitor (7)
    c31 = ("chap_eng_31", "Footprints: The Midnight Visitor")
    add_mcq(c31[0], c31[1], "Easy", 1, "Why was the young writer Fowler initially disappointed upon meeting the secret agent Ausable?",
            ["Ausable was imprisoned in a military stockade.",
             "Ausable was remarkably fat, sloppy, spoke with an American drawl, and lived in a dingy room in a gloomy French hotel.",
             "Ausable refused to speak to him in English.",
             "Ausable had forgotten Fowler's interview appointment."], 1,
            "Fowler expected a romantic, athletic spy surrounded by guns and glamor, but met an overweight, ordinary-looking man in a run-down hotel.")
    add_mcq(c31[0], c31[1], "Medium", 1, "What critical document were Ausable and Max both awaiting in the hotel room?",
            ["A secret military treaty between European empires",
             "An important secret report concerning certain new missiles that might change the course of history",
             "A confidential list of double agents in Berlin",
             "A ransom note from international terrorists"], 1,
            "They were awaiting a vital intelligence report on new missiles that several men and women had risked their lives to secure.")
    add_mcq(c31[0], c31[1], "Hard", 1, "How did Ausable trick the armed intruder Max into jumping out the window to his death?",
            ["By overpowering him with martial arts",
             "By calmly fabricating a convincing story about an imaginary balcony beneath the window and claiming the knock at the door was the police",
             "By blinding him with a camera flashlight",
             "By offering him poisoned wine"], 1,
            "Ausable invented a non-existent balcony and convinced Max that the waiter's knock was the police, prompting Max to leap to his death.")
    add_mcq(c31[0], c31[1], "Medium", 1, "Who was actually knocking at the hotel room door when Max panicked?",
            ["The French secret police force",
             "Henry, the hotel waiter, delivering the bottle of wine and two glasses Ausable had ordered",
             "The hotel manager demanding room rent",
             "Fowler's editor from London"], 1,
            "The knock was simply Henry the waiter bringing the tray, bottle, and two glasses Ausable had ordered upon arrival.")
    add_open(c31[0], c31[1], "Short Answer", "Medium", 2,
             "How did Ausable describe the non-existent balcony to make it sound completely plausible to Max?",
             "He complained that it was the second time that month someone had entered his room through that nuisance of a balcony belonging to the next apartment, venting convincing irritation at hotel management.",
             "Award 2 marks for feigned irritation at hotel management and linking it to the adjoining apartment.")
    add_open(c31[0], c31[1], "Short Answer", "Medium", 2,
             "Contrast Ausable's physical appearance with his mental agility.",
             "Physically, Ausable was obese, wheezy, and sluggish, defying cinematic spy stereotypes. Mentally, he was lightning-fast, ultra-cool under gunpoint, and a master psychologist capable of fabricating lethal deceptions on the spot.",
             "Award 1 mark for sluggish physical appearance and 1 mark for acute psychological sharpness.")
    add_open(c31[0], c31[1], "Short Answer", "Medium", 3,
             "What lesson does Fowler learn about appearances and reality through his encounter with Ausable?",
             "Fowler learns that superficial romantic expectations of espionage (glamor, trench coats, physical heroics) are deceptive. True power lies in intellect, psychological composure, and the ability to outwit armed adversaries through calm mental superiority.",
             "Award 1.5 marks for dispelling cinematic spy myths and 1.5 marks for intellectual mastery over brute armed force.")

    # chap_eng_32: A Question of Trust (7)
    c32 = ("chap_eng_32", "Footprints: A Question of Trust")
    add_mcq(c32[0], c32[1], "Easy", 1, "What unusual hobby drove Horace Danby to commit one meticulously planned burglary every year?",
            ["Collecting antique firearms and swords",
             "Buying rare, expensive, and collector-edition books through a private agent",
             "Funding international gambling holidays",
             "Donating anonymously to village orphanages"], 1,
            "Horace loved rare and expensive books; he robbed one safe every year to acquire enough funds to buy them secretly.")
    add_mcq(c32[0], c32[1], "Medium", 1, "What medical affliction afflicted Horace during his burglary at Shotover Grange?",
            ["Sudden asthmatic fainting spells",
             "Hay fever triggered by the scent of fresh flowers in the drawing room, causing him to sneeze repeatedly",
             "Arthritis in his fingers preventing safe-cracking",
             "Temporary night blindness"], 1,
            "Horace suffered from hay fever, and a bowl of flowers on the hall table provoked violent sneezing fits that alerted the dog and intruder.")
    add_mcq(c32[0], c32[1], "Hard", 1, "How did the clever young woman in red outsmart Horace Danby?",
            ["She called the police immediately with a concealed panic button.",
             "She posed as the mistress of the house, tricked him into opening the safe without gloves by claiming she forgot the combination, and let him walk away.",
             "She offered to buy all his stolen tools.",
             "She locked him inside the wine cellar."], 1,
            "The lady in red posed convincingly as the lady of the house, coaxing him to crack her safe without gloves to retrieve her jewels for a party.")
    add_mcq(c32[0], c32[1], "Medium", 1, "Why does Horace Danby get furious whenever someone mentions 'honor among thieves' in prison?",
            ["Because he was cheated by his locksmith apprentices.",
             "Because he was outwitted, framed, and sent to prison by a fellow thief who posed as an aristocratic homeowner.",
             "Because the prison library banned crime novels.",
             "Because the judge refused his bail petition."], 1,
            "Horace gets angry because a fellow professional thief deceived him using false solidarity, destroying the romantic myth of honor among thieves.")
    add_open(c32[0], c32[1], "Short Answer", "Medium", 2,
             "How did Horace Danby prepare for the robbery at Shotover Grange over the course of two weeks?",
             "He studied the house plan, rooms, electrical wiring, paths, and garden. He ascertained that the servants were at the movies and learned the house dog's name (Sherry).",
             "Award 2 marks for researching floor plans, servants' cinema schedule, and pacifying the dog.")
    add_open(c32[0], c32[1], "Short Answer", "Medium", 2,
             "What fatal mistake did Horace commit that enabled Scotland Yard to arrest him within two days?",
             "He took off his gloves while lighting the lady's cigarette and opened the safe bare-handed, leaving clear fingerprints all over the room.",
             "Award 2 marks for removing gloves to light her cigarette and leaving fingerprints on the safe.")
    add_open(c32[0], c32[1], "Short Answer", "Medium", 3,
             "Analyze the dramatic irony in the conversation between Horace Danby and the lady in red.",
             "Horace believes he is negotiating his freedom with the aristocratic mistress of Shotover Grange, promising never to steal again. The reader later discovers she was an audacious rival burglar using Horace's safe-cracking skills to steal the jewels without leaving a single fingerprint of her own.",
             "Award 1.5 marks for Horace's mistaken belief in her identity and 1.5 marks for the lady's cold exploitation of his vulnerability.")

    # chap_eng_33: Footprints Without Feet (7)
    c33 = ("chap_eng_33", "Footprints: Footprints Without Feet")
    add_mcq(c33[0], c33[1], "Easy", 1, "What medical discovery had Griffin the brilliant scientist achieved?",
            ["A vaccine against cholera and plague",
             "Rare pharmaceutical drugs that swallowed together rendered the human body as transparent as a sheet of glass",
             "A formula for synthetic diamonds",
             "A serum to read human thoughts"], 1,
            "Griffin discovered rare chemicals that, when swallowed, made his body completely transparent while remaining physically solid.")
    add_mcq(c33[0], c33[1], "Medium", 1, "Why did Griffin become a homeless, naked wanderer in the freezing London winter?",
            ["He was evicted by the courts for non-payment of rent.",
             "In revenge against his landlord who disliked him, he set fire to the house and had to strip off all his clothes to become invisible and escape.",
             "His laboratory exploded during an experiment.",
             "Robbers stole all his clothing and money."], 1,
            "Griffin torched his landlord's house in spite and was forced to remove all clothing to remain unseen while fleeing into the London frost.")
    add_mcq(c33[0], c33[1], "Medium", 1, "What items did Griffin steal from the theatrical goods store in Drury Lane to disguise his invisible face?",
            ["A medieval knight's helmet and chain mail",
             "Bandages round his forehead, dark spectacles, a false nose, huge side-whiskers, and a wide-brimmed hat",
             "A clown mask and colorful wig",
             "A full theatrical velvet cape with a golden walking stick"], 1,
            "To give his empty head a visible shape, he donned bandages, dark glasses, a false nose, bushy whiskers, and a large hat.")
    add_mcq(c33[0], c33[1], "Hard", 1, "Why did Mrs. Hall suspect her eccentric tenant of being connected to dark witchcraft or spirits?",
            ["Strange green lights shone from his fireplace.",
             "Her bedroom furniture came alive; the chair rose up, charged at her, and pushed both her and her husband out of the room, slamming the door.",
             "The clergyman found Latin incantations on the floor.",
             "Griffin levitated across the village tavern."], 1,
            "The bedroom chair sprang into the air, charged at Mrs. Hall, and propelled the terrified couple out of the room, leading her to fear witchcraft.")
    add_open(c33[0], c33[1], "Short Answer", "Medium", 2,
             "How did Griffin take shelter and warm himself in the London department store after dark?",
             "He broke open boxes, dressed in warm tweed trousers and an overcoat, feasted on cold meat and coffee from the restaurant, and slept on a pile of quilts.",
             "Award 2 marks for breaking into clothing boxes, eating in the restaurant, and sleeping on quilts.")
    add_open(c33[0], c33[1], "Short Answer", "Medium", 2,
             "Describe Constable Jaffers's bizarre encounter when attempting to arrest Griffin at the Iping inn.",
             "Jaffers found himself tasked with arresting a man without a head. When Griffin began peeling off bandages and garments, Jaffers struggled with an invisible entity landing blows from thin air until knocked unconscious.",
             "Award 2 marks for the headless arrest dilemma and fighting invisible blows from thin air.")
    add_open(c33[0], c33[1], "Short Answer", "Medium", 3,
             "Why is Griffin characterized as a 'lawless scientist' rather than a benefactor of mankind?",
             "Griffin possessed intellectual brilliance but lacked moral conscience. Instead of using his medical discovery to heal or advance humanity, he used it for arson, burglary, assault, petty theft, and terrorizing innocent citizens.",
             "Award 1.5 marks for intellectual genius without moral empathy and 1.5 marks for criminal misuse (arson, theft, violence).")

    # chap_eng_34: The Making of a Scientist (7)
    c34 = ("chap_eng_34", "Footprints: The Making of a Scientist")
    add_mcq(c34[0], c34[1], "Easy", 1, "What primary childhood collection first sparked Richard Ebright's lifelong passion for natural science?",
            ["Fossils and rare postage stamps",
             "Collecting butterflies in his hometown of Reading, Pennsylvania",
             "River pebbles and meteor fragments",
             "Pressed exotic flowers"], 1,
            "By second grade, Ebright had collected all twenty-five species of butterflies found around his hometown.")
    add_mcq(c34[0], c34[1], "Medium", 1, "Which book gifted by his mother opened the vast world of international science to Ebright?",
            ["'The Origin of Species' by Charles Darwin",
             "'The Travels of Monarch X' by Dr. Fredrick A. Urquhart",
             "'A Brief History of Time'",
             "'The Insect World' by Fabre"], 1,
            "His mother bought him 'The Travels of Monarch X', which invited readers to tag monarch butterflies for Dr. Urquhart's migration research.")
    add_mcq(c34[0], c34[1], "Hard", 1, "What vital discovery did Ebright and his roommate make regarding the tiny gold spots on a monarch pupa?",
            ["The spots were merely decorative camouflage against birds.",
             "The spots produced a vital hormone necessary for the butterfly's full development into adulthood.",
             "The spots stored solar thermal energy for winter.",
             "The spots emitted ultrasonic sounds to deter predators."], 1,
            "They proved the twelve gold spots were not ornamental; they secreted a hormone crucial for the butterfly's complete metamorphosis.")
    add_mcq(c34[0], c34[1], "Medium", 1, "According to his mentor Mr. Weiherer, what winning formula defined Ebright's character?",
            ["Arrogance, extreme wealth, and isolation",
             "A first-rate mind, coupled with intense curiosity, and the determination to win for the right reasons",
             "A photographic memory and physical athletic dominance",
             "Ruthless rivalry against fellow classmates"], 1,
            "Mr. Weiherer noted Ebright had a first-rate mind, added curiosity, and the drive to win not for prizes, but to do the best possible job.")
    add_open(c34[0], c34[1], "Short Answer", "Medium", 2,
             "What pivotal lesson did Ebright learn in seventh grade when he entered the County Science Fair with frog tissue slides?",
             "He learned that science is not merely showing a neat display on slides; real science requires designing and executing genuine empirical experiments.",
             "Award 2 marks for contrasting superficial display with genuine empirical experimentation.")
    add_open(c34[0], c34[1], "Short Answer", "Medium", 2,
             "How did Ebright's mother nurture his scientific development during his formative childhood years?",
             "She took him on trips, bought him telescopes, microscopes, cameras, and mounting materials, spent evenings finding intellectual challenges for him, and gifted him pivotal scientific books.",
             "Award 2 marks for supplying equipment (microscopes/telescopes) and intellectual companionship.")
    add_open(c34[0], c34[1], "Short Answer", "Medium", 3,
             "Explain the evolutionary hypothesis Ebright tested regarding Viceroy and Monarch butterflies.",
             "Viceroy butterflies mimic Monarchs because Monarchs taste foul to birds. By copying the Monarch's visual patterns, palatable Viceroys escape being eaten by predatory birds.",
             "Award 1.5 marks for mimicry concept and 1.5 marks for evolutionary survival benefit against predatory birds.")

    # chap_eng_35: The Necklace (7)
    c35 = ("chap_eng_35", "Footprints: The Necklace")
    add_mcq(c35[0], c35[1], "Medium", 1, "What was Mathilde Loisel's chronic grievance regarding her life in Paris?",
            ["Her husband was chronically unfaithful.",
             "She felt born for all delicacies and luxuries, suffering incessantly from the poverty of her apartment, bare walls, and modest furniture.",
             "She was forced to work sixteen hours a day in a factory.",
             "She had no family or social acquaintances."], 1,
            "Mathilde suffered intensely from her perceived social inferiority, weeping with grief because she lacked gowns and fine jewels.")
    add_mcq(c35[0], c35[1], "Easy", 1, "From whom did Mathilde borrow the magnificent diamond necklace for the Ministry ball?",
            ["Madame Forestier, her wealthy convent school friend",
             "Her mother-in-law",
             "The Minister's wife",
             "A prominent Parisian jeweler"], 0,
            "She borrowed the diamond necklace from her well-off convent friend, Madame Forestier.")
    add_mcq(c35[0], c35[1], "Hard", 1, "What supreme, heartbreaking revelation concludes Guy de Maupassant's 'The Necklace'?",
            ["The lost necklace had been recovered in the police lost-and-found five years earlier.",
             "Madame Forestier reveals that her original necklace was made of cheap imitation paste, worth at most five hundred francs.",
             "Monsieur Loisel had stolen the necklace himself to pay gambling debts.",
             "Mathilde inherited Madame Forestier's entire estate."], 1,
            "The crushing irony of the tale is that the original borrowed necklace was made of paste worth only 500 francs, ruining their lives for nothing.")
    add_mcq(c35[0], c35[1], "Medium", 1, "How much did the Loisels pay to replace the lost necklace with a genuine diamond necklace from Palais-Royal?",
            ["500 francs", "18,000 francs", "36,000 francs", "100,000 francs"], 2,
            "The jeweler agreed to sell the identical replacement necklace for 36,000 francs (negotiated down from 40,000).")
    add_open(c35[0], c35[1], "Short Answer", "Medium", 2,
             "How did Monsieur Loisel sacrifice his personal dreams to buy Mathilde an evening gown for the ball?",
             "He gave her 400 francs that he had painstakingly saved to purchase a hunting gun for Sunday excursions in Nanterre with friends.",
             "Award 2 marks for mentioning the 400 francs saved for the hunting gun and shooting trips.")
    add_open(c35[0], c35[1], "Short Answer", "Medium", 2,
             "Describe the grueling physical labor Mathilde endured over ten years to repay the usurious debt.",
             "She washed greasy pots, scrubbed soiled linens, carried heavy water buckets upstairs, haggled at markets over sous, and lived in garret poverty, aging prematurely.",
             "Award 2 marks for scrubbing linens/washing pots, carrying water, haggling, and premature physical aging.")
    add_open(c35[0], c35[1], "Short Answer", "Medium", 3,
             "How does 'The Necklace' serve as a moral tale against vanity, materialism, and false pride?",
             "Mathilde's insatiable vanity and refusal to accept her modest social reality lead her to borrow luxury to deceive society. When catastrophe strikes, false pride prevents her from confessing to her friend. A single night of artificial triumph costs ten years of crushing slavery, proving that hollow pretension ruins human lives.",
             "Award 1.5 marks for vanity/deception at the ball and 1.5 marks for false pride preventing honest confession.")

    # chap_eng_36: Bholi (7)
    c36 = ("chap_eng_36", "Footprints: Bholi")
    add_mcq(c36[0], c36[1], "Easy", 1, "Why was Sulekha nicknamed 'Bholi' (the simpleton) since early childhood?",
            ["She refused to learn agricultural work.",
             "A fall from a cot at ten months damaged part of her brain, leaving her a backward child who also stammered.",
             "She had lost her speech entirely during smallpox.",
             "Her village elders decreed the name legally."], 1,
            "Sulekha fell off a cot on her head when ten months old, damaging part of her brain and making her a backward child.")
    add_mcq(c36[0], c36[1], "Medium", 1, "What pivotal life change occurred for Bholi when the Tehsildar inaugurated the village primary school?",
            ["She was appointed school librarian.",
             "Ramlal, pressured as village revenue official to set an example, sent Bholi to school because her mother felt she was too ugly to marry anyway.",
             "Bholi ran away from home to enroll herself.",
             "The Tehsildar paid her private tuition fees."], 1,
            "Ramlal sent Bholi to school to appease the Tehsildar, while her mother reasoned that with her pockmarks and lack of sense, marriage was unlikely anyway.")
    add_mcq(c36[0], c36[1], "Hard", 1, "Why did Bholi resolutely fling the wedding garland into the sacrificial fire and reject Bishamber Nath?",
            ["She had fallen in love with another villager.",
             "Seeing Bishamber greedily demand 5,000 rupees dowry upon seeing her pockmarked face and humiliating her weeping father, she refused to marry an extortionist coward.",
             "Her teacher forbade the marriage on legal grounds.",
             "The wedding priest arrived late."], 1,
            "Bholi witnessed her aging father groveling in tears while Bishamber extorted dowry; she refused to marry a greedy, heartless, contemptible coward.")
    add_mcq(c36[0], c36[1], "Medium", 1, "How did Bholi's voice sound when she stood up before the village elders at the wedding altar?",
            ["Weak, stammering, and barely audible",
             "Clear, firm, and without the slightest trace of a stammer",
             "Loud, vulgar, and hysterical",
             "Choked with uncontrollable sobbing"], 1,
            "The text emphasizes: 'Bholi spoke up, and her voice was clear and loud, and there was not the slightest trace of a stammer.'")
    add_open(c36[0], c36[1], "Short Answer", "Medium", 2,
             "How did the gentle schoolteacher work a miracle on Bholi during her very first day at school?",
             "Unlike her family who mocked her stammer, the teacher spoke in a soft, soothing, affectionate voice, encouraged her patiently to say her name, and promised that education would make her more respected than anyone in the village.",
             "Award 2 marks for patient, soothing affection and inspiring self-confidence through education.")
    add_open(c36[0], c36[1], "Short Answer", "Medium", 2,
             "Why did Ramlal's wife insist that clean clothes be given to Bholi on the day she went to school?",
             "Not out of maternal affection, but because she feared what the schoolteacher and village girls would think of the family's prestige if Bholi went in ragged, filthy attire.",
             "Award 2 marks for social prestige/family image rather than authentic maternal care.")
    add_open(c36[0], c36[1], "Short Answer", "Medium", 3,
             "Explain the artist and masterpiece metaphor used at the conclusion of 'Bholi'.",
             "The teacher is portrayed as an artist gazing upon her masterpiece. By transforming a frightened, stammering 'simpleton' into a fearless, self-respecting, articulate young woman who stands up against social evil, the teacher experienced the supreme joy of artistic creation.",
             "Award 1.5 marks for teacher as artist and 1.5 marks for Bholi's moral emancipation as the masterpiece.")

    # chap_eng_37: The Book That Saved the Earth (7)
    c37 = ("chap_eng_37", "Footprints: The Book That Saved the Earth")
    add_mcq(c37[0], c37[1], "Easy", 1, "In which century is the historical framing of 'The Book That Saved the Earth' set?",
            ["The twentieth century", "The twenty-fifth century", "The thirtieth century", "The twenty-first century"], 1,
            "The framing historian at the Museum of Ancient History speaks from the twenty-fifth century about events of 2040.")
    add_mcq(c37[0], c37[1], "Medium", 1, "What was Think-Tank's comical misinterpretation of the books discovered in the Centerville public library?",
            ["He thought they were musical scoreboards.",
             "He first guessed they were communication sandwiches to be eaten, then crude listening devices, and finally eye-communication codes.",
             "He identified them as lethal explosive devices.",
             "He thought they were ceremonial bricks for constructing fortifications."], 1,
            "Think-Tank first identifies books as Earth sandwiches to chew on, then audio listening devices to place to ears, and finally visual codes.")
    add_mcq(c37[0], c37[1], "Hard", 1, "Which nursery rhyme from 'Mother Goose' caused Think-Tank to panic and order the immediate evacuation of Mars?",
            ["'Baa Baa Black Sheep'",
             "'Humpty Dumpty sat on a wall'",
             "'Twinkle Twinkle Little Star'",
             "'Jack and Jill went up the hill'"], 1,
            "Seeing the illustration of egg-headed Humpty Dumpty looking exactly like himself, Think-Tank panicked that Earthlings were planning to topple him.")
    add_mcq(c37[0], c37[1], "Medium", 1, "What was Think-Tank's opinion of his own intellect and physical appearance?",
            ["He suffered from severe self-doubt.",
             "He considered himself the most magnificent, brilliant, egg-headed commander in the universe, demanding constant flattery from Noodle.",
             "He believed he was an ordinary Martian soldier.",
             "He worshipped Earthling technology."], 1,
            "Think-Tank is pompous and egotistical, demanding adoration for his balloon-shaped brain and vast supreme intellect.")
    add_open(c37[0], c37[1], "Short Answer", "Medium", 2,
             "How did Noodle skillfully correct Think-Tank's ridiculous blunders without bruising his vanity?",
             "Noodle humbly coughed and prefaced every factual correction as an insignificant, cloudy memory piece of data that had just drifted into his low-level mind, allowing Think-Tank to claim the idea as his own.",
             "Award 2 marks for diplomatic deference, subservient coughs, and feeding ideas for Think-Tank to claim.")
    add_open(c37[0], c37[1], "Short Answer", "Medium", 2,
             "How did the Martian crew interpret the rhyme: 'Mistress Mary, quite contrary, how does your garden grow?'",
             "They believed Earthlings had discovered advanced biotechnology enabling them to grow explosive cockle shells, silver agricultural crops, and biological weapons in ordinary gardens.",
             "Award 2 marks for interpreting silver bells and cockle shells as explosive botanical weapons.")
    add_open(c37[0], c37[1], "Short Answer", "Medium", 3,
             "How does Claire Boiko's play satirize imperial arrogance and the dangers of shallow interpretation?",
             "Think-Tank possesses overwhelming technological and spaceflight superiority, yet is defeated by a book of children's nursery rhymes. His arrogant refusal to understand human cultural metaphor turns harmless poetry into terrifying military threats, proving that pompous ignorance destroys imperial ambition.",
             "Award 1.5 marks for imperial hubris defeated by nursery rhymes and 1.5 marks for literal misinterpretation of cultural metaphor.")
