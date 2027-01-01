import os
from pathlib import Path
import subprocess
import sys
import tempfile
import unittest

TOOL = Path(__file__).resolve().parents[1] / "tools" / "bible.py"


class CommandTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.temp = Path(tmp.name)
        self.dest = self.temp / "skill test"

    def call(self, *args, ok=True):
        p = subprocess.run([sys.executable, str(TOOL), *map(str, args)], cwd=self.temp,
                           capture_output=True, encoding="utf-8",
                           env={**os.environ, "PYTHONIOENCODING": "utf-8"})
        self.assertEqual(p.returncode == 0, ok, p.stdout + p.stderr)
        return p.stdout + p.stderr

    def copy(self, *args, ok=True):
        return self.call("install", *args, "--dest", self.dest, ok=ok)

    def test_check(self):
        self.assertIn("OK :", self.call("check"))

    def test_search_accents_case(self):
        self.assertIn("rbx-footsteps", self.call("list", "MATERIAL", "footsteps"))

    def test_show(self):
        self.assertIn("Acceptance criteria", self.call("show", "rbx-camp"))

    def test_preview(self):
        self.copy("rbx-footsteps")
        self.assertFalse(self.dest.exists())

    def test_selective(self):
        self.copy("rbx-footsteps", "rbx-menu", "--apply")
        self.assertTrue((self.dest / "rbx-footsteps/scripts/Step.luau").is_file())
        self.assertTrue((self.dest / "rbx-menu/SKILL.md").is_file())
        self.assertEqual(2, len(list(self.dest.iterdir())))

    def test_unknown_preflight(self):
        self.copy("rbx-menu", "../oops", "--apply", ok=False)
        self.assertFalse(self.dest.exists())

    def test_existing_preflight(self):
        self.copy("rbx-footsteps", "--apply")
        original = self.dest / "rbx-footsteps/SKILL.md"
        original.write_text("custom", encoding="utf-8")
        self.copy("rbx-menu", "rbx-footsteps", "--apply", ok=False)
        self.assertEqual("custom", original.read_text(encoding="utf-8"))
        self.assertFalse((self.dest / "rbx-menu").exists())

    def test_no_recursive_copy(self):
        self.call("install", "rbx-footsteps", "--dest", TOOL.parents[1] / "skills" / "rbx-camp", ok=False)


if __name__ == "__main__":
    unittest.main()
