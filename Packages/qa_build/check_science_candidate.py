import zipfile
import json

pkg = r'C:\Users\WORK\Downloads\NavDeck_Science_600_Candidate\corrected_candidate\NavDeck_Science_Candidate_Audited.navdeck'
print("Checking:", pkg)
with zipfile.ZipFile(pkg) as z:
    for name in z.namelist():
        print("File in zip:", name)
        if 'catalog.json' in name:
            cat = json.loads(z.read(name))
            print("Catalog:", json.dumps(cat, indent=2)[:500])
        if 'manifest.json' in name:
            man = json.loads(z.read(name))
            print("Manifest:", json.dumps(man, indent=2))
