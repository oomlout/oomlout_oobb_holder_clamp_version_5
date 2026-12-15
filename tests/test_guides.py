"""Check the two public books, the downloadable inventory and the optional phone scene."""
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
            self.assertEqual(inventory["m6"],data["width"]+3)
            self.assertEqual(inventory.total(),data["width"]+19)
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
            self.assertEqual(len(hardware),6)
            with fitz.open(book/"assembly_instructions.pdf") as pdf:
                self.assertEqual(len(pdf),8)
                self.assertEqual({a["uri"] for a in pdf[2].get_links()},hardware)
                self.assertIn("Parts",pdf[2].get_text())
            report = json.loads((book/"validation.json").read_bytes())
            self.assertEqual(report["html_sha256"],sha256((book/"assembly_instructions.html").read_bytes()).hexdigest())
            self.assertEqual(report["html_instruction_page_steps"],[[1,2,3,4],[5,6,7,8],[9,10]])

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
        phone,_ = next(records(width=7))
        report = json.loads((phone/"phone_fit.json").read_bytes())
        self.assertAlmostEqual(report["opening_mm"],89,delta=.05)
        self.assertLess(max(report["interference_mm3"].values()),.001)
        self.assertGreater((phone/"iphone_6.blend").stat().st_size,1024)
        with Image.open(phone/"iphone_6.png") as image:
            self.assertGreaterEqual(image.width,2000)
            image.verify()
