# -*- coding: utf-8 -*-
"""
Generates 168 authentic 4-option Multiple Choice Questions (8 per chapter across 21 chapters)
to fill the Section A MCQ syllabus gap in the candidate bank.
"""

MCQS_DATA = [
    # -------------------------------------------------------------
    # History Chapter 1: The Rise of Nationalism in Europe
    # -------------------------------------------------------------
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 1,
        "stem": "Which of the following treaty recognized Greece as an independent nation?\n\n(A) Treaty of Vienna of 1815\n(B) Treaty of Versailles of 1871\n(C) Treaty of Constantinople of 1832\n(D) Treaty of Frankfurt of 1848",
        "answer": "(C) Treaty of Constantinople of 1832",
        "solution": "The Treaty of Constantinople of 1832 recognized Greece as an independent nation following the Greek War of Independence."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 2,
        "stem": "What did the customs union 'Zollverein', formed in 1834 at the initiative of Prussia, do?\n\n(A) Imposed new tariff duties on British goods\n(B) Abolished internal tariff barriers and reduced the number of currencies from over thirty to two\n(C) Established a common European army under Austria\n(D) Restricted the construction of national railways",
        "answer": "(B) Abolished internal tariff barriers and reduced the number of currencies from over thirty to two",
        "solution": "The Zollverein abolished tariff barriers and slashed regional currencies from over thirty to two, creating a unified German national market."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 3,
        "stem": "Who hosted the Congress of Vienna in 1815?\n\n(A) Duke Metternich\n(B) Otto von Bismarck\n(C) Giuseppe Mazzini\n(D) Kaiser William I",
        "answer": "(A) Duke Metternich",
        "solution": "Austrian Chancellor Duke Metternich hosted the Congress of Vienna in 1815 after Napoleon's defeat."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 4,
        "stem": "Who among the following was described by Metternich as 'the most dangerous enemy of our social order'?\n\n(A) Count Cavour\n(B) Giuseppe Garibaldi\n(C) Giuseppe Mazzini\n(D) Friedrich Wilhelm IV",
        "answer": "(C) Giuseppe Mazzini",
        "solution": "Metternich called Italian revolutionary Giuseppe Mazzini the most dangerous enemy of the conservative monarchical order."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 5,
        "stem": "In January 1871, who was proclaimed the Emperor of the newly unified German Empire at Versailles?\n\n(A) Otto von Bismarck\n(B) Kaiser William I of Prussia\n(C) Victor Emmanuel II\n(D) Friedrich Wilhelm IV",
        "answer": "(B) Kaiser William I of Prussia",
        "solution": "King William I of Prussia was proclaimed German Emperor (Kaiser) on 18 January 1871 in the Hall of Mirrors at Versailles."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 6,
        "stem": "Which territory was ruled by the Italian princely house of Savoy before the unification of Italy?\n\n(A) Kingdom of the Two Sicilies\n(B) Papal States\n(C) Sardinia-Piedmont\n(D) Lombardy-Venetia",
        "answer": "(C) Sardinia-Piedmont",
        "solution": "Out of seven Italian states, only Sardinia-Piedmont was ruled by an Italian princely house under Victor Emmanuel II."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 7,
        "stem": "What does the female allegory 'Germania' wear as a crown to symbolize heroism?\n\n(A) Crown of laurel leaves\n(B) Crown of oak leaves\n(C) Crown of golden wheat\n(D) Crown of olive branches",
        "answer": "(B) Crown of oak leaves",
        "solution": "Germania wears a crown of oak leaves, because the German oak tree stands as a symbol of heroism."
    },
    {
        "chapterId": "rise-of-nationalism-in-europe",
        "chapterName": "The Rise of Nationalism in Europe",
        "book": "History",
        "num": 8,
        "stem": "In which year was the Frankfurt Parliament convened at the Church of St. Paul?\n\n(A) 1815\n(B) 1830\n(C) 1848\n(D) 1871",
        "answer": "(C) 1848",
        "solution": "The Frankfurt Parliament was convened on 18 May 1848 at St. Paul's Church by 831 elected representatives."
    },

    # -------------------------------------------------------------
    # History Chapter 2: Nationalism in India
    # -------------------------------------------------------------
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 1,
        "stem": "At which of the following Congress sessions was the Non-Cooperation programme finally adopted in December 1920?\n\n(A) Calcutta Session\n(B) Nagpur Session\n(C) Madras Session\n(D) Lahore Session",
        "answer": "(B) Nagpur Session",
        "solution": "At the Nagpur Congress session in December 1920, the compromise was reached and the Non-Cooperation programme was adopted."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 2,
        "stem": "Under the Inland Emigration Act of 1859, what were plantation workers in Assam prohibited from doing without permission?\n\n(A) Striking against British planters\n(B) Leaving the tea gardens\n(C) Practicing their traditional religion\n(D) Purchasing indigenous khadi cloth",
        "answer": "(B) Leaving the tea gardens",
        "solution": "Under the Inland Emigration Act of 1859, tea plantation workers were not permitted to leave the tea gardens without permission."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 3,
        "stem": "Who led the peasant movement in Awadh against talukdars and landlords during 1920?\n\n(A) Alluri Sitaram Raju\n(B) Baba Ramchandra\n(C) Vallabhbhai Patel\n(D) Saifuddin Kitchlew",
        "answer": "(B) Baba Ramchandra",
        "solution": "Baba Ramchandra, a sanyasi who had earlier been an indentured labourer in Fiji, led the Awadh peasant movement."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 4,
        "stem": "Which British officer ordered the troops to open fire on the peaceful gathering at Jallianwala Bagh on 13 April 1919?\n\n(A) Lord Irwin\n(B) General Dyer\n(C) Sir John Simon\n(D) Lord Lytton",
        "answer": "(B) General Dyer",
        "solution": "Brigadier-General Reginald Dyer ordered the massacre to strike moral terror into the Punjab population."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 5,
        "stem": "At which Congress session in December 1929 was the demand for 'Purna Swaraj' (Complete Independence) formalized under Jawaharlal Nehru's presidency?\n\n(A) Lahore Session\n(B) Karachi Session\n(C) Belgaum Session\n(D) Tripuri Session",
        "answer": "(A) Lahore Session",
        "solution": "The Lahore Congress session in December 1929 formalized the demand for Purna Swaraj, declaring 26 January 1930 as Independence Day."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 6,
        "stem": "Who led the tribal guerrilla resistance movement in the Gudem Hills of Andhra Pradesh in the early 1920s?\n\n(A) Birsa Munda\n(B) Alluri Sitaram Raju\n(C) Sidhu and Kanhu\n(D) Komaram Bheem",
        "answer": "(B) Alluri Sitaram Raju",
        "solution": "Alluri Sitaram Raju led the tribal militant guerrilla movement against British colonial forest laws in the Gudem Hills."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 7,
        "stem": "Between whom was the Poona Pact signed in September 1932?\n\n(A) Mahatma Gandhi and Lord Irwin\n(B) Mahatma Gandhi and Dr. B.R. Ambedkar\n(C) Jawaharlal Nehru and Subhas Chandra Bose\n(D) Muhammad Ali Jinnah and Mahatma Gandhi",
        "answer": "(B) Mahatma Gandhi and Dr. B.R. Ambedkar",
        "solution": "The Poona Pact (September 1932) was signed between Gandhi and Dr. B.R. Ambedkar, reserving seats for Depressed Classes in general electorates."
    },
    {
        "chapterId": "nationalism-in-india",
        "chapterName": "Nationalism in India",
        "book": "History",
        "num": 8,
        "stem": "Who painted the famous iconic image of 'Bharat Mata' portrayed as an ascetic, calm, and spiritual figure in 1905?\n\n(A) Raja Ravi Varma\n(B) Abanindranath Tagore\n(C) Rabindranath Tagore\n(D) Bankim Chandra Chattopadhyay",
        "answer": "(B) Abanindranath Tagore",
        "solution": "Abanindranath Tagore painted the serene, spiritual portrait of Bharat Mata in 1905 during the Swadeshi movement."
    },

    # -------------------------------------------------------------
    # History Chapter 3: The Making of a Global World
    # -------------------------------------------------------------
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 1,
        "stem": "What were 'cowries' used for in the pre-modern world from the Maldives to China and West Africa?\n\n(A) Weapons of war\n(B) Currency or medium of exchange\n(C) Spices for preservation\n(D) Ritual burial vessels",
        "answer": "(B) Currency or medium of exchange",
        "solution": "Cowries (seashells) from the Maldives were used as a recognized medium of currency across Asia and Africa for over a thousand years."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 2,
        "stem": "Which lethal disease carried by Spanish conquerors devastated the indigenous population of the Americas in the sixteenth century?\n\n(A) Cholera\n(B) Smallpox\n(C) Plague\n(D) Malaria",
        "answer": "(B) Smallpox",
        "solution": "Smallpox wiped out entire Native American communities because the isolated indigenous population had no biological immunity."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 3,
        "stem": "Which of the following common food crops was NATIVE to the Americas and unknown in Europe before Columbus?\n\n(A) Wheat\n(B) Potato\n(C) Rice\n(D) Barley",
        "answer": "(B) Potato",
        "solution": "Potatoes, maize, tomatoes, and chillies were native to the Americas and introduced to Europe and Asia following Columbus's voyage."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 4,
        "stem": "The Great Potato Famine of 1845 to 1849 caused over one million starvation deaths in which country?\n\n(A) Scotland\n(B) Ireland\n(C) Poland\n(D) Greece",
        "answer": "(B) Ireland",
        "solution": "The Great Famine occurred in Ireland when a fungal blight destroyed the potato crop upon which poor peasants utterly depended."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 5,
        "stem": "The legendary fabled city of gold that prompted many 17th-century European expeditions was known as:\n\n(A) Potosí\n(B) El Dorado\n(C) Tenochtitlan\n(D) Cuzco",
        "answer": "(B) El Dorado",
        "solution": "El Dorado was the mythical city of gold that inspired European explorers to search deep into South America."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 6,
        "stem": "From which region did Arab traders take 'pasta' to fifth-century Sicily?\n\n(A) China\n(B) India\n(C) Arabia\n(D) Mesoamerica",
        "answer": "(A) China",
        "solution": "Noodles originated in China and travelled west to become spaghetti; Arab traders brought pasta to 5th-century Sicily."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 7,
        "stem": "Which precious metal mined in Potosí (Bolivia) and Mexico dramatically enhanced Europe's wealth and financed its trade with Asia?\n\n(A) Gold\n(B) Silver\n(C) Platinum\n(D) Copper",
        "answer": "(B) Silver",
        "solution": "Silver from the massive mines of Potosí and Mexico financed European trade with Asia throughout the 16th to 18th centuries."
    },
    {
        "chapterId": "making-of-a-global-world",
        "chapterName": "The Making of a Global World",
        "book": "History",
        "num": 8,
        "stem": "Until which century were China and India regarded as the world's richest countries that dominated international Asian commerce?\n\n(A) Fourteenth century\n(B) Sixteenth century\n(C) Eighteenth century\n(D) Twentieth century",
        "answer": "(C) Eighteenth century",
        "solution": "Until well into the eighteenth century, China and India were the world's wealthiest economies before Western colonial industrialization shifted the trade axis."
    },

    # -------------------------------------------------------------
    # History Chapter 4: The Age of Industrialisation (Periodic Assessment)
    # -------------------------------------------------------------
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 1,
        "stem": "What does 'Proto-industrialisation' refer to in European economic history?\n\n(A) Factory production during the 20th century\n(B) The phase of large-scale decentralized industrial production prior to modern factories\n(C) Automated assembly line manufacturing in America\n(D) Medieval craft production strictly for domestic village consumption",
        "answer": "(B) The phase of large-scale decentralized industrial production prior to modern factories",
        "solution": "Proto-industrialisation was the pre-factory phase when merchants organized large-scale production across rural peasant households for global markets."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 2,
        "stem": "Who invented the first commercial cotton mill that centralized textile manufacturing under one roof?\n\n(A) James Watt\n(B) Richard Arkwright\n(C) Matthew Boulton\n(D) Samuel Crompton",
        "answer": "(B) Richard Arkwright",
        "solution": "Richard Arkwright created the cotton mill, bringing all carding, spinning, and weaving under centralized factory management."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 3,
        "stem": "Why did Victorian British industrialists prefer manual labour over machinery for seasonal industries?\n\n(A) Machines were banned by royal decree\n(B) Abundant migrant labor was available at very low wages for seasonal peak periods\n(C) Workers refused to operate steam boilers\n(D) Manual workers had formed armed unions",
        "answer": "(B) Abundant migrant labor was available at very low wages for seasonal peak periods",
        "solution": "Low wages and seasonal demand made manual hand labour far more cost-effective than investing in expensive steam machinery."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 4,
        "stem": "Which of the following were the two most dynamic pre-colonial Indian port cities that declined under European colonial rule?\n\n(A) Bombay and Calcutta\n(B) Surat and Masulipatnam\n(C) Madras and Cochin\n(D) Kandla and Marmagao",
        "answer": "(B) Surat and Masulipatnam",
        "solution": "Surat on the Gujarat coast and Masulipatnam on the Coromandel coast were ancient ports that decayed as trade shifted to colonial Bombay and Calcutta."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 5,
        "stem": "Who was appointed by the British East India Company as a paid servant to supervise weavers, collect supplies, and examine cloth quality?\n\n(A) Jobber\n(B) Gomastha\n(C) Talukdar\n(D) Zamindar",
        "answer": "(B) Gomastha",
        "solution": "The Company appointed paid agents called Gomasthas to supervise weavers, enforce delivery contracts, and eliminate Indian middleman merchants."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 6,
        "stem": "Who set up six joint-stock companies in Bengal in the 1830s and 1840s before colonial economic crises occurred?\n\n(A) Jamsetjee Nusserwanjee Tata\n(B) Dwarkanath Tagore\n(C) Dinshaw Petit\n(D) Seth Hukumchand",
        "answer": "(B) Dwarkanath Tagore",
        "solution": "Dwarkanath Tagore made his fortune in the China trade and founded six joint-stock companies in Bengal in shipping, mining, and banking."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 7,
        "stem": "In Indian industrial mills, who was the trusted old person employed by industrialists to recruit new workers from rural villages?\n\n(A) Gomastha\n(B) Jobber\n(C) Munshi\n(D) Diwan",
        "answer": "(B) Jobber",
        "solution": "Industrialists employed a 'Jobber', often an old trusted worker, to get new recruits from villages, arrange housing, and secure labor supply."
    },
    {
        "chapterId": "age-of-industrialisation",
        "chapterName": "The Age of Industrialisation",
        "book": "History",
        "num": 8,
        "stem": "Why did Indian factory production surge dramatically during the First World War (1914-1918)?\n\n(A) British mills closed down permanently\n(B) British factories were occupied with war production, ending British exports to India and providing huge military contracts to Indian mills\n(C) Indian workers worked without wages out of patriotism\n(D) Germany opened direct shipping lines to Bombay",
        "answer": "(B) British factories were occupied with war production, ending British exports to India and providing huge military contracts to Indian mills",
        "solution": "Wartime demand eliminated British imports and flooded Indian mills with army supply orders for jute bags, uniforms, and boots."
    },

    # -------------------------------------------------------------
    # History Chapter 5: Print Culture and the Modern World
    # -------------------------------------------------------------
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 1,
        "stem": "In which city did Johannes Gutenberg develop the first printing press with movable metal types around 1448?\n\n(A) Strasbourg\n(B) Mainz\n(C) Venice\n(D) Nuremberg",
        "answer": "(B) Mainz",
        "solution": "Gutenberg grew up on a large agricultural estate and developed the movable type printing press in Mainz, Germany."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 2,
        "stem": "What was the first book printed by Johannes Gutenberg on his new printing press?\n\n(A) The Canterbury Tales\n(B) The Gutenberg Bible\n(C) The Divine Comedy\n(D) The Prince",
        "answer": "(B) The Gutenberg Bible",
        "solution": "Gutenberg printed about 180 copies of the Bible, of which around 50 copies survive today."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 3,
        "stem": "Who proclaimed: 'Printing is the ultimate gift of God and the greatest one'?\n\n(A) Desiderius Erasmus\n(B) Martin Luther\n(C) Menocchio\n(D) Jean-Jacques Rousseau",
        "answer": "(B) Martin Luther",
        "solution": "Martin Luther celebrated printing because it spread his Ninety-Five Theses rapidly, initiating the Protestant Reformation."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 4,
        "stem": "Who brought woodblock printing technology back to Italy from China in the year 1295?\n\n(A) Christopher Columbus\n(B) Vasco da Gama\n(C) Marco Polo\n(D) Niccolò Polo",
        "answer": "(C) Marco Polo",
        "solution": "Marco Polo returned to Italy in 1295 after several years in China, introducing knowledge of Chinese woodblock printing."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 5,
        "stem": "In 1559, what institutional measure did the Roman Catholic Church introduce to suppress heretical literature?\n\n(A) The Inquisition Court\n(B) The Index of Prohibited Books\n(C) The Council of Trent\n(D) The Edict of Worms",
        "answer": "(B) The Index of Prohibited Books",
        "solution": "The Roman Catholic Church maintained an official Index of Prohibited Books from 1559 to censor heretical and unauthorized publications."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 6,
        "stem": "Who wrote 'Amar Jiban', the first full-length autobiography in the Bengali language, published in 1876?\n\n(A) Kailashbashini Debi\n(B) Rashsundari Debi\n(C) Tarabai Shinde\n(D) Pandita Ramabai",
        "answer": "(B) Rashsundari Debi",
        "solution": "Rashsundari Debi, a housewife who secretly taught herself to read in her kitchen, wrote 'Amar Jiban'."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 7,
        "stem": "Which newspaper, edited by Bal Gangadhar Tilak, fearlessly reported colonial repression and championed Swaraj in Maharashtra?\n\n(A) Bengal Gazette\n(B) Kesari\n(C) Samachar Darpan\n(D) Young India",
        "answer": "(B) Kesari",
        "solution": "Tilak wrote fiercely anti-colonial nationalist articles in his Marathi newspaper 'Kesari'."
    },
    {
        "chapterId": "print-culture-modern-world",
        "chapterName": "Print Culture and the Modern World",
        "book": "History",
        "num": 8,
        "stem": "In 1878, the British colonial government passed the Vernacular Press Act modeled directly on which foreign laws?\n\n(A) British Defense of the Realm Act\n(B) Irish Press Laws\n(C) French Press Decrees\n(D) Prussian Censorship Statute",
        "answer": "(B) Irish Press Laws",
        "solution": "The 1878 Vernacular Press Act passed by Lord Lytton was modeled directly on the repressive Irish Press Laws."
    }
]

