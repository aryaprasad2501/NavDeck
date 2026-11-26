import json
import re

with open(r'C:\Users\WORK\Downloads\NavDeck_SST_630_Candidate\questions.json', 'r', encoding='utf-8') as f:
    data = json.load(f)

questions = data['questions']
print(f"Total questions: {len(questions)}")

# Chapter breakdown
chapters = {}
for q in questions:
    cid = q['chapterId']
    chapters.setdefault(cid, []).append(q)

for cid, qlist in chapters.items():
    print(f"\nChapter: {cid} ({qlist[0]['chapterName']}) - {len(qlist)} questions")
    for q in qlist[:3]:
        print(f"  [{q['id']}] Type: {q.get('questionType')} | Diff: {q.get('difficulty')} | Marks: {q.get('marks')}")
        print(f"     Stem: {q['content']['text'][:90]}...")
