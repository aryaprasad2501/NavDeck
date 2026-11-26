import shutil
import os

src_packages = r"C:\Users\WORK\Downloads\qa_build\packages"
src_build = r"C:\Users\WORK\Downloads\qa_build"

workspace_dir = r"c:\Users\WORK\Documents\antigravity\eager-raman"
downloads_dir = r"C:\Users\WORK\Downloads"

files_to_copy = [
    (src_packages, "NavDeck_English_ImportReady_v2.0.0.zip"),
    (src_packages, "NavDeck_HindiA_ImportReady_v2.0.0.zip"),
    (src_packages, "NavDeck_English_HindiA_ImportReady_v2.0.0.zip"),
    (src_packages, "NavDeck_English_ImportReady_v2.0.0.navdeck"),
    (src_packages, "NavDeck_HindiA_ImportReady_v2.0.0.navdeck"),
    (src_packages, "NavDeck_English_HindiA_ImportReady_v2.0.0.navdeck"),
    (src_build, "NavDeck_QuestionBank_Final_QA_Report.md"),
    (src_build, "NavDeck_Chapter_Coverage_Matrix.csv")
]

for src_folder, fname in files_to_copy:
    src_path = os.path.join(src_folder, fname)
    ws_path = os.path.join(workspace_dir, fname)
    dl_path = os.path.join(downloads_dir, fname)
    
    shutil.copy2(src_path, ws_path)
    shutil.copy2(src_path, dl_path)
    print(f"Copied {fname} to workspace and Downloads.")

print("All deliverables copied successfully.")
