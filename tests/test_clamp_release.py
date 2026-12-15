"""Regression tests for the published clamp, its print profile and its history."""
from hashlib import sha256
import json
from pathlib import Path
import tempfile
import unittest
from zipfile import ZipFile
from xml.etree import ElementTree

import yaml

from document_oobb_development import snapshot, versions, save_views
from working_3mf import records, build_plate, ROOT


class HistoryTest(unittest.TestCase):
    def test_disabled_and_paired(self):
        with tempfile.TemporaryDirectory() as directory:
            part = Path(directory)
            for name in ("3dpr", "assembly", "exploded"):
                (part / (name + ".scad")).write_text("cube(9);")
            self.assertIsNone(snapshot(part))
            save_views(part)
            history = part / "history"
            self.assertFalse(history.exists())
            for index, name in enumerate(("3dpr", "exploded", "assembly", "3dpr"), 1):
                (part / (name + ".scad")).write_text(f"cube({index});")
                for repeat in range(2):
                    save_views(part, document_oobb_development=True, note="Small change")
                self.assertEqual(len(versions(history)), index)
                for view in ("3dpr", "assembled", "exploded"):
                    self.assertTrue((history / view / f"{view}_{index}.scad").is_file())
            for name in ("views.py","workbench.py","workbench.json","mat_art.py","oomlout.svg"):
                self.assertEqual((history/"source_files"/name).read_bytes(),
                                 (ROOT/"development/source_files"/name).read_bytes())
            self.assertEqual((history / "3dpr/3dpr_1.scad").read_text(), "cube(1);")


