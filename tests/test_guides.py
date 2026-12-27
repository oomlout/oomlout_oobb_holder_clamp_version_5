"""Check the public books, the downloadable inventory and the optional phone scene."""
from collections import Counter
import csv
from hashlib import sha256
import json
import re
import unittest

import fitz
from PIL import Image
from working_3mf import ROOT, records
from working_readme import routes


class PublishedGuides(unittest.TestCase):
    def test_illustrations_and_inventory(self):
        for folder,data in records():
            book = folder / "assembly"
            manifest = json.loads((book/"assembly_manifest.json").read_bytes())
            self.assertEqual(manifest["print_layout_sha256"],sha256((folder/"3dpr.stl").read_bytes()).hexdigest())
            inventory = Counter()
            with (book/"parts.csv").open(encoding="utf8") as fp:
                for row in csv.DictReader(fp):
                    inventory[row["key"]] = int(row["quantity"])
            fancy = data["oobb_type"]=="clamp_fancy"
            self.assertEqual(inventory["m6"],15 if fancy else data["width"]+3)
            self.assertEqual(inventory.total(),57 if fancy else data["width"]+19)
            if fancy:
                self.assertEqual(inventory["m3"],17)
                self.assertEqual(inventory["insert"],8)
                self.assertEqual(inventory["long"],1)
                self.assertFalse({"bolts","locks","padpin"} & inventory.keys())
            introduced = Counter()
            previous = set()
            for step in manifest["steps"]:
                introduced.update(step["loose_parts"])
                current = set(step["instances"])
                self.assertTrue(previous <= current)
                self.assertEqual(len(current),introduced.total())
                previous = current
                self.assertTrue((book/"cards"/(step["key"]+".png")).is_file())
            self.assertEqual(inventory,introduced)
            hardware = {p["short_url"] for p in manifest["summary_inventory"]["hardware"]}
            self.assertEqual(len(hardware),8 if fancy else 6)
            with fitz.open(book/"assembly_instructions.pdf") as pdf:
                self.assertEqual(len(pdf),12)
                urls = {a["uri"] for a in pdf[2].get_links()}
                self.assertTrue(hardware <= urls)
                self.assertEqual(len(urls),len(inventory))
                self.assertIn("Parts",pdf[2].get_text())
            report = json.loads((book/"validation.json").read_bytes())
            self.assertEqual(report["html_sha256"],sha256((book/"assembly_instructions.html").read_bytes()).hexdigest())
            self.assertEqual(report["html_instruction_page_steps"],[[1,2,3,4],[5,6,7,8]] + ([[9,10,11,12],[13]] if fancy else [[9,10]]))

    def test_piece_references_and_documentation(self):
        from working_oomp_populate import clamp_options
        for definition,(folder,data) in zip(clamp_options(),records(),strict=True):
            self.assertEqual(data["guide_recipe"],definition["guide_recipe"])
            rows = json.loads((folder/"pieces.json").read_bytes())
            self.assertEqual([r["index"] for r in rows], list(range(1,12 if data["oobb_type"]=="clamp_fancy" else 6)))
            self.assertEqual([r["role"] for r in rows], [r["role"] for r in data["pieces"]])
            for row in rows:
                path = folder / row["folder"]
                self.assertTrue((path/"README.md").is_file())
                self.assertTrue((path/"3dpr.png").is_file())
                self.assertTrue(row["links"]["a"].endswith("_"+str(row["index"])))
                for suffix in ("stl","scad"):
                    self.assertEqual((folder/f"3dpr_{row['role']}.{suffix}").read_bytes(),
                                     (path/f"3dpr.{suffix}").read_bytes())
            self.assertTrue((folder/"README_AI.md").exists())
            self.assertTrue((ROOT/"config/part_details"/folder.name/"working.yaml").exists())

    def test_readmes_and_phone(self):
        catalogue = (ROOT/"README.md").read_text(encoding="utf8")
        for folder,data in records():
            _, viewer = routes(folder)
            guide = (folder/"README.md").read_text(encoding="utf8")
            self.assertEqual(re.findall(r"^## (.*)$",guide,re.M),["Summary","Details","Parts","Assembly"])
            self.assertIn(viewer,guide)
            self.assertIn(viewer,catalogue)
            for directory,text in [(ROOT,catalogue),(folder,guide)]:
                for target in re.findall(r"\]\(([^)]+)\)", text):
                    if not target.startswith(("https://","#")):
                        self.assertTrue((directory/target).exists(),target)
        phone,_ = next(records(width=7,height=7))
        report = json.loads((phone/"phone_fit.json").read_bytes())
        self.assertAlmostEqual(report["opening_mm"],89,delta=.05)
        self.assertLess(max(report["interference_mm3"].values()),.001)
        self.assertGreater((phone/"iphone_6.blend").stat().st_size,1024)
        with Image.open(phone/"iphone_6.png") as image:
            self.assertGreaterEqual(image.width,2000)
            image.verify()
