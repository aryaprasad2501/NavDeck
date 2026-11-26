# -*- coding: utf-8 -*-
"""
Audited content and verified corrections for History (Chapters 1 to 5)
Provides refined Short Answer prompts, authentic Case vignettes, and verified Assertion-Reason pairs.
"""

HISTORY_CONCEPTS = {
    # -------------------------------------------------------------
    # Chapter 1: The Rise of Nationalism in Europe
    # -------------------------------------------------------------
    ("rise-of-nationalism-in-europe", 1): {
        "concept": "french revolution",
        "sa_stem": "Explain how the French Revolution introduced the idea of a modern nation-state. State two specific measures that created a sense of collective identity.",
        "sa_ans": "1. Introduction of the ideas of la patrie (the fatherland) and le citoyen (the citizen) emphasized a united community with equal rights under a constitution.\n2. Adoption of a new French tricolour flag, centralized administrative system, uniform laws, and standardization of weights and measures.",
        "case_stem": "Context: During the French Revolution, the Estates General was elected by active citizens and renamed the National Assembly. Regional dialects were discouraged, and French became the common national language.\n\nQuestion: Analyse how linguistic standardization and centralized administrative reforms helped forge a French national identity. Highlight two key outcomes.",
        "case_ans": "1. Discouraging regional dialects and making Parisian French the common national language created cultural and civic cohesion across diverse provinces.\n2. The centralized administrative system formulated uniform laws for all citizens within its territory, abolishing internal customs duties and establishing civic equality.",
        "ar_assertion": "The French revolutionaries introduced the ideas of 'la patrie' and 'le citoyen' to emphasize a unified community.",
        "ar_reason": "They sought to create a collective national identity where sovereignty belonged to the people rather than an absolute monarch.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The concepts of fatherland and citizen were consciously designed by revolutionaries to replace royal allegiance with democratic national unity."
    },
    ("rise-of-nationalism-in-europe", 2): {
        "concept": "napoleonic reforms",
        "sa_stem": "Describe the administrative reforms introduced by Napoleon through the Civil Code of 1804. Mention two privileges it abolished.",
        "sa_ans": "1. It abolished all privileges based on birth and established equality before the law.\n2. It secured the right to property, simplified administrative divisions, abolished the feudal system, and freed peasants from serfdom and manorial dues.",
        "case_stem": "Context: In the Dutch Republic, Switzerland, Italy, and Germany, Napoleon simplified administration, removed guild restrictions, and standardized weights and measures. However, local populations soon grew hostile due to increased taxation, strict censorship, and forced military conscription.\n\nQuestion: Explain why initial European enthusiasm for Napoleonic rule turned into widespread hostility. State two main factors.",
        "case_ans": "1. Administrative efficiency did not go hand in hand with political freedom; Napoleon imposed strict censorship and denied self-government.\n2. Heavy taxation and forced conscription into the French armies to conquer the rest of Europe outweighed the economic benefits of the Civil Code.",
        "ar_assertion": "The Civil Code of 1804, known as the Napoleonic Code, abolished all privileges based on birth across French-controlled territories.",
        "ar_reason": "Napoleon sought to modernize administration and establish equality before the law and secure property rights.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The Napoleonic Code dismantled feudal hierarchies to create a uniform, rationalized administrative system."
    },
    ("rise-of-nationalism-in-europe", 3): {
        "concept": "liberal nationalism",
        "sa_stem": "What did the concept of 'liberal nationalism' stand for in nineteenth-century Europe? Highlight its political and economic dimensions.",
        "sa_ans": "1. Politically, it emphasized government by consent, the end of autocracy and clerical privileges, a constitution, and a representative parliament.\n2. Economically, it stood for freedom of markets and the abolition of state-imposed restrictions on the movement of goods and capital.",
        "case_stem": "Context: In 19th-century Europe, the emerging middle classes championed liberalism. While they demanded constitutional government, the right to vote (suffrage) was initially granted only to property-owning adult males, excluding women and non-propertied men.\n\nQuestion: Critically evaluate whether nineteenth-century political liberalism granted universal democratic rights. Give two specific historical examples.",
        "case_ans": "1. No, liberal nationalism did not grant universal suffrage; voting rights were restricted to property-owning men, and under the Napoleonic Code, women were reduced to the status of a minor subject to fathers and husbands.\n2. Non-propertied men and all women had to organize separate political movements throughout the 19th and early 20th centuries to demand equal voting rights.",
        "ar_assertion": "Nineteenth-century European liberals demanded the abolition of state-imposed restrictions on the movement of goods and capital.",
        "ar_reason": "The emerging commercial middle class argued that multiple tariff barriers and diverse currencies hindered economic growth and unified exchange.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) is the correct explanation of Assertion (A). Liberal nationalism in the economic sphere was directly driven by merchants seeking unobstructed trade."
    },
    ("rise-of-nationalism-in-europe", 4): {
        "concept": "congress of vienna",
        "sa_stem": "State the main objective of the Congress of Vienna (1815) and describe two territorial arrangements made to contain French expansion.",
        "sa_ans": "1. Objective: To restore conservative monarchies overthrown by Napoleon and establish a stable balance of power in Europe.\n2. Arrangements: The Kingdom of the Netherlands (including Belgium) was set up in the north, and Genoa was added to Piedmont in the south; Prussia received new territories on its western frontiers.",
        "case_stem": "Context: In 1815, representatives of the European powers—Britain, Russia, Prussia, and Austria—met at Vienna, hosted by the Austrian Chancellor Duke Metternich, to undo the changes brought about by the Napoleonic Wars.\n\nQuestion: How did the conservative regimes set up in 1815 suppress opposition and criticism? Mention two repressive measures.",
        "case_ans": "1. Conservative regimes were autocratic and did not tolerate criticism or dissent, quickly imposing censorship laws to control newspapers, books, plays, and songs reflecting liberty.\n2. They suppressed political clubs and secret societies that challenged the legitimacy of restored monarchies.",
        "ar_assertion": "The Bourbon dynasty, which had been deposed during the French Revolution, was restored to power after the Treaty of Vienna in 1815.",
        "ar_reason": "The victorious conservative powers aimed to restore traditional monarchies and maintain a balance of power in Europe.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Restoring the Bourbon monarchy in France was a cornerstone of Metternich's conservative restoration policy."
    },
    ("rise-of-nationalism-in-europe", 5): {
        "concept": "revolutionaries",
        "sa_stem": "Why did liberal-nationalist revolutionaries go underground after 1815? Name two secret societies founded by Giuseppe Mazzini.",
        "sa_ans": "1. Fear of state repression by autocratic conservative monarchies drove liberal-nationalists underground to train revolutionaries and spread ideas.\n2. Giuseppe Mazzini founded 'Young Italy' in Marseilles and 'Young Europe' in Berne.",
        "case_stem": "Context: Giuseppe Mazzini believed that God had intended nations to be the natural units of mankind, and therefore Italy could not remain a patchwork of small states and kingdoms. Austrian Chancellor Duke Metternich described Mazzini as 'the most dangerous enemy of our social order.'\n\nQuestion: Explain why Metternich considered Mazzini the most dangerous threat to the European conservative order. State two reasons.",
        "case_ans": "1. Mazzini's relentless vision of democratic republics directly challenged the legitimacy of multinational dynastic empires (like the Austrian Empire).\n2. His widespread secret societies inspired revolutionary networks across Germany, France, Switzerland, and Poland, undermining conservative monarchies.",
        "ar_assertion": "Giuseppe Mazzini founded Young Italy in Marseilles and Young Europe in Berne.",
        "ar_reason": "Mazzini believed that Italy had to be forged into a single unified republic within a wider alliance of free nations.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Mazzini's secret societies were designed as practical instruments to achieve unified democratic republicanism."
    },
    ("rise-of-nationalism-in-europe", 6): {
        "concept": "greek independence",
        "sa_stem": "Explain the significance of the Greek War of Independence in mobilizing nationalist feelings among educated elites across Europe. Name the treaty that recognized Greek independence.",
        "sa_ans": "1. Greece had been part of the Ottoman Empire since the 15th century; the struggle mobilized European poets, artists, and nationalists who viewed Greece as the cradle of European civilization.\n2. The Treaty of Constantinople of 1832 recognized Greece as an independent nation.",
        "case_stem": "Context: The English poet Lord Byron organized funds and later went to fight in the Greek War of Independence, where he died of fever in 1824. West Europeans had immense sympathy for ancient Greek culture and supported Greek nationalists against Muslim Ottoman rule.\n\nQuestion: Analyse how romanticism and cultural solidarity contributed to the success of the Greek struggle for independence. State two distinct contributions.",
        "case_ans": "1. European artists and poets celebrated Greece as the cradle of European civilization and mobilized public opinion to support its struggle against an alien Ottoman empire.\n2. Western European philhellenes provided substantial financial resources, weapons, and volunteer fighters, culminating in the Treaty of Constantinople (1832).",
        "ar_assertion": "The Treaty of Constantinople of 1832 recognized Greece as an independent nation.",
        "ar_reason": "The Greek War of Independence had mobilized intense support from European artists, intellectuals, and liberals against the Ottoman Empire.",
        "ar_correct": "Option (b)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, but Reason (R) is a historical antecedent rather than the immediate legal clause of the treaty itself."
    },
    ("rise-of-nationalism-in-europe", 7): {
        "concept": "zollverein",
        "sa_stem": "What was the Zollverein? Explain two ways in which it contributed to German economic nationalism in the 1830s.",
        "sa_ans": "1. The Zollverein was a customs union formed in 1834 at the initiative of Prussia and joined by most German states.\n2. It abolished internal tariff barriers and reduced the number of currencies from over thirty to two, creating a unified national economic territory and stimulating railway construction.",
        "case_stem": "Context: In 1833, a merchant travelling from Hamburg to Nuremberg had to pass through 11 customs barriers and pay a customs duty of about 5% at each one. Weights and measures differed from state to state; an 'elle' of cloth in Frankfurt was 54.7 cm, but in Mainz it was 55.1 cm.\n\nQuestion: How did the economic conditions of pre-1834 Germany hinder trade, and how did the Zollverein resolve these obstacles?",
        "case_ans": "1. Multiple customs barriers, diverse currencies, and non-standard weights and measures caused endless calculation delays, increased transaction costs, and stifled commercial enterprise.\n2. The Zollverein unified the economic space by abolishing customs barriers, slashing currencies to two, and facilitating a national railway network that bound regional economies into a single market.",
        "ar_assertion": "A customs union called Zollverein was formed in 1834 at the initiative of Prussia.",
        "ar_reason": "It aimed to bind the economic interests of the German states together and create a unified national market.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The Zollverein was created specifically to eliminate regional trade barriers and foster economic unity."
    },
    ("rise-of-nationalism-in-europe", 8): {
        "concept": "frankfurt parliament",
        "sa_stem": "Explain the significance of the Frankfurt Parliament convened in 1848. Why did it ultimately fail to establish a unified German constitutional monarchy?",
        "sa_ans": "1. Significance: 831 elected middle-class representatives met at the Church of St. Paul in Frankfurt to draft a constitution for a unified Germany under a constitutional monarch.\n2. Cause of failure: Prussian King Friedrich Wilhelm IV rejected the crown offered to him, the assembly lost peasant support as it was dominated by the middle class, and troops were called in to disband it.",
        "case_stem": "Context: In the Frankfurt Parliament of 1848, women had actively participated in large numbers—forming associations, founding newspapers, and attending political meetings. Yet, when the parliament met at St. Paul's Church, women were admitted only as observers in the visitors' gallery.\n\nQuestion: What does the treatment of women at the Frankfurt Parliament reveal about the limitations of 1848 liberal movements? Give two points.",
        "case_ans": "1. It reveals that political liberalism remained socially conservative regarding gender, denying equal voting and legislative rights to women despite their active participation.\n2. The liberal middle-class leadership defined political agency primarily in terms of male property-owners, relegating women to a subordinate, observer status.",
        "ar_assertion": "The Frankfurt Parliament, convened in 1848 at St. Paul's Church, was disbanded by military intervention.",
        "ar_reason": "King Friedrich Wilhelm IV of Prussia accepted the constitutional crown offered by the Frankfurt Assembly and merged his army with the deputies.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is completely false. King Friedrich Wilhelm IV rejected the crown and joined other monarchs to oppose the elected assembly."
    },
    ("rise-of-nationalism-in-europe", 9): {
        "concept": "unification of italy",
        "sa_stem": "Outline the role played by Count Camillo de Cavour in the unification of Italy. Name the only Italian princely house ruling an Italian state prior to unification.",
        "sa_ans": "1. Role of Cavour: As Chief Minister of Sardinia-Piedmont, he engineered a shrewd diplomatic alliance with France, defeating Austrian forces in 1859 and uniting northern Italy.\n2. Ruling house: The House of Savoy ruled Sardinia-Piedmont under King Victor Emmanuel II.",
        "case_stem": "Context: During the mid-19th century, Italy was divided into seven states: Sardinia-Piedmont under Italian royalty, the north under Austrian Habsburgs, the centre under the Pope, and the south under the Bourbon kings of Spain. Giuseppe Garibaldi led the 'Expedition of the Thousand' (Red Shirts) into Sicily and Naples in 1860.\n\nQuestion: Explain how Giuseppe Garibaldi and the Red Shirts contributed to the final unification of Southern Italy. Give two points.",
        "case_ans": "1. Garibaldi led his volunteer army into the Kingdom of the Two Sicilies, winning the passionate support of local armed peasants to drive out the Spanish Bourbon rulers.\n2. He selflessly handed over the conquered southern territories to King Victor Emmanuel II, enabling the proclamation of a united Italy in 1861.",
        "ar_assertion": "In 1861, Victor Emmanuel II was proclaimed the king of united Italy.",
        "ar_reason": "Count Cavour's diplomacy and Giuseppe Garibaldi's armed campaigns had successfully liberated northern and southern Italy from foreign dynasties.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) is the direct historical explanation for the unification that led to Victor Emmanuel II being crowned king."
    },
    ("rise-of-nationalism-in-europe", 10): {
        "concept": "unification of germany",
        "sa_stem": "Describe the process of the unification of Germany under Otto von Bismarck. Name the three wars fought over seven years to achieve this unification.",
        "sa_ans": "1. Bismarck, the Chief Minister of Prussia, led unification using the Prussian army and bureaucracy through a policy of 'Blood and Iron'.\n2. Three wars fought over seven years: Against Denmark (1864), Austria (1866), and France (1870-71), all ending in Prussian victory, leading to Kaiser William I being proclaimed German Emperor in January 1871 at Versailles.",
        "case_stem": "Context: On 18 January 1871, in the unheated Hall of Mirrors in the Palace of Versailles, princes of the German states, army representatives, and Otto von Bismarck gathered to proclaim King William I of Prussia as Kaiser of the new German Empire.\n\nQuestion: Analyse why the proclamation of the German Empire at Versailles symbolized Prussian dominance over the newly unified nation. State two key modernizing priorities of the new state.",
        "case_ans": "1. It demonstrated the dominance of Prussian military power and monarchical leadership, which overshadowed democratic and liberal aspirations.\n2. The new German state placed strong emphasis on modernizing the currency, banking, legal, and judicial systems across Germany, modeled directly on Prussian standards.",
        "ar_assertion": "Otto von Bismarck is regarded as the architect of German unification.",
        "ar_reason": "He carried out the process of unification with the help of the Prussian army and bureaucracy through three victorious wars.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Bismarck's military and diplomatic strategy achieved German unification under Prussian leadership."
    },

    # -------------------------------------------------------------
    # Chapter 2: Nationalism in India
    # -------------------------------------------------------------
    ("nationalism-in-india", 1): {
        "concept": "first world war effects",
        "sa_stem": "Explain two major economic and political consequences of the First World War on India that fuelled nationalist unrest.",
        "sa_ans": "1. Economic: Huge increase in defence expenditure led to war loans, soaring taxes (customs duties raised and income tax introduced), and doubling of commodity prices between 1913 and 1918, causing extreme hardship.\n2. Political/Social: Forced recruitment of rural youth into the army caused widespread anger, compounded by acute food shortages and the 1920-21 influenza epidemic.",
        "case_stem": "Context: Between 1918 and 1921, crops failed across several Indian provinces, resulting in famine and starvation. According to the 1921 census, between 12 and 13 million people perished due to famines and the influenza pandemic, while wartime price inflation hit poor villagers hardest.\n\nQuestion: How did wartime economic distress prepare the ground for a mass nationalist movement under Mahatma Gandhi? State two reasons.",
        "case_ans": "1. Acute economic suffering, forced recruitment, and pandemic neglect eroded trust in British governance across both rural peasants and urban workers.\n2. When wartime hardships did not end after 1918 as promised, diverse social groups united behind Gandhi's novel method of mass satyagraha.",
        "ar_assertion": "The First World War led to a huge increase in defence expenditure by the colonial government in India.",
        "ar_reason": "To meet war costs, customs duties were raised and income tax was introduced for the first time in India.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) directly explains how the British administration financed its wartime defence expenditure."
    },
    ("nationalism-in-india", 2): {
        "concept": "satyagraha",
        "sa_stem": "Explain the core philosophy of 'Satyagraha' as conceptualized by Mahatma Gandhi. How did it differ from passive resistance?",
        "sa_ans": "1. Satyagraha is based on truth (Satya) and non-violence (Ahimsa); it emphasizes that if the cause is true and the struggle is against injustice, physical force is unnecessary.\n2. Unlike passive resistance, Satyagraha is not a weapon of the weak; it is an active spiritual and moral struggle that appeals to the conscience of the oppressor rather than inflicting physical injury.",
        "case_stem": "Context: In South Africa, Mahatma Gandhi organized Indian indentured labourers against racist discriminatory laws using a novel method of mass agitation which he termed 'Satyagraha'. Returning to India in January 1915, he applied this technique to local peasant struggles.\n\nQuestion: Explain why Mahatma Gandhi insisted that non-violence (Ahimsa) is the supreme dharma uniting all Indians. Give two arguments.",
        "case_ans": "1. Non-violence avoids reciprocal hatred, appealing directly to the moral conscience of the adversary to reveal truth without physical destruction.\n2. It provides a common moral platform that unites people of all religions, castes, and classes into an inclusive, mass freedom struggle.",
        "ar_assertion": "Mahatma Gandhi believed that the dharma of non-violence could unite all Indians.",
        "ar_reason": "Satyagraha relies on the power of truth and appeals to the conscience of the oppressor without seeking to inflict physical injury.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Non-violence as the core of satyagraha was seen by Gandhi as the universal bond for national unity."
    },
    ("nationalism-in-india", 3): {
        "concept": "champaran",
        "sa_stem": "Why did Mahatma Gandhi organize the Champaran Satyagraha in 1917? State the outcome of this movement.",
        "sa_ans": "1. Reason: To inspire peasants to struggle against the oppressive tinkathia plantation system, where European planters forced farmers to cultivate indigo on 3/20th of their land.\n2. Outcome: The government appointed an inquiry committee with Gandhi as a member; the planters agreed to refund 25% of illegal extractions, and within a few years, European planters abandoned their estates.",
        "case_stem": "Context: In 1916, Raj Kumar Shukla, a tenant farmer from Champaran in Bihar, persistently persuaded Mahatma Gandhi to visit Champaran and witness the plight of indigo cultivators oppressed by British planters.\n\nQuestion: How did Gandhi's intervention in Champaran transform Indian nationalist politics? State two significant outcomes.",
        "case_ans": "1. It marked the first successful application of civil disobedience and satyagraha on Indian soil, demonstrating that peasant grievances could be addressed non-violently.\n2. It established Gandhi as a leader of the rural masses, shifting the freedom struggle from elite urban legal debates to grassroots agrarian mobilization.",
        "ar_assertion": "Mahatma Gandhi travelled to Champaran in Bihar in 1917 to launch a satyagraha movement.",
        "ar_reason": "Peasants in Champaran were compelled under the tinkathia system to grow indigo on their land under oppressive European planters.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The oppression of indigo cultivators directly provoked Gandhi's Champaran satyagraha."
    },
    ("nationalism-in-india", 4): {
        "concept": "kheda",
        "sa_stem": "Explain the grievances of the peasants in the Kheda district of Gujarat in 1917-18 and the demand raised through their Satyagraha.",
        "sa_ans": "1. Grievances: Peasants were severely hit by widespread crop failure and a plague epidemic, leaving them unable to pay the steep land revenue.\n2. Demand: They demanded that revenue collection be completely suspended or remitted for the crisis year.",
        "case_stem": "Context: In Kheda (Gujarat), Vallabhbhai Patel, a lawyer from Ahmedabad, joined Mahatma Gandhi to organize peasant satyagraha. Peasants signed pledges refusing to pay revenue, braving confiscation of land and cattle.\n\nQuestion: How did the Kheda Satyagraha demonstrate agrarian solidarity, and what concession was eventually won?",
        "case_ans": "1. Peasants of all castes displayed steadfast unity, refusing to yield to government confiscation and social boycott of tax-collecting officials.\n2. The British administration conceded by issuing secret instructions that revenue should only be collected from those peasants who could afford to pay, remitting dues for the poor.",
        "ar_assertion": "The peasants of Kheda district in Gujarat demanded the relaxation of revenue collection in 1918.",
        "ar_reason": "Due to widespread crop failure and a plague epidemic, the peasants were unable to pay the state revenue.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Crop failure and epidemic made it impossible for Kheda farmers to meet revenue demands."
    },
    ("nationalism-in-india", 5): {
        "concept": "ahmedabad mill workers",
        "sa_stem": "Describe the causes and outcome of the Ahmedabad Cotton Mill Strike of 1918 organized by Mahatma Gandhi.",
        "sa_ans": "1. Cause: Mill workers demanded a 35% wage increase to cope with wartime inflation after mill owners unilaterally withdrew the plague bonus.\n2. Outcome: Gandhi undertook a hunger strike in support; the owners relented and granted the full 35% wage increase.",
        "case_stem": "Context: In 1918, Ahmedabad mill workers faced soaring wartime prices of food and clothing. When owners threatened to dismiss workers demanding higher pay, Gandhi guided the workers to observe non-violent strike discipline.\n\nQuestion: Analyse the significance of the Ahmedabad mill strike in extending Gandhian satyagraha to industrial urban labor. State two points.",
        "case_ans": "1. It demonstrated that Satyagraha could be successfully applied to urban industrial disputes and economic wage conflicts without violence.\n2. It highlighted Gandhi's method of combining hunger strikes with arbitration to appeal to the conscience of capitalist mill owners.",
        "ar_assertion": "In 1918, Mahatma Gandhi organized a satyagraha movement amongst cotton mill workers in Ahmedabad.",
        "ar_reason": "The mill workers were demanding a 35% wage increase to counter steep wartime price inflation.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The dispute over the plague bonus and wartime price inflation prompted Gandhi's satyagraha in Ahmedabad."
    },
    ("nationalism-in-india", 6): {
        "concept": "rowlatt act",
        "sa_stem": "What was the Rowlatt Act of 1919? Why was it denounced as 'Black Law' by Indians?",
        "sa_ans": "1. The Rowlatt Act (Anarchical and Revolutionary Crimes Act) was passed hurriedly through the Imperial Legislative Council despite unanimous Indian opposition.\n2. It gave the government enormous powers to repress political activities and allowed detention of political prisoners without trial for up to two years, violating habeas corpus.",
        "case_stem": "Context: Mahatma Gandhi called for a nationwide hartal on 6 April 1919 against the Rowlatt Act. Rallies were organized, workers went on strike in railway workshops, and shops closed down, marking the first nationwide mass political protest in India.\n\nQuestion: Why did the colonial government pass the Rowlatt Act despite fierce Indian resistance, and how did Indians respond? State two points.",
        "case_ans": "1. The colonial administration sought sweeping repressive powers to crush the rising nationalist movement and revolutionary activities after World War I.\n2. Indians responded with unprecedented unity across religious communities, organizing nationwide strikes, shop closures, and protest marches on 6 April 1919.",
        "ar_assertion": "Mahatma Gandhi decided to launch a nationwide satyagraha against the proposed Rowlatt Act in 1919.",
        "ar_reason": "The Rowlatt Act allowed the British government to arrest and detain political suspects without trial for two years.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The draconian detention provisions without trial directly caused the nationwide Rowlatt Satyagraha."
    },
    ("nationalism-in-india", 7): {
        "concept": "jallianwala bagh",
        "sa_stem": "Describe the tragic event of the Jallianwala Bagh massacre of 13 April 1919. What was General Dyer's stated objective?",
        "sa_ans": "1. Event: On Baisakhi day, a large crowd gathered at Jallianwala Bagh in Amritsar—some to protest the arrest of leaders Saifuddin Kitchlew and Satyapal, others to attend the Baisakhi fair. General Dyer blocked all exit points and ordered open fire on the unarmed crowd, killing hundreds.\n2. Objective: General Dyer stated his objective was to 'produce a moral effect' and strike terror into the minds of satyagrahis.",
        "case_stem": "Context: Following the Jallianwala Bagh massacre, crowds took to the streets in many north Indian towns. Strikes, clashes with police, and attacks on government buildings followed. The British government responded with brutal repression—satyagrahis were forced to rub their noses on the ground, crawl on the streets, and do salaam to sahibs, while villages like Gujranwala were bombed from the air.\n\nQuestion: How did the Jallianwala Bagh tragedy mark a definitive turning point in Mahatma Gandhi's attitude toward the British Empire? State two reasons.",
        "case_ans": "1. The unrepentant brutality of General Dyer and the humiliation of martial law shattered Gandhi's faith in British justice, leading him to demand complete self-rule (Swaraj).\n2. It convinced Gandhi that partial protests were inadequate, prompting him to launch the comprehensive Non-Cooperation Movement in alliance with the Khilafat cause.",
        "ar_assertion": "Rabindranath Tagore surrendered his knighthood in April 1919.",
        "ar_reason": "He felt immense pain and moral indignation over the brutal Jallianwala Bagh massacre in Amritsar.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Tagore renounced his knighthood specifically to protest the Jallianwala Bagh atrocities."
    },
    ("nationalism-in-india", 8): {
        "concept": "non-cooperation and khilafat",
        "sa_stem": "Why did Mahatma Gandhi combine the Khilafat issue with the Non-Cooperation Movement in 1920? State two key methods adopted during the movement.",
        "sa_ans": "1. Reason: To bring Hindus and Muslims together on a common national platform by supporting the Ali brothers (Muhammad Ali and Shaukat Ali) in defending the temporal powers of the Ottoman Caliph (Khalifa).\n2. Methods: Surrender of government-awarded titles, boycott of civil services, army, police, courts, legislative councils, schools, and foreign goods.",
        "case_stem": "Context: In his famous book 'Hind Swaraj' (1909), Mahatma Gandhi declared that British rule was established in India with the cooperation of Indians, and had survived only because of this cooperation. If Indians refused to cooperate, British rule in India would collapse within a year, and Swaraj would come.\n\nQuestion: How did the boycott of foreign goods during Non-Cooperation impact the Indian economy and textile sector? State two effects.",
        "case_ans": "1. The import of foreign cloth halved between 1920 and 1921, dropping in value from Rs 102 crore to Rs 57 crore as foreign cloth was boycotted and burnt in huge bonfires.\n2. Indian textile mills and handlooms saw a dramatic boom in production as people began wearing indigenous khadi.",
        "ar_assertion": "Mahatma Gandhi supported the Khilafat Movement led by Muhammad Ali and Shaukat Ali in 1920.",
        "ar_reason": "He saw it as an opportunity to unite Hindus and Muslims under the umbrella of a unified national movement.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Gandhi explicitly sought Hindu-Muslim unity by championing the Khilafat grievance."
    },
    ("nationalism-in-india", 9): {
        "concept": "civil disobedience and salt march",
        "sa_stem": "Explain the significance of the Salt March from Sabarmati to Dandi (1930). Why did Mahatma Gandhi choose salt as a symbol of protest?",
        "sa_ans": "1. Why salt: Salt was an essential food item consumed by rich and poor alike; the British monopoly over its manufacture and the salt tax was the most oppressive face of British rule.\n2. Significance: Gandhi marched 240 miles with 78 volunteers from Sabarmati to Dandi, breaking the salt law on 6 April 1930, marking the nationwide launch of the Civil Disobedience Movement.",
        "case_stem": "Context: On 31 January 1930, Mahatma Gandhi sent an eleven-point ultimatum letter to Viceroy Irwin. One of the central demands was the abolition of the salt tax. When the Viceroy ignored the demands, Gandhi embarked on the Dandi March.\n\nQuestion: Distinguish between the Non-Cooperation Movement (1920-22) and the Civil Disobedience Movement (1930-34). Mention two key differences.",
        "case_ans": "1. Non-Cooperation urged people only to refuse cooperation with the colonial administration (boycott schools, courts, goods), whereas Civil Disobedience explicitly urged people to break colonial laws (salt law, forest laws, tax evasion).\n2. Civil Disobedience involved active participation of large numbers of women in picketing and salt manufacturing, and prominent industrialist funding, which was far less visible in 1920-22.",
        "ar_assertion": "Mahatma Gandhi broke the colonial salt law at Dandi on 6 April 1930.",
        "ar_reason": "Salt was an essential item of food consumed equally by all classes, and the state tax on it affected every Indian citizen.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The universality of salt made it the perfect symbol for mass mobilization against colonial taxation."
    },
    ("nationalism-in-india", 10): {
        "concept": "different social groups",
        "sa_stem": "How did the rich peasants (like Patidars and Jats) and industrial working classes participate in the Civil Disobedience Movement?",
        "sa_ans": "1. Rich peasants (Patidars of Gujarat, Jats of UP): As commercial crop producers hit hard by falling prices and the Great Depression, they organized communities to refuse land revenue payments.\n2. Working class: Industrial workers generally stayed aloof except in Nagpur, but participated in strikes (railway workers in 1930, dockworkers in 1932) and wore Gandhi caps in mining areas of Chhota Nagpur.",
        "case_stem": "Context: In the countryside of Awadh, Baba Ramchandra led a peasant movement against oppressive talukdars and landlords who demanded exorbitant rents and unpaid forced labor (begar). In October 1920, the Oudh Kisan Sabha was formed, headed by Jawaharlal Nehru and Baba Ramchandra.\n\nQuestion: Explain how the peasants of Awadh interpreted the call of Swaraj. State two ways their actions diverged from Gandhian non-violence.",
        "case_ans": "1. Awadh peasants understood Swaraj as the abolition of begar, reduction of excessive land revenue, and redistribution of land to the tillers.\n2. In early 1921, the movement turned violent as houses of talukdars and merchants were attacked, bazaars were looted, and grain hoards were seized in Gandhi's name.",
        "ar_assertion": "The industrial working class participated in large numbers in the Civil Disobedience Movement throughout India, especially in Bombay.",
        "ar_reason": "The Congress was reluctant to include workers' demands in its programme for fear of alienating industrialist supporters.",
        "ar_correct": "Option (d)",
        "ar_sol": "Assertion (A) is false, but Reason (R) is true. Industrial workers did NOT participate in large numbers across India (except in Nagpur); they largely stayed away because Congress was closely aligned with wealthy industrialists."
    },

    # -------------------------------------------------------------
    # Chapter 3: The Making of a Global World (Board Subtopics 1 to 1.3)
    # -------------------------------------------------------------
    ("making-of-a-global-world", 1): {
        "concept": "pre-modern trade",
        "sa_stem": "Explain two ways in which human societies were interconnected in the pre-modern world before the sixteenth century.",
        "sa_ans": "1. Movement of people: Travellers, traders, priests, and pilgrims travelled vast distances for knowledge, opportunity, spiritual fulfillment, or to escape persecution.\n2. Exchange of goods and ideas: They carried goods, money, values, skills, ideas, inventions, as well as germs and diseases across continents.",
        "case_stem": "Context: From as early as 3000 BCE, an active coastal trade linked the Indus Valley civilization with present-day West Asia. For over a millennium, cowries (seashells) from the Maldives were used as a form of currency from China to West Africa.\n\nQuestion: What evidence exists to prove that globalization is not solely a modern phenomenon? Give two historical examples.",
        "case_ans": "1. The widespread circulation of Maldives cowrie shells as currency across China and East Africa demonstrates deep, ancient transcontinental economic networks.\n2. Coastal maritime trade between Harappan cities and Mesopotamia in the 3rd millennium BCE confirms long-distance maritime exchange thousands of years ago.",
        "ar_assertion": "The pre-modern world was characterized by vibrant long-distance connections despite primitive transport technology.",
        "ar_reason": "Travellers, traders, priests, and pilgrims carried goods, money, cultural ideas, religious teachings, and diseases across vast land and sea routes.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains Assertion (A). Intercontinental migration of merchants and religious figures forged these early global networks."
    },
    ("making-of-a-global-world", 2): {
        "concept": "food travels",
        "sa_stem": "Explain how food illustrates long-distance cultural exchange in the pre-modern world. Give two examples of foods that travelled across continents.",
        "sa_ans": "1. Noodles travelled west from China to become spaghetti, and Arab traders took pasta to fifth-century Sicily.\n2. Common foods like potatoes, maize, tomatoes, chillies, soya, and groundnuts were unknown in Europe and Asia until Christopher Columbus stumbled upon the Americas.",
        "case_stem": "Context: Many of our common foods were introduced to Europe and Asia only after the European discovery of the Americas. The humble potato transformed the lives of Europe's poorest peasants, enabling them to eat better and live longer.\n\nQuestion: Describe the tragedy of the Irish Potato Famine (1845-1849). What caused it, and what was its human toll?",
        "case_ans": "1. Cause: Ireland's poorest peasants had become so utterly dependent on potatoes that when a fungal disease destroyed the potato crop in the mid-1840s, they had no alternative food.\n2. Toll: Around one million people died of starvation in Ireland, and nearly double that number emigrated overseas in search of survival.",
        "ar_assertion": "Potatoes, tomatoes, and chillies were introduced into Europe and Asia only after the discovery of the Americas.",
        "ar_reason": "These staple crops were originally cultivated by the indigenous Native Americans.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). These crops were native to the Americas and entered global foodways after the Columbian exchange."
    },
    ("making-of-a-global-world", 3): {
        "concept": "conquest and disease",
        "sa_stem": "How did European conquerors (like the Spanish) use germs rather than conventional military weapons to conquer the Americas in the sixteenth century?",
        "sa_ans": "1. The native inhabitants of the Americas had lived in biological isolation for millennia and possessed no immunity against European diseases like smallpox.\n2. Smallpox spread rapidly inland ahead of European soldiers, devastating entire native communities and decimating resistance, making conquest easy.",
        "case_stem": "Context: In the sixteenth century, the Spanish conqueror Francisco Pizarro conquered the Inca empire in South America. Spanish soldiers carried smallpox on their persons, which proved far more lethal than guns or swords.\n\nQuestion: Explain why smallpox proved to be a 'deadly bioweapon' for the Spanish conquerors. State two reasons.",
        "case_ans": "1. Indigenous Americans lacked natural antibodies due to prolonged isolation, causing near 100% mortality rates in affected villages.\n2. Because Spanish conquerors were mostly immune to smallpox, the disease destroyed the native leadership and armies while leaving European soldiers unharmed.",
        "ar_assertion": "Smallpox proved to be a deadly conqueror of the indigenous populations of the Americas in the sixteenth century.",
        "ar_reason": "Because of their long isolation from the rest of the world, America's original inhabitants had no biological immunity against European germs.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Lack of immunity made European pathogens catastrophic for Native Americans."
    },
    ("making-of-a-global-world", 4): {
        "concept": "silk routes",
        "sa_stem": "Describe the significance of the 'Silk Routes' in connecting the pre-modern world. Mention two major commodities traded along these routes.",
        "sa_ans": "1. Significance: The Silk Routes were vibrant commercial and cultural networks linking Asia with Europe and northern Africa by overland trails and sea lanes.\n2. Commodities: Chinese silk and pottery, Indian textiles and spices flowed westward, while gold and silver flowed from Europe to Asia.",
        "case_stem": "Context: Historians have identified several silk routes, over land and by sea, knitting together vast regions of Asia and linking Asia with Europe and northern Africa. Along these trade routes, ideas, religions, and cultural practices also moved.\n\nQuestion: How did the Silk Routes act as pathways for cultural and religious dissemination? Give two examples.",
        "case_ans": "1. Buddhism emerged from eastern India and spread along the Silk Routes throughout Central Asia, China, and Southeast Asia.\n2. Early Christian missionaries and Muslim preachers travelled along these same trade routes to reach new lands in Asia.",
        "ar_assertion": "The Silk Routes connected vast overland and maritime regions of Asia with Europe and North Africa.",
        "ar_reason": "They were named after the Chinese silk cargoes that travelled westwards along these routes.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why historians designated these overland and maritime routes as the Silk Routes."
    },
    ("making-of-a-global-world", 5): {
        "concept": "indian ocean links",
        "sa_stem": "Explain the role of the Indian Ocean as a bustling commercial crossroad in pre-modern global trade before the arrival of Europeans.",
        "sa_ans": "1. For centuries, the Indian Ocean was a vibrant trade hub with goods, people, knowledge, and customs criss-crossing its waters between East Asia, India, and East Africa.\n2. The Indian subcontinent was central to these flows, serving as a crucial transshipment point for textiles, spices, precious stones, and metals.",
        "case_stem": "Context: Before the sixteenth century, the Indian Ocean was alive with seafaring merchants from India, China, the Arab world, and Southeast Asia. The entry of the Europeans redirected these trade flows towards Europe and reorganized mercantile dominance.\n\nQuestion: How did European entry into the Indian Ocean after Vasco da Gama alter pre-existing Asian trade networks? State two impacts.",
        "case_ans": "1. European naval powers used armed vessels to establish fortified trading posts (like Goa, Malacca, and Batavia), monopolizing lucrative spice trade routes.\n2. Independent Asian merchant networks were gradually subordinated to European chartered monopolies (Dutch and English East India Companies).",
        "ar_assertion": "The Indian subcontinent was central to the Indian Ocean trade network before the sixteenth century.",
        "ar_reason": "India provided a vital geographic crossroads and major export commodities such as fine cotton textiles, black pepper, and spices.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). India's central location and rich manufactured goods made it the hub of Indian Ocean commerce."
    },
    ("making-of-a-global-world", 6): {
        "concept": "migration",
        "sa_stem": "Explain why millions of Europeans fled to the Americas during the nineteenth century. Mention two primary 'push' factors.",
        "sa_ans": "1. Poverty and hunger: Widespread poverty, peasant landlessness, and frequent crop failures made survival in rural Europe precarious.\n2. Social problems: European cities were crowded, deadly infectious diseases were rampant, and thousands fled harsh religious persecution.",
        "case_stem": "Context: Until the nineteenth century, poverty and hunger were widespread across Europe. Slums were overcrowded and deadly epidemics were common. In the Americas, vast tracts of fertile agricultural land were cleared of native inhabitants and required labor.\n\nQuestion: How did trans-Atlantic migration transform the global economy in the nineteenth century? State two outcomes.",
        "case_ans": "1. Nearly 50 million people emigrated from Europe to the Americas, providing the agricultural and industrial labor needed to develop wheat and cotton frontiers.\n2. It integrated world food markets, allowing grain produced cheaply in the American plains to feed European industrial workers.",
        "ar_assertion": "In the nineteenth century, millions of people migrated from Europe to America and Australia.",
        "ar_reason": "Overcrowding, poverty, widespread diseases, and religious conflicts in Europe drove people to seek livelihoods in lands with abundant resources.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). European socio-economic pressures were the primary push factors driving transoceanic migration."
    },
    ("making-of-a-global-world", 7): {
        "concept": "colonial connections",
        "sa_stem": "Describe how European colonial conquest of the Americas opened up vast mineral wealth for global trade. Name the precious metal exported from Peru and Mexico.",
        "sa_ans": "1. Conquest opened up vast plantations and silver mines; the precious metal was silver, mined in Potosí (present-day Bolivia/Peru) and Mexico.\n2. This silver financed European trade with Asia, enhanced European financial power, and inspired legends of 'El Dorado', the fabled city of gold.",
        "case_stem": "Context: From the sixteenth century, silver mines at Potosí (Bolivia) and Mexico yielded immense wealth for Spain. However, this wealth came at the cost of the brutal enslavement and death of millions of indigenous mine workers.\n\nQuestion: How did American silver impact European trade with Asia in the 16th and 17th centuries? State two consequences.",
        "case_ans": "1. European merchants used American silver bullion to buy luxury spices, silks, and porcelain from China and India, where European manufactured goods had little demand.\n2. It fueled global price inflation in Europe and made Spain a dominant imperial superpower for over a century.",
        "ar_assertion": "Precious metals, particularly silver, from mines in Peru and Mexico enhanced Europe's wealth and financed its trade with Asia.",
        "ar_reason": "Asian empires like China and India had high demand for European manufactured textiles but refused American silver.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is false. Asian economies had immense demand for American silver bullion because they had little interest in European manufactured goods."
    },
    ("making-of-a-global-world", 8): {
        "concept": "new crops and population",
        "sa_stem": "Explain the role played by new American food crops in sustaining population growth and altering diets in Europe and Asia after 1500.",
        "sa_ans": "1. New crops like potatoes, sweet potatoes, maize, and cassava were calorically dense, hardy, and grew in poor soils where traditional grains often failed.\n2. In Europe, the introduction of the potato improved general nutrition, reduced susceptibility to famines, and directly contributed to the rapid growth of the working-class population.",
        "case_stem": "Context: Before the Columbian exchange, Europe had no tomatoes, potatoes, or maize, while Asia had no chillies or groundnuts. Today, these crops are deeply embedded in regional culinary identities.\n\nQuestion: How did the introduction of new food crops impact the economic survival of peasant communities? Give two specific historical examples.",
        "case_ans": "1. European peasants who cultivated potatoes on marginal plots survived severe grain shortages, improving life expectancy among the poorest laborers.\n2. In China and Africa, drought-resistant American maize and sweet potatoes expanded cultivation into dry, hilly regions, supporting population expansion.",
        "ar_assertion": "The introduction of the potato in Europe significantly improved the diet and survival rate of the poorest peasants.",
        "ar_reason": "Potatoes provided abundant carbohydrates and essential nutrients at low cultivation cost on marginal soils.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The high nutritional yield of potatoes directly alleviated chronic European peasant malnutrition."
    },
    ("making-of-a-global-world", 9): {
        "concept": "pre-modern global links",
        "sa_stem": "Highlight two key factors that caused China and India to be the world's richest countries until well into the eighteenth century.",
        "sa_ans": "1. Dominant manufacturing: China and India produced the finest manufactured goods—especially cotton and silk textiles, porcelain, and metalware—demanded worldwide.\n2. Favourable balance of trade: Both countries exported large surpluses of spices, textiles, and handicrafts, resulting in a steady inflow of gold and silver bullion.",
        "case_stem": "Context: Until well into the eighteenth century, China and India were the world's richest countries and pre-eminent in Asian trade. However, from the fifteenth century, China restricted overseas contacts and retreated into isolation.\n\nQuestion: Explain how China's retreat and the discovery of the Americas gradually shifted the centre of world trade westwards. State two reasons.",
        "case_ans": "1. China's withdrawal from maritime exploration reduced Asian naval dominance, creating commercial space for European trading powers.\n2. The exploitation of American silver, sugar, and cotton relocated lucrative trade circuits to the Atlantic Ocean, making Europe the new hub of global commerce.",
        "ar_assertion": "Until the eighteenth century, China and India were among the world's richest countries and dominated Asian trade.",
        "ar_reason": "Western European nations had far superior manufacturing capacity and exported high-tech goods to India and China throughout the seventeenth century.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is false. Europe had little manufacturing to offer Asia; trade was financed almost entirely by bullion from the Americas."
    },
    ("making-of-a-global-world", 10): {
        "concept": "global interconnectedness",
        "sa_stem": "Summarize how the global flows of trade, labour, and capital transformed the nineteenth-century world economy into an integrated system.",
        "sa_ans": "1. Flow of trade: Massive long-distance exchange of primary commodities (wheat, cotton, meat) and manufactured consumer goods.\n2. Flow of labour and capital: Migration of nearly 50 million people overseas to work on plantations and mines, supported by short- and long-term capital investments from financial centers like London.",
        "case_stem": "Context: In the nineteenth century, economists identified three flows or movements within international economic exchanges: the flow of trade in goods, the flow of labour (migration of people), and the movement of capital over long distances.\n\nQuestion: How did these three economic flows reinforce each other in the colonization of the Caribbean and South America? State two observations.",
        "case_ans": "1. British and European capital financed the clearing of forests and construction of railways and ports to export commodities like sugar and coffee.\n2. Indentured labourers from India and China were imported under bonded contracts to work on these plantations, supplying cheap labour for global consumer markets.",
        "ar_assertion": "The nineteenth-century world economy was characterized by three interconnected flows: trade, labour, and capital.",
        "ar_reason": "These three flows operated independently in isolated regional markets without mutual reinforcement.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is false. Economists emphasize that all three flows were deeply interconnected and mutually reinforced the globalized imperial economy."
    },

    # -------------------------------------------------------------
    # Chapter 4: The Age of Industrialisation (Periodic Assessment Only)
    # -------------------------------------------------------------
    ("age-of-industrialisation", 1): {
        "concept": "proto-industrialisation",
        "sa_stem": "What is meant by 'proto-industrialisation'? State two main characteristics of this production system.",
        "sa_ans": "1. Definition: The phase of large-scale industrial production before the coming of modern factories, organized for an international market.\n2. Characteristics: Production was decentralized across peasant households in the countryside rather than centralized in factories, controlled by urban merchants.",
        "case_stem": "Context: In 17th- and 18th-century Europe, town merchants began moving to the countryside, providing money to peasants and artisans, persuading them to produce for international markets because powerful urban craft guilds strictly regulated trade and prices in towns.\n\nQuestion: Why could merchants not expand production within European towns, and why did poor rural peasants welcome them? Give two reasons.",
        "case_ans": "1. In towns, powerful craft guilds maintained monopolies, trained apprentices, and restricted entry of new competitors with state backing.\n2. In the countryside, open fields were disappearing and commons were enclosed; poor cottagers needed additional income to supplement shrinking family farm holdings.",
        "ar_assertion": "Proto-industrial production was controlled by merchants, and goods were produced by vast numbers of producers working in family homes.",
        "ar_reason": "Powerful urban craft and trade guilds in European towns restricted the entry of new merchants and strictly controlled prices and production.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why merchants expanded cottage production in the countryside rather than within towns."
    },
    ("age-of-industrialisation", 2): {
        "concept": "factories",
        "sa_stem": "Describe the emergence of the factory system in 18th-century England. Name the inventor who created the cotton mill.",
        "sa_ans": "1. Emergence: Richard Arkwright created the cotton mill, bringing costly new machinery and all stages of production (carding, twisting, spinning, weaving) under one roof.\n2. Impact: It allowed centralized supervision, strict quality control, and careful monitoring of labor, which was impossible when production was dispersed in cottages.",
        "case_stem": "Context: Before Richard Arkwright's cotton mill, cloth production was dispersed across thousands of cottage homes. A merchant had to travel miles between spinners, weavers, and dyers. Centralized factories transformed this dynamic.\n\nQuestion: Analyse two major advantages that centralized factory production offered over the decentralized domestic system.",
        "case_ans": "1. Centralized supervision enabled mill managers to enforce strict work discipline, minimize waste, and maintain uniform quality standards.\n2. Concentrating all processes under one roof eliminated heavy transport and handling costs between scattered village cottage workers.",
        "ar_assertion": "The cotton mill created by Richard Arkwright revolutionized textile manufacturing in Britain.",
        "ar_reason": "It brought all production processes together under one roof and allowed careful supervision and quality control over labour.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The centralized mill layout replaced decentralized cottage inefficiencies."
    },
    ("age-of-industrialisation", 3): {
        "concept": "hand labour and machines",
        "sa_stem": "Why did Victorian British industrialists often prefer manual hand labour over expensive steam-powered machinery?",
        "sa_ans": "1. Abundant labour: Poor peasants and migrants moved to cities in large numbers, making human labour available at very low wages.\n2. Seasonal demand and market variety: Industries like gasworks, breweries, and bookbinding had seasonal demand, and Victorian elites preferred customized, intricately designed goods produced only by hand.",
        "case_stem": "Context: In nineteenth-century Britain, there was no shortage of human labour. Machines were costly, broke down frequently, and repairs were expensive. Machines were designed for producing standardized, uniform goods for a mass market, whereas the upper classes demanded individualized products.\n\nQuestion: Explain why hand-made products came to symbolize refinement and class in Victorian Britain. State two reasons.",
        "case_ans": "1. Hand-made goods were unique, customized, and finished with care, unlike machine-made items which were uniform and mass-produced for colonial export.\n2. Owning intricate, hand-crafted artifacts demonstrated wealth, social distinction, and discerning taste among Victorian aristocratic elites.",
        "ar_assertion": "Victorian industrialists in Britain preferred hand labour over machines in many consumer industries.",
        "ar_reason": "There was an abundance of poor migrant workers willing to work for low wages, and seasonal industries did not justify heavy capital investment in machinery.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Low wages and seasonal fluctuations made hand labour more cost-effective than steam machinery."
    },
    ("age-of-industrialisation", 4): {
        "concept": "industrialisation in britain",
        "sa_stem": "Explain why the pace of industrialisation was slow in Victorian Britain, despite major technological inventions.",
        "sa_ans": "1. Cotton and metal were dynamic, but even by the mid-19th century, less than 20% of the total British workforce was employed in technologically advanced industrial sectors.\n2. Traditional industries (food processing, building, pottery, glass) did not use steam machinery; technological changes were expensive and adopted cautiously by industrialists.",
        "case_stem": "Context: James Watt patented an improved steam engine in 1781, manufactured by Matthew Boulton. Yet, at the beginning of the nineteenth century, there were no more than 321 steam engines across the whole of England, mainly in coal, iron, and textile mills.\n\nQuestion: What does the slow adoption of the steam engine reveal about the nature of the early Industrial Revolution? Give two insights.",
        "case_ans": "1. New technology was not immediately embraced because machines were costly to purchase, difficult to maintain, and steam technology was prone to breakdown.\n2. The typical British worker in the mid-nineteenth century was not an urban machine operator but a traditional craftsperson or agricultural laborer.",
        "ar_assertion": "Steam engines spread rapidly and completely replaced manual labour across all British industries by 1800.",
        "ar_reason": "James Watt had patented an efficient steam engine, and industrialists immediately abandoned all traditional hand-manufacturing methods.",
        "ar_correct": "Option (d)",
        "ar_sol": "Both Assertion (A) and Reason (R) are false. Steam engines were adopted very slowly; by 1800 there were only 321 steam engines in all of England."
    },
    ("age-of-industrialisation", 5): {
        "concept": "indian textiles",
        "sa_stem": "Describe the pre-colonial dominance of Indian cotton and silk textiles in world trade. Name two major pre-colonial ports.",
        "sa_ans": "1. Dominance: Before machine industries, Indian hand-woven silk and cotton goods dominated the international market due to their incomparable fine quality.\n2. Pre-colonial ports: Surat on the Gujarat coast connected India to the Gulf and Red Sea ports, and Masulipatnam and Hooghly connected to Southeast Asian trade.",
        "case_stem": "Context: A vibrant pre-colonial network of export trade in Indian textiles was operated by Indian merchants and bankers. They financed production, carried goods from inland weavers, and supplied export cargo to ships at Surat and Hooghly.\n\nQuestion: How did European trading companies systematically dismantle this Indian-controlled maritime merchant network? State two mechanisms.",
        "case_ans": "1. European companies secured exclusive trade concessions and monopolies from local courts, sidelining independent Indian merchant syndicates.\n2. They shifted maritime trade to new colonial port cities (Bombay and Calcutta) which they controlled militarily and commercially, causing traditional ports like Surat to decay.",
        "ar_assertion": "Before the establishment of British machine industries, Indian hand-made textiles dominated global markets.",
        "ar_reason": "Indian cotton and silk goods possessed exceptionally fine texture and craftsmanship that no other region could produce.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Superior raw cotton and artisanal spinning produced unrivalled fine fabrics."
    },
    ("age-of-industrialisation", 6): {
        "concept": "manchester goods",
        "sa_stem": "Explain the devastating impact of the import of Manchester machine-made cotton goods on Indian handloom weavers in the nineteenth century.",
        "sa_ans": "1. Collapse of export market: British protective import duties closed British markets to Indian handloom cloth.\n2. Inundation of domestic market: Cheap, machine-made cottons from Manchester flooded Indian bazaars; Indian weavers could not compete with their low prices and faced severe shortages of raw cotton.",
        "case_stem": "Context: In 1811-12, piece-goods accounted for 33% of India's total exports; by 1850-51, they were no more than 3%. Conversely, imports of British cotton goods into India rose from 31% in 1850 to over 50% in the 1870s.\n\nQuestion: Analyse two major crises that Indian handloom weavers faced simultaneously by the 1860s.",
        "case_ans": "1. Their domestic and export markets collapsed simultaneously under the deluge of cheap British machine-spun cloth.\n2. During the American Civil War, raw cotton exports from India surged to Britain, causing raw cotton prices in India to skyrocket and starving local weavers of yarn.",
        "ar_assertion": "By the 1850s, Indian handloom weavers faced widespread unemployment and ruin.",
        "ar_reason": "Cheap Manchester machine-made cloth flooded Indian markets, and high tariffs blocked Indian cloth exports to Britain.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). British tariff policies and factory competition destroyed traditional Indian handloom livelihoods."
    },
    ("age-of-industrialisation", 7): {
        "concept": "indian entrepreneurs",
        "sa_stem": "Name two early Indian pioneer entrepreneurs of the nineteenth century and explain how they accumulated initial capital to set up modern industries.",
        "sa_ans": "1. Entrepreneurs: Dwarkanath Tagore in Bengal and Jamsetjee Nusserwanjee Tata (or Dinshaw Petit) in Bombay.\n2. Capital accumulation: They accumulated initial capital through trade networks with China (exporting opium and raw cotton) and by providing shipping and banking services to British merchant houses.",
        "case_stem": "Context: Dwarkanath Tagore set up six joint-stock companies in Bengal in the 1830s and 1840s, investing in coal mining, banking, and shipping. In Bombay, Parsis like Dinshaw Petit and J.N. Tata built massive industrial empires in textiles and steel.\n\nQuestion: How did colonial racial discrimination constrain Indian entrepreneurs in the late nineteenth century? State two restrictions.",
        "case_ans": "1. Indian businessmen were barred from trading with Europe in manufactured goods, being relegated strictly to exporting raw materials (raw cotton, opium, wheat, indigo).\n2. They were excluded from managing agencies and colonial chambers of commerce controlled exclusively by British elites.",
        "ar_assertion": "Dwarkanath Tagore believed that India would develop through westernisation and industrialisation, setting up joint-stock enterprises in Bengal.",
        "ar_reason": "Colonial policies granted Indian merchants equal access to European markets and allowed them to command British shipping lines.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is false. British colonial regulations deliberately marginalized Indian entrepreneurs and barred them from European shipping and export cartels."
    },
    ("age-of-industrialisation", 8): {
        "concept": "workers",
        "sa_stem": "Describe the harsh realities of life for industrial mill workers in nineteenth-century Indian cities like Bombay and Ahmedabad.",
        "sa_ans": "1. Employment insecurity: Getting a job depended on the whim of a 'Jobber', an influential headman who took bribes and controlled entry into the mills.\n2. Living conditions: Workers endured 12-to-14 hour workdays in humid, unventilated sheds, living in cramped, unsanitary single-room tenements called 'chawls'.",
        "case_stem": "Context: As news of mill jobs spread, thousands of impoverished peasants from Konkan and Ratnagiri travelled to Bombay seeking employment. However, the number seeking work was always far greater than the jobs available.\n\nQuestion: Explain the role and power of the 'Jobber' in Indian mills. State two ways jobbers exercised control over workers.",
        "case_ans": "1. Jobbers recruited workers from their home villages, arranged their housing, and loaned money during financial emergencies.\n2. They abused their gatekeeping authority by demanding regular bribes, gifts, and unquestioning loyalty, dominating the lives of mill laborers.",
        "ar_assertion": "Getting a job in an Indian textile mill was relatively easy for rural migrants in the nineteenth century.",
        "ar_reason": "Industrialists appointed 'Jobbers' who recruited village acquaintances and helped them settle in urban mill districts.",
        "ar_correct": "Option (d)",
        "ar_sol": "Assertion (A) is false, but Reason (R) is true. Getting a mill job was extremely difficult due to vast labor surpluses, and jobbers exploited this scarcity to extract bribes."
    },
    ("age-of-industrialisation", 9): {
        "concept": "advertising and markets",
        "sa_stem": "How did British and Indian manufacturers use advertisements and imagery to create new consumer markets for their products?",
        "sa_ans": "1. Labels and calendars: Manchester manufacturers put labels like 'Made in Manchester' and printed images of Indian gods and goddesses (Krishna, Saraswati) to make foreign cloth familiar and respectable.\n2. Calendars: Illustrated calendars were hung in homes, tea shops, and poor dwellings, ensuring that the brand was seen throughout the year by literate and illiterate alike.",
        "case_stem": "Context: Advertisements make products appear desirable and necessary. In the late 19th and early 20th centuries, Indian manufacturers used advertisements depicting historic figures like Shivaji and Maharana Pratap alongside the message of Swadeshi.\n\nQuestion: How did advertisements become vehicles of the nationalist message of Swadeshi? Give two explanations.",
        "case_ans": "1. Advertisements explicitly proclaimed: 'If you care for the nation, then buy products that are made in India,' turning consumer choice into an act of patriotic defiance.\n2. Depicting national heroes on Indian-made soaps and cloth positioned Indian industries as instruments of national regeneration against colonial exploitation.",
        "ar_assertion": "British manufacturers used images of Indian gods and goddesses on fabric labels exported to India.",
        "ar_reason": "They wanted to make unfamiliar machine-made foreign goods appear familiar and socially acceptable to Indian consumers.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Using Hindu deities on labels was a deliberate marketing tactic to foster brand trust among religious Indian consumers."
    },
    ("age-of-industrialisation", 10): {
        "concept": "industrial change",
        "sa_stem": "Explain two major ways in which the First World War transformed industrial production in India in favor of indigenous mills.",
        "sa_ans": "1. Collapse of British imports: British factories were reorganized to produce wartime supplies, causing British imports into India to plummet and leaving a vast domestic market open to Indian mills.\n2. Wartime contracts: Indian mills were called upon to supply war materials—jute bags, cloth for army uniforms, tents, leather boots, and saddles—leading to multiple shifts and industrial expansion.",
        "case_stem": "Context: The First World War created a dramatic turning point for Indian industrial development. While Britain struggled with post-war economic debt and lost its industrial pre-eminence, Indian industrialists consolidated their position.\n\nQuestion: Why could British industry never recapture its pre-war monopoly in the Indian market after 1918? State two reasons.",
        "case_ans": "1. Britain was economically burdened by massive war debts and could not compete with modernizing economies like the United States and Japan.\n2. Indian industrialists had expanded factory capacities, captured the home market, and successfully demanded protective tariff duties from the colonial state.",
        "ar_assertion": "The First World War gave a tremendous boost to Indian industrial production.",
        "ar_reason": "British mills were busy meeting wartime military needs, which drastically reduced British exports to India and allowed Indian factories to supply the home market.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The war severed British civilian imports, providing Indian industries with captive domestic demand."
    },

    # -------------------------------------------------------------
    # Chapter 5: Print Culture and the Modern World
    # -------------------------------------------------------------
    ("print-culture-modern-world", 1): {
        "concept": "east asian printing",
        "sa_stem": "Describe the earliest form of print technology developed in East Asia. Name the oldest printed book of Japan.",
        "sa_ans": "1. Technology: Hand-printing technology developed in China, Japan, and Korea from AD 594; books were printed by rubbing paper against inked woodblocks (accordion book format).\n2. Oldest Japanese book: The Buddhist 'Diamond Sutra', printed in AD 868, containing six sheets of text and woodcut illustrations.",
        "case_stem": "Context: For centuries, imperial China was the largest producer of printed material. The imperial state sponsored massive civil service examinations to recruit personnel, printing millions of textbooks for candidates across the empire.\n\nQuestion: How did the expansion of urban culture in seventeenth-century China diversify the reading public and print culture? Give two examples.",
        "case_ans": "1. Print was no longer confined to scholar-officials; merchants used print in everyday business trade to collect market data and track goods.\n2. Fictional narratives, poetry, romantic plays, and autobiographies became popular leisure reading, especially among educated women who began publishing their own poetry.",
        "ar_assertion": "The Buddhist Diamond Sutra is the oldest surviving printed book of Japan, printed in AD 868.",
        "ar_reason": "Woodblock printing technology was brought from China to Japan by Buddhist missionaries around AD 768-770.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains how woodblock printing reached Japan, enabling the printing of the Diamond Sutra."
    },
    ("print-culture-modern-world", 2): {
        "concept": "gutenberg press",
        "sa_stem": "Describe how Johannes Gutenberg developed the first modern printing press in Mainz, Germany. Name the first book he printed.",
        "sa_ans": "1. Development: Gutenberg adapted olive and wine press screw mechanisms and used his goldsmithing skills to cast metal types for each letter of the alphabet, inventing movable type around 1448.\n2. First book: The Gutenberg Bible; about 180 copies were printed over three years, which was considered extraordinarily fast for that era.",
        "case_stem": "Context: Between 1450 and 1550, printing presses were set up in most countries of Europe. Printers from Germany travelled across Europe seeking work. In the second half of the fifteenth century, 20 million copies of printed books flooded European markets.\n\nQuestion: Compare hand-written manuscripts with Gutenberg's movable type printing. State two distinct advantages of Gutenberg's press.",
        "case_ans": "1. Hand-written manuscripts were labor-intensive, fragile, expensive, and slow to copy, whereas Gutenberg's press could produce hundreds of exact copies rapidly at low cost.\n2. Movable metal type enabled standardization of spelling, typography, and layout, making books affordable to ordinary townsfolk beyond wealthy aristocrats.",
        "ar_assertion": "Johannes Gutenberg invented the movable type printing press in Mainz, Germany, in the 1430s.",
        "ar_reason": "He adapted the design of the olive and wine press and used his experience as a goldsmith to cast metal letter moulds.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the mechanical and technical origin of Gutenberg's press."
    },
    ("print-culture-modern-world", 3): {
        "concept": "print revolution",
        "sa_stem": "What was the 'Print Revolution'? How did it transform the relationship between information, knowledge, and ordinary European citizens?",
        "sa_ans": "1. Definition: It was not merely a mechanical development, but a profound transformation that democratized knowledge, created a new reading public, and altered popular consciousness.\n2. Impact: It transformed a culture of oral hearing into a culture of silent reading; ideas could now circulate rapidly, sparking critical public debate and skepticism towards authority.",
        "case_stem": "Context: Before the print revolution, reading was restricted to the elite. Sacred texts were heard by the illiterate majority through public readings, folk ballads, and tavern recitations. Printers bridged the oral and reading cultures by publishing illustrated ballads and folk tales.\n\nQuestion: How did printers ensure that illiterate and semi-literate people could participate in the new print culture? State two techniques.",
        "case_ans": "1. Printers published popular ballads and folk tales richly illustrated with woodcuts, which were sung and recited at village gatherings and city taverns.\n2. In this way, oral culture was preserved in print, and print culture was experienced collectively by those who could not read individually.",
        "ar_assertion": "The print revolution created a new reading public across Europe.",
        "ar_reason": "With the printing press, the cost of books dropped drastically, time and labour required to produce copies plummeted, and multiple copies could reach wider audiences.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Cheaper production and wider availability directly created the mass reading public."
    },
    ("print-culture-modern-world", 4): {
        "concept": "religious debate",
        "sa_stem": "Explain the role of print culture in initiating the Protestant Reformation. Mention Martin Luther's famous 1517 text.",
        "sa_ans": "1. In 1517, the religious reformer Martin Luther wrote the 'Ninety-Five Theses' criticizing the corrupt practices and sale of indulgences by the Roman Catholic Church, posting it on the Wittenberg church door.\n2. A printed copy was quickly reproduced in thousands of copies; Luther's vernacular German translation of the New Testament sold 5,000 copies in three weeks, launching the Protestant Reformation.",
        "case_stem": "Context: Martin Luther famously declared: 'Printing is the ultimate gift of God and the greatest one.' Print enabled ordinary believers to read scripture directly in their mother tongue rather than relying on Latin interpretations by Catholic priests.\n\nQuestion: Why did conservative Catholic church authorities react with deep alarm to the spread of printed religious texts? State two reasons.",
        "case_ans": "1. They feared that unrestrained printing of heretical ideas would undermine the spiritual authority of the Pope and dismantle church hierarchy.\n2. Individual interpretation of the Bible encouraged ordinary people (like the miller Menocchio) to formulate rebellious theological views, challenging institutional dogmas.",
        "ar_assertion": "Martin Luther's Ninety-Five Theses led to the division of the Catholic Church and the birth of the Protestant Reformation.",
        "ar_reason": "Print allowed Luther's ideas to be reproduced rapidly in thousands of copies and read widely across German principalities.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains how print technology amplified Luther's theological protest into a pan-European reformation."
    },
    ("print-culture-modern-world", 5): {
        "concept": "censorship",
        "sa_stem": "Why did the Roman Catholic Church establish the 'Index of Prohibited Books' in 1559? Mention the Italian miller whose trial exemplified this conflict.",
        "sa_ans": "1. Reason: Alarmed by popular religious interpretations and heretical books circulating among ordinary readers, the Church sought to enforce strict doctrinal orthodoxy.\n2. The Italian miller was Menocchio, who reinterpreted the Bible and developed a theology of creation that enraged the Inquisition; he was hauled up twice and ultimately executed.",
        "case_stem": "Context: In the sixteenth century, Menocchio, a miller in northern Italy, began reading books available in his locality. He reinterpreted the message of the Bible and formulated a view of God and creation that enraged the Roman Catholic Church. The Inquisition executed him for heresy.\n\nQuestion: What does Menocchio's execution demonstrate about the anxieties of the Catholic Church in the sixteenth century? State two observations.",
        "case_ans": "1. It demonstrates that the Church was terrified of working-class literacy and unauthorized, personal interpretations of divine scripture.\n2. To protect its monopoly on truth, the Church imposed formal censorship, culminating in the 1559 Index of Prohibited Books.",
        "ar_assertion": "The Roman Catholic Church compiled the Index of Prohibited Books from 1559 onwards.",
        "ar_reason": "Printed books were spreading heretical religious ideas that challenged orthodox Catholic dogma and papal authority.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Prohibiting books was a defensive censorship mechanism against heretical print circulation."
    },
    ("print-culture-modern-world", 6): {
        "concept": "print in india",
        "sa_stem": "Describe the arrival of the printing press in India. Who brought it, where was it set up, and what were the first languages printed?",
        "sa_ans": "1. Arrival: The printing press first arrived in Goa in the mid-16th century with Portuguese Jesuit missionaries.\n2. Languages: Jesuit priests learned Konkani and printed several tracts; by 1674, about 50 books were printed in Konkani and Kanara languages, followed by Tamil and Malayalam texts by Dutch Protestant missionaries.",
        "case_stem": "Context: In 1780, James Augustus Hickey began publishing the 'Bengal Gazette', describing it as 'a weekly political and commercial paper open to all parties, but influenced by none.' It was an independent commercial venture free from colonial government control.\n\nQuestion: Why did Governor-General Warren Hastings persecute James Augustus Hickey and seize his press? State two reasons.",
        "case_ans": "1. Hickey published critical gossip about the private lives and financial scandals of senior British East India Company officials, infuriating Hastings.\n2. Hastings was determined to protect the imperial image of the Company and suppress independent journalistic scrutiny in colonial India.",
        "ar_assertion": "The printing press first arrived in India in Goa with Portuguese Jesuit priests.",
        "ar_reason": "Jesuit missionaries learned local Indian languages like Konkani and Tamil to print religious tracts and spread Christianity.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains the missionary motive that led to the introduction of print in Goa."
    },
    ("print-culture-modern-world", 7): {
        "concept": "vernacular press",
        "sa_stem": "Explain the significance of the Vernacular Press Act passed by Lord Lytton in 1878. What was it modeled on?",
        "sa_ans": "1. Modeled on: It was modeled directly on the repressive Irish Press Laws.\n2. Significance: It provided the colonial government with tyrannical rights to censor reports and editorials in vernacular newspapers, confiscating printing presses if a paper published 'seditious' anti-government articles.",
        "case_stem": "Context: After the revolt of 1857, the attitude of the colonial government to freedom of the press turned aggressively hostile. As nationalist vernacular newspapers grew assertive—criticizing British famine policies and imperial misrule—the Vernacular Press Act of 1878 was passed.\n\nQuestion: How did nationalist journalists evade or resist the repressive provisions of the Vernacular Press Act? Give two historical examples.",
        "case_ans": "1. The Amrita Bazar Patrika overnight transformed itself from a Bengali weekly into an English-language newspaper to escape the Vernacular Press Act.\n2. Leaders like Bal Gangadhar Tilak continued writing fearless articles in 'Kesari', inspiring nationwide protests when he was imprisoned in 1908.",
        "ar_assertion": "The British government passed the Vernacular Press Act in 1878.",
        "ar_reason": "Vernacular newspapers had become intensely nationalist, exposing colonial economic exploitation and misrule to the Indian masses.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). The growth of critical vernacular journalism prompted Lytton's draconian censorship law."
    },
    ("print-culture-modern-world", 8): {
        "concept": "women and print",
        "sa_stem": "Explain how print culture contributed to women's education and social reform in nineteenth-century India. Mention two prominent women autobiographers.",
        "sa_ans": "1. Impact: Liberal fathers and husbands began educating women at home, and journals published syllabuses, articles, and reading lists tailored for women's self-study.\n2. Autobiographers: Rashsundari Debi (who secretly learned to read and wrote 'Amar Jiban' in Bengali, 1876) and Kailashbashini Debi (who wrote about the misery of secluded Hindu women).",
        "case_stem": "Context: Conservative Hindus feared that an educated woman would become a widow, while conservative Muslims feared that educated women would be corrupted by reading Urdu romances. Yet, courageous women defied family bans to master the written word.\n\nQuestion: Describe how Rashsundari Debi secretly learned to read, and evaluate the historical importance of her autobiography 'Amar Jiban'.",
        "case_ans": "1. Learning secretly: Confined to household domesticity, Rashsundari Debi taught herself to read in secret by matching alphabets while cooking in her kitchen.\n2. Historical importance: 'Amar Jiban' (1876) was the first full-length autobiography published in the Bengali language, providing an authentic account of the oppressive life of a 19th-century married woman.",
        "ar_assertion": "Rashsundari Debi wrote 'Amar Jiban', published in 1876, which was the first full-length autobiography in Bengali.",
        "ar_reason": "She was encouraged openly by conservative society and received formal university education in Calcutta.",
        "ar_correct": "Option (c)",
        "ar_sol": "Assertion (A) is true, but Reason (R) is false. Rashsundari Debi learned to read in complete secrecy within her kitchen amidst fierce social opposition to female literacy."
    },
    ("print-culture-modern-world", 9): {
        "concept": "print and reform",
        "sa_stem": "Describe the bitter religious and social debates carried out through print between Hindu reformers and orthodox conservatives in early 19th-century Bengal.",
        "sa_ans": "1. Reformers: Raja Rammohan Roy published the 'Sambad Kaumudi' from 1821, campaigning aggressively against Sati, child marriage, idolatry, and caste oppression.\n2. Orthodox response: Hindu conservatives established the 'Samachar Chandrika' to defend traditional customs and orthodox rituals against reformist critique.",
        "case_stem": "Context: In northern India, the Ulama were deeply anxious about the collapse of Muslim dynasties and feared that colonial rulers would encourage conversion or change personal laws. In 1867, the Deoband Seminary was founded.\n\nQuestion: How did Muslim religious scholars utilize cheap Urdu lithographic printing to preserve Islamic traditions? State two methods.",
        "case_ans": "1. The Deoband Seminary published thousands of fatwas explaining the everyday conduct of Muslims and clarifying religious doctrines in Urdu.\n2. Cheap lithographic presses enabled the mass circulation of affordable Urdu translations of the Quran and Hadith to ordinary Muslim households.",
        "ar_assertion": "Raja Rammohan Roy published 'Sambad Kaumudi' from 1821 to debate social issues.",
        "ar_reason": "He used print to advocate social reforms, including the abolition of Sati and widow remarriage.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why Rammohan Roy established 'Sambad Kaumudi'."
    },
    ("print-culture-modern-world", 10): {
        "concept": "nationalism and print",
        "sa_stem": "Explain how print culture helped mobilize public opinion and foster a Pan-Indian national identity against British colonial rule.",
        "sa_ans": "1. Connecting regions: Print connected people living in distant provinces, reporting colonial atrocities in one region to readers across India, creating shared national outrage.\n2. Championing self-rule: Nationalist leaders like Bal Gangadhar Tilak used newspapers like 'Kesari' and 'Mahratta' to advocate Swaraj, boycott foreign goods, and mobilize the masses.",
        "case_stem": "Context: Despite brutal colonial censorship, nationalist newspapers proliferated across all parts of India. When Punjab revolutionaries were deported in 1907, Bal Gangadhar Tilak wrote fiercely sympathetic articles in his Marathi newspaper 'Kesari', which led to his imprisonment in Mandalay.\n\nQuestion: Why was print an indispensable instrument for the Indian national movement? State two reasons.",
        "case_ans": "1. Print popularized national symbols, patriotic songs (like Vande Mataram), and heroic historical narratives, building a common collective imagination.\n2. It acted as an open forum for public debate where colonial policies could be scrutinized, countered, and rejected non-violently by the educated public.",
        "ar_assertion": "Nationalist newspapers like 'Kesari' and 'The Hindu' helped foster a sense of pan-Indian nationalism.",
        "ar_reason": "They reported colonial excesses from different regions, creating empathy, political consciousness, and a shared anti-colonial identity among Indians.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Print unified regional grievances into a cohesive national consciousness."
    }
}