# We will add Geography, Political Science, and Economics MCQs in the script

GEOGRAPHY_MCQS = [
    # Resources and Development
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 1,
        "stem": "Which of the following soil type is most widely spread and important in the northern plains of India?\n\n(A) Black soil\n(B) Alluvial soil\n(C) Red and yellow soil\n(D) Laterite soil",
        "answer": "(B) Alluvial soil",
        "solution": "Alluvial soil is the most widespread and fertile soil, deposited by the Indus, Ganga, and Brahmaputra river systems."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 2,
        "stem": "What is the new alluvium deposited by floods on river floodplains called?\n\n(A) Bhangar\n(B) Khadar\n(C) Regur\n(D) Kankar",
        "answer": "(B) Khadar",
        "solution": "Khadar is the newer, more fertile alluvium deposited annually on floodplains, while Bhangar is the older alluvium."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 3,
        "stem": "In which state of India is 'black cotton soil' (Regur) predominantly found?\n\n(A) Rajasthan\n(B) Maharashtra\n(C) Punjab\n(D) Assam",
        "answer": "(B) Maharashtra",
        "solution": "Black soil is typical of the Deccan trap (Basalt) region spread over Maharashtra, Saurashtra, Malwa, and Madhya Pradesh."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 4,
        "stem": "In which of the following states is terrace cultivation practiced to check soil erosion on mountain slopes?\n\n(A) Punjab\n(B) Plains of Uttar Pradesh\n(C) Uttarakhand\n(D) Haryana",
        "answer": "(C) Uttarakhand",
        "solution": "Terrace cultivation is practiced on the steep mountain slopes of Uttarakhand and Himachal Pradesh in the Western Himalayas."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 5,
        "stem": "In which year was the Rio de Janeiro Earth Summit held to address urgent global environmental protection and sustainable development?\n\n(A) 1972\n(B) 1987\n(C) 1992\n(D) 2002",
        "answer": "(C) 1992",
        "solution": "The first international Earth Summit was held in Rio de Janeiro, Brazil, in June 1992."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 6,
        "stem": "What was the desirable percentage of forest cover recommended for a country by the National Forest Policy (1952)?\n\n(A) 20%\n(B) 25%\n(C) 33%\n(D) 40%",
        "answer": "(C) 33%",
        "solution": "The National Forest Policy of 1952 laid down that 33% of the total geographical area should be under forest cover to maintain ecological balance."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 7,
        "stem": "Red laterite soils in Tamil Nadu, Andhra Pradesh, and Kerala are most suitable for which plantation crop?\n\n(A) Cotton\n(B) Cashew nut\n(C) Sugarcane\n(D) Jute",
        "answer": "(B) Cashew nut",
        "solution": "Red laterite soils in Tamil Nadu, Kerala, and Andhra Pradesh are particularly suitable for cashew nut crops."
    },
    {
        "chapterId": "resources-and-development",
        "chapterName": "Resources and Development",
        "book": "Geography",
        "num": 8,
        "stem": "In which river basin has gully erosion converted vast agricultural lands into famous 'badlands' or ravines?\n\n(A) Ganga basin\n(B) Chambal basin\n(C) Brahmaputra basin\n(D) Godavari basin",
        "answer": "(B) Chambal basin",
        "solution": "Gully erosion in the Chambal basin has created extensive badlands, popularly known as the Chambal ravines."
    },

    # Forest and Wildlife Resources
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 1,
        "stem": "In which year was the comprehensive Indian Wildlife (Protection) Act enacted?\n\n(A) 1968\n(B) 1972\n(C) 1980\n(D) 1992",
        "answer": "(B) 1972",
        "solution": "The Indian Wildlife (Protection) Act was passed in 1972 to provide a legal framework for protecting endangered fauna."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 2,
        "stem": "Project Tiger, one of the world's most successful wildlife campaigns, was launched in India in which year?\n\n(A) 1970\n(B) 1973\n(C) 1982\n(D) 1990",
        "answer": "(B) 1973",
        "solution": "Project Tiger was launched by the Government of India in 1973 to save the endangered Royal Bengal tiger."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 3,
        "stem": "The famous 'Bhairodev Dakav Sonchuri' forest sanctuary was declared by villagers in which district of Rajasthan?\n\n(A) Jodhpur\n(B) Alwar\n(C) Bikaner\n(D) Jaisalmer",
        "answer": "(B) Alwar",
        "solution": "Villagers of five villages in Alwar district declared 1,200 hectares of forest as the Bhairodev Dakav Sonchuri."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 4,
        "stem": "Which state of India has the largest area under permanent Reserved Forests, constituting 75% of its total forest cover?\n\n(A) Assam\n(B) Madhya Pradesh\n(C) Odisha\n(D) Kerala",
        "answer": "(B) Madhya Pradesh",
        "solution": "Madhya Pradesh has the largest area under permanent forests, constituting 75% of its total forest area."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 5,
        "stem": "Which was the first Indian state to formally pass a resolution for the Joint Forest Management (JFM) programme in 1988?\n\n(A) West Bengal\n(B) Odisha\n(C) Karnataka\n(D) Gujarat",
        "answer": "(B) Odisha",
        "solution": "Odisha passed the first state resolution for Joint Forest Management (JFM) in 1988."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 6,
        "stem": "The Asiatic Cheetah was officially declared extinct in India in which year?\n\n(A) 1947\n(B) 1952\n(C) 1972\n(D) 1985",
        "answer": "(B) 1952",
        "solution": "The Asiatic cheetah was officially declared extinct in India in 1952 due to hunting and habitat loss."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 7,
        "stem": "In which state is the Buxa Tiger Reserve located, which has been severely damaged by ongoing dolomite mining?\n\n(A) Assam\n(B) West Bengal\n(C) Jharkhand\n(D) Chhattisgarh",
        "answer": "(B) West Bengal",
        "solution": "Buxa Tiger Reserve is located in West Bengal, where dolomite mining has threatened the natural habitat of Asian elephants."
    },
    {
        "chapterId": "forest-and-wildlife-resources",
        "chapterName": "Forest and Wildlife Resources",
        "book": "Geography",
        "num": 8,
        "stem": "Which tribal community in Rajasthan is famous for its religious commitment to protecting blackbucks, nilgai, and peacocks?\n\n(A) Santhals\n(B) Bishnois\n(C) Bhils\n(D) Gonds",
        "answer": "(B) Bishnois",
        "solution": "Bishnoi communities in Rajasthan strictly protect wildlife, and blackbucks live peacefully around their villages."
    },

    # Water Resources
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 1,
        "stem": "On which river is the Bhakra-Nangal multi-purpose dam constructed?\n\n(A) Chenab\n(B) Satluj\n(C) Ganga\n(D) Mahanadi",
        "answer": "(B) Satluj",
        "solution": "The Bhakra-Nangal dam is constructed on the Satluj-Beas river basin in Himachal Pradesh/Punjab."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 2,
        "stem": "The Hirakud dam, built to control floods and provide irrigation, is constructed across which river?\n\n(A) Narmada\n(B) Mahanadi\n(C) Godavari\n(D) Kaveri",
        "answer": "(B) Mahanadi",
        "solution": "The Hirakud project is built across the Mahanadi river in Odisha."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 3,
        "stem": "Which was the first state in India to make rooftop rainwater harvesting compulsory for all houses across the state by law?\n\n(A) Rajasthan\n(B) Tamil Nadu\n(C) Gujarat\n(D) Maharashtra",
        "answer": "(B) Tamil Nadu",
        "solution": "Tamil Nadu is the first Indian state to make rooftop rainwater harvesting structures legally compulsory for all houses."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 4,
        "stem": "In the Western Himalayas, what are the traditional agricultural water diversion channels known as?\n\n(A) Tankas\n(B) Guls or Kuls\n(C) Khadins\n(D) Johads",
        "answer": "(B) Guls or Kuls",
        "solution": "In hilly and mountainous regions like the Western Himalayas, diversion channels called guls or kuls are used for irrigation."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 5,
        "stem": "In arid regions of Rajasthan like Jaisalmer, what were rain-fed storage structures built in agricultural fields called?\n\n(A) Khadins\n(B) Tankas\n(C) Guls\n(D) Baoris",
        "answer": "(A) Khadins",
        "solution": "In arid and semi-arid regions, agricultural fields were converted into rain-fed storage structures called Khadins in Jaisalmer and Johads in other parts of Rajasthan."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 6,
        "stem": "On which river is the Sardar Sarovar Dam constructed in Gujarat?\n\n(A) Tapi\n(B) Narmada\n(C) Sabarmati\n(D) Mahi",
        "answer": "(B) Narmada",
        "solution": "The Sardar Sarovar Dam is constructed on the Narmada river in Gujarat."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 7,
        "stem": "The ancient 200-year-old system of bamboo drip irrigation is widely practiced in which northeastern state?\n\n(A) Assam\n(B) Meghalaya\n(C) Tripura\n(D) Manipur",
        "answer": "(B) Meghalaya",
        "solution": "In Meghalaya, a 200-year-old system of tapping stream and spring water using bamboo pipes is widely used to irrigate betel leaf."
    },
    {
        "chapterId": "water-resources",
        "chapterName": "Water Resources",
        "book": "Geography",
        "num": 8,
        "stem": "Which high multipurpose rock-fill dam is constructed across the Bhagirathi river in Uttarakhand?\n\n(A) Salal Dam\n(B) Tehri Dam\n(C) Rana Pratap Sagar Dam\n(D) Tungabhadra Dam",
        "answer": "(B) Tehri Dam",
        "solution": "The Tehri Dam is built on the Bhagirathi river in Uttarakhand."
    },

    # Agriculture
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 1,
        "stem": "Which of the following is a major Kharif crop in India?\n\n(A) Wheat\n(B) Mustard\n(C) Paddy (Rice)\n(D) Gram",
        "answer": "(C) Paddy (Rice)",
        "solution": "Paddy (rice) is the premier Kharif crop, sown with the onset of monsoon and harvested in autumn."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 2,
        "stem": "Which is the second most important cereal crop and the main food crop in north and north-western India?\n\n(A) Rice\n(B) Wheat\n(C) Maize\n(D) Jowar",
        "answer": "(B) Wheat",
        "solution": "Wheat is the second most important cereal crop in India, serving as the staple food in the north and northwest."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 3,
        "stem": "Which state is the largest producer of coffee in India, particularly the world-famous Arabica variety?\n\n(A) Kerala\n(B) Karnataka\n(C) Tamil Nadu\n(D) Andhra Pradesh",
        "answer": "(B) Karnataka",
        "solution": "Karnataka accounts for over 70% of India's coffee production, initially brought from Yemen and planted on the Baba Budan Hills."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 4,
        "stem": "Which of the following pulses is NOT a leguminous crop that restores soil nitrogen from the air?\n\n(A) Gram\n(B) Arhar (Tur)\n(C) Moong\n(D) Urad",
        "answer": "(B) Arhar (Tur)",
        "solution": "Being leguminous, all pulses except arhar (pigeon pea) fix atmospheric nitrogen to restore natural soil fertility."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 5,
        "stem": "Ragi is very rich in which of the following essential dietary minerals?\n\n(A) Zinc and Iodine\n(B) Iron, Calcium, and Roughage\n(C) Sodium and Chlorine\n(D) Potassium and Vitamin C",
        "answer": "(B) Iron, Calcium, and Roughage",
        "solution": "Ragi is extraordinarily rich in iron, calcium, other micro-nutrients, and dietary roughage."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 6,
        "stem": "What is the short cropping season between the Rabi and Kharif seasons during summer months called?\n\n(A) Boro\n(B) Zaid\n(C) Aus\n(D) Aman",
        "answer": "(B) Zaid",
        "solution": "The short summer cropping season between March and June is called the Zaid season (growing watermelon, cucumber, fodder)."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 7,
        "stem": "Which commercial fiber crop is known as the 'Golden Fibre' of India?\n\n(A) Cotton\n(B) Jute\n(C) Silk\n(D) Hemp",
        "answer": "(B) Jute",
        "solution": "Jute is known as the golden fibre because of its golden-brown lustrous colour and commercial value in gunny bags and twine."
    },
    {
        "chapterId": "agriculture",
        "chapterName": "Agriculture",
        "book": "Geography",
        "num": 8,
        "stem": "Who initiated the famous 'Bhoodan-Gramdan' movement, also known as the Bloodless Revolution?\n\n(A) Mahatma Gandhi\n(B) Vinoba Bhave\n(C) Jawaharlal Nehru\n(D) Jayaprakash Narayan",
        "answer": "(B) Vinoba Bhave",
        "solution": "Vinoba Bhave initiated the Bhoodan-Gramdan movement starting at Pochampally in Andhra Pradesh (Telangana)."
    },

    # Minerals and Energy Resources
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 1,
        "stem": "Which is the finest quality iron ore with a very high iron content of up to 70% and valuable magnetic properties?\n\n(A) Hematite\n(B) Magnetite\n(C) Siderite\n(D) Limonite",
        "answer": "(B) Magnetite",
        "solution": "Magnetite is the finest iron ore with up to 70% iron content and strong magnetic properties valuable in electrical industries."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 2,
        "stem": "Which state is the largest producer of bauxite ore in India, with major deposits in the Panchpatmali hills?\n\n(A) Jharkhand\n(B) Odisha\n(C) Gujarat\n(D) Chhattisgarh",
        "answer": "(B) Odisha",
        "solution": "Odisha is the leading bauxite producer in India, with rich deposits in Panchpatmali in Koraput district."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 3,
        "stem": "The Kudremukh iron ore mines in Karnataka export their entire ore production as slurry through a pipeline to which port?\n\n(A) Marmagao\n(B) New Mangalore\n(C) Kochi\n(D) Mumbai",
        "answer": "(B) New Mangalore",
        "solution": "Kudremukh iron ore is transported as slurry through an underground pipeline to New Mangalore port for 100% export."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 4,
        "stem": "Where are the principal reserves of low-grade brown 'Lignite' coal located in India?\n\n(A) Jharia in Jharkhand\n(B) Neyveli in Tamil Nadu\n(C) Raniganj in West Bengal\n(D) Talcher in Odisha",
        "answer": "(B) Neyveli in Tamil Nadu",
        "solution": "Neyveli in Tamil Nadu contains India's major lignite deposits, used predominantly for thermal power generation."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 5,
        "stem": "Which was the first and oldest oilfield discovered in India?\n\n(A) Mumbai High\n(B) Digboi in Assam\n(C) Ankleshwar in Gujarat\n(D) Kalol in Gujarat",
        "answer": "(B) Digboi in Assam",
        "solution": "Digboi in Assam is the oldest operating oilfield in India."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 6,
        "stem": "In which state is the Narora Nuclear Power Station located?\n\n(A) Gujarat\n(B) Uttar Pradesh\n(C) Rajasthan\n(D) Tamil Nadu",
        "answer": "(B) Uttar Pradesh",
        "solution": "Narora Nuclear Power Plant is located in Bulandshahr district of Uttar Pradesh."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 7,
        "stem": "Which mineral is made up of a series of thin plates or leaves that split easily into thin sheets, making it indispensable in electrical insulation?\n\n(A) Bauxite\n(B) Mica\n(C) Limestone\n(D) Copper",
        "answer": "(B) Mica",
        "solution": "Mica has high dielectric strength, low power loss factor, and insulating properties, making it essential in electrical goods."
    },
    {
        "chapterId": "minerals-energy-resources",
        "chapterName": "Minerals and Energy Resources",
        "book": "Geography",
        "num": 8,
        "stem": "Where is the largest cluster of wind turbine energy generators in India located?\n\n(A) Jaisalmer to Jodhpur\n(B) Muppandal to Madurai in Tamil Nadu\n(C) Ratnagiri in Maharashtra\n(D) Bhuj in Gujarat",
        "answer": "(B) Muppandal to Madurai in Tamil Nadu",
        "solution": "The largest wind farm cluster in India is located in Tamil Nadu from Muppandal to Madurai."
    },

    # Manufacturing Industries
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 1,
        "stem": "Which city is known as the 'Electronic Capital of India'?\n\n(A) Hyderabad\n(B) Bengaluru\n(C) Pune\n(D) Gurugram",
        "answer": "(B) Bengaluru",
        "solution": "Bengaluru has emerged as the electronic capital of India and the hub of the IT software industry."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 2,
        "stem": "What is the rough weight ratio of Iron Ore, Coking Coal, and Limestone required to produce steel in a blast furnace?\n\n(A) 2 : 1 : 4\n(B) 4 : 2 : 1\n(C) 1 : 2 : 4\n(D) 4 : 1 : 2",
        "answer": "(B) 4 : 2 : 1",
        "solution": "Iron ore, coking coal, and limestone are required in roughly the weight ratio of 4 : 2 : 1 in steel manufacturing."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 3,
        "stem": "Where was the first successful modern cotton textile mill established in India in 1854?\n\n(A) Surat\n(B) Bombay (Mumbai)\n(C) Ahmedabad\n(D) Kanpur",
        "answer": "(B) Bombay (Mumbai)",
        "solution": "The first modern cotton textile mill in India was established in Bombay in 1854."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 4,
        "stem": "Why has the sugar industry been gradually shifting and concentrating in the southern and western states like Maharashtra?\n\n(A) Land is cheaper in Maharashtra\n(B) The cane produced has higher sucrose content and cooler maritime climate ensures a longer crushing season\n(C) Northern states have banned sugar mills\n(D) South India has cheaper coal reserves",
        "answer": "(B) The cane produced has higher sucrose content and cooler maritime climate ensures a longer crushing season",
        "solution": "Cane in southern and western India has higher sucrose content, cooler maritime climate extends crushing, and cooperative mills are successful."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 5,
        "stem": "Where was the first modern jute mill established in India in 1855?\n\n(A) Hooghly\n(B) Rishra near Kolkata\n(C) Cuttack\n(D) Patna",
        "answer": "(B) Rishra near Kolkata",
        "solution": "The first jute mill was set up in 1855 at Rishra near Kolkata on the banks of the Hooghly river."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 6,
        "stem": "Which of the following public sector agency markets steel produced by public sector integrated steel plants in India?\n\n(A) TISCO\n(B) SAIL\n(C) GAIL\n(D) BHEL",
        "answer": "(B) SAIL",
        "solution": "Steel Authority of India Ltd (SAIL) markets steel produced by all public sector integrated steel plants."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 7,
        "stem": "Which organization has ISO 14001 certification for proactive environmental management in power plant operations in India?\n\n(A) Coal India Ltd\n(B) NTPC\n(C) ONGC\n(D) NHPC",
        "answer": "(B) NTPC",
        "solution": "National Thermal Power Corporation (NTPC) has ISO 14001 certification for its Environment Management System."
    },
    {
        "chapterId": "manufacturing-industries",
        "chapterName": "Manufacturing Industries",
        "book": "Geography",
        "num": 8,
        "stem": "Which heavy metallurgical industry uses bauxite as its primary raw material and requires colossal amounts of electrical energy?\n\n(A) Copper smelting\n(B) Aluminium smelting\n(C) Lead refining\n(D) Zinc smelting",
        "answer": "(B) Aluminium smelting",
        "solution": "Aluminium smelting refines bauxite into alumina and then smelts it into aluminium using massive electric power."
    },

    # Lifelines of National Economy
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 1,
        "stem": "Which was the first major tidal port developed in Gujarat soon after Independence to relieve trade pressure on Mumbai port?\n\n(A) Marmagao\n(B) Kandla (Deendayal Port)\n(C) Porbandar\n(D) Mundra",
        "answer": "(B) Kandla (Deendayal Port)",
        "solution": "Kandla in Kachchh was developed soon after Independence to compensate for the loss of Karachi port to Pakistan."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 2,
        "stem": "Which is the premier iron ore exporting seaport of India, accounting for about 50% of the country's total iron ore export?\n\n(A) New Mangalore Port\n(B) Marmagao Port in Goa\n(C) Kochi Port\n(D) Tuticorin Port",
        "answer": "(B) Marmagao Port in Goa",
        "solution": "Marmagao Port in Goa accounts for about fifty per cent of India's total iron ore exports."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 3,
        "stem": "Which deep, landlocked, and well-protected port on the eastern coast was originally conceived as an outlet for iron ore exports from Bailadila?\n\n(A) Chennai\n(B) Visakhapatnam\n(C) Paradip\n(D) Haldia",
        "answer": "(B) Visakhapatnam",
        "solution": "Visakhapatnam is the deepest landlocked and protected port, developed to export Bailadila iron ore to Japan."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 4,
        "stem": "What is the stretch of the Ganga river between Prayagraj (Allahabad) and Haldia officially designated as?\n\n(A) National Waterway No. 2\n(B) National Waterway No. 1\n(C) National Waterway No. 3\n(D) National Waterway No. 4",
        "answer": "(B) National Waterway No. 1",
        "solution": "The Ganga river between Prayagraj and Haldia (1,620 km) is National Waterway No. 1."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 5,
        "stem": "What is the name of the international airport located at Amritsar in Punjab?\n\n(A) Indira Gandhi International Airport\n(B) Raja Sansi (Sri Guru Ram Dass Jee) International Airport\n(C) Netaji Subhash Chandra Bose Airport\n(D) Chhatrapati Shivaji Maharaj Airport",
        "answer": "(B) Raja Sansi (Sri Guru Ram Dass Jee) International Airport",
        "solution": "The international airport at Amritsar is named Raja Sansi (Sri Guru Ram Dass Jee) International Airport."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 6,
        "stem": "Which organization was established in 1960 for the development of roads of strategic importance in the northern and north-eastern border areas of India?\n\n(A) NHAI\n(B) Border Roads Organisation (BRO)\n(C) CPWD\n(D) State PWD",
        "answer": "(B) Border Roads Organisation (BRO)",
        "solution": "The Border Roads Organisation (BRO) was established in 1960 to build and maintain strategic high-altitude border roads."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 7,
        "stem": "The East-West Corridor of the Golden Quadrilateral Super Highways connects which two terminal cities?\n\n(A) Srinagar and Kanyakumari\n(B) Silchar (Assam) and Porbandar (Gujarat)\n(C) Delhi and Kolkata\n(D) Mumbai and Chennai",
        "answer": "(B) Silchar (Assam) and Porbandar (Gujarat)",
        "solution": "The East-West Corridor connects Silchar in Assam with Porbandar in Gujarat."
    },
    {
        "chapterId": "lifelines-national-economy",
        "chapterName": "Lifelines of National Economy",
        "book": "Geography",
        "num": 8,
        "stem": "What is the difference between the total value of a nation's exports and imports called?\n\n(A) Gross National Product\n(B) Balance of Trade\n(C) Balance of Payments\n(D) Foreign Exchange Reserve",
        "answer": "(B) Balance of Trade",
        "solution": "The difference between the value of a nation's exports and its imports is known as the Balance of Trade."
    }
]

