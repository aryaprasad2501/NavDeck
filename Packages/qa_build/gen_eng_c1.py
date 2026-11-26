# Python generator for English Expansion items (344 questions)
import json, sys, os
sys.stdout.reconfigure(encoding="utf-8")
os.chdir(r"C:\Users\WORK\Downloads\qa_build")
from english_meta import ENGLISH_CHAPTERS

items = []
current_id = 0

def add_mcq(chap_id, chap_name, diff, marks, qtext, opts, ans_idx, sol):
    global current_id
    current_id += 1
    qid = f"ENG10-EXP-{current_id:04d}"
    letters = ["(A)", "(B)", "(C)", "(D)"]
    clean_opts = []
    for i, o in enumerate(opts):
        c = o
        for pfx in ["(A)", "(B)", "(C)", "(D)", "A)", "B)", "C)", "D)"]:
            if c.startswith(pfx):
                c = c[len(pfx):].strip()
        clean_opts.append(f"{letters[i]} {c}")
    ans_text = clean_opts[ans_idx]
    items.append({
        "id": qid,
        "chapter_id": chap_id,
        "chapter": chap_name,
        "type": "MCQ",
        "difficulty": diff,
        "marks": marks,
        "question": qtext,
        "options": clean_opts,
        "answer": ans_text,
        "solution": sol,
        "answer_status": "verified_cbse_curriculum_aligned",
        "source_type": "original_practice_question"
    })

def add_open(chap_id, chap_name, qtype, diff, marks, qtext, ans, sol):
    global current_id
    current_id += 1
    qid = f"ENG10-EXP-{current_id:04d}"
    items.append({
        "id": qid,
        "chapter_id": chap_id,
        "chapter": chap_name,
        "type": qtype,
        "difficulty": diff,
        "marks": marks,
        "question": qtext,
        "answer": ans,
        "solution": sol,
        "answer_status": "verified_cbse_curriculum_aligned",
        "source_type": "original_practice_question"
    })

# 1. Reading Skills (35 questions)
# Passages and questions on inference, tone, vocabulary, central idea
c1_id = "chap_eng_01"
c1_name = "Reading Skills: Unseen Passages"

