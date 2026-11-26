# -*- coding: utf-8 -*-
"""
Audited content and verified corrections for Economics (Chapters 1 to 4)
Provides refined Short Answer prompts, authentic Case vignettes, and verified Assertion-Reason pairs.
"""

ECONOMICS_CONCEPTS = {
    # -------------------------------------------------------------
    # Chapter 1: Development
    # -------------------------------------------------------------
    ("development", 1): {
        "concept": "development goals",
        "sa_stem": "Explain why different categories of people have different notions of development. Give one example of development goals for a landless rural labourer and a prosperous farmer from Punjab.",
        "sa_ans": "1. Why different: People seek things that are most important for them, i.e., that which can fulfill their specific life aspirations and needs, which depend directly on their current life situations.\n2. Landless rural labourer: More days of work and better wages; quality basic education for their children in local schools; no social discrimination in the village.\n3. Prosperous Punjab farmer: High family income through higher support prices for their crops, and cheap migrant labour to ensure high agricultural profits so their children can study abroad.",
        "case_stem": "Context: Different persons can have different developmental goals. What may be development for one may not be development for the other. It may even be destructive for the other.\n\nQuestion: Explain the concept of 'conflicting development goals' with reference to the construction of a large hydroelectric dam. How does it benefit industrialists while harming local tribal farmers?",
        "case_ans": "1. Industrialists desire large dams to generate abundant electricity to run factories and maximize profits.\n2. However, the dam submerges the ancestral agricultural land and forests of indigenous tribals, displacing them from their homes and destroying their traditional livelihoods.",
        "ar_assertion": "Different persons can have different developmental goals.",
        "ar_reason": "Each person seeks those things that are most needed to fulfill their particular life situation, desires, and material aspirations.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Divergent life situations naturally produce divergent developmental priorities."
    },
    ("development", 2): {
        "concept": "income and non-income goals",
        "sa_stem": "Why do people look at a 'mix of goals' rather than only income when evaluating overall development and job quality? Give three examples of non-income goals.",
        "sa_ans": "1. Mix of goals: While people desire regular work, better wages, and decent price for crops (money/income to buy goods), money alone cannot buy all the things that make life meaningful; quality of life depends equally on non-material things.\n2. Three non-income goals: Equal treatment and dignity in society, freedom and security, respectful working atmosphere, opportunity to learn, and absence of discrimination.",
        "case_stem": "Context: If you get a job in a far off place, before accepting it you would try to consider many factors, apart from income, such as facilities for your family, working atmosphere, or opportunity to learn. A job may give you less pay but may offer regular employment that enhances your sense of security.\n\nQuestion: Why is a high-paying job with zero job security and hazardous working conditions not considered genuine human development? State two arguments.",
        "case_ans": "1. Constant fear of sudden dismissal, severe physical danger, and lack of healthcare destroy personal peace of mind, physical well-being, and family stability.\n2. Human development measures the comprehensive flourishing of a person, not merely the monetary compensation received for high-risk exploitation.",
        "ar_assertion": "For development, people look at a mix of goals rather than just income.",
        "ar_reason": "Non-material factors such as freedom, security, respect, equal treatment, and a pollution-free environment are essential for overall quality of life.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Non-monetary social goods are foundational to human happiness."
    },
    ("development", 3): {
        "concept": "per capita income",
        "sa_stem": "Define 'Per Capita Income' (Average Income). How is it calculated, and how does the World Bank use it to classify countries in its World Development Reports?",
        "sa_ans": "1. Definition & Calculation: Total national income of the country divided by its total population: $\\text{Per Capita Income} = \\frac{\\text{Total National Income}}{\\text{Total Population}}$.\n2. World Bank classification (World Development Report):\n   - High-income / Rich countries: Countries with per capita income of US$ 13,845 per annum and above.\n   - Low-income countries: Countries with per capita income of US$ 1,135 per annum or less.\n   - India is classified as a low-middle-income country because its per capita income is around US$ 2,500.",
        "case_stem": "Context: In World Development Reports, brought out by the World Bank, per capita income criterion is used in classifying countries. Countries with per capita income of US$ 13,845 per annum and above are called high-income or rich countries, and those with per capita income of US$ 1,135 or less are called low-income countries.\n\nQuestion: Why does the World Bank use Per Capita Income in US Dollars rather than local national currencies to compare development across countries? State two reasons.",
        "case_ans": "1. Using a single standardized international currency (US Dollars at Purchasing Power Parity) eliminates distortions caused by differing national currency denominations and exchange rates.\n2. It provides a common monetary benchmark to rank and compare the average economic output per citizen across nations.",
        "ar_assertion": "Per capita income is calculated by dividing the total national income of a country by its total population.",
        "ar_reason": "Per capita income allows a comparison of average earning capacity across countries regardless of differences in total population size.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why dividing by population is necessary for meaningful cross-country comparison."
    },
    ("development", 4): {
        "concept": "average and inequality",
        "sa_stem": "What is the major limitation of using 'Average Income' (Per Capita Income) as the sole measure of national development? Illustrate with a brief example.",
        "sa_ans": "1. Major limitation: While averages are useful for comparison, they hide severe inequalities and disparities in the distribution of income among citizens.\n2. Example: Consider two countries A and B with five citizens each. In Country A, incomes are 9,500, 10,500, 9,800, 10,000, 10,200 (average = 10,000; equitable society without extreme poverty or wealth). In Country B, incomes are 500, 500, 500, 500, 48,000 (average = 10,000; one multi-millionaire and four destitute beggars). Average income is identical (10,000), but citizens in Country A enjoy a far higher general standard of living.",
        "case_stem": "Context: While averages are useful for comparison, they also hide disparities. Two countries may have the same per capita income, but in one country people are equitably placed with neither extreme wealth nor extreme poverty, while in the other, a tiny elite owns 90% of the wealth.\n\nQuestion: Why is a country with high per capita income but extreme income disparity not genuinely developed in a human sense? Give two points.",
        "case_ans": "1. High average income gives a misleading impression of prosperity when the overwhelming majority of citizens live in squalor, malnutrition, and lack access to basic amenities.\n2. Extreme economic polarization breeds social resentment, political instability, crime, and deprives poor children of healthcare and education.",
        "ar_assertion": "Per capita income hides real disparities in the distribution of national wealth.",
        "ar_reason": "An average is a single aggregate mathematical number that does not reveal how equitably or unequally income is divided among different citizens.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Mathematical averaging conceals structural distributional inequality."
    },
    ("development", 5): {
        "concept": "human development",
        "sa_stem": "What is the Human Development Index (HDI) introduced by the United Nations Development Programme (UNDP)? Name the three core indicators used to measure HDI.",
        "sa_ans": "1. Definition: A composite index that measures overall human development, evaluating countries beyond mere economic income by assessing health, education, and standard of living.\n2. Three core indicators:\n   (i) Life expectancy at birth: Measures health status and longevity.\n   (ii) Mean years of schooling and expected years of schooling: Measures educational attainment and literacy.\n   (iii) Gross National Income (GNI) per capita at Purchasing Power Parity (PPP): Measures real purchasing power and standard of living.",
        "case_stem": "Context: When we think of development, income is important, but human development is broader. UNDP publishes the Human Development Report (HDR), comparing countries on education, health status, and per capita income. Sri Lanka, despite being smaller than India, ranks higher than India in HDI.\n\nQuestion: Why does Sri Lanka rank higher than India in the Human Development Index despite India having a far larger economy in terms of total GDP? State two reasons.",
        "case_ans": "1. Sri Lanka has invested heavily and consistently in universal public healthcare and maternal-child health, resulting in significantly higher life expectancy (over 76 years).\n2. Sri Lanka achieved near-universal literacy and higher mean years of schooling through sustained public investment in free primary and secondary education.",
        "ar_assertion": "The Human Development Report published by UNDP provides a more comprehensive measure of development than the World Bank's World Development Report.",
        "ar_reason": "UNDP evaluates development based on educational attainment, life expectancy, and health status in addition to per capita income.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Multi-dimensional evaluation makes HDI superior to income-only rankings."
    },
    ("development", 6): {
        "concept": "public facilities",
        "sa_stem": "Why are 'Public Facilities' provided by the government essential for human development? Explain why money in your pocket cannot buy all the goods and services needed to live well.",
        "sa_ans": "1. Why essential: Many vital goods and services cannot be provided efficiently or affordably by individuals on their own; collective provision is the cheapest and most effective way (e.g., public schools, government hospitals, public security, public sanitation, PDS fair-price shops).\n2. Money's limits: Money cannot buy a pollution-free environment, unadulterated medicines, protection from infectious pandemic diseases, or social peace unless the whole community takes collective preventive steps.",
        "case_stem": "Context: Money cannot buy all the goods and services that you may need to live well. Income by itself is not a completely adequate indicator of material goods and services that citizens are able to use. For example, normally, your money cannot buy you a pollution-free environment or ensure that you get unadulterated medicines.\n\nQuestion: Why does Kerala have a lower Infant Mortality Rate (IMR) and better human development indicators than Haryana, despite Haryana having a higher per capita income? State two reasons.",
        "case_ans": "1. Kerala has adequate and well-distributed public healthcare infrastructure (clinics, maternal health centers, universal immunisation) and universal female literacy.\n2. Kerala maintains an efficient Public Distribution System (PDS) that ensures affordable food grains and nutrition reach all rural families.",
        "ar_assertion": "Kerala has a low Infant Mortality Rate (IMR) compared to Haryana, despite Haryana having a higher per capita income.",
        "ar_reason": "Kerala has adequate provision of basic health facilities, an efficient Public Distribution System, and high female literacy.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Universal public health and literacy outweigh pure monetary income."
    },
    ("development", 7): {
        "concept": "sustainability",
        "sa_stem": "What is 'Sustainability of Development'? Explain why the rapid depletion of groundwater in Punjab and crude oil reserves globally poses a grave crisis for future generations.",
        "sa_ans": "1. Definition: Development that meets the needs of the present without compromising the ability of future generations to meet their own needs; maintaining resource capital and ecological health.\n2. Groundwater crisis: Groundwater is a renewable resource, but over-pumping via tubewells at rates faster than monsoon replenishment has caused water tables in Punjab to drop drastically, threatening future agricultural food security.\n3. Crude oil crisis: Crude oil is a non-renewable fossil fuel with finite global reserves (estimated at about 50 years at current consumption rates); exhaustion will cripple transport, power, and industrial petrochemicals unless alternative renewable energies are developed.",
        "case_stem": "Context: 'We have not inherited the world from our forefathers — we have borrowed it from our children.' Ground water is an example of renewable resources. These resources are replenished by nature as in the case of crops and plants. However, even these resources may be overused.\n\nQuestion: Distinguish between 'Renewable' and 'Non-renewable' resources in the context of sustainable economic planning with one example of each.",
        "case_ans": "1. Renewable resources are replenished by natural cycles over short periods (e.g., solar energy, rainwater, forests); they become unsustainable only if extraction rate exceeds natural regeneration rate (e.g., groundwater over-pumping).\n2. Non-renewable resources have fixed finite deposits that took millions of years to form and cannot be replenished once consumed (e.g., crude petroleum, coal, uranium).",
        "ar_assertion": "Groundwater is an example of a renewable resource that is currently facing severe overuse in India.",
        "ar_reason": "In agricultural states like Punjab and Haryana, the rate of water extraction through tube-wells far exceeds the natural annual recharge from monsoon rainfall.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why an inherently renewable resource like groundwater is being exhausted."
    },
    ("development", 8): {
        "concept": "national income comparisons",
        "sa_stem": "Why is 'Total National Income' not a suitable indicator for comparing the economic development of different countries? How does 'Per Capita Income' resolve this defect?",
        "sa_ans": "1. Flaw of Total National Income: Different countries have different population sizes; comparing total national income does not reveal what an average citizen is likely to earn; a populous country might have a huge total income, but its citizens may be impoverished beggars (e.g., India's GDP vs Switzerland's GDP).\n2. How Per Capita Income resolves it: By dividing total income by the total population, it calculates the average income earned per person, enabling a fair comparison of average living standards regardless of whether a country has 5 million or 1.4 billion people.",
        "case_stem": "Context: For comparing countries, their total income is not such an useful measure. Since countries have different populations, comparing total income will not tell us what an average person is likely to earn. Are people in one country better off than others in a different country? Hence, we compare the average income which is the total income of the country divided by its total population.\n\nQuestion: Suppose Country X has a total national income of $100 billion with 10 million citizens, while Country Y has a total national income of $200 billion with 50 million citizens. Calculate their per capita incomes and state which country provides a higher average standard of living.",
        "case_ans": "1. Country X: $\\frac{100\\text{ billion}}{10\\text{ million}} = \\$10,000$ per person. Country Y: $\\frac{200\\text{ billion}}{50\\text{ million}} = \\$4,000$ per person.\n2. Conclusion: Country X provides a far higher average standard of living ($10,000 vs $4,000), even though its total GDP is half that of Country Y.",
        "ar_assertion": "Total national income is not a suitable measure for comparing the development of different countries.",
        "ar_reason": "Countries differ vastly in their population size, and total income fails to indicate what an average individual citizen earns.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Population disparity makes raw national income useless for standard-of-living comparisons."
    },
    ("development", 9): {
        "concept": "infant mortality and literacy",
        "sa_stem": "Define the following developmental terms: (i) Infant Mortality Rate (IMR), (ii) Literacy Rate, and (iii) Net Attendance Ratio.",
        "sa_ans": "1. Infant Mortality Rate (IMR): Indicates the number of children that die before completing one year of age as a proportion of 1,000 live children born in that particular year.\n2. Literacy Rate: Measures the proportion of literate population in the 7-and-above age group.\n3. Net Attendance Ratio: The total number of children of age group 14 and 15 years attending school as a percentage of total number of children in the same age group.",
        "case_stem": "Context: Consider comparative data for Haryana, Kerala, and Bihar: Haryana's Per Capita Income is Rs 2,36,147, but its IMR is 30. Kerala's Per Capita Income is Rs 2,04,105, but its IMR is only 7, and its Literacy Rate is 94%. Bihar has an IMR of 32 and a Literacy Rate of only 62%.\n\nQuestion: Analyse why a high Per Capita Income in Haryana does not automatically translate into lower infant mortality compared to Kerala. State two underlying reasons.",
        "case_ans": "1. Private wealth in Haryana is concentrated in individual households and spent on consumer goods, while public investment in preventive maternal clinics and child immunization lagged behind.\n2. Kerala invested public funds systematically in rural healthcare, public sanitation, and universal female education, ensuring mothers recognize early childhood infections.",
        "ar_assertion": "Infant Mortality Rate (IMR) is an important social indicator of human development in a society.",
        "ar_reason": "IMR reflects the quality and accessibility of basic preventive healthcare, maternal nutrition, clean drinking water, and sanitation facilities in a region.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Infant survival directly mirrors community health infrastructure."
    },
    ("development", 10): {
        "concept": "conflicting goals",
        "sa_stem": "Explain the concept of 'conflicting development goals'. Provide two real-world examples where development for one group causes disaster for another.",
        "sa_ans": "1. Concept: Two persons or groups may seek things that are conflicting; what constitutes development, economic expansion, and prosperity for one person or group may cause environmental destruction, displacement, and ruin for another.\n2. Example 1: To get more electricity, industrialists want more large dams; but this submerges agricultural land and forests, disrupting the lives of displaced tribal and peasant families (e.g., Narmada valley).\n3. Example 2: A real-estate builder wants to clear wetlands and urban lakes to build luxury apartment complexes; but this causes catastrophic monsoon flooding for neighboring slum dwellers and destroys local groundwater recharge.",
        "case_stem": "Context: A girl expects as much freedom and opportunity as her brother, and that he also shares in the household work. Her brother may not like this. Similarly, an industrialist may want more dams for electricity, while tribals displaced from their lands demand small check dams or tanks.\n\nQuestion: Why must a democratic government balance competing developmental demands rather than blindly pursuing commercial infrastructure? State two arguments.",
        "case_ans": "1. Blindly prioritizing commercial interests over human rights forces marginalized tribals into landlessness, poverty, and social unrest, violating the constitutional right to livelihood.\n2. Sustainable development requires that the social and environmental costs of mega-projects are minimized, and displaced citizens receive full rehabilitation and power-sharing benefits.",
        "ar_assertion": "What may be development for one group of people may be destructive for another.",
        "ar_reason": "Different social groups have conflicting interests, where the economic progress of one section can destroy the land, environment, or livelihoods of another.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Incompatible socio-economic interests generate conflicting development goals."
    },

    # -------------------------------------------------------------
    # Chapter 2: Sectors of the Indian Economy
    # -------------------------------------------------------------
    ("sectors-indian-economy", 1): {
        "concept": "primary sector",
        "sa_stem": "What is the 'Primary Sector' of an economy? Why is it also known as the 'Agriculture and Related Sector'? Give three examples of primary activities.",
        "sa_ans": "1. Definition: Economic activities undertaken by directly exploiting natural resources (soil, water, minerals, biological processes).\n2. Why agriculture & related: Since most of the natural products we obtain are from agriculture, dairy, fishing, and forestry, this sector is also called the agriculture and related sector.\n3. Three examples: Farming (cultivating wheat/rice), Dairy farming (biological lactation process of cattle), and Forestry/Mining.",
        "case_stem": "Context: There are many activities that are undertaken by directly using natural resources. Take, for example, the cultivation of cotton. It takes place within a crop season. For the growth of the cotton plant, we depend mainly, but not entirely, on natural factors like rainfall, sunshine, and climate.\n\nQuestion: Why is mineral ore extraction (mining) classified under the Primary sector rather than the Secondary sector?",
        "case_ans": "1. Mining involves the direct extraction of raw, unprocessed mineral ores from the natural crust of the Earth without manufacturing transformation.\n2. Once mined ores are smelted, refined, or fabricated into steel tools in a factory, those subsequent processing activities belong to the Secondary sector.",
        "ar_assertion": "Dairy farming and fishing are classified as activities belonging to the Primary sector.",
        "ar_reason": "They depend directly on biological processes, natural feeds, and water resources without industrial factory transformation.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Direct reliance on natural biological processes defines primary activities."
    },
    ("sectors-indian-economy", 2): {
        "concept": "secondary sector",
        "sa_stem": "What is the 'Secondary Sector'? Why is it also known as the 'Industrial Sector'? Give two examples of secondary activities.",
        "sa_ans": "1. Definition: Economic activities in which natural products are changed into other forms through ways of manufacturing that we associate with industrial activity; products are not produced by nature but have to be made.\n2. Why industrial: Since this sector became associated with different kinds of industries (factories, workshops, mills), it is also called the industrial sector.\n3. Examples: Spinning cotton fibre into yarn and weaving it into cloth; transforming sugarcane into sugar or gur; manufacturing cement or brick from clay.",
        "case_stem": "Context: The secondary sector covers activities in which natural products are changed into other forms through ways of manufacturing that we associate with industrial activity. It is the next step after primary. The product is not produced by nature but has to be made and therefore some process of manufacturing is essential.\n\nQuestion: Trace how a primary agricultural commodity like sugarcane moves into the secondary sector and creates industrial value addition.",
        "case_ans": "1. Primary stage: Farmers cultivate and harvest raw sugarcane stalks in their agricultural fields.\n2. Secondary stage: The harvested cane is transported to a sugar mill, crushed, boiled, refined, and crystallized into commercial granulated sugar and molasses, creating high industrial value addition.",
        "ar_assertion": "The secondary sector is also referred to as the industrial sector.",
        "ar_reason": "It involves transforming primary natural raw materials into finished consumer and capital goods through factory manufacturing and processing.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Manufacturing transformation in factories defines the industrial sector."
    },
    ("sectors-indian-economy", 3): {
        "concept": "tertiary sector",
        "sa_stem": "What is the 'Tertiary Sector'? Why is it also called the 'Service Sector'? Give two examples of tertiary services that do not directly produce goods.",
        "sa_ans": "1. Definition: Economic activities that generate services rather than physical goods; they aid and support the production process of the primary and secondary sectors.\n2. Why service sector: Since these activities generate essential intangible services (transport, storage, communication, banking, trade) rather than physical commodities, it is called the service sector.\n3. Examples of non-goods services: Doctors, teachers, lawyers, accountants, barbers, and software IT engineers.",
        "case_stem": "Context: After primary and secondary, there is a third category of activities that falls under tertiary sector and is different from the above two. These are activities that help in the development of the primary and secondary sectors. These activities, by themselves, do not produce a good but they are an aid or a support for the production process.\n\nQuestion: Explain how the tertiary sector acts as an indispensable backbone for both primary agriculture and secondary manufacturing. State two points.",
        "case_ans": "1. Transport and storage: Without trucks, trains, cold storages, and wholesale markets, harvested crops would rot and factories could not receive raw materials or distribute finished goods.\n2. Banking and communications: Commercial credit, online banking, insurance against loss, and telecommunications enable continuous business transactions across industrial supply chains.",
        "ar_assertion": "The tertiary sector is also known as the service sector.",
        "ar_reason": "Activities in the tertiary sector do not produce physical tangible goods on their own, but generate services that support primary and secondary production.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Generating supporting services rather than physical goods defines the tertiary sector."
    },
    ("sectors-indian-economy", 4): {
        "concept": "gdp",
        "sa_stem": "Define 'Gross Domestic Product' (GDP) of a country. How is the total value of GDP calculated by economists across the three sectors?",
        "sa_ans": "1. Definition: The total money value of all final goods and services produced within a country during a particular year.\n2. Calculation: Economists calculate the value of final goods and services produced in the Primary sector, plus the value in the Secondary sector, plus the value in the Tertiary sector during that year: $\\text{GDP} = \\text{Value of final Primary} + \\text{Secondary} + \\text{Tertiary production}$.",
        "case_stem": "Context: The value of final goods and services produced in each sector during a particular year provides the total production of the sector for that year. And the sum of production in the three sectors gives what is called the Gross Domestic Product (GDP) of a country. In India, the mammoth task of measuring GDP is undertaken by the Central Government ministry.\n\nQuestion: Why do economists calculate the value of 'final goods and services' rather than adding the values of all goods produced? What error would occur if intermediate goods were included?",
        "case_ans": "1. Final goods are those that reach the final consumer; their market price already includes the value of all intermediate goods used in their production.\n2. If intermediate goods were added separately, it would result in 'double counting'—counting the value of the same inputs (like wheat flour in bread) multiple times, wildly inflating true GDP.",
        "ar_assertion": "In the calculation of Gross Domestic Product (GDP), only the value of final goods and services is included.",
        "ar_reason": "The value of final goods already incorporates the value of all intermediate goods that entered into their manufacturing process.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Avoiding double counting is the sole reason why intermediate goods are omitted."
    },
    ("sectors-indian-economy", 5): {
        "concept": "final goods",
        "sa_stem": "Explain the difference between 'Final Goods' and 'Intermediate Goods' with an example from the biscuit manufacturing industry.",
        "sa_ans": "1. Final Goods: Goods that are ready for final consumption by end consumers and do not undergo any further production or processing (e.g., packaged biscuits sold in a grocery store for Rs 60).\n2. Intermediate Goods: Goods that are used as inputs in the production of other goods or services, losing their separate identity in the finished product (e.g., wheat flour sold to a biscuit factory for Rs 15, and sugar and cooking oil used in baking).\n3. Distinction: The Rs 60 biscuit already includes the value of flour, sugar, and oil; counting them separately would lead to double counting.",
        "case_stem": "Context: A farmer sells wheat to a flour mill for Rs 8 per kg. The mill grinds the wheat and sells the flour to a biscuit company for Rs 10 per kg. The biscuit company uses the flour and things like sugar and oil to make four packets of biscuits. It sells biscuits in the market to consumers for Rs 60 (Rs 15 a packet). Biscuits are the final goods.\n\nQuestion: Calculate the value addition made by (i) the flour mill, and (ii) the biscuit manufacturing company.",
        "case_ans": "1. Value addition by flour mill: Selling price of flour (Rs 10) minus cost of raw wheat (Rs 8) = Rs 2 per kg.\n2. Value addition by biscuit company: Total selling price of biscuits (Rs 60) minus cost of intermediate inputs (flour Rs 10 + sugar and oil) = Value of manufacturing processing and packaging.",
        "ar_assertion": "Biscuits bought by a consumer in a supermarket are classified as final goods.",
        "ar_reason": "They are ready for immediate human consumption and will not undergo any further manufacturing or resale.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why biscuits are designated as final goods."
    },
    ("sectors-indian-economy", 6): {
        "concept": "organised sector",
        "sa_stem": "Describe the main features of the 'Organised Sector' of the economy. Mention three statutory benefits enjoyed by workers in this sector.",
        "sa_ans": "1. Features: Covers enterprises or places of work where terms of employment are regular and people have assured work; registered with the government and must follow statutory labor laws (Factories Act, Minimum Wages Act, Payment of Gratuity Act).\n2. Three benefits:\n   (i) Security of employment: Workers cannot be dismissed arbitrarily without formal inquiry and notice.\n   (ii) Fixed working hours with mandatory overtime pay if they work extra hours.\n   (iii) Paid leave, holiday pay, provident fund (PF), gratuity, medical benefits, and a clean, safe working environment.",
        "case_stem": "Context: Kanta works in an office. She attends her office from 9.30 a.m. to 5.30 p.m. She gets her salary regularly at the end of every month. In addition to salary, she also gets provident fund as per the rules laid down by the government. She also gets medical and other allowances. Kanta does not go to office on Sundays. This is a paid holiday.\n\nQuestion: Identify the economic sector Kanta works in, and explain why formal employment in this sector is highly sought after by Indian workers.",
        "case_ans": "1. Sector: Organised sector.\n2. Highly sought after: It provides job security, fixed working hours, regular monthly pay, medical insurance, retirement pensions, and protection against arbitrary employer harassment.",
        "ar_assertion": "Workers in the organised sector enjoy security of employment.",
        "ar_reason": "Organised enterprises are registered with the government and legally bound to follow statutory labor laws such as the Factories Act and Industrial Disputes Act.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Statutory government regulation guarantees employment security."
    },
    ("sectors-indian-economy", 7): {
        "concept": "unorganised sector",
        "sa_stem": "Explain the characteristics of the 'Unorganised Sector'. Why do workers in this sector face severe economic vulnerability and exploitation?",
        "sa_ans": "1. Characteristics: Small and scattered units largely outside the control of the government; rules and regulations exist but are not enforced; jobs are low-paid, irregular, and lack social security.\n2. Economic vulnerability & exploitation:\n   (i) No job security: Workers can be asked to leave at any time without reason, especially during slack seasons.\n   (ii) No provision for overtime pay, paid holidays, leave due to sickness, medical insurance, or retirement pensions.\n   (iii) Workers often belong to socially disadvantaged groups (SC, ST, OBC, migrant laborers) who face discrimination and bonded debt.",
        "case_stem": "Context: Kamal is Kanta's neighbor. He is a daily wage labourer in a nearby grocery shop. He goes to the shop at 7:30 in the morning and works till 8:00 p.m. in the evening. He gets no other allowance apart from his wages. He is not paid for the days he does not work. He has therefore no leave or paid holidays.\n\nQuestion: Suggest two urgent government policy interventions required to protect workers in the unorganised sector.",
        "case_ans": "1. Strict enforcement of Minimum Wages Act through regular labor inspections and harsh criminal penalties for non-compliant employers.\n2. Universal social security coverage: Establishing state-funded health insurance, maternity benefits, subsidized life insurance, and old-age pensions (like e-Shram portal schemes).",
        "ar_assertion": "Jobs in the unorganised sector are low-paid and often not regular.",
        "ar_reason": "The unorganised sector consists of small, scattered units outside effective government regulation where labor laws are routinely flouted.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why workers in the unorganised sector lack legal protections and fair wages."
    },
    ("sectors-indian-economy", 8): {
        "concept": "public and private sectors",
        "sa_stem": "Distinguish between the 'Public Sector' and the 'Private Sector' on the basis of ownership and primary operating motive. Give two examples of each in India.",
        "sa_ans": "1. Ownership:\n   - Public Sector: The government owns most of the assets and provides all the services (Examples: Indian Railways, Post Office, BHEL, NTPC).\n   - Private Sector: Ownership of assets and delivery of services is in the hands of private individuals or companies (Examples: Tata Iron and Steel Company - TISCO, Reliance Industries Ltd - RIL, Infosys).\n2. Primary operating motive:\n   - Public sector is guided by social welfare, universal public service, and equitable regional development rather than profit maximization.\n   - Private sector activities are guided entirely by the motive to earn maximum private monetary profits for shareholders.",
        "case_stem": "Context: There are many things needed by the society as a whole which the private sector will not provide at a reasonable cost. Some of these need spending large sums of money, which is beyond the capacity of the private sector (like construction of bridges, railways, ports, dams).\n\nQuestion: Why must the government invest heavily in infrastructure projects (like railways and irrigation dams) that the private sector refuses to undertake? State two reasons.",
        "case_ans": "1. Heavy infrastructure requires colossal capital investments with very long gestation periods (15-20 years) before profits materialize, which private investors avoid.\n2. The public sector must charge low, subsidized user fees so that poor farmers, small businesses, and ordinary commuters can access electricity, water, and freight affordably.",
        "ar_assertion": "Activities in the private sector are guided primarily by the motive to earn profits.",
        "ar_reason": "Private companies depend on customer revenues to cover operating costs and reward shareholders with financial returns on invested capital.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Profit generation is the fundamental economic logic of private enterprise."
    },
    ("sectors-indian-economy", 9): {
        "concept": "underemployment",
        "sa_stem": "What is 'Underemployment' (Disguised Unemployment)? Illustrate with an example from rural Indian agriculture.",
        "sa_ans": "1. Definition: A situation where more people are engaged in an economic activity than required; people appear to be working, but all of them are made to work less than their full potential; their marginal productivity of labour is zero.\n2. Rural example: A small farmer Laxmi owns a two-hectare un-irrigated plot; all five members of her family work on the plot throughout the year, producing 20 quintals of grain. If two members are removed and hired out to work in a nearby paper mill for wages, the farm's output remains unchanged at 20 quintals; the two extra workers were disguisedly unemployed.",
        "case_stem": "Context: Take the case of Laxmi with her two-hectare plot of un-irrigated land. All five members of her family work in the plot throughout the year. Why? They have nowhere else to go for work. Each one is doing some work, but no one is fully employed. This is the situation of underemployment.\n\nQuestion: How does disguised unemployment also exist in urban service sector occupations? Cite two real-world examples.",
        "case_ans": "1. Thousands of casual urban workers—such as painters, plumbers, and repair persons—search for daily work, but spend half their days sitting on sidewalks without finding a job.\n2. Street cart vendors and pushcart hawkers spend the entire day pushing carts selling vegetables, earning very little because too many vendors are competing for the same customers.",
        "ar_assertion": "Disguised unemployment is widely prevalent in the Indian agricultural sector.",
        "ar_reason": "More family members work on small fragmented farm plots than are strictly needed, meaning the marginal productivity of surplus workers is zero.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains why agricultural underemployment is described as disguised."
    },
    ("sectors-indian-economy", 10): {
        "concept": "employment policy",
        "sa_stem": "Explain the key provisions and objectives of the Mahatma Gandhi National Rural Employment Guarantee Act (MGNREGA 2005). Why is it referred to as the 'Right to Work'?",
        "sa_ans": "1. Key provisions of MGNREGA 2005:\n   (i) Guarantees 100 days of wage employment in a financial year to every rural household whose adult members volunteer to do unskilled manual work.\n   (ii) One-third of all guaranteed jobs are reserved for women.\n   (iii) Unemployment allowance: If the government fails to provide employment within 15 days of application, it is legally bound to pay daily unemployment allowance to the applicant.\n2. Right to Work: It is a statutory legal right enacted under law; if the state fails to provide work, it must compensate the citizen, guaranteeing the constitutional right to livelihood.",
        "case_stem": "Context: Recognizing the right to work, the central government in India made a law implementing the Right to Work in about 625 districts of India. It is called Mahatma Gandhi National Rural Employment Guarantee Act 2005 (MGNREGA 2005).\n\nQuestion: How does the type of work undertaken under MGNREGA simultaneously create durable rural assets and combat drought? State two examples.",
        "case_ans": "1. Projects focus on soil conservation, desilting traditional village water ponds, digging irrigation canals, and building check dams to harvest rainwater.\n2. These watershed activities raise local groundwater tables, protect farmland from future droughts, and enhance long-term agricultural productivity.",
        "ar_assertion": "Under MGNREGA 2005, if the government fails to provide 100 days of employment within 15 days of applying, it must pay an unemployment allowance.",
        "ar_reason": "MGNREGA 2005 legally operationalizes the 'Right to Work' as a statutory entitlement for rural households.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Statutory entitlement enforces the mandatory unemployment allowance."
    },

    # -------------------------------------------------------------
    # Chapter 3: Money and Credit
    # -------------------------------------------------------------
    ("money-and-credit", 1): {
        "concept": "barter problem",
        "sa_stem": "What is the 'Barter System'? What is meant by 'Double Coincidence of Wants', and why was it the fatal defect of the barter economy?",
        "sa_ans": "1. Barter System: A system where goods and services are directly exchanged for other goods and services without the use of money as a medium.\n2. Double Coincidence of Wants: A condition where what a person desires to sell is exactly what the other person wishes to buy (e.g., a shoe manufacturer must find a farmer who wants to sell wheat and simultaneously wants to buy shoes).\n3. Fatal defect: Finding an exact double coincidence is extremely rare, cumbersome, and time-consuming, severely restricting commerce, trade, and economic specialization.",
        "case_stem": "Context: Imagine how difficult it would be if a shoe manufacturer had to directly exchange shoes for wheat without using money. He would have to look for a wheat growing farmer who not only wants to sell wheat but also wants to buy the shoes in exchange. Both parties have to agree to sell and buy each other's commodities.\n\nQuestion: How does the introduction of money instantly solve the problem of double coincidence of wants? Give an explanation.",
        "case_ans": "1. Money acts as an intermediate in the exchange process; the shoe manufacturer sells shoes for money, and then uses that money to buy wheat from any farmer in the market.\n2. Money separates the act of selling from the act of buying, eliminating the impossible requirement of finding a trading partner with reciprocal desires.",
        "ar_assertion": "The barter system cannot function smoothly without the double coincidence of wants.",
        "ar_reason": "In a barter transaction without money, exchange is possible only if both parties agree to sell and buy each other's commodities.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Reciprocal exchange of commodities defines the double coincidence requirement."
    },
    ("money-and-credit", 2): {
        "concept": "money functions",
        "sa_stem": "Define 'Money'. State three fundamental economic functions performed by money in a modern economy.",
        "sa_ans": "1. Definition: Anything that is generally accepted by society as a medium of exchange, a measure of value, and a standard for deferred payments.\n2. Three functions:\n   (i) Medium of Exchange: Acts as an intermediary in all transactions of goods and services.\n   (ii) Measure / Unit of Value: Provides a common denominator to price and measure the economic value of diverse goods and assets.\n   (iii) Store of Value & Standard of Deferred Payment: Allows wealth to be stored conveniently over time and serves as a standard for future loan contracts and credit settlements.",
        "case_stem": "Context: Since money acts as an intermediate in the exchange process, it is called a medium of exchange. A person holding money can easily exchange it for any commodity or service that he or she might want. Everyone prefers to receive payments in money and then exchange the money for things that they want.\n\nQuestion: Why is money far superior to perishable agricultural goods (like cattle or grain) as a 'store of value' over long periods of time? State two points.",
        "case_ans": "1. Perishable goods deteriorate, rot, require expensive physical storage, and suffer from disease, whereas modern money retains its nominal purchasing power securely.\n2. Money has universal liquidity—it can be instantly divided into precise denominations and spent anywhere without negotiation discounts.",
        "ar_assertion": "Money is described as a medium of exchange in economics.",
        "ar_reason": "It acts as an intermediate in transactions, eliminating the cumbersome need for a double coincidence of wants.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Intermediary exchange function defines money as a medium of exchange."
    },
    ("money-and-credit", 3): {
        "concept": "modern currency",
        "sa_stem": "Why are modern currency notes and coins accepted as a medium of exchange in India, even though they lack any intrinsic commodity value of their own?",
        "sa_ans": "1. Not made of precious metals: Unlike ancient gold, silver, or copper coins, modern paper notes and metallic coins have no intrinsic utility (they are just paper and base metal).\n2. Why accepted:\n   (i) Legal authorization: The currency is authorized by the Government of India.\n   (ii) Sole issuing authority: The Reserve Bank of India (RBI) issues currency notes on behalf of the Central Government; no other individual or organization is allowed to issue currency.\n   (iii) Legal tender: The law legalizes the use of the rupee as a medium of payment that cannot be refused in settling transactions in India.",
        "case_stem": "Context: Modern forms of money include currency—paper notes and coins. Unlike the things that were used as money earlier, modern currency is not made of precious metal such as gold, silver, and copper. And unlike grain and cattle, they are neither of everyday use. The modern currency is without any use of its own.\n\nQuestion: What legal protection makes it impossible for any citizen or merchant to refuse payment made in Indian Rupees within India?",
        "case_ans": "1. Under Indian statutory law, the Indian Rupee is designated as 'Legal Tender'; no individual can legally refuse a payment made in rupees for settling any debt or commercial transaction.\n2. Refusing legal tender authorized by the sovereign state is a punishable offense under the Reserve Bank of India Act.",
        "ar_assertion": "In India, no individual can legally refuse a payment made in rupees.",
        "ar_reason": "The Indian Rupee is recognized and authorized as legal tender by the Government of India and the Reserve Bank of India.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Sovereign statutory authorization enforces legal tender acceptance."
    },
    ("money-and-credit", 4): {
        "concept": "banks and deposits",
        "sa_stem": "What are 'Demand Deposits' with banks? Explain how a 'Cheque' functions as a medium of exchange for settling payments without using cash.",
        "sa_ans": "1. Demand Deposits: Deposits in bank accounts that can be withdrawn by the account holder on demand at any time; banks pay interest on these deposits.\n2. Cheque mechanism: A cheque is a paper instructing the bank to pay a specific amount from the person's account to the person in whose name the cheque has been issued.\n3. Cashless settlement: The money is transferred directly from one bank account to another bank account without any physical handling of cash, making demand deposits function exactly like currency.",
        "case_stem": "Context: The other form in which people hold money is as deposits with banks. People deposit their extra cash with the banks by opening a bank account in their name. Banks accept the deposits and also pay an amount as interest on the deposits. In this way people's money is safe with the banks and it earns an amount as interest.\n\nQuestion: Explain the credit creation mechanism of commercial banks. How do banks make profits from their deposits?",
        "case_ans": "1. Banks keep only a small fraction of their deposits as cash reserve (approx. 15%) to meet daily withdrawals by depositors, using the remaining 85% to extend loans to borrowers.\n2. Banks charge a higher interest rate on loans than what they pay to depositors; the spread (difference) between the interest charged from borrowers and the interest paid to depositors is the bank's main income.",
        "ar_assertion": "Demand deposits with commercial banks are considered as money in modern economies.",
        "ar_reason": "Demand deposits can be withdrawn on demand and can be used to settle payments directly through cheques without using physical cash.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Direct payment settlement via cheques grants demand deposits the status of money."
    },
    ("money-and-credit", 5): {
        "concept": "credit terms",
        "sa_stem": "What is meant by 'Terms of Credit'? List the four essential components that comprise the terms of credit in any loan agreement.",
        "sa_ans": "1. Definition: The comprehensive set of conditions and rules under which a lender lends money or resources to a borrower.\n2. Four components:\n   (i) Rate of interest: The percentage charged by the lender on the principal amount borrowed.\n   (ii) Collateral: An asset that the borrower owns (land, house, vehicle, bank deposit) and pledges as a security to the lender until the loan is repaid.\n   (iii) Documentation required: Proof of identity, income slips, land title deeds, and bank statements.\n   (iv) Mode of repayment: The agreed schedule and mechanism (monthly EMIs, lump sum, bank transfer) to repay the loan.",
        "case_stem": "Context: Every loan agreement specifies an interest rate which the borrower must pay to the lender along with the repayment of the principal. In addition, lenders may demand collateral (security) against loans. Collateral is an asset that the borrower owns and uses this as a guarantee to a lender until the loan is repaid.\n\nQuestion: Why do formal banks insist on collateral and strict documentation before sanctioning a loan? State two reasons.",
        "case_ans": "1. Collateral acts as a financial guarantee; if the borrower defaults on repayment, the bank has the legal right to seize and sell the asset to recover its loan capital.\n2. Verification of documentation (income slips, title deeds) allows the bank to assess the borrower's repayment capacity, minimizing non-performing assets (bad debts).",
        "ar_assertion": "Interest rate, collateral, documentation requirement, and the mode of repayment together comprise what is called the terms of credit.",
        "ar_reason": "These four contractual conditions vary depending on the nature of the lender, borrower, and the risk involved in the credit transaction.",
        "ar_correct": "Option (b)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, but Reason (R) describes why the terms vary rather than explaining what defines the comprehensive term 'terms of credit'."
    },
    ("money-and-credit", 6): {
        "concept": "collateral",
        "sa_stem": "What is 'Collateral'? Why does the absence of collateral prevent poor smallholders and landless labourers from obtaining loans from formal banks?",
        "sa_ans": "1. Definition: An asset that the borrower owns (such as land, building, vehicle, livestock, deposits with banks) and uses as a guarantee to a lender until the loan is repaid.\n2. Barrier for poor: Poor smallholders, sharecroppers, and landless labourers do not possess registered land titles, permanent houses, or bank deposits; because commercial banks are legally forbidden to lend without collateral security, poor citizens are locked out of cheap formal banking credit.",
        "case_stem": "Context: Formal sector loans are hard to obtain for the poor. Absence of collateral is one of the major reasons which prevents the poor from getting bank loans. Consequently, poor households are forced to depend on informal sources like moneylenders who charge exorbitant interest rates.\n\nQuestion: How does the inability to produce collateral trap poor rural households into perpetual cycles of poverty and informal debt? State two consequences.",
        "case_ans": "1. Denied low-interest bank loans (8-10%), poor farmers borrow from local moneylenders who charge usurious interest rates (36% to 60% per annum).\n2. A single crop failure leaves them unable to pay interest, forcing them to surrender cattle or land, dragging them into lifelong bonded debt traps.",
        "ar_assertion": "The absence of collateral is one of the major reasons preventing poor rural households from obtaining bank loans.",
        "ar_reason": "Commercial banks require tangible collateral assets as legal security against default before disbursing credit.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Bank security mandates directly exclude asset-poor citizens."
    },
    ("money-and-credit", 7): {
        "concept": "formal and informal credit",
        "sa_stem": "Distinguish between 'Formal Sector Loans' and 'Informal Sector Loans' in India. Name the regulatory authority supervising formal banks.",
        "sa_ans": "1. Formal Sector:\n   - Sources: Commercial Banks and Cooperative Societies.\n   - Supervision: Strictly supervised by the Reserve Bank of India (RBI).\n   - Terms: Reasonable and low interest rates (8-12%), transparent terms, no unfair recovery tactics, requires collateral and documentation.\n2. Informal Sector:\n   - Sources: Moneylenders, traders, employers, relatives, and friends.\n   - Supervision: No organization supervises their credit activities; free to charge whatever interest rate they wish (36-60%+), use rough recovery methods.\n3. Regulatory authority: The Reserve Bank of India (RBI).",
        "case_stem": "Context: The formal sector comprises banks and cooperatives. The informal lenders include moneylenders, traders, employers, relatives, and friends. The Reserve Bank of India supervises the functioning of formal sources of loans. But there is no organization which supervises the credit activities of lenders in the informal sector.\n\nQuestion: How does the Reserve Bank of India (RBI) ensure that commercial banks do not lend only to profit-making big businesses? State two regulatory directives.",
        "case_ans": "1. Priority Sector Lending: The RBI mandates that banks must allocate at least 40% of their adjusted net bank credit to priority sectors—small farmers, rural artisans, and small-scale entrepreneurs.\n2. Periodic reporting: Commercial banks must submit periodic reports to the RBI showing to whom they are lending, at what interest rates, and how much cash reserve ratio they maintain.",
        "ar_assertion": "The Reserve Bank of India supervises the functioning of formal sources of loans.",
        "ar_reason": "The RBI monitors that banks maintain minimum cash reserves and provide loans not just to profit-making businesses but also to small cultivators and cottage industries.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the public interest mandate behind the RBI's supervisory role."
    },
    ("money-and-credit", 8): {
        "concept": "self-help groups",
        "sa_stem": "Explain the structure and functioning of 'Self-Help Groups' (SHGs) for the rural poor. Mention two major advantages SHGs provide to rural women.",
        "sa_ans": "1. Structure & Functioning: A typical SHG has 15-20 members, usually belonging to one neighbourhood, who meet and save regularly (saving Rs 25 to Rs 100+ per member per month depending on ability); members take small, low-interest loans from the group pool for emergencies; after 1-2 years of regular savings, the group becomes eligible for collateral-free bank loans.\n2. Two advantages for women:\n   (i) Overcomes lack of collateral: Women obtain credit for self-employment (buying sewing machines, seeds, cattle, handlooms) without pledging land titles.\n   (ii) Platform for social empowerment: Regular group meetings provide a dignified collective platform to discuss and act on social issues like health, nutrition, and domestic violence.",
        "case_stem": "Context: In recent years, people have tried out some newer ways of providing loans to the poor. The idea is to organize rural poor, in particular women, into small Self Help Groups (SHGs) and pool their savings. Most of the important decisions regarding the savings and loan activities are taken by the group members.\n\nQuestion: Why are commercial banks willing to lend money to Self-Help Groups without demanding collateral? Give two reasons.",
        "case_ans": "1. The entire group is collectively responsible for timely loan repayment; peer pressure ensures that default by any individual member is rare.\n2. If a member faces hardship, other group members assist in recovery, providing banks with superior recovery rates compared to individual borrowers.",
        "ar_assertion": "Self-Help Groups (SHGs) help rural borrowers overcome the problem of lack of collateral.",
        "ar_reason": "Banks provide collateral-free loans directly to the Self-Help Group based on the collective repayment guarantee and regular savings record of the group.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Collective group guarantee substitutes for physical collateral."
    },
    ("money-and-credit", 9): {
        "concept": "credit and development",
        "sa_stem": "Explain why cheap and affordable credit is crucial for national economic development. Compare the two credit situations of Salim the manufacturer and Swapna the farmer.",
        "sa_ans": "1. Crucial for development: Cheap credit allows farmers to invest in HYV seeds and tubewells, entrepreneurs to set up small industries, and businesses to expand trade, creating jobs and raising national income.\n2. Positive credit situation (Salim): Salim, a shoe manufacturer, received advance payment and raw material credit for a festival order; he delivered 3,000 pairs on time, repaid the loan, and earned substantial profit; credit played a positive, productive role.\n3. Negative credit situation (Swapna): Swapna, a small groundnut farmer, borrowed from a moneylender for crop expenses; pests destroyed the crop; she could not repay the loan; debt grew and she was forced to sell a piece of her land; credit pushed her into a catastrophic debt trap.",
        "case_stem": "Context: In one situation credit helps to increase earnings and therefore the person is better off than before. In another situation, because of the crop failure, credit pushes the person into a debt trap. To repay her loan she has to sell a portion of her land. She is clearly much worse off than before.\n\nQuestion: What factors determine whether credit will play a positive developmental role or push the borrower into a vicious debt trap? State two factors.",
        "case_ans": "1. The risk of the economic activity: If the venture has high uninsured risk (like rain-fed farming prone to pest attacks or drought), credit can easily become catastrophic.\n2. Terms of credit: Low interest from formal banks with crop insurance protects the borrower, whereas usurious interest from informal moneylenders guarantees bankruptcy.",
        "ar_assertion": "Cheap and affordable credit is crucial for a country's development.",
        "ar_reason": "Low-interest credit enables small farmers, artisans, and entrepreneurs to invest in productive assets without falling into usurious debt traps.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Productive investment without debt traps fuels economic development."
    },
    ("money-and-credit", 10): {
        "concept": "responsible borrowing",
        "sa_stem": "Why is financial literacy and responsible borrowing essential for micro-borrowers? What role do SHGs play in fostering responsible financial habits?",
        "sa_ans": "1. Responsible borrowing: Prevents poor households from borrowing beyond their repayment capacity, taking unproductive loans for conspicuous consumption (lavish weddings, gambling), and falling victim to predatory loan sharks.\n2. Role of SHGs: Group members collectively scrutinize the purpose of every loan application, ensuring credit is used for income-generating productive assets (buying a dairy cow, tailoring machine, retail goods), enforce strict repayment schedules, and teach members the habit of regular disciplined savings.",
        "case_stem": "Context: In an SHG, decisions regarding savings and loan activities are taken by the group members. The group decides as regards the loans to be granted — the purpose, amount, interest to be charged, repayment schedule etc. Also, it is the group which is responsible for the repayment of the loan.\n\nQuestion: How does peer monitoring within a Self-Help Group prevent members from diverting business loans into wasteful consumption? State two mechanisms.",
        "case_ans": "1. Since all members live in the same neighborhood, they know each other's household circumstances and can monitor whether the loaned money was actually spent on buying livestock or tools.\n2. Peer accountability creates strong social discipline, as any misuse or default harms the credit rating and borrowing capacity of the entire group.",
        "ar_assertion": "Self-Help Groups promote financial literacy and disciplined financial management among rural women.",
        "ar_reason": "Group members collectively decide the terms, interest rates, and productive purposes of loans, holding each other accountable for timely repayments.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains how participatory group governance builds practical financial literacy."
    },

    # -------------------------------------------------------------
    # Chapter 4: Globalisation and the Indian Economy
    # -------------------------------------------------------------
    ("globalisation-indian-economy", 1): {
        "concept": "globalisation",
        "sa_stem": "Define 'Globalisation'. State two major drivers that have accelerated the process of globalisation in recent decades.",
        "sa_ans": "1. Definition: The process of rapid integration or interconnection among countries through foreign trade, foreign direct investment, technology, and migration of people.\n2. Two major drivers:\n   (i) Rapid advancements in transportation and Information & Communication Technology (ICT) (internet, telecommunications, satellites, container shipping).\n   (ii) Liberalisation of foreign trade and investment policies (removal of trade barriers and import tariffs by governments).",
        "case_stem": "Context: Globalisation is this process of rapid integration or interconnection between countries. MNCs are playing a major role in the globalisation process. More and more goods and services, investments, and technology are moving between countries. Most regions of the world are in closer contact with each other than a few decades ago.\n\nQuestion: How has consumer choice in Indian urban markets been transformed by globalisation over the past three decades? Give two examples.",
        "case_ans": "1. Indian consumers now have access to the latest global brands of automobiles, smartphones, televisions, and electronics manufactured by companies from Japan, Korea, the US, and Europe.\n2. Increased competition among global brands has improved product quality and brought down consumer prices for appliances.",
        "ar_assertion": "Globalisation has resulted in greater integration of production and markets across different countries.",
        "ar_reason": "Multinational corporations (MNCs) invest capital and produce goods globally, while international trade links national markets.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Transnational production by MNCs drives global market integration."
    },
    ("globalisation-indian-economy", 2): {
        "concept": "multinational companies",
        "sa_stem": "What is a 'Multinational Corporation' (MNC)? Explain how MNCs organize production globally rather than within a single nation.",
        "sa_ans": "1. Definition: A company that owns or controls production of goods or services in more than one nation (e.g., Ford Motors, Apple, Nike, Samsung, Tata Motors, Infosys).\n2. Global organization of production: MNCs set up offices and factories in regions where they can get cheap labour and other resources (e.g., designing in the US, manufacturing in China, assembling in Mexico/Eastern Europe, and running customer call centres in India), cutting production costs by 50-60% to maximize global profits.",
        "case_stem": "Context: A large MNC, producing industrial equipment, designs its products in research centres in the United States, and then has the components manufactured in China. These are then shipped to Mexico and Eastern Europe where the products are assembled and the finished products are sold all over the world. Meanwhile, the company's customer care is carried out through call centres located in India.\n\nQuestion: Why do multinational corporations fragment their production chain across multiple countries rather than manufacturing in one single location? State two benefits.",
        "case_ans": "1. It allows the MNC to exploit regional comparative advantages—China offers cheap manufacturing labor, Mexico provides tariff-free proximity to US markets, and India provides English-speaking engineering talent.\n2. Splitting operations drastically reduces total manufacturing and customer support costs by 50% to 60%, multiplying global profits.",
        "ar_assertion": "Multinational corporations (MNCs) set up production across diverse countries.",
        "ar_reason": "They locate operations where production costs are lowest and where they can maximize proximity to major global consumer markets.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Cost minimization and market access dictate global MNC locations."
    },
    ("globalisation-indian-economy", 3): {
        "concept": "foreign investment",
        "sa_stem": "Distinguish between 'Investment' and 'Foreign Investment'. Mention three common routes through which MNCs invest in other countries.",
        "sa_ans": "1. Distinction: Investment is money spent to buy assets like land, buildings, machines, and equipment in the hope that these assets will earn profits; Foreign Investment is investment made by an MNC from abroad in a foreign host country.\n2. Three routes of MNC investment:\n   (i) Setting up joint ventures with local domestic companies (e.g., Ford Motors partnering with Mahindra & Mahindra).\n   (ii) Buying up established local companies and then expanding production (e.g., Cargill Foods buying Parakh Foods in India).\n   (iii) Placing production orders with small autonomous producers (e.g., garments, footwear, sports goods) and selling under their own brand name.",
        "case_stem": "Context: Cargill Foods, a very large American MNC, bought over smaller Indian companies such as Parakh Foods. Parakh Foods had built a large marketing network in various parts of India, where its brand was well-reputed. Also, Parakh Foods had four oil refineries, whose control has now shifted to Cargill. Cargill is now the largest producer of edible oil in India.\n\nQuestion: What makes buying up existing local companies the most common and fastest strategy for MNCs entering developing country markets? State two reasons.",
        "case_ans": "1. It gives the MNC instant access to established domestic factory production assets, supply chains, and distribution networks without wasting years building from scratch.\n2. It immediately captures an existing, loyal customer base and eliminates an established domestic competitor.",
        "ar_assertion": "The most common route for MNC investments in developing countries is to buy up existing local companies.",
        "ar_reason": "Acquiring established local firms gives MNCs immediate control over existing production infrastructure, supplier networks, and established domestic consumer markets.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Speed and instant market capture make acquisitions the preferred MNC route."
    },
    ("globalisation-indian-economy", 4): {
        "concept": "technology",
        "sa_stem": "Explain the role played by Information and Communication Technology (ICT) and container transportation in enabling globalization.",
        "sa_ans": "1. ICT (Telecommunications & Internet): Telephones, mobile phones, fax, and the internet allow instant communication across the world, sharing of high-volume engineering and financial data in seconds, and remote management of production in distant countries at negligible cost.\n2. Container transportation: Goods are packed in standardized metal containers that can be loaded intact onto ships, railways, and trucks without repeated manual handling, slashing port handling costs and accelerating international freight delivery.",
        "case_stem": "Context: A news magazine published for London readers is to be designed and printed in Delhi. The text of the magazine is sent through Internet to the Delhi office. The designers in the Delhi office get orders on how to design the magazine from the office in London using telecommunication facilities. The designing is done on a computer. After printing, the magazines are sent by air to London. Even the payment of money for designing and printing from a bank in London to a bank in Delhi is done instantly through e-banking.\n\nQuestion: How does the example of the London magazine designed and printed in Delhi demonstrate the power of ICT in driving global service integration?",
        "case_ans": "1. It shows that high-skilled intellectual services (graphic design, publishing, layout) can be traded across continents instantly through internet connectivity without physical relocation of workers.\n2. It demonstrates how wage arbitrage allows foreign firms to reduce costs while providing lucrative export earnings for Indian technological professionals.",
        "ar_assertion": "Rapid improvement in technology has been one major factor that has stimulated the globalisation process.",
        "ar_reason": "Developments in telecommunication, computers, internet, and container shipping have drastically reduced the time and cost of transporting goods and information across continents.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Technological connectivity is the foundational enabler of modern globalization."
    },
    ("globalisation-indian-economy", 5): {
        "concept": "trade barriers",
        "sa_stem": "What is a 'Trade Barrier'? Why did the Indian government impose heavy trade barriers (import tariffs and quotas) on foreign goods after Independence in 1947?",
        "sa_ans": "1. Definition: Any state-imposed restriction or regulation on foreign trade, such as import tariffs (customs duties) and import quotas, used by a government to regulate the volume and type of goods entering the country.\n2. Why imposed after 1947:\n   (i) To protect infant domestic Indian industries from unequal competition with established foreign manufacturers.\n   (ii) Post-independence India needed to develop its own basic industrial capacity (steel, machinery, fertilizers); allowing foreign imports would have destroyed emerging Indian factories.",
        "case_stem": "Context: The Indian government, after Independence, had put barriers to foreign trade and foreign investment. This was considered necessary to protect the producers within the country from foreign competition. Industries were just coming up in the 1950s and 1960s, and competition from imports at that stage would not have allowed these industries to come up.\n\nQuestion: Why did the Indian government permit the import of only essential commodities like machinery, petroleum, and fertilizers during the 1950s-1970s?",
        "case_ans": "1. Essential capital goods (heavy machinery) and critical energy/fertilizers were indispensable to build national industrial and agricultural capacity and could not be produced domestically at that time.\n2. Restricting all consumer goods preserved scarce foreign exchange reserves and forced domestic industrialists to manufacture consumer goods locally.",
        "ar_assertion": "Tax on imports is an example of a trade barrier.",
        "ar_reason": "Governments use trade barriers to increase or decrease foreign trade and to decide what kinds of goods and how much of each should enter the country.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) explains the policy function of trade barriers like import taxes."
    },
    ("globalisation-indian-economy", 6): {
        "concept": "liberalisation",
        "sa_stem": "What is 'Liberalisation' of foreign trade? Why did India adopt economic liberalisation policies around 1991?",
        "sa_ans": "1. Definition: Removing barriers or restrictions set by the government on foreign trade and foreign direct investment; businesses are allowed to make decisions freely about what they wish to import or export.\n2. Why in 1991:\n   (i) Indian leaders felt that domestic producers had matured and needed to compete with producers around the globe to improve the quality of their goods.\n   (ii) Severe balance-of-payments foreign exchange crisis compelled India to open its economy and welcome foreign direct investment and modern technology, supported by the IMF and World Bank.",
        "case_stem": "Context: Starting around 1991, some far-reaching changes in policy were made in India. The government decided that the time had come for Indian producers to compete with producers around the globe. It felt that competition would improve the performance of producers within the country since they would have to improve their quality. This decision was supported by powerful international organisations.\n\nQuestion: How did economic liberalisation in 1991 remove bureaucratic 'licence-raj' obstacles for Indian and foreign businesses? State two changes.",
        "case_ans": "1. It abolished industrial licensing requirements for most sectors, allowing businesses to set up, expand, or diversify factories without seeking discretionary government permits.\n2. It dismantled quantitative import quotas and drastically reduced import tariffs, enabling manufacturers to import modern foreign machinery and components freely.",
        "ar_assertion": "In 1991, the Government of India embarked on far-reaching economic reforms by liberalising foreign trade and investment.",
        "ar_reason": "The government realized that domestic manufacturers needed to compete with international producers to improve product quality and modernize technology.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains the reformist logic behind the 1991 New Economic Policy."
    },
    ("globalisation-indian-economy", 7): {
        "concept": "interconnected production",
        "sa_stem": "Explain two ways in which foreign trade results in the integration of markets across different countries. Cite the example of Chinese toys in India.",
        "sa_ans": "1. Market integration: Foreign trade creates an opportunity for producers to reach beyond domestic markets and compete in international markets; for buyers, it expands consumer choices beyond domestically produced goods, bringing domestic and international prices closer.\n2. Chinese toys example: Chinese toy manufacturers exported cheap, plastic, battery-operated electronic toys to India; within a year, Chinese toys replaced Indian toys in 70-80% of toy shops; Indian buyers gained cheaper, attractive toys, while Indian toy manufacturers suffered massive losses and many closed down.",
        "case_stem": "Context: Chinese manufacturers started exporting plastic toys to India. Buyers in India now had the option of choosing between Indian and Chinese toys. Because of cheaper prices and new designs, Chinese toys became more popular in Indian markets. Within a year, 70 to 80 per cent of the toy shops were selling Chinese toys.\n\nQuestion: What does the Chinese toy phenomenon illustrate regarding the double-edged sword of trade liberalisation for developing economies? State two lessons.",
        "case_ans": "1. Consumers benefit immediately from cheaper prices, novel designs, and wider choice, improving household purchasing power.\n2. However, small domestic manufacturers lacking scale and technology face catastrophic bankruptcy and factory closures, destroying domestic artisan employment.",
        "ar_assertion": "Foreign trade leads to the integration of markets across different countries.",
        "ar_reason": "It allows producers to sell goods globally and enables consumers to choose from a wide variety of imported goods alongside domestic products.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Expanding market horizons for both buyers and sellers defines market integration."
    },
    ("globalisation-indian-economy", 8): {
        "concept": "uneven effects",
        "sa_stem": "Explain why the impact of globalisation has not been uniform across all sections of Indian society. Compare its impact on top Indian companies versus small-scale manufacturers.",
        "sa_ans": "1. Not uniform: Globalisation has benefitted affluent consumers, skilled urban professionals, and large corporations, but has hit small producers, unorganised workers, and small farmers hard.\n2. Top Indian companies: Have prospered; several have invested in new technology and production methods and raised their standards; some have emerged as multinationals themselves (Tata Motors, Infosys, Ranbaxy, Asian Paints).\n3. Small-scale manufacturers: Industries like batteries, capacitors, plastics, toys, tyres, and edible oils have been hit hard by cheap imports; many small units shut down, rendering millions of workers jobless.",
        "case_stem": "Context: Globalisation has created new opportunities for companies providing services, particularly those involving IT. The Indian company producing a magazine for the London-based company and call centres are some examples. But for a large number of small producers and workers, globalisation has posed major challenges.\n\nQuestion: How has globalization and the demand for 'flexible labour' compromised job security and working hours for Indian industrial factory workers? State two observations.",
        "case_ans": "1. To stay competitive against cheap imports, employers hire workers on temporary contracts rather than permanent jobs, firing them during off-season months.\n2. Workers are forced to work intense 12-hour shifts with mandatory overtime without health benefits, paid leave, or job security.",
        "ar_assertion": "The impact of globalisation in India has been highly uneven across different socio-economic classes.",
        "ar_reason": "While wealthy urban consumers and top corporate companies have prospered, small-scale producers and unorganised laborers have faced severe displacement and job insecurity.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Unequal distribution of benefits and burdens defines globalization's uneven impact."
    },
    ("globalisation-indian-economy", 9): {
        "concept": "fair globalisation",
        "sa_stem": "What is 'Fair Globalisation'? Suggest three policy steps the government can take to ensure that the benefits of globalisation are shared equitably by all citizens.",
        "sa_ans": "1. Definition: Globalisation that creates opportunities for all citizens and ensures that the benefits of international trade and investment are shared equitably, protecting vulnerable workers and small producers.\n2. Three government steps:\n   (i) Strictly enforce statutory labour laws so that workers get their legal rights, minimum wages, and job security.\n   (ii) Support small domestic producers with credit, technology, and infrastructure until they grow strong enough to compete globally.\n   (iii) Use trade and investment barriers judiciously, and negotiate at the World Trade Organisation (WTO) alongside other developing nations against unfair agricultural subsidies in developed countries.",
        "case_stem": "Context: The above evidence indicates that not everyone has benefited from globalisation. People with education, skill, and wealth have made the best use of the new opportunities. On the other hand, there are many people who have not shared the benefits. Fair globalisation would create opportunities for all and also ensure that the benefits of globalisation are shared better.\n\nQuestion: How can developing nations build solidarity at international platforms like the WTO to counter unfair trade dominance by rich Western nations? State two strategies.",
        "case_ans": "1. Developing countries can form unified voting coalitions (like the G-33 or G-20 developing nations) to block unfair agreements that demand market opening without reciprocation.\n2. They can collectively demand that rich nations dismantle their massive domestic agricultural subsidies before demanding lower import tariffs from developing nations.",
        "ar_assertion": "Governments can play a crucial role in making globalisation fair and equitable.",
        "ar_reason": "State policies can enforce statutory labor protections, support small producers, and negotiate fairer trade rules at international forums like the WTO.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). State regulatory and diplomatic intervention is essential for fair globalization."
    },
    ("globalisation-indian-economy", 10): {
        "concept": "global institutions",
        "sa_stem": "Describe the stated objective of the World Trade Organisation (WTO). Why do developing countries criticize the WTO for practicing double standards?",
        "sa_ans": "1. Stated objective: To liberalise international trade, eliminate trade barriers, establish multilateral trade rules, and ensure that trade between countries flows smoothly, freely, and predictably.\n2. Developing countries' criticism of double standards:\n   (i) Rich developed countries have unfairly retained massive trade barriers and agricultural subsidies (e.g., US and EU subsidize their farm sector with billions of dollars), while forcing developing countries to abolish all tariffs and subsidies.\n   (ii) The WTO rules are effectively dictated by dominant Western powers, putting small farmers in developing countries at an unfair competitive disadvantage.",
        "case_stem": "Context: World Trade Organisation (WTO) is one such organisation whose aim is to liberalise international trade. Started at the initiative of the developed countries, WTO establishes rules regarding international trade and sees that these rules are obeyed. Nearly 164 countries of the world are currently members of the WTO.\n\nQuestion: Why do Indian farmers feel cheated by WTO agricultural trade rules? Explain the controversy over agricultural subsidies.",
        "case_ans": "1. The Indian government was forced by WTO guidelines to reduce domestic fertilizer and electricity subsidies for poor farmers.\n2. Simultaneously, the US government pays billions in direct subsidies to a tiny number of massive corporate farms, enabling them to dump artificially cheap agricultural goods into world markets.",
        "ar_assertion": "Developing countries frequently criticize the World Trade Organisation (WTO) for operating under double standards.",
        "ar_reason": "The WTO forces developing countries to dismantle protective tariffs and agricultural subsidies, while developed countries continue to heavily subsidize their own farm sectors.",
        "ar_correct": "Option (a)",
        "ar_sol": "Both Assertion (A) and Reason (R) are true, and Reason (R) correctly explains Assertion (A). Asymmetry in subsidy enforcement is the core grievance of developing nations."
    }
}
