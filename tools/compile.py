"""Compile all Luau sources, including Studio examples."""
from pathlib import Path
import shutil
import subprocess
import sys

root = Path(__file__).resolve().parents[1]
compiler = shutil.which("luau-compile")
if not compiler:
    sys.exit("Add luau-compile to PATH and run this check again.")
files = [str(p.relative_to(root)) for folder in ("skills", "examples", "tests")
         for p in sorted((root / folder).rglob("*.luau"))]
if not files:
    sys.exit("No Luau sources.")
subprocess.run([compiler, "--null", *files], cwd=root, check=True)
print(f"OK : {len(files)} Luau files compiled.")
