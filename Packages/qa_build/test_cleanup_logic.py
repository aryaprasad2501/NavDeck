import sqlite3
import re

conn = sqlite3.connect(":memory:")
cur = conn.cursor()

# Setup schema
cur.execute('''
CREATE TABLE chapters (
    id TEXT PRIMARY KEY,
    subject_id TEXT,
    name TEXT
)
''')
cur.execute('''
CREATE TABLE questions (
    id TEXT PRIMARY KEY,
    chapter_id TEXT,
    text TEXT
)
''')

# Insert duplicate light chapters
cur.execute("INSERT INTO chapters VALUES ('chap_sci_light', 'Science', 'Light – Reflection and Refraction')")
cur.execute("INSERT INTO chapters VALUES ('chap_Science_light_reflection_and_refraction', 'Science', 'Light: Reflection and Refraction')")
cur.execute("INSERT INTO chapters VALUES ('chap_sci_chemical', 'Science', 'Chemical Reactions and Equations')")
cur.execute("INSERT INTO chapters VALUES ('chap_Science_chemical_reactions_and_equations', 'Science', 'Chemical Reactions and Equations')")
cur.execute("INSERT INTO chapters VALUES ('chap_valid_empty', 'Science', 'New Custom Chapter')")

# Insert questions for the real chapters
for i in range(60):
    cur.execute(f"INSERT INTO questions VALUES ('q_light_{i}', 'chap_Science_light_reflection_and_refraction', 'Light Q')")
for i in range(30):
    cur.execute(f"INSERT INTO questions VALUES ('q_chem_{i}', 'chap_Science_chemical_reactions_and_equations', 'Chem Q')")

conn.commit()

print("Before cleanup:")
cur.execute("SELECT id, name, (SELECT COUNT(*) FROM questions q WHERE q.chapter_id = c.id) FROM chapters c")
for r in cur.fetchall():
    print(" ", r)

# Perform cleanup
# 1. Remap questions if any
cur.execute('''
    UPDATE questions SET chapter_id = 'chap_Science_light_reflection_and_refraction'
    WHERE chapter_id = 'chap_sci_light'
''')
cur.execute('''
    UPDATE questions SET chapter_id = 'chap_Science_chemical_reactions_and_equations'
    WHERE chapter_id = 'chap_sci_chemical'
''')

# 2. Delete empty duplicates
cur.execute('''
    SELECT c1.id, c1.name, c1.subject_id
    FROM chapters c1
    WHERE (SELECT COUNT(*) FROM questions q WHERE q.chapter_id = c1.id) = 0
''')
empty_rows = cur.fetchall()

deleted = []
for r in empty_rows:
    empty_id, name, subj_id = r
    clean_name = re.sub(r'[^a-z0-9]', '', name.lower())
    is_starter = empty_id.startswith('chap_sci_') or empty_id.startswith('chap_math_') or empty_id.startswith('chap_sst_')
    
    # check duplicate
    cur.execute('''
        SELECT COUNT(*)
        FROM chapters c2
        JOIN questions q ON q.chapter_id = c2.id
        WHERE c2.subject_id = ? AND c2.id != ?
    ''', (subj_id, empty_id))
    has_other = False
    for other in cur.fetchall():
        pass
    
    cur.execute('''
        SELECT c2.id, c2.name
        FROM chapters c2
        JOIN questions q ON q.chapter_id = c2.id
        WHERE c2.subject_id = ? AND c2.id != ?
    ''', (subj_id, empty_id))
    for c2_id, c2_name in cur.fetchall():
        if re.sub(r'[^a-z0-9]', '', c2_name.lower()) == clean_name:
            has_other = True
            break
            
    if is_starter or has_other:
        cur.execute("DELETE FROM chapters WHERE id = ?", (empty_id,))
        deleted.append(empty_id)

conn.commit()

print("\nDeleted chapters:", deleted)
print("\nAfter cleanup:")
cur.execute("SELECT id, name, (SELECT COUNT(*) FROM questions q WHERE q.chapter_id = c.id) FROM chapters c")
for r in cur.fetchall():
    print(" ", r)