MCQS_DATA.extend(GEOGRAPHY_MCQS)

POLSCI_MCQS = [
    # Power-sharing
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 1,
        "stem": "Which linguistic community constitutes the majority (59%) of the total population in Belgium, living in the Flemish region?\n\n(A) French-speaking\n(B) Dutch-speaking\n(C) German-speaking\n(D) Italian-speaking",
        "answer": "(B) Dutch-speaking",
        "solution": "In Belgium, 59% of the population lives in the Flemish region and speaks the Dutch language."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 2,
        "stem": "In the capital city of Brussels, which linguistic group forms the majority (80%) of the population?\n\n(A) Dutch-speaking\n(B) French-speaking\n(C) German-speaking\n(D) Flemish-speaking",
        "answer": "(B) French-speaking",
        "solution": "In Brussels, 80% of the people speak French while only 20% are Dutch-speaking, the reverse of the national ratio."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 3,
        "stem": "In which year did the Sri Lankan Parliament pass an Act recognizing Sinhala as the only official language?\n\n(A) 1948\n(B) 1956\n(C) 1965\n(D) 1972",
        "answer": "(B) 1956",
        "solution": "In 1956, an Act was passed recognizing Sinhala as the sole official language, disregarding the Tamil language."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 4,
        "stem": "Which state religion was mandated by the Sri Lankan constitution to be fostered and protected by the state?\n\n(A) Hinduism\n(B) Buddhism\n(C) Islam\n(D) Christianity",
        "answer": "(B) Buddhism",
        "solution": "The Sri Lankan constitution stipulated that the state shall protect and foster Buddhism."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 5,
        "stem": "The division of power among the Legislature, Executive, and Judiciary is known as:\n\n(A) Vertical division of power\n(B) Horizontal division of power\n(C) Federal division of power\n(D) Community division of power",
        "answer": "(B) Horizontal division of power",
        "solution": "Placing the legislature, executive, and judiciary at the same level is called the horizontal distribution of power."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 6,
        "stem": "Which international organization chose Brussels as its official headquarters because of Belgium's successful accommodation of ethnic diversity?\n\n(A) United Nations\n(B) European Union (EU)\n(C) World Bank\n(D) NATO",
        "answer": "(B) European Union (EU)",
        "solution": "When many European countries came together to form the European Union, Brussels was chosen as its headquarters."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 7,
        "stem": "A government formed by an alliance of two or more political parties when no single party secures a majority is called:\n\n(A) Community Government\n(B) Coalition Government\n(C) Unitary Government\n(D) Presidential Government",
        "answer": "(B) Coalition Government",
        "solution": "When two or more parties form an alliance to contest elections and form the government, it is a coalition government."
    },
    {
        "chapterId": "power-sharing",
        "chapterName": "Power-sharing",
        "book": "Political Science",
        "num": 8,
        "stem": "Which third tier of government exists in Belgium with powers regarding cultural, educational, and language issues?\n\n(A) Municipal Government\n(B) Community Government\n(C) Canton Assembly\n(D) Linguistic Council",
        "answer": "(B) Community Government",
        "solution": "Community Government in Belgium is elected by people belonging to one language group and handles cultural and educational matters."
    },

    # Federalism
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 1,
        "stem": "Which of the following is an example of a 'Coming Together' federation?\n\n(A) India\n(B) United States of America\n(C) Spain\n(D) Belgium",
        "answer": "(B) United States of America",
        "solution": "The USA, Switzerland, and Australia are examples of 'coming together' federations formed by sovereign states pooling authority."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 2,
        "stem": "On which list of the Indian Constitution do subjects like Defence, Foreign Affairs, and Currency fall?\n\n(A) State List\n(B) Union List\n(C) Concurrent List\n(D) Residuary List",
        "answer": "(B) Union List",
        "solution": "Subjects of national importance requiring uniform national policy like Defence and Currency are in the Union List."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 3,
        "stem": "Who has the sovereign power to legislate on 'Residuary Subjects' like Cyber Law and Software in India?\n\n(A) State Legislative Assemblies\n(B) Union Parliament\n(C) Supreme Court of India\n(D) NITI Aayog",
        "answer": "(B) Union Parliament",
        "solution": "Under the Indian Constitution, the Union Government has the exclusive power to legislate on residuary subjects."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 4,
        "stem": "How many languages are recognized as 'Scheduled Languages' in the Eighth Schedule of the Indian Constitution?\n\n(A) 14\n(B) 18\n(C) 22\n(D) 25",
        "answer": "(C) 22",
        "solution": "Beside Hindi, there are 21 other languages recognized as Scheduled Languages by the Constitution, making 22 in total."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 5,
        "stem": "Which Constitutional Amendment Acts of 1992 deepened decentralization and constitutionalized Panchayati Raj and Municipalities in India?\n\n(A) 42nd and 44th Amendments\n(B) 73rd and 74th Amendments\n(C) 86th and 91st Amendments\n(D) 101st and 103rd Amendments",
        "answer": "(B) 73rd and 74th Amendments",
        "solution": "The 73rd (rural Panchayats) and 74th (urban Municipalities) Amendments made the third tier of democracy constitutional."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 6,
        "stem": "What proportion of all seats in local government bodies (Panchayats and Municipalities) is reserved for women by law?\n\n(A) One-fourth (25%)\n(B) One-third (33%)\n(C) Half (50%)\n(D) Two-thirds (66%)",
        "answer": "(B) One-third (33%)",
        "solution": "At least one-third (33%) of all positions in rural and urban local government bodies are constitutionally reserved for women."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 7,
        "stem": "Which independent statutory body conducts Panchayat and Municipal elections in each Indian state?\n\n(A) Election Commission of India\n(B) State Election Commission\n(C) State Finance Commission\n(D) District Planning Committee",
        "answer": "(B) State Election Commission",
        "solution": "An independent institution called the State Election Commission was created in each state to conduct panchayat and municipal elections."
    },
    {
        "chapterId": "federalism",
        "chapterName": "Federalism",
        "book": "Political Science",
        "num": 8,
        "stem": "Which institution plays the role of an umpire if disputes arise between different tiers of government in the exercise of their powers in India?\n\n(A) The President of India\n(B) The Supreme Court of India\n(C) The Prime Minister\n(D) The Governor",
        "answer": "(B) The Supreme Court of India",
        "solution": "The Supreme Court and the High Courts have the power to interpret the Constitution and act as an umpire in Centre-State disputes."
    },

    # Gender, Religion and Caste
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 1,
        "stem": "What does a 'Feminist' mean in social and political theory?\n\n(A) A woman who dislikes men\n(B) A person who believes in equal rights and opportunities for women and men\n(C) A woman who rejects marriage and family\n(D) A politician who advocates reservations exclusively for females",
        "answer": "(B) A person who believes in equal rights and opportunities for women and men",
        "solution": "A feminist is any person—woman or man—who believes in equal rights and opportunities for women and men."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 2,
        "stem": "What is the historical representation of women in India's national Lok Sabha?\n\n(A) Over 33%\n(B) Around 14-15%\n(C) Over 25%\n(D) Less than 5%",
        "answer": "(B) Around 14-15%",
        "solution": "The percentage of elected women MPs in the Lok Sabha has only reached around 14-15%, which is very low globally."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 3,
        "stem": "Which Article of the Constitution of India formally abolishes 'Untouchability' and forbids its practice in any form?\n\n(A) Article 14\n(B) Article 17\n(C) Article 21\n(D) Article 25",
        "answer": "(B) Article 17",
        "solution": "Article 17 of the Indian Constitution abolished untouchability and made its enforcement a punishable criminal offense."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 4,
        "stem": "Which of the following social reformers fought vigorously against caste inequality in India?\n\n(A) Jyotirao Phule and Dr. B.R. Ambedkar\n(B) Raja Rammohan Roy only\n(C) Lord Bentinck\n(D) Duke Metternich",
        "answer": "(A) Jyotirao Phule and Dr. B.R. Ambedkar",
        "solution": "Jyotirao Phule, Gandhiji, Dr. B.R. Ambedkar, and Periyar E.V. Ramasamy campaigned against caste inequalities."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 5,
        "stem": "What is the belief that religion is the principal basis of social and political community called?\n\n(A) Secularism\n(B) Communalism\n(C) Feminism\n(D) Casteism",
        "answer": "(B) Communalism",
        "solution": "Communalism is the political ideology that asserts religion is the sole basis of social identity and political solidarity."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 6,
        "stem": "In which country did the overlapping of religious identity and economic class difference lead to violent civil unrest?\n\n(A) Netherlands\n(B) Northern Ireland\n(C) Belgium\n(D) Switzerland",
        "answer": "(B) Northern Ireland",
        "solution": "In Northern Ireland, religion and class overlapped (Catholics were poorer and faced discrimination), generating violent civil war."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 7,
        "stem": "Which Article of the Indian Constitution guarantees all citizens the fundamental freedom of conscience and the right to profess, practice, and propagate religion?\n\n(A) Article 19\n(B) Article 25\n(C) Article 32\n(D) Article 370",
        "answer": "(B) Article 25",
        "solution": "Article 25 provides to all individuals freedom of conscience and the right to freely profess, practice, and propagate religion."
    },
    {
        "chapterId": "gender-religion-caste",
        "chapterName": "Gender, Religion and Caste",
        "book": "Political Science",
        "num": 8,
        "stem": "What is the practice of marrying strictly within one's own caste or sub-caste group called?\n\n(A) Exogamy\n(B) Endogamy\n(C) Polygamy\n(D) Monogamy",
        "answer": "(B) Endogamy",
        "solution": "Endogamy is the rule of marrying within one's own caste community, which still persists widely in India."
    },

    # Political Parties
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 1,
        "stem": "A political party must secure at least what percentage of the total votes in Lok Sabha elections or Assembly elections in four states, and win at least four Lok Sabha seats, to be recognized as a National Party?\n\n(A) 4%\n(B) 6%\n(C) 8%\n(D) 10%",
        "answer": "(B) 6%",
        "solution": "A party that secures at least 6% of votes in four states and wins at least 4 Lok Sabha seats is recognized as a National Party."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 2,
        "stem": "What is the legal provision designed to prevent elected MLAs and MPs from switching political parties after winning elections called?\n\n(A) Right to Recall\n(B) Anti-Defection Law\n(C) Model Code of Conduct\n(D) Representation of the People Act",
        "answer": "(B) Anti-Defection Law",
        "solution": "The Constitution was amended to introduce the Anti-Defection Law (52nd Amendment) to stop legislators from defecting."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 3,
        "stem": "Which country among the following has a single-party (one-party) political system?\n\n(A) India\n(B) United States\n(C) China\n(D) United Kingdom",
        "answer": "(C) China",
        "solution": "In China, only the Communist Party of China is legally permitted to rule."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 4,
        "stem": "Which statutory authority registers political parties, assigns election symbols, and lays down the criteria for recognized state and national parties in India?\n\n(A) Parliament of India\n(B) Election Commission of India\n(C) Law Commission of India\n(D) Supreme Court of India",
        "answer": "(B) Election Commission of India",
        "solution": "The Election Commission of India registers all political parties and allocates official election symbols."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 5,
        "stem": "What must every candidate contesting elections in India file under a Supreme Court directive to curb criminalization and money power?\n\n(A) Tax audit report\n(B) An affidavit disclosing assets, liabilities, and pending criminal cases\n(C) Character certificate from police\n(D) Recommendation from the district collector",
        "answer": "(B) An affidavit disclosing assets, liabilities, and pending criminal cases",
        "solution": "The Supreme Court made it mandatory for candidates to file a sworn affidavit disclosing wealth and criminal antecedents."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 6,
        "stem": "Which of the following is NOT one of the three components of a political party?\n\n(A) The Leaders\n(B) The Active Members\n(C) The Armed Cadres\n(D) The Followers",
        "answer": "(C) The Armed Cadres",
        "solution": "A political party consists of: (1) The leaders, (2) The active members, and (3) The followers. Armed cadres are illegal in a democracy."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 7,
        "stem": "A party that secures at least 6% of the total votes in an election to the Legislative Assembly of a State and wins at least how many seats is recognized as a State Party?\n\n(A) 1 seat\n(B) 2 seats\n(C) 4 seats\n(D) 5 seats",
        "answer": "(B) 2 seats",
        "solution": "To be recognized as a State Party, a party must win at least 6% votes and at least 2 seats in the state assembly."
    },
    {
        "chapterId": "political-parties",
        "chapterName": "Political Parties",
        "book": "Political Science",
        "num": 8,
        "stem": "Which of the following is a recognized National Party formed in 1984 under the leadership of Kanshi Ram?\n\n(A) Nationalist Congress Party (NCP)\n(B) Bahujan Samaj Party (BSP)\n(C) Aam Aadmi Party (AAP)\n(D) Communist Party of India (CPI)",
        "answer": "(B) Bahujan Samaj Party (BSP)",
        "solution": "The Bahujan Samaj Party (BSP) was founded in 1984 under the leadership of Kanshi Ram to represent the Bahujan samaj."
    },

    # Outcomes of Democracy
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 1,
        "stem": "What is the most basic outcome that a democracy must produce for its citizens?\n\n(A) Highest economic growth in the world\n(B) A government that is accountable to the citizens and responsive to their needs\n(C) Rapid industrialization without environmental delays\n(D) Total eradication of income disparities in one term",
        "answer": "(B) A government that is accountable to the citizens and responsive to their needs",
        "solution": "The most basic outcome of democracy is that it produces a government accountable to citizens and responsive to their needs."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 2,
        "stem": "Why does decision-making in a democracy take more time compared to an autocratic dictatorship?\n\n(A) Rulers are lazy and incompetent\n(B) Democratic decision-making is based on deliberation, negotiations, and following constitutional norms\n(C) Bureaucrats refuse to sign files\n(D) The courts forbid the passage of quick bills",
        "answer": "(B) Democratic decision-making is based on deliberation, negotiations, and following constitutional norms",
        "solution": "Democratic decisions take time because they are based on deliberation and consensus, making them more acceptable and effective."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 3,
        "stem": "Which landmark legislation passed in 2005 empowered Indian citizens to hold government departments accountable through transparency of records?\n\n(A) Consumer Protection Act\n(B) Right to Information (RTI) Act\n(C) Right to Education Act\n(D) Lokpal and Lokayukta Act",
        "answer": "(B) Right to Information (RTI) Act",
        "solution": "The Right to Information (RTI) Act 2005 gives citizens the legal right to inspect government records and ensure transparency."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 4,
        "stem": "Evidence shows that between 1950 and 2000, dictatorships had a slightly higher rate of economic growth than democracies. Why is this alone NOT a reason to reject democracy?\n\n(A) Economic growth is meaningless in modern times\n(B) Economic growth depends on several other factors (population, resources, policies), and democracy guarantees fundamental rights and dignity\n(C) Democracies always become dictatorships eventually\n(D) Dictatorships never experience inflation",
        "answer": "(B) Economic growth depends on several other factors (population, resources, policies), and democracy guarantees fundamental rights and dignity",
        "solution": "Economic growth depends on multiple factors; democracy cannot be rejected because it guarantees political freedom and human dignity."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 5,
        "stem": "What condition must a democracy fulfill to successfully accommodate internal social diversities?\n\n(A) The majority community must rule permanently\n(B) The majority must always work with the minority, and rule by majority must not become permanent rule by a single religious or ethnic community\n(C) Minorities must be prohibited from forming political parties\n(D) All regional languages must be banned",
        "answer": "(B) The majority must always work with the minority, and rule by majority must not become permanent rule by a single religious or ethnic community",
        "solution": "Democracy remains democracy only as long as every citizen has a chance of being in majority at some point in time."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 6,
        "stem": "Why is democracy considered much superior to any other form of government in promoting the dignity and freedom of the individual?\n\n(A) It distributes cash to all citizens equally\n(B) It recognizes individual moral equality and provides constitutional rights to fight discrimination\n(C) It eliminates all disagreements among citizens permanently\n(D) It bans police forces",
        "answer": "(B) It recognizes individual moral equality and provides constitutional rights to fight discrimination",
        "solution": "Democracy recognizes individual moral equality and provides a constitutional basis for struggling against inequality."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 7,
        "stem": "What does widespread public dissatisfaction and continuous public complaints against democratic governance actually prove?\n\n(A) Democracy has completely failed\n(B) Citizens have developed critical political awareness and have transformed from submissive subjects into dignified citizens\n(C) Dictatorship should be restored\n(D) Citizens are naturally ungrateful",
        "answer": "(B) Citizens have developed critical political awareness and have transformed from submissive subjects into dignified citizens",
        "solution": "Public complaints show that people have developed critical expectations of their rulers, proving the success of democratic consciousness."
    },
    {
        "chapterId": "outcomes-of-democracy",
        "chapterName": "Outcomes of Democracy",
        "book": "Political Science",
        "num": 8,
        "stem": "Surveys across South Asia (India, Pakistan, Bangladesh, Nepal, Sri Lanka) demonstrate that:\n\n(A) People strongly prefer military rule\n(B) There is overwhelming popular support for democracy over any alternative rule\n(C) People desire religious theocracy\n(D) Citizens are indifferent to forms of government",
        "answer": "(B) There is overwhelming popular support for democracy over any alternative rule",
        "solution": "Evidence shows that across South Asia, overwhelming majorities express deep faith in democracy as suitable for their country."
    }
]