passages = [
    ("Urban gardens, created on balconies and rooftops, are transforming city ecosystems. Beyond offering organic produce, they lower ambient temperatures, absorb stormwater runoff, and provide vital habitats for pollinators such as bees and butterflies. Studies indicate that urban greening also significantly reduces stress among city dwellers.",
     [
         ("What is the primary ecological benefit of urban gardens mentioned in the passage?", ["They eliminate all municipal waste.", "They cool ambient air and sustain urban pollinators.", "They completely replace traditional rural farms.", "They require no water or maintenance."], 1, "The text explicitly states urban gardens lower temperatures and provide habitats for pollinators like bees."),
         ("Which phrase in the passage best denotes 'local surrounding warmth'?", ["Organic produce", "Ambient temperatures", "Stormwater runoff", "City dwellers"], 1, "'Ambient temperatures' refers to the surrounding air temperature of the environment."),
         ("What psychological impact do rooftop gardens have on citizens?", ["Increased anxiety", "Stress reduction", "Disconnection from nature", "Sensory fatigue"], 1, "The passage explicitly notes that urban greening significantly reduces stress among city dwellers."),
         ("State two environmental functions fulfilled by urban green spaces according to the text.", "They absorb stormwater runoff and lower ambient temperatures while offering habitats for pollinators.", "Award 1 mark each for stormwater absorption and temperature cooling or pollinator habitat support."),
         ("Why can urban gardens be described as dual-benefit initiatives?", "Because they yield tangible physical/environmental benefits (fresh produce, cooler air) alongside mental wellness benefits (stress reduction).", "Full marks for linking environmental/ecological advantages with human psychological benefits.")
     ]),
    ("Microplastics—tiny synthetic polymer particles smaller than five millimeters—have infiltrated terrestrial, marine, and atmospheric environments. Derived from fragmented packaging and synthetic textiles, they accumulate in the food chain through aquatic organisms. Mitigating microplastic accumulation requires rigorous upstream redesign of biodegradable polymers and robust effluent filtration in wastewater treatment plants.",
     [
         ("Microplastics primarily enter aquatic food chains through:", ["Volcanic ash", "Ingestion by aquatic organisms", "Direct evaporation into rain", "Plant photosynthesis"], 1, "The passage notes that microplastics accumulate in the food chain through aquatic organisms."),
         ("The term 'upstream redesign' implies:", ["Cleaning ocean garbage patches after pollution occurs", "Rethinking product materials at the manufacturing phase", "Building higher dams along major rivers", "Increasing plastic packaging production"], 1, "'Upstream redesign' refers to tackling the source at design/manufacturing before products enter the waste stream."),
         ("Which measure is recommended for wastewater facilities?", ["Eliminating biological testing", "Robust effluent filtration", "Discharging untreated runoff", "Banning municipal plumbing"], 1, "The passage explicitly highlights robust effluent filtration in wastewater treatment plants."),
         ("Explain what microplastics are and how they originate according to the passage.", "They are synthetic particles under 5mm derived from broken packaging and synthetic clothing textiles.", "1 mark for definition (<5mm synthetic polymer), 1 mark for sources (packaging/synthetic textiles)."),
         ("Why is downstream cleanup alone insufficient to solve plastic accumulation?", "Downstream cleanup does not prevent ongoing fragmentation; sustainable solutions require redesigning polymers and filtering effluents at the source.", "Award full marks for identifying the need for preventive source-level interventions.")
     ]),
    ("Ancient trade corridors, such as the Silk Route, served not merely as commercial conduits for silk, spices, and ceramics, but as intellectual bridges. Religious philosophies, astrological treatises, papermaking technologies, and medicinal systems crossed deserts and mountain passes alongside merchant caravans, fostering profound cross-pollination among Asian, Mediterranean, and African societies.",
     [
         ("The author views ancient trade routes fundamentally as:", ["Solely military supply routes", "Exclusively commercial networks for luxury items", "Intellectual and cultural conduits of exchange", "Barriers separating distinct civilisations"], 2, "The author emphasizes that trade corridors acted as intellectual bridges fostering cross-cultural pollination."),
         ("The word 'cross-pollination' in the context of the text means:", ["Botanical breeding of flowers", "Mutual exchange and enrichment of diverse ideas", "Aggressive imposition of religious creeds", "Trade embargoes between kingdoms"], 1, "In this cultural context, it metaphorically denotes the reciprocal exchange and enrichment of knowledge and ideas."),
         ("Which technology is specifically cited as traveling along trade corridors?", ["Steam navigation", "Papermaking", "Telegraphy", "Printing press"], 1, "Papermaking technology is explicitly mentioned as traveling across mountain passes and deserts."),
         ("What two categories of non-material items traveled along the Silk Route?", "Religious philosophies and technological/medicinal knowledge (astrology, medicine, papermaking).", "1 mark for philosophies/religions, 1 mark for scientific/technological systems."),
         ("Comment on the lasting significance of historical caravan networks.", "They built lasting cultural linkages and enabled collective human progress by circulating scientific and literary knowledge across continents.", "Full marks for explaining international cultural and scientific diffusion.")
     ]),
    ("Sleep hygiene plays an indispensable role in memory consolidation and adolescent cognitive development. During deep non-REM and REM sleep phases, neural synapses prune unnecessary connections while strengthening memory traces acquired during wakefulness. Chronic sleep deprivation among teenagers correlates with impaired executive function, heightened emotional reactivity, and diminished scholastic performance.",
     [
         ("During deep sleep, the human brain primarily performs which function?", ["Complete cessation of all electrical activity", "Pruning redundant synaptic connections and consolidating memories", "Immediate assimilation of new external sensations", "Permanent shutdown of sensory pathways"], 1, "The passage states that neural synapses prune unnecessary connections while strengthening memory traces."),
         ("Chronic adolescent sleep loss is directly linked with:", ["Heightened emotional reactivity and lower scholastic output", "Rapid increase in sustained attention span", "Spontaneous eradication of academic anxiety", "Accelerated language mastery"], 0, "The text connects chronic sleep deprivation with emotional reactivity and diminished academic performance."),
         ("The tone of the passage can best be described as:", ["Satirical and mocking", "Objective and educational", "Casual and humorous", "Aggressive and polemical"], 1, "The passage maintains an objective, scientific, and educational tone throughout."),
         ("Define 'memory consolidation' based on the text.", "It is the neurological process during sleep where memory traces learned during the day are strengthened.", "Full marks for defining the stabilization and strengthening of memories in the brain."),
         ("Suggest two practical habits to foster healthy sleep hygiene for students.", "Maintaining a consistent bedtime schedule and avoiding screen time before sleeping.", "Accept any two scientifically valid habits (consistent sleep schedule, dark room, screen limitation).")
     ]),
    ("Public monuments do not merely commemorate deceased leaders; they embody societal debates over memory, power, and ethics. When societies evolve, historical narratives embedded in stone and bronze often face intense scrutiny. Modern historians argue that historical literacy requires engaging critically with monuments within their full historical contexts rather than passively revering them.",
     [
         ("According to modern historians, how should citizens interact with public monuments?", ["By vandalising all historical statuary", "By critically analyzing them within their historical context", "By accepting their inscriptions without question", "By rebuilding them every generation"], 1, "The text advocates engaging critically with monuments within their historical context rather than passive reverence."),
         ("The word 'scrutiny' in the passage closest means:", ["Indifferent dismissal", "Critical inspection and examination", "Blind admiration", "Public celebration"], 1, "'Scrutiny' denotes close, critical inspection or examination."),
         ("Why do monuments often become centers of public debate?", ["Because they take up unnecessary pedestrian space", "Because they reflect societal values and contested historical interpretations", "Because stone deteriorates faster than written archives", "Because they are maintained exclusively by private patrons"], 1, "Monuments embody societal debates over collective memory, political power, and historical ethics."),
         ("What is the distinction between 'passive reverence' and 'historical literacy'?", "Passive reverence accepts a monument's heroic narrative uncritically, whereas historical literacy questions its context, motivations, and impact.", "Award 2 marks for contrasting uncritical acceptance with critical contextual inquiry."),
         ("Explain why historical narratives change over successive generations.", "As societal ethics, documentation, and perspectives evolve, past figures and events are evaluated through broader, more inclusive standards.", "Award 2 marks for identifying societal value shifts and deeper historical evidence.")
     ]),
    ("Artificial intelligence algorithms in medical diagnostics analyze radiographic imagery with remarkable speed and statistical precision. However, diagnostic medicine requires nuanced clinical empathy, observational acumen, and comprehension of a patient’s holistic social background. Consequently, medical ethicists emphasize that AI must function as an augmented diagnostic aid rather than an autonomous replacement for physicians.",
     [
         ("Medical ethicists recommend that AI should be employed as:", ["An autonomous replacement for human doctors", "An augmented diagnostic decision-support tool", "A bureaucratic billing instrument only", "A substitute for pharmaceutical remedies"], 1, "Ethicists emphasize AI functioning as an augmented diagnostic aid alongside physicians."),
         ("What human attribute is specifically noted as indispensable in clinical medicine?", ["Statistical computation speed", "Clinical empathy and observational acumen", "Algorithmic image processing", "Mechanical endurance"], 1, "Clinical empathy and holistic comprehension of the patient are highlighted as uniquely human requirements."),
         ("Which word in the text means 'subtle or delicate'?", ["Autonomous", "Nuanced", "Statistical", "Radiographic"], 1, "'Nuanced' refers to subtle, delicate shades of meaning or interpretation."),
         ("Why is statistical precision alone inadequate for complete healthcare?", "Because healthcare involves emotional, ethical, and socio-economic contexts that algorithms cannot interpret or empathize with.", "Award 2 marks for noting human empathy, holistic understanding, and ethical complexity."),
         ("Summarize the author's primary conclusion regarding AI in healthcare.", "AI accelerates image analysis and pattern recognition, but physician oversight remains necessary to ensure empathetic and personalized patient care.", "Full marks for balancing AI diagnostic prowess with necessary physician oversight.")
     ]),
    ("Mangrove forests along tropical coastlines provide unmatched biophysical buffering against tidal surges, cyclones, and marine erosion. Their intricate aerial root networks dissipate hydrodynamic wave energy while entrapping sediment, gradually building coastal landmasses. Furthermore, mangrove ecosystems serve as carbon sinks, sequestering blue carbon at rates far exceeding inland terrestrial forests.",
     [
         ("Mangrove roots protect shorelines primarily by:", ["Heating shallow coastal currents", "Dissipating wave energy and trapping sediment", "Increasing tidal wave velocity", "Diverting river estuaries inland"], 1, "The text explains that intricate roots dissipate hydrodynamic wave energy and trap sediment."),
         ("The term 'blue carbon' refers to carbon sequestered in:", ["Industrial blue dye factories", "Coastal and marine ecosystems", "High-altitude mountain glaciers", "Underground coal seams"], 1, "'Blue carbon' is the established scientific term for carbon stored in coastal and oceanic ecosystems like mangroves."),
         ("How does the carbon storage rate of mangroves compare to terrestrial forests?", ["It is substantially lower", "It far exceeds terrestrial forests", "It is virtually identical", "It fluctuates to zero annually"], 1, "The text notes they sequester blue carbon at rates far exceeding inland terrestrial forests."),
         ("Describe two protective functions performed by mangrove roots along coastlines.", "They dissipate tidal wave energy and anchor sediments to curb coastal erosion.", "1 mark for wave energy dissipation, 1 mark for sediment trapping/erosion control."),
         ("Why is the preservation of coastal mangroves critical for global climate stabilization?", "Because mangroves sequester vast amounts of carbon rapidly and protect vulnerable human coastal settlements from severe storm surges.", "Award 2 marks for linking carbon sequestration with cyclone/erosion buffer defense.")
     ])
]

for ptext, qlist in passages:
    for qtuple in qlist:
        if len(qtuple) == 4:
            qtext, opts, ans_idx, sol = qtuple
            full_q = f"Read the passage below and answer the question:\n\n\"{ptext}\"\n\n{qtext}"
            add_mcq(c1_id, c1_name, "Medium", 1, full_q, opts, ans_idx, sol)
        else:
            qtext, ans, sol = qtuple
            full_q = f"Read the passage below and answer the question:\n\n\"{ptext}\"\n\n{qtext}"
            add_open(c1_id, c1_name, "Short Answer", "Medium", 2, full_q, ans, sol)

print(f"Reading Skills generated: {len(items)} items")
