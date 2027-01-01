"""Compilation syntaxique de toutes les sources Luau du kit, y compris les exemples Studio."""
from pathlib import Path
import shutil
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
compiler = shutil.which("luau-compile")
if not compiler:
    sys.exit("Ajoute luau-compile au PATH, puis relance ce contrôle.")
files = [str(p.relative_to(root)) for folder in ("skills", "examples", "tests")
         for p in sorted((root / folder).rglob("*.luau"))]
if not files:
    sys.exit("Aucune source Luau.")
subprocess.run([compiler, "--null", *files], cwd=root, check=True)
print(f"OK : {len(files)} fichiers Luau compilés.")
