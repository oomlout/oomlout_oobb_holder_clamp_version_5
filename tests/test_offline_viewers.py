"""Check the reader against the actual books, inventory and optional cutting files."""
import base64
import hashlib
import json
from pathlib import Path
import re
import unittest

import fitz

ROOT = Path(__file__).resolve().parents[1]


class ViewerTests(unittest.TestCase):
    def test_offline_contents(self):
        landing = (ROOT / "README.md").read_text(encoding="utf-8")
        # The combined scene precedes the list of downloads for all five clamps.
        landing = landing.split("<!-- workshop:end -->", 1)[1].split("![", 1)[0]
        sources = sorted((ROOT / "config/part_details").glob("*/working.yaml"))
        self.assertTrue(sources)
        for source in sources:
            folder = ROOT / "parts" / source.parent.name
            book = folder / "assembly"
            data = json.loads((book / "assembly_manifest.json").read_bytes())
            report = json.loads((book / "validation.json").read_bytes())
            html = (book / "assembly_instructions.html").read_bytes()
            self.assertEqual(hashlib.sha256(html).hexdigest(), report["html_sha256"])
            payload = json.loads(re.search(rb'application/json">(.+?)</script>', html).group(1))
            names = ["assembly_instructions.pdf", "parts.csv", *data.get("files", {}).get("cut_files", [])]
            self.assertEqual(names, [item["name"] for item in payload["downloads"]])
            top = (folder / "README.md").read_text(encoding="utf-8").split("![", 1)[0]
            url = ("https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/"
                   f"parts/{folder.name}/assembly/assembly_instructions.html")
            for page in (top, landing):
                self.assertIn(f"({url})", page)
                self.assertNotIn("](assembly/assembly_instructions.html)", page)
            for name in names:
                self.assertIn(f"(assembly/{name})", top)
                self.assertIn(f"(parts/{folder.name}/assembly/{name})", landing)
            for item in payload["downloads"]:
                self.assertEqual(base64.b64decode(item["base64"]), (book / item["name"]).read_bytes())
            self.assertEqual(payload["start"], "page-01")
            with fitz.open(book / "assembly_instructions.pdf") as pdf:
                self.assertEqual(len(pdf), len(payload["slides"]))
                for n, (page, slide, spec) in enumerate(zip(pdf, payload["slides"], data["book_pages"], strict=True), 1):
                    self.assertEqual(slide["kind"], spec["kind"])
                    self.assertEqual([a["uri"] for a in page.get_links()], [a["url"] for a in slide["links"]])
                    image = payload["images"][slide["image"]]
                    self.assertEqual(base64.b64decode(image.split(",")[1]), (book / f"pages/page_{n:02d}.png").read_bytes())
