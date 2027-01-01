"""Tests hors Studio : structure du lieu, provenance des scripts et liens internes."""
import json,re,unittest
from pathlib import Path
from xml.etree import ElementTree as ET
ROOT=Path(__file__).resolve().parents[1]
CAMP=ROOT/'examples'/'camp'
def read(p):return p.read_text(encoding="utf-8")
class Package(unittest.TestCase):
    def test_exact_sources(self):
        tree=ET.parse(CAMP/'Bivouac.rbxlx')
        expected={('ModuleScript','Cell'):ROOT/'skills/rbx-camp/scripts/Cell.luau',
                  ('ModuleScript','Budget'):ROOT/'skills/rbx-remotes/scripts/Budget.luau',
                  ('LocalScript','Camp'):CAMP/'Camp.client.luau',
                  ('Script','Camp'):CAMP/'Camp.server.luau'}
        for item in tree.iter('Item'):
            code=item.find("Properties/string[@name='Source']")
            if code is not None:
                name=item.findtext("Properties/string[@name='Name']")
                self.assertEqual(code.text.replace('\\r\\n','\\n'),read(expected.pop((item.get('class'),name))))
        self.assertFalse(expected)
    def test_baseplate(self):
        tree=ET.parse(CAMP/'Bivouac.rbxlx')
        for cls,y in [('Part',-1),('SpawnLocation',0.3)]:
            p=tree.find(".//Item[@class='%s']/Properties"%cls)
            self.assertEqual(p.findtext("bool[@name='Anchored']"),'true')
            self.assertAlmostEqual(float(p.findtext('CoordinateFrame/Y')),y)
    def test_paths(self):
        for f in ROOT.rglob('*.md'):
            for ref in re.findall(r'\]\(([^)]+)\)',read(f)):
                if ref.startswith(('https://','#')):continue
                path=(f.parent/ref.split('#')[0]).resolve()
                self.assertTrue(path.is_relative_to(ROOT) and path.exists(),(str(f),ref))
    def test_video_coverage(self):
        videos=json.loads(read(ROOT/'sources/videos.json'))
        notes=json.loads(read(ROOT/'sources/notes.json'))
        self.assertEqual(len(videos),len({v['id'] for v in videos}))
        self.assertEqual(len(notes),len({v['id'] for v in notes}))
        for n in notes:
            self.assertIn(n['id'],[v['id'] for v in videos])
            self.assertTrue((ROOT/'skills'/('rbx-'+n['skill'])/'SKILL.md').is_file())
            self.assertIn(n['id']+'&t='+str(n['t'])+'s',read(ROOT/'sources/ateliers.md'))
