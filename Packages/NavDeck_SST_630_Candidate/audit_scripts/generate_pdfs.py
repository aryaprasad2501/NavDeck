# -*- coding: utf-8 -*-
"""
Generates Questions-Only and Answers-and-Solutions PDF documents for the audited SST bank
using PyMuPDF (fitz).
"""

import json
import os
import fitz

def create_pdf(questions, output_path, include_answers=False):
    doc = fitz.open()
    
    # Cover / Header Page
    page = doc.new_page(width=595, height=842) # A4
    rect = fitz.Rect(50, 50, 545, 792)
    
    title = "NavDeck — CBSE Class 10 Social Science"
    subtitle = "Answers & Complete Worked Solutions" if include_answers else "Questions Only Practice Bank"
    edition = "Audited & Gap-Filled Candidate Release 2026-27"
    stats = f"Total Questions: {len(questions)} | Chapters: 21 (History, Geography, Political Science, Economics)"
    
    page.insert_text((50, 100), title, fontsize=20, fontname="helv", color=(0.1, 0.2, 0.4))
    page.insert_text((50, 130), subtitle, fontsize=16, fontname="helv", color=(0.8, 0.2, 0.2) if include_answers else (0.2, 0.5, 0.2))
    page.insert_text((50, 160), edition, fontsize=12, fontname="helv", color=(0.3, 0.3, 0.3))
    page.insert_text((50, 185), stats, fontsize=10, fontname="helv", color=(0.4, 0.4, 0.4))
    page.draw_line(fitz.Point(50, 205), fitz.Point(545, 205), color=(0.7, 0.7, 0.7), width=1)
    
    y = 230
    current_chapter = None
    
    for idx, q in enumerate(questions):
        cid = q['chapterId']
        cname = q['chapterName']
        qid = q['id']
        qtype = q['questionType']
        marks = q['marks']
        diff = q['difficulty']
        stem = q['content']['text']
        ans = q.get('correctAnswer', '')
        sol = q.get('solution', '')
        
        # Check if chapter changed
        if cname != current_chapter:
            current_chapter = cname
            if y > 700:
                page = doc.new_page(width=595, height=842)
                y = 50
            else:
                y += 20
            page.draw_rect(fitz.Rect(50, y, 545, y + 24), color=(0.95, 0.95, 0.95), fill=(0.95, 0.95, 0.95))
            page.insert_text((55, y + 17), f"CHAPTER: {cname.upper()}", fontsize=11, fontname="helv", color=(0.1, 0.2, 0.4))
            y += 35

        # Check page space
        needed_space = 140 if include_answers else 80
        if y + needed_space > 790:
            page = doc.new_page(width=595, height=842)
            y = 50
            
        header = f"Q{idx+1}. [{qid}] ({qtype} | {marks} Mark{'s' if marks>1 else ''} | {diff})"
        page.insert_text((50, y), header, fontsize=9, fontname="helv", color=(0.2, 0.2, 0.6))
        y += 14
        
        # Insert Question text (simple multi-line wrapping)
        lines = []
        for raw_line in stem.split('\n'):
            words = raw_line.split()
            cur_line = ""
            for w in words:
                if len(cur_line + " " + w) > 95:
                    lines.append(cur_line)
                    cur_line = w
                else:
                    cur_line = (cur_line + " " + w).strip()
            if cur_line:
                lines.append(cur_line)
        
        for line in lines[:8]: # cap per question
            if y > 790:
                page = doc.new_page(width=595, height=842)
                y = 50
            page.insert_text((50, y), line, fontsize=8, fontname="helv", color=(0, 0, 0))
            y += 11
            
        if include_answers:
            y += 4
            if y > 790:
                page = doc.new_page(width=595, height=842)
                y = 50
            page.insert_text((50, y), f"Answer: {ans[:95]}", fontsize=8, fontname="helv", color=(0.1, 0.5, 0.1))
            y += 12
            
            # Solution excerpt
            sol_summary = sol.replace('\n', ' ')
            if len(sol_summary) > 190:
                sol_summary = sol_summary[:187] + "..."
            page.insert_text((50, y), f"Solution: {sol_summary}", fontsize=7.5, fontname="helv", color=(0.3, 0.3, 0.3))
            y += 14

        y += 8
        page.draw_line(fitz.Point(50, y), fitz.Point(545, y), color=(0.9, 0.9, 0.9), width=0.5)
        y += 10

    doc.save(output_path)
    page_count = len(doc)
    doc.close()
    size = os.path.getsize(output_path)
    print(f"Generated PDF: {output_path} ({page_count} pages, {size} bytes)")
    return output_path

if __name__ == '__main__':
    base_dir = r'C:\Users\WORK\Downloads\NavDeck_SST_630_Candidate\corrected_candidate'
    with open(os.path.join(base_dir, 'questions.json'), 'r', encoding='utf-8') as f:
        questions = json.load(f)['questions']
        
    create_pdf(questions, os.path.join(base_dir, 'SST_Questions_Only.pdf'), include_answers=False)
    create_pdf(questions, os.path.join(base_dir, 'SST_Answers_and_Solutions.pdf'), include_answers=True)