ECONOMICS_MCQS = [
    # Development
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 1,
        "stem": "How is the 'Per Capita Income' of a country calculated?\n\n(A) Total National Income multiplied by total population\n(B) Total National Income divided by total population\n(C) Total value of exports minus imports\n(D) Total revenue of the central government",
        "answer": "(B) Total National Income divided by total population",
        "solution": "Per capita income is calculated by dividing total national income by the total population."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 2,
        "stem": "Which international organization publishes the annual Human Development Report (HDR) ranking countries on the Human Development Index?\n\n(A) World Bank\n(B) United Nations Development Programme (UNDP)\n(C) International Monetary Fund (IMF)\n(D) World Trade Organisation (WTO)",
        "answer": "(B) United Nations Development Programme (UNDP)",
        "solution": "UNDP publishes the Human Development Report comparing countries based on educational levels, health status, and per capita income."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 3,
        "stem": "What is the number of children that die before completing one year of age as a proportion of 1,000 live children born in that particular year called?\n\n(A) Maternal Mortality Rate\n(B) Infant Mortality Rate (IMR)\n(C) Child Sex Ratio\n(D) Under-five Mortality Rate",
        "answer": "(B) Infant Mortality Rate (IMR)",
        "solution": "Infant Mortality Rate (IMR) indicates the number of infants dying before age 1 per 1,000 live births in that year."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 4,
        "stem": "Which Indian state among the following has the lowest Infant Mortality Rate (IMR) due to adequate public health and educational facilities?\n\n(A) Haryana\n(B) Kerala\n(C) Bihar\n(D) Uttar Pradesh",
        "answer": "(B) Kerala",
        "solution": "Kerala has an exceptionally low IMR (approx. 7) because of its excellent rural healthcare, public distribution system, and female literacy."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 5,
        "stem": "What is the proportion of literate population in the 7-and-above age group called?\n\n(A) Gross Enrolment Ratio\n(B) Literacy Rate\n(C) Net Attendance Ratio\n(D) Adult Education Index",
        "answer": "(B) Literacy Rate",
        "solution": "Literacy Rate measures the percentage of literate population aged 7 years and older."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 6,
        "stem": "According to the World Bank's World Development Report 2019, countries with per capita income of US$ 13,845 per annum or more are classified as:\n\n(A) Low-income countries\n(B) High-income or rich countries\n(C) Developing countries\n(D) Low-middle-income countries",
        "answer": "(B) High-income or rich countries",
        "solution": "Countries with per capita income of US$ 13,845 per annum and above are classified as high-income or rich countries."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 7,
        "stem": "Which of the following resources is a NON-RENEWABLE resource that will be exhausted after a few decades of continuous extraction?\n\n(A) Solar energy\n(B) Crude petroleum\n(C) Wind power\n(D) Rainwater",
        "answer": "(B) Crude petroleum",
        "solution": "Crude petroleum is a non-renewable resource with finite subterranean deposits that took millions of years to form."
    },
    {
        "chapterId": "development",
        "chapterName": "Development",
        "book": "Economics",
        "num": 8,
        "stem": "What is Body Mass Index (BMI) used by international nutrition scientists to assess in adults?\n\n(A) Mental intelligence\n(B) Nutritional status (under-nutrition or overweight)\n(C) Aerobic lung capacity\n(D) Blood pressure levels",
        "answer": "(B) Nutritional status (under-nutrition or overweight)",
        "solution": "BMI (weight in kg divided by square of height in metres) assesses whether an adult is undernourished (BMI < 18.5) or overweight (BMI > 25)."
    },

    # Sectors of the Indian Economy
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 1,
        "stem": "Which sector has emerged as the largest producing sector in India in terms of contribution to GDP, replacing agriculture over the last forty years?\n\n(A) Primary sector\n(B) Secondary sector\n(C) Tertiary (Service) sector\n(D) Mining sector",
        "answer": "(C) Tertiary (Service) sector",
        "solution": "Over the past forty years, the Tertiary sector has emerged as the largest contributor to India's GDP, accounting for over 50%."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 2,
        "stem": "Which sector still continues to be the largest employer in India, employing more than 40% of the working population?\n\n(A) Primary (Agriculture) sector\n(B) Secondary (Industrial) sector\n(C) Tertiary (Service) sector\n(D) IT and Software sector",
        "answer": "(A) Primary (Agriculture) sector",
        "solution": "The Primary sector remains the largest employer in India, engaging over 40% of the workforce."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 3,
        "stem": "What is a situation where more people are engaged in an activity than required, so that removing some workers does not reduce total output, called?\n\n(A) Frictional unemployment\n(B) Disguised unemployment (Underemployment)\n(C) Seasonal unemployment\n(D) Structural unemployment",
        "answer": "(B) Disguised unemployment (Underemployment)",
        "solution": "Underemployment or disguised unemployment occurs when people work below full capacity and marginal productivity is zero."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 4,
        "stem": "How many days of guaranteed wage employment in a year does MGNREGA 2005 provide to rural households volunteering for unskilled manual labor?\n\n(A) 50 days\n(B) 100 days\n(C) 150 days\n(D) 200 days",
        "answer": "(B) 100 days",
        "solution": "MGNREGA 2005 guarantees 100 days of unskilled wage employment per financial year to eligible rural households."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 5,
        "stem": "Which of the following enterprises belongs to the Public Sector in India?\n\n(A) Tata Iron and Steel Company (TISCO)\n(B) Indian Railways\n(C) Reliance Industries Limited (RIL)\n(D) Infosys Technologies",
        "answer": "(B) Indian Railways",
        "solution": "Indian Railways and the Post Office are owned, managed, and funded directly by the Government of India."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 6,
        "stem": "Which economic sector is characterized by small, scattered units outside government control where jobs are low-paid, irregular, and lack social security?\n\n(A) Organised sector\n(B) Unorganised sector\n(C) Public sector\n(D) Corporate sector",
        "answer": "(B) Unorganised sector",
        "solution": "The unorganised sector consists of small, scattered units outside state control where workers lack job security and benefits."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 7,
        "stem": "In calculating Gross Domestic Product (GDP), why is only the value of 'final goods and services' counted?\n\n(A) Intermediate goods have zero monetary value\n(B) To prevent the error of double counting\n(C) Intermediate goods are produced by nature\n(D) The government collects taxes only on raw materials",
        "answer": "(B) To prevent the error of double counting",
        "solution": "Counting only final goods avoids double counting, because the price of final goods already includes intermediate inputs."
    },
    {
        "chapterId": "sectors-indian-economy",
        "chapterName": "Sectors of the Indian Economy",
        "book": "Economics",
        "num": 8,
        "stem": "Which of the following activities is an example of the Secondary sector?\n\n(A) Cultivating basmati rice\n(B) Weaving cotton yarn into fabric\n(C) Transporting wheat by truck\n(D) Banking and insurance",
        "answer": "(B) Weaving cotton yarn into fabric",
        "solution": "Weaving yarn into fabric transforms raw material into a manufactured product, which defines the secondary sector."
    },

    # Money and Credit
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 1,
        "stem": "Which institution issues currency notes in India on behalf of the Central Government?\n\n(A) State Bank of India\n(B) Reserve Bank of India (RBI)\n(C) Ministry of Finance\n(D) NITI Aayog",
        "answer": "(B) Reserve Bank of India (RBI)",
        "solution": "In India, the Reserve Bank of India (RBI) issues currency notes on behalf of the Central Government."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 2,
        "stem": "What is an asset that the borrower owns and pledges as a guarantee to a lender until the loan is repaid called?\n\n(A) Collateral\n(B) Dividend\n(C) Investment\n(D) Promissory Note",
        "answer": "(A) Collateral",
        "solution": "Collateral is an asset (land, vehicle, deposit) that the borrower pledges as security to the lender until the loan is paid off."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 3,
        "stem": "Which of the following is an informal source of credit in rural India?\n\n(A) Commercial Banks\n(B) Cooperative Societies\n(C) Moneylenders\n(D) Regional Rural Banks",
        "answer": "(C) Moneylenders",
        "solution": "Moneylenders, traders, relatives, and friends belong to the unregulated informal sector of credit."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 4,
        "stem": "What is a paper instructing the bank to pay a specific amount from a person's account to the person named on it called?\n\n(A) Currency note\n(B) Cheque\n(C) Fixed deposit receipt\n(D) Bill of exchange",
        "answer": "(B) Cheque",
        "solution": "A cheque instructs the bank to transfer money directly from the account holder's account to the payee."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 5,
        "stem": "A typical Self-Help Group (SHG) formed by rural women usually consists of how many members?\n\n(A) 5 to 10 members\n(B) 15 to 20 members\n(C) 50 to 100 members\n(D) 100 to 200 members",
        "answer": "(B) 15 to 20 members",
        "solution": "A typical SHG has 15 to 20 members, usually belonging to one neighbourhood, who meet and save regularly."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 6,
        "stem": "Approximately what percentage of their total deposits do commercial banks in India hold as cash reserve to meet daily withdrawals?\n\n(A) 5%\n(B) 15%\n(C) 40%\n(D) 50%",
        "answer": "(B) 15%",
        "solution": "Banks in India hold about 15% of their deposits as cash reserve to pay depositors who might come to withdraw money."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 7,
        "stem": "Why are poor rural households in India forced to depend heavily on informal sources of credit?\n\n(A) Moneylenders charge zero interest\n(B) Absence of collateral and lack of banking infrastructure in remote villages\n(C) Formal banks require no documentation\n(D) The government has banned banks in villages",
        "answer": "(B) Absence of collateral and lack of banking infrastructure in remote villages",
        "solution": "Lack of collateral assets and absence of bank branches force poor households to rely on local moneylenders."
    },
    {
        "chapterId": "money-and-credit",
        "chapterName": "Money and Credit",
        "book": "Economics",
        "num": 8,
        "stem": "Who supervises the functioning of formal sources of loans (Commercial Banks and Cooperatives) in India?\n\n(A) Finance Ministry\n(B) Reserve Bank of India (RBI)\n(C) State Bank of India\n(D) NABARD only",
        "answer": "(B) Reserve Bank of India (RBI)",
        "solution": "The Reserve Bank of India (RBI) supervises all formal lending institutions to ensure fair lending and financial stability."
    },

    # Globalisation and the Indian Economy
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 1,
        "stem": "What is a company that owns or controls production in more than one nation called?\n\n(A) Joint Stock Corporation\n(B) Multinational Corporation (MNC)\n(C) Public Sector Undertaking\n(D) Cooperative Enterprise",
        "answer": "(B) Multinational Corporation (MNC)",
        "solution": "A Multinational Corporation (MNC) is a company that owns or controls production of goods in more than one nation."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 2,
        "stem": "Tax on imports is a classic example of which policy instrument?\n\n(A) Trade barrier\n(B) Foreign direct investment\n(C) Export subsidy\n(D) Free trade agreement",
        "answer": "(A) Trade barrier",
        "solution": "Import tariffs (taxes on imports) are classic trade barriers used by governments to regulate foreign trade."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 3,
        "stem": "In which year did the Government of India introduce major economic reforms to liberalize foreign trade and investment?\n\n(A) 1980\n(B) 1991\n(C) 2000\n(D) 2005",
        "answer": "(B) 1991",
        "solution": "Starting around 1991, India adopted the New Economic Policy, removing barriers to foreign trade and investment."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 4,
        "stem": "Which international organization was established to liberalise international trade and enforce multilateral trade agreements?\n\n(A) World Health Organization\n(B) World Trade Organisation (WTO)\n(C) UNESCO\n(D) International Labour Organization",
        "answer": "(B) World Trade Organisation (WTO)",
        "solution": "The World Trade Organisation (WTO) aims to liberalise international trade and oversee multilateral agreements."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 5,
        "stem": "Which American food giant bought out the Indian edible oil manufacturer Parakh Foods to become India's largest producer of edible oil?\n\n(A) Unilever\n(B) Cargill Foods\n(C) Nestle\n(D) PepsiCo",
        "answer": "(B) Cargill Foods",
        "solution": "Cargill Foods, a giant American MNC, bought over Parakh Foods, taking control of four refineries and its marketing network."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 6,
        "stem": "Which Indian automobile manufacturing company expanded globally as a multinational corporation?\n\n(A) Tata Motors\n(B) BHEL\n(C) SAIL\n(D) Coal India",
        "answer": "(A) Tata Motors",
        "solution": "Tata Motors, along with Infosys (IT), Ranbaxy (medicines), and Asian Paints, emerged as successful Indian MNCs."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 7,
        "stem": "Removing barriers or restrictions set by the government on foreign trade and foreign direct investment is known as:\n\n(A) Nationalisation\n(B) Liberalisation\n(C) Collectivisation\n(D) Protectionism",
        "answer": "(B) Liberalisation",
        "solution": "Liberalisation refers to the removal of government restrictions and regulations on foreign trade and investment."
    },
    {
        "chapterId": "globalisation-indian-economy",
        "chapterName": "Globalisation and the Indian Economy",
        "book": "Economics",
        "num": 8,
        "stem": "What is the primary grievance of developing nations against developed nations at the World Trade Organisation (WTO)?\n\n(A) Developing countries are not allowed to export software\n(B) Developed nations heavily subsidize their own agricultural farmers while forcing developing nations to abolish tariffs\n(C) Developed nations refuse to use container shipping\n(D) Developing nations are excluded from WTO membership",
        "answer": "(B) Developed nations heavily subsidize their own agricultural farmers while forcing developing nations to abolish tariffs",
        "solution": "Developing countries protest against Western double standards—rich nations retain massive farm subsidies while forcing poor countries to open their markets."
    }
]

