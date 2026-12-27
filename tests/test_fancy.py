"""Geometry, documentation and build contracts for the two-piece swing jaw."""
from pathlib import Path
from tempfile import TemporaryDirectory
import csv
import json
import unittest

import numpy as np

from working_3mf import records, build_plate
from working_fancy_assembly import meshes, pose, overlaps, workpiece, scene, tube_height, jaw_from_bed
from working_fancy_checks import base_pins, down_pins, check_joints
from working_readme import write_managed
from working_release import check_part


class FancyClamp(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.folder,cls.d=next(records(filter="oobb_part_clamp_fancy_version_1"))
        cls.result=json.loads((cls.folder/"engineering.json").read_bytes())

    def test_print_and_assembly(self):
        check_part(self.folder,self.d)
        plate=build_plate(self.folder,self.d)
        self.assertEqual(len(plate.filaments),11)
        self.assertEqual(set(plate.filaments),{1,2})

    def test_closing_face_and_through_pins(self):
        joints=check_joints(self.folder,self.d)
        self.assertEqual(self.result["joints"],joints)
        self.assertEqual(joints["closing_stop"],"saddle")
        self.assertGreaterEqual(joints["solid_thrust_wall_mm"],6)
        for key,minimum,offset in (("pivot_0",9,-4),("padpin_0",5,-6)):
            self.assertGreaterEqual(joints["pin_seats"][key]["engagement_mm"],minimum)
            self.assertEqual(joints["pin_seats"][key]["tip_from_outer_face_mm"],offset)

    def test_longer_m6_pins(self):
        lengths=dict(self.d["hardware_lengths"],pivot=80,shoe_pin=50)
        d=dict(self.d,hardware_lengths=lengths)
        for kind,size in (("tube",25),("tube",54),("desk",18),("desk",50),("open",0)):
            parts,_=meshes(self.folder,d,kind=kind,size=size)
            if size:
                parts["work"]=workpiece(d,kind,size)
            self.assertAlmostEqual(parts["pivot_0"].bounds[1,1]-parts["far"].bounds[1,1],6)
            self.assertAlmostEqual(parts["padpin_0"].bounds[1,1]-parts["back"].bounds[1,1],4)
            self.assertEqual(overlaps(parts),{},msg=(kind,size))

    def test_closed_beam_and_stock(self):
        d=self.d
        for kind in ("tube","desk"):
            for size in d[kind+"_range"]:
                parts,g=meshes(self.folder,d,kind=kind,size=size)
                parts["work"]=workpiece(d,kind,size)
                self.assertEqual(overlaps(parts),{})
                self.assertEqual(list(g.values()).count("ties"),2)
                self.assertEqual(list(g.values()).count("tie_nuts"),2)
                self.assertAlmostEqual(parts["front"].bounds[1,1],0)
                self.assertAlmostEqual(parts["back"].bounds[0,1],0)
                a,t,x,z,c=pose(d,kind,size)
                floor=d["apex"]
                if kind=="tube":
                    radius=size/2
                    self.assertAlmostEqual(np.hypot(x,z-tube_height(d,radius)),radius+d["shoe_drop"])
                else:
                    self.assertAlmostEqual(z-d["shoe_drop"],floor+d["half_v"]+size)
                self.assertAlmostEqual(c,parts["carrier"].bounds.mean(axis=0)[0],places=4)

    def test_cheek_slots_and_independent_screws(self):
        detail=self.result["joints"]["side_fixings"]
        self.assertEqual(detail["count"],4)
        self.assertGreater(detail["slot_width_mm"],5.5)
        self.assertLess(detail["slot_width_mm"],11/np.sqrt(3))
        self.assertGreaterEqual(detail["thread_past_nut_mm"],2)
        self.assertGreaterEqual(detail["tip_clearance_mm"],1)
        parts,groups=meshes(self.folder,self.d)
        for side in (-1,1):
            for role in ("side_screws","side_nuts"):
                matching=[parts[k] for k,g in groups.items() if g==role and parts[k].centroid[1]*side>0]
                self.assertEqual(len(matching),2)
                self.assertTrue(all(min(p.bounds[:,1]*side)>0 for p in matching))

    def test_larger_jaw(self):
        self.assertEqual(self.d["nose"]-self.d["rear"]+self.d["cover_thickness"]+self.d["cover_land"],119.5)
        self.assertEqual(self.d["depth"],74)
        self.assertEqual(self.result["entry_board_mm"],self.d["desk_range"][1])
        self.assertEqual(self.result["entry_tube_mm"],self.d["tube_range"][1])
        self.assertLessEqual(self.d["tube_range"][0],25)
        self.assertLessEqual(self.d["desk_range"][0],18)
        self.assertGreaterEqual(self.result["entry_tube_mm"],54)
        self.assertGreaterEqual(self.result["entry_board_mm"],50)
        board=self.d["apex"]+self.d["half_v"]+self.result["entry_board_mm"]
        parts,_=meshes(self.folder,self.d,kind="desk",size=self.result["entry_board_mm"])
        self.assertAlmostEqual(parts["shoe"].bounds[0,2],board,places=4)
        self.assertGreater(self.d["tip_r"],self.d["tip_flat"])
        self.assertGreater(self.d["nose"],self.d["half_v"])
        self.assertGreater(self.d["land_rear"],self.d["half_v"])

    def test_mounting_grid_and_keeper(self):
        grid=self.result["joints"]["grid"]
        self.assertEqual(grid["through_axes"],9)
        self.assertEqual(grid["beam_width_mm"],46)
        self.assertEqual(grid["fork_width_mm"],46)
        self.assertEqual(grid["tie_past_nut_mm"],[1.5,1.5])
        self.assertEqual(grid["upright_m6_mm"],[7.5,22.5,37.5,52.5])
        self.assertEqual(grid["upright_m3_mm"],[15,30,45])
        self.assertEqual(grid["m3_through_axes"],4)
        self.assertGreaterEqual(grid["m3_gauge_diameter_mm"],3)
        self.assertEqual(grid["row_m3_each_side"],2)
        self.assertEqual(self.result["joints"]["keeper_entry"],"bottom")
        self.assertGreater(self.result["joints"]["keeper_test_travel_mm"],self.d["axis"])
        self.assertGreaterEqual(grid["gauge_diameter_mm"],6)
        self.assertEqual(grid["half_pitch_mm"],7.5)
        self.assertEqual(grid["countersunk_m3_mm"],[12]*2+[20]+[25]*8)
        self.assertEqual(grid["base_through_mm"],[-75,-60,-30,-15,15])
        self.assertEqual(grid["base_height_mm"],7.5)
        self.assertEqual(self.d["cheek_bores"],[-67.5,-22.5])

    def test_base_bolts_clear_jaw_and_table_screw(self):
        pins=base_pins(self.d)
        self.assertEqual(len(pins),5)
        for kind,size in (("desk",37),("open",0)):
            parts,_=meshes(self.folder,self.d,kind=kind,size=size,include_insert=True)
            self.assertEqual(overlaps({**parts,**pins}),{})
            self.assertLess(parts["wedge_screw_0"].bounds[1,2],parts["wedge"].bounds[1,2])

    def test_base_nuts_and_solid_crossings(self):
        import trimesh as tm
        d=self.d
        pins=down_pins(d)
        self.assertEqual(set(pins),{f"down_{x}_{y}" for x in [-45,0] for y in [-15,0,15]})
        parts,_=meshes(self.folder,d,kind="desk",size=50)
        self.assertEqual(overlaps({**parts,**pins,**base_pins(d)}),{})
        for row,top in (("v",d["apex"]),("web",d["web"])):
            for i in [-1,0,1]:
                nut=parts[f"base_nuts_{row}_{i}"]
                self.assertAlmostEqual(top-nut.bounds[1,2],.55,places=4)
            former=tm.creation.cylinder(3.1,d["depth"],sections=48)
            former.apply_transform(tm.transformations.rotation_matrix(np.pi/2,[1,0,0]))
            former.apply_translation([d[f"down_{row}_x"],0,d["base_z"]])
            self.assertTrue(overlaps(dict(saddle=parts["saddle"],former=former)))

    def test_printed_handedness(self):
        import trimesh as tm
        from scipy.spatial import cKDTree
        project=tm.load_scene(self.folder/"working.3mf")
        flat=list(tm.load_mesh(self.folder/"3dpr.stl").split(only_watertight=False,repair=False))
        plate=list(project.dump())
        actual={}
        for spec in self.d["pieces"]:
            role=spec["role"]
            model=tm.load_mesh(self.folder/f"part_{spec['index']}/3dpr.stl")
            centre=model.bounds.mean(axis=0)
            reference=model.vertices-centre
            for group in (plate,flat):
                candidate=group.pop(min(range(len(group)),key=lambda i:abs(group[i].volume-model.volume)))
                if role in ("near","far","front","back"):
                    self.assertAlmostEqual(candidate.bounds[0,2],0,places=4,msg=role)
                candidate.apply_translation(centre-candidate.bounds.mean(axis=0))
                self.assertTrue(candidate.is_volume)
                delta=cKDTree(candidate.vertices-centre).query(reference)[0]
                self.assertLess(delta.max(),.001,role)
            actual[role]=candidate
        self.assertFalse(plate or flat)
        for pose_name,size in (("tube",25),("desk",50),("open",0)):
            for role,(_,transform,shape,_,_) in scene(self.d,pose_name,size).items():
                if shape:continue
                rotation=transform[:3,:3]
                if role in ("near","far","front","back"):
                    # From the bed into the print must point toward the assembled centre.
                    self.assertAlmostEqual(rotation[1,2],1 if role in ("near","front") else -1,msg=role)
                self.assertAlmostEqual(np.linalg.det(rotation),1,places=6,msg=role)
                self.assertTrue(np.allclose(rotation.T@rotation,np.eye(3)))
            parts,_=meshes(self.folder,self.d,kind=pose_name,size=size,loaded=actual)
            self.assertEqual(overlaps(parts),{})

    def test_full_width_arms_and_recessed_pad(self):
        import trimesh as tm
        d=self.d
        self.assertAlmostEqual(d["beam_width"]-d["shoe_lug_front"]-d["shoe_lug_back"]-d["shoe_width"],1.2)
        for role in ("front","back"):
            arm=tm.load_mesh(self.folder/f"3dpr_{role}.stl")
            arm.apply_transform(jaw_from_bed(d,role))
            for x,y,thickness in ((6,5,23),(47,13,23),(d["arm_length"],7,d["shoe_lug_"+role])):
                gauge=tm.creation.box([.4,.4,30]).apply_translation([x,y,12])
                solid=tm.boolean.intersection([arm,gauge],engine="manifold")
                self.assertAlmostEqual(solid.volume/.16,thickness,places=3,msg=(role,x,y))

    def test_arm_clearance_with_drive_at_both_stops(self):
        import trimesh as tm
        d=self.d
        # The gauge spans both limits of screw end play, with radial clearance.
        gauge=tm.creation.cylinder(radius=d["bore_r"],sections=48,
            segment=[[d["rear"],0,d["axis"]],[-d["land_rear"],0,d["axis"]]])
        arms={key:tm.load_mesh(self.folder/f"3dpr_{key}.stl") for key in ("front","back")}
        with (self.folder/"motion.csv").open() as src:
            for row in csv.DictReader(src):
                angle=float(row["jaw_deg"])
                placed=scene(dict(d,jaw_stop=angle),"open",0)
                pair={key:arm.copy().apply_transform(placed[key][1]) for key,arm in arms.items()}
                self.assertEqual(overlaps(dict(pair,gauge=gauge)),{},msg=angle)

    def test_longer_carrier_and_pad_pin(self):
        d=self.d
        self.assertEqual(d["drive_length"],80)
        self.assertEqual(d["barrel_span"],57.6)
        self.assertEqual(d["drive_seat"],15)
        self.assertEqual(d["nose"]-d["half_v"],5)
        self.assertEqual(d["land_rear"]-d["half_v"],5)
        self.assertEqual(d["hardware_lengths"]["shoe_pin"],40)
        self.assertGreater(d["shoe_lug_front"],d["shoe_lug_back"])
        seat=self.result["joints"]["pin_seats"]["padpin_0"]
        self.assertEqual(seat["engagement_mm"],5)
        self.assertEqual(seat["tip_from_outer_face_mm"],-6)
        self.assertEqual(self.result["joints"]["grid"]["shared_drive_axes"],2)

    def test_sweeps_and_variants(self):
        for key,name,n in (("cases","fit",125),("motion_samples","motion",121)):
            with (self.folder/f"{name}.csv").open() as src:
                rows=list(csv.DictReader(src))
            self.assertEqual(len(rows),self.result[key])
            self.assertGreaterEqual(len(rows),n)
            self.assertFalse(any(int(row["clashes"]) for row in rows))
        models=self.result["models"]
        chosen=models["reinforced"]
        self.assertGreater(chosen["floor_clearance_mm"],1)
        self.assertLess(models["clearance_trial"]["floor_clearance_mm"],0)
        self.assertLess(chosen["comparison"][-1]["shoe_motion_mm"],models["thin"]["comparison"][-1]["shoe_motion_mm"])
        self.assertGreater(self.result["minimum_thread_beyond_nut_mm"],1)

    def test_readme_boundaries(self):
        with TemporaryDirectory() as td:
            p=Path(td)/"README.md"
            write_managed(p,"Before")
            p.write_text("My title\n"+p.read_text()+"My note\n")
            write_managed(p,"After")
            self.assertTrue(p.read_text().startswith("My title"))
            self.assertTrue(p.read_text().endswith("My note\n"))
            self.assertNotIn("Before",p.read_text())
            self.assertIn("After",p.read_text())

