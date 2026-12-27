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
    width = 5
    height = 5

    def setUp(self):
        self.part, self.data = next(records(width=self.width,height=self.height))

    def test_updated_print_geometry(self):
        import numpy as np
        import trimesh
        from scipy.spatial import cKDTree
        from working_assembly import check_drive_clearance, production, volume
        meshes = list(trimesh.load_scene(self.part/"working.3mf").geometry.values())
        parts = {}
        for spec, mesh in zip(self.data["pieces"], meshes, strict=True):
            role = spec["role"]
            part = trimesh.load_mesh(self.part / f"3dpr_{role}.stl")
            parts[role] = part
            self.assertTrue(mesh.is_volume)
            self.assertEqual(len(mesh.faces),len(part.faces))
            self.assertAlmostEqual(mesh.volume, part.volume, delta=.001)
            distances, _ = cKDTree(mesh.vertices).query(part.vertices-part.bounds[0])
            self.assertLess(max(distances), .0001)

        def overlap(role, probe):
            hit = trimesh.boolean.intersection([parts[role],probe],engine="manifold")
            return abs(volume(hit))

        self.assertEqual((self.data["drive_radius"],self.data["drive_seat"]), (7,12.6))
        check_drive_clearance(dict(production(self.part,self.data,1)),self.data,-(self.data["moving_rows"]*15))
        # Both parts meet on a plane rising from Z18 to Z21 over the 3 mm cover.
        for role in ("slider", "cover"):
            mesh = parts[role]
            sloped = np.isclose(np.abs(mesh.face_normals[:,1:]), 2**-.5, atol=.00001).all(axis=1)
            self.assertGreater(mesh.area_faces[sloped].sum(), (self.width*15-5)*3.35)
        offset = (self.width-3)*7.5
        screw = self.data["screw_x"][1]
        dz = self.data["axis"]+self.data["screw_z"][0]
        nut_y = self.data["screw_seat"]+1.5-(self.data["moving_rows"]*15-1)/2
        for side in (-1,1):
            # A 5.5 mm across-flats M3 nut enters along X but cannot turn 30 degrees.
            track = trimesh.creation.box([7,2.5,5.5])
            track.apply_translation([side*(screw+3.5),nut_y,dz])
            self.assertLess(overlap("slider",track),.001)
            nut = trimesh.creation.cylinder(radius=5.5/np.sqrt(3),height=2.5,sections=6)
            nut.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2,[1,0,0]))
            nut.apply_translation([side*screw,nut_y,dz])
            self.assertLess(overlap("slider",nut),.001)
            nut.apply_transform(trimesh.transformations.rotation_matrix(np.pi/6,[0,1,0],[side*screw,nut_y,dz]))
            self.assertGreater(overlap("slider",nut),.1)
            if self.width == 3:
                # The single central column must retain a solid roof over the screw.
                for role in ("base","slider"):
                    test = trimesh.creation.box([3,3,1])
                    # The upper blind M6 bores end at Z20.5 and the pocket at Z18.
                    test.apply_translation([0,0,19.25])
                    self.assertGreater(overlap(role,test),8.99)
                continue
            for role,row,edge in (("base",-(self.height-3)*7.5,-(self.height-3)*7.5-7),("slider",7.5,14.5)):
                # The M6 shaft, a slim socket and the open path to the facing edge.
                bolt = trimesh.creation.cylinder(radius=3.1,height=19,sections=48)
                bolt.apply_translation([offset*side,row,9])
                self.assertLess(overlap(role,bolt),.001)
                tool = trimesh.creation.cylinder(radius=6.8,height=5.1,sections=64)
                tool.apply_translation([offset*side,row,15.45])
                self.assertLess(overlap(role,tool),.001)
                entry = trimesh.creation.box([13.6,7,5.1])
                entry.apply_translation([offset*side,(row+edge)/2,15.45])
                self.assertLess(overlap(role,entry),.001)

    def test_thumbwheel_standoff(self):
        import numpy as np
        import trimesh
        from working_assembly import production
        wheel = trimesh.load_mesh(self.part/"3dpr_wheel.stl")
        vertices = wheel.vertices
        radii = np.linalg.norm(vertices[:, :2], axis=1)
        np.testing.assert_allclose(wheel.bounds[:,2], [0,13], atol=.001)
        self.assertAlmostEqual(vertices[radii>7.001,2].max(), 10, delta=.001)
        self.assertAlmostEqual(radii.max(), 16, delta=.001)
        section = wheel.section(plane_origin=[0,0,11.5],plane_normal=[0,0,1])
        loops = sorted(np.linalg.norm(path[:,:2], axis=1).max() for path in section.discrete)
        np.testing.assert_allclose(loops, [3.25,7], atol=.001)
        face = wheel.section(plane_origin=[0,0,12.6],plane_normal=[0,0,1])
        contact = sorted(np.linalg.norm(path[:,:2], axis=1).max() for path in face.discrete)
        np.testing.assert_allclose(contact, [3.25,6], atol=.001)
        self.assertAlmostEqual(vertices[radii>6.001,2].max(),12.2,delta=.001)
        parts = dict(production(self.part, self.data, 1))
        cover = parts["cover"].bounds[0,1]
        self.assertAlmostEqual(cover-parts["wheel"].bounds[1,1], 1.4, delta=.001)
        self.assertAlmostEqual(cover-parts["cap"].bounds[1,1], 14.4, delta=.001)

    def test_print_projects(self):
        from working_assembly import dimensions
        self.assertEqual([(d["width"],d["height"]) for _,d in records()], [(5,5),(7,7),(7,5),(3,3),(7,5)])
        sizes = dimensions(self.data)
        self.assertEqual(sizes["fixed"],21.5 if self.width==3 else (self.height-2)*15-1)
        self.assertEqual(sizes["moving"],21.5 if self.width==3 else 29)
        self.assertEqual(sizes["minimum"]+1, (self.height-2)*15-1)
        self.assertEqual(self.data["deck"],22 if self.width==3 else 18)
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
            count = 1 if directory == self.part else 5
            results = obj["slice_validation"][0]["plates"]
            self.assertEqual(len(results),count)
            for i,result in enumerate(results):
                self.assertEqual(result["objects"],11 if i==4 else 5)
                self.assertEqual(result["warnings"],"")
            with ZipFile(file) as project:
                config = json.loads(project.read("Metadata/project_settings.config"))
                self.assertEqual(config["filament_colour"][2],"#FEC600")
                settings = ElementTree.fromstring(project.read("Metadata/model_settings.config"))
                slots = [int(node.find("metadata[@key='extruder']").get("value"))
                         for node in settings.findall("object")]
                fancy = next(records(filter="clamp_fancy"))[1]
                expected = plate.filaments if count==1 else plate.filaments*4+[r["slot"] for r in fancy["pieces"]]
                self.assertEqual(slots,expected)

    def test_sources(self):
        history = self.part / "history"
        index = json.loads((history / "development.json").read_bytes())
        self.assertGreaterEqual(len(index),31 if self.width==5 else 1)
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
                    + 2 * round(.25 * style["fps"]) + style["fps"] * (2+style.get("turn_seconds",6)))
        reference = None
        for view in ("3dpr", "assembled", "exploded"):
            timeline = json.loads((source / f"timeline_{view}.json").read_bytes())
            self.assertEqual([int(key) for key in timeline["shots"]], numbers)
            self.assertEqual({shot["view"] for shot in timeline["shots"].values()}, {view})
            self.assertEqual(len(timeline["frames"]), expected)
            self.assertEqual(timeline["closeup"]["degrees"],360)
            close = timeline["closeup"]
            self.assertGreater(close["zoom"],1)
            self.assertLess(close["exit_start"],close["exit_end"])
            self.assertLess(close["exit_end"],close["start"])
            self.assertEqual(close["zoom_end"]-close["start"],style["fps"])
            self.assertLess(close["zoom_end"],close["turn"])
            self.assertTrue(all(n==close["zoom_end"] for n in timeline["frames"][close["zoom_end"]-1:close["turn"]]))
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
                held = lower_third(captions,counters,number,0)
                leaving = lower_third(captions,counters,number,0,.5)
                self.assertEqual(leaving.crop((0,0,w//2,held.height)).tobytes(),
                                 held.crop((w//2,0,w,held.height)).tobytes())
                self.assertIsNone(lower_third(captions,counters,number,0,1).getbbox())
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
            svg, metric = draw_mat(factor=scale, front_mm=settings["front_mm"][film])
            exported = (source / f"mat_{film}.svg").read_text(encoding="utf-8")
            self.assertEqual(exported,svg)
            record = json.loads((source / f"mat_{film}.json").read_bytes())
            self.assertEqual(record.pop("sha256"),sha256(svg.encode()).hexdigest())
            self.assertEqual(record,metric)
            tree = ElementTree.fromstring(svg)
            labels = [node.text for node in tree.findall(".//{*}text")]
            self.assertEqual((metric["width"],metric["height"]), (594,420))
            self.assertEqual((tree.get("width"),tree.get("height")), ("594mm","420mm"))
            self.assertEqual(labels, [])
            self.assertNotIn("oomlout",svg.lower())
            self.assertNotIn("#FEC600",svg.upper())
            mark = ElementTree.parse(source / "oomlout.svg").find(".//{*}path")
            self.assertEqual(mark.get("fill"),"#000")
            self.assertEqual(mark.get("d").lower().count("m"),3)
            self.assertIn(mark.get("d"),svg)
            grid = tree.findall(".//{*}g[@stroke]/{*}path")
            self.assertEqual(len(grid),57+40)
            self.assertEqual(grid[0].get("d"), "M17 15 l0 390")
            self.assertEqual(grid[-1].get("d"), "M17 405 l560 0")
            self.assertGreaterEqual(min(float(line.get("stroke-width")) for line in grid), .4)
            self.assertIn("translate(262 19.5)",svg)
            self.assertEqual(settings["camera_yaw_degrees"],-11)
            self.assertEqual(settings["camera_elevation_degrees"],38)
            self.assertEqual(settings["lens_mm"],50)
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


class LargeClampTest(ClampTest):
    width = 7
    height = 7


class WideClampTest(ClampTest):
    width = 7
    height = 5


class CompactClampTest(ClampTest):
    width = 3
    height = 3