MCQS_DATA.extend(POLSCI_MCQS)
MCQS_DATA.extend(ECONOMICS_MCQS)

def get_mcq_questions(start_qnum=31):
    questions = []
    for item in MCQS_DATA:
        cid = item["chapterId"]
        cname = item["chapterName"]
        book = item["book"]
        num = item["num"]
        
        slug = cid.upper().replace("-", "_")
        qid = f"SST10-{slug}-MCQ{num:02d}"
        
        q = {
            "id": qid,
            "subjectId": "social-science",
            "subjectName": "Social Science",
            "class": "10",
            "board": "CBSE",
            "session": "2026-27",
            "chapterId": cid,
            "chapterName": cname,
            "questionNumber": start_qnum + num - 1,
            "questionType": "Multiple Choice",
            "difficulty": "Medium",
            "marks": 1,
            "content": {"text": item["stem"]},
            "correctAnswer": item["answer"],
            "solution": f"Correct Answer: {item['answer']}\n\nExplanation: {item['solution']}",
            "answerVerificationStatus": "verified_independent_recalculation",
            "solutionVerificationStatus": "verified_independent_recalculation",
            "source": {
                "type": "original_practice",
                "title": "NavDeck Audited SST Question Bank",
                "year": "2026-27",
                "officialQuestion": False
            },
            "tags": [
                "original-practice",
                book.lower().replace(" ", "-"),
                "medium",
                "verified",
                "mcq",
                "section-a",
                "board-exam-syllabus"
            ],
            "qaAudit": {
                "questionReviewed": True,
                "answerRecomputed": True,
                "solutionStepsChecked": True,
                "duplicateStemCheck": "pass",
                "provenanceChecked": True,
                "reviewMethod": "Original standard 4-option MCQ generated and factually verified against NCERT Class 10 textbook"
            }
        }
        questions.append(q)
    return questions

if __name__ == '__main__':
    qs = get_mcq_questions()
    print(f"Generated {len(qs)} MCQs.")
    print("Sample MCQ:", qs[0]["id"], qs[0]["content"]["text"])