class ClampTest(unittest.TestCase):
    def setUp(self):
        self.part, self.data = next(records())

    def test_one_plate(self):
        self.assertEqual(len(list(records())), 1)
        self.assertEqual(self.data["deck"],18)
        self.assertEqual(self.data["depth"],15)
        self.assertEqual(self.data["inside_radius"],7)
        self.assertEqual(self.data["edge"],1.5)
        self.assertGreaterEqual(self.data["drive_seat"],2*self.data["nut_length"])
        plate = build_plate(self.part, self.data)
        self.assertEqual(plate.filaments, [2,2,1,3,3])
        for directory in (self.part, ROOT / "output/main"):
            obj = yaml.safe_load((directory / "plates.yaml").read_bytes())
            file = directory / obj["files"][0]["file"]
            self.assertEqual(sha256(file.read_bytes()).hexdigest(),obj["slice_validation"][0]["sha256"])
            result = obj["slice_validation"][0]["plates"][0]
            self.assertEqual(result["objects"],5)
            self.assertEqual(result["warnings"],"")
            with ZipFile(file) as project:
                config = json.loads(project.read("Metadata/project_settings.config"))
                self.assertEqual(config["filament_colour"][2],"#FEC600")
                settings = ElementTree.fromstring(project.read("Metadata/model_settings.config"))
                slots = [int(node.find("metadata[@key='extruder']").get("value"))
                         for node in settings.findall("object")]
                self.assertEqual(slots,plate.filaments)

    def test_sources(self):
        history = self.part / "history"
        index = json.loads((history / "development.json").read_bytes())
        self.assertGreaterEqual(len(index),25)
        for view,file,key in (("3dpr","3dpr",None),("assembled","assembly","assembly"),
                              ("exploded","exploded","exploded")):
            self.assertEqual(len(list((history / view).iterdir())), len(index))
            for i in range(1,len(index)+1):
                record = index[f"3dpr_{i}.scad"]
                saved = history / view / f"{view}_{i}.scad"
                self.assertEqual(sha256(saved.read_bytes()).hexdigest(),(record[key] if key else record)["sha256"])
            self.assertEqual(saved.read_text(),(self.part / (file+".scad")).read_text())
            self.assertIn("#FEC600",saved.read_text())
        for item in (ROOT / "development").rglob("*.py"):
            compile(item.read_bytes(), str(item), "exec")
            self.assertEqual(item.read_bytes(),(history / item.relative_to(ROOT / "development")).read_bytes())

    def test_three_synchronised_films(self):
        import shutil
        import subprocess
        history = self.part / "history"
        source = history / "source_files"
        numbers = list(versions(history))
        style = json.loads((source / "style.json").read_bytes())
        expected = (len(numbers) * style["frames_per_revision"] + style["transition_frames"]
                    + style["fps"] * (2+style.get("turn_seconds",6)))
        reference = None
        for view in ("3dpr", "assembled", "exploded"):
            timeline = json.loads((source / f"timeline_{view}.json").read_bytes())
            self.assertEqual([int(key) for key in timeline["shots"]], numbers)
            self.assertEqual({shot["view"] for shot in timeline["shots"].values()}, {view})
            self.assertEqual(len(timeline["frames"]), expected)
            self.assertEqual(timeline["closeup"]["degrees"],360)
            self.assertGreater(timeline["closeup"]["zoom"],1)
            self.assertEqual(timeline["closeup"]["finish"]-timeline["closeup"]["turn"],
                             style["fps"]*style.get("turn_seconds",6))
            if reference is None:
                reference = timeline["frames"]
            self.assertEqual(timeline["frames"],reference)
            self.assertGreater((source / f"development_{view}.blend").stat().st_size, 1024)
            movie = history / f"development_{view}.mp4"
            # Windows may still have the previous film open in a player.
            alternate = movie.with_name(f"development_{view}_latest.mp4")
            if alternate.is_file() and (not movie.exists() or alternate.stat().st_mtime > movie.stat().st_mtime):
                movie = alternate
            self.assertIn(f"](history/{movie.name})", (self.part/"README.md").read_text(encoding="utf-8"))
            self.assertGreater(movie.stat().st_size, 1024)
            if shutil.which("ffprobe"):
                streams = subprocess.check_output(["ffprobe","-v","error","-select_streams","v:0",
                    "-show_entries","stream=width,height,nb_frames,r_frame_rate,codec_name",
                    "-of","json",str(movie)])
                clip = json.loads(streams)["streams"][0]
                self.assertEqual(clip["codec_name"],"h264")
                self.assertEqual(int(clip["nb_frames"]),expected)
                self.assertEqual(clip["r_frame_rate"],str(style["fps"])+"/1")
                self.assertEqual((clip["width"],clip["height"]),(style["width"],style["height"]))

    def test_sliding_captions_and_fixed_counter(self):
        from development.source_files.encode import caption, counter, lower_third
        source = self.part / "history/source_files"
        style = json.loads((source / "style.json").read_bytes())
        shots = list(json.loads((source / "timeline_assembled.json").read_bytes())["shots"].values())
        captions = [caption(shot,style) for shot in shots]
        counters = [counter(shot["number"],len(shots),style) for shot in shots]
        w,h = captions[0].size
        slash = round(.06*w)
        top = min(layer.getbbox()[1] for layer in counters)
        self.assertLessEqual(max(layer.getbbox()[3] for layer in captions),top)
        fixed = counters[0].crop((slash,top,counters[0].width,h)).tobytes()
        for number,layer in enumerate(counters):
            self.assertEqual(layer.crop((slash,top,layer.width,h)).tobytes(),fixed)
            self.assertLess(layer.getbbox()[2],w*.12)
            if number == len(shots)-1:
                continue
            for t in (0,.25,.49,.5,.75,1):
                strip = lower_third(captions,counters,number,t)
                expected = counters[number+int(t>=.5)]
                area = (0,top,expected.width,h)
                self.assertEqual(strip.crop(area).tobytes(),expected.crop(area).tobytes())
                # Verify full-opacity horizontal travel on the original caption artwork.
                shift = round(w*t*t*(3-2*t))
                if shift < w:
                    visible = strip.crop((0,0,w-shift,top))
                    self.assertEqual(visible.tobytes(),captions[number].crop((shift,0,w,top)).tobytes())
                if shift:
                    entering = strip.crop((w-shift,0,w,top))
                    self.assertEqual(entering.tobytes(),captions[number+1].crop((0,0,shift,top)).tobytes())

    def test_mat_art_and_scale(self):
        from development.source_files.mat_art import draw_mat
        from PIL import Image
        source = self.part / "history/source_files"
        settings = json.loads((source / "workbench.json").read_bytes())
        for film in ("3dpr", "assembled", "exploded"):
            scale = settings["scales"][film]
            svg, metric = draw_mat(factor=scale)
            exported = (source / f"mat_{film}.svg").read_text(encoding="utf-8")
            self.assertEqual(exported,svg)
            record = json.loads((source / f"mat_{film}.json").read_bytes())
            self.assertEqual(record.pop("sha256"),sha256(svg.encode()).hexdigest())
            self.assertEqual(record,metric)
            tree = ElementTree.fromstring(svg)
            labels = [node.text for node in tree.findall(".//{*}text")]
            self.assertEqual((metric["width"],metric["height"]), (594,420))
            self.assertEqual((tree.get("width"),tree.get("height")), ("594mm","420mm"))
            self.assertEqual(labels, [str(i) for i in range(5,56,5)] + [str(i) for i in range(5,31,5)])
            self.assertNotIn("oomlout",svg.lower())
            self.assertNotIn("#FEC600",svg.upper())
            mark = ElementTree.parse(source / "oomlout.svg").find(".//{*}path")
            self.assertEqual(mark.get("fill"),"#000")
            self.assertEqual(mark.get("d").lower().count("m"),3)
            self.assertIn(mark.get("d"),svg)
            grid = tree.findall(".//{*}g[@stroke]/{*}path")
            self.assertEqual(len(grid),56+31)
            self.assertNotEqual(settings["camera_yaw_degrees"],0)
            self.assertEqual(settings["model_accent"], "primary")
            with Image.open(source / f"mat_{film}.png") as image:
                expected_height = image.width * metric["height"] / metric["width"]
                self.assertLess(abs(image.height - expected_height), 1)
                image.verify()

    def test_workbench_preview(self):
        from PIL import Image
        source = self.part / "history/source_files"
        preview = source / "workbench_preview.png"
        for folder in (ROOT, self.part):
            self.assertIn(preview.relative_to(folder).as_posix(), (folder/"README.md").read_text(encoding="utf-8"))
        timeline = json.loads((source / "timeline_assembled.json").read_bytes())
        number = timeline["frames"][timeline["closeup"]["start"] - 1]
        frame = source / "frames/assembled" / f"{number:05}.png"
        if frame.exists():
            self.assertEqual(preview.read_bytes(),frame.read_bytes())
        with Image.open(preview) as image:
            style = json.loads((source / "style.json").read_bytes())
            self.assertEqual(image.size, (style["width"],style["height"]))
            image.verify()
