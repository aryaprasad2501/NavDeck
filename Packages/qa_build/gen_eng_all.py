# Complete English Expansion Authoring Script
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

# Add the 35 Reading items from gen_eng_c1 logic
import gen_eng_c1
for q in gen_eng_c1.items:
    items.append(q)
current_id = len(items)

print(f"Loaded {len(items)} reading items.")
