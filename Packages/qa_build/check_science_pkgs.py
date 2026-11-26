import zipfile
import json

for pkg in [
    r'C:\Users\WORK\Downloads\NavDeck_Science_575.navdeck',
    r'C:\Users\WORK\Downloads\NavDeck_Science_Audited_Release_Bundle.zip',
    r'C:\Users\WORK\Downloads\NavDeck_Science_Candidate_Bundle.zip'
]:
    print("====================================")
    print("Checking:", pkg)
    with zipfile.ZipFile(pkg) as z:
        for name in z.namelist():
            if 'catalog.json' in name:
                cat = json.loads(z.read(name))
                for s in cat.get('subjects', []):
                    for c in s.get('chapters', []):
                        if 'light' in c.get('name', '').lower():
                            print("  Catalog Chapter:", c)
            if 'questions.json' in name:
                qdata = json.loads(z.read(name))
                qs = qdata.get('questions', qdata) if isinstance(qdata, dict) else qdata
                cnames = set()
                for q in qs:
                    cn = q.get('chapterName') or q.get('chapter')
                    if 'light' in str(cn).lower():
                        cnames.add((q.get('chapterId'), cn))
                print("  Question Chapters:", cnames)
