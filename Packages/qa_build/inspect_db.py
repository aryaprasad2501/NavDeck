import sqlite3

conn = sqlite3.connect(r'D:\NavDeck\assets\db\navdeck_prebuilt_v2.db')
cursor = conn.cursor()

print("--- Chapters with 0 Questions ---")
cursor.execute('''
    SELECT c.id, c.subject_id, c.name, COUNT(q.id) as q_count
    FROM chapters c
    LEFT JOIN questions q ON q.chapter_id = c.id
    GROUP BY c.id
    HAVING q_count = 0
''')
zero_chaps = cursor.fetchall()
print(f"Total 0-question chapters: {len(zero_chaps)}")
for r in zero_chaps:
    print(r)

print("\n--- All chapters with Light in name ---")
cursor.execute('''
    SELECT c.id, c.subject_id, c.name, COUNT(q.id) as q_count
    FROM chapters c
    LEFT JOIN questions q ON q.chapter_id = c.id
    WHERE c.name LIKE '%Light%'
    GROUP BY c.id
''')
for r in cursor.fetchall():
    print(r)
