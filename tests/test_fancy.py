"""Geometry, documentation and build contracts for the two-piece swing jaw."""
from pathlib import Path
from tempfile import TemporaryDirectory
import csv
import json
import unittest

import numpy as np

from working_3mf import records, build_plate
from working_fancy_assembly import meshes, pose, overlaps, workpiece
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

    def test_closing_face_and_blind_pins(self):
        joints=check_joints(self.folder,self.d)
        self.assertEqual(self.result["joints"],joints)
        self.assertEqual(joints["closing_stop"],"saddle")
        self.assertGreaterEqual(joints["solid_thrust_wall_mm"],6)
        for key,minimum in (("pivot_0",9),("padpin_0",5)):
            self.assertGreaterEqual(joints["pin_seats"][key]["engagement_mm"],minimum)
            self.assertGreaterEqual(joints["pin_seats"][key]["bottom_gap_mm"],1)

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
                    self.assertAlmostEqual(np.hypot(x,z-floor-radius*np.sqrt(2)),radius+d["shoe_drop"])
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
        self.assertEqual(self.d["nose"]-self.d["rear"]+self.d["cover_thickness"]+self.d["cover_land"],114)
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
        self.assertEqual(grid["through_axes"],10)
        self.assertEqual(grid["beam_width_mm"],35)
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
        self.assertEqual(grid["countersunk_m3_mm"],[12]*2+[20]*3+[25]*7)
        self.assertEqual(grid["base_through_mm"],[-75,-60,-45,-30,-15,15])
        self.assertEqual(grid["base_height_mm"],7.5)
        self.assertEqual(self.d["cheek_bores"],[-67.5,-22.5])

    def test_base_bolts_clear_jaw_and_table_screw(self):
        pins=base_pins(self.d)
        self.assertEqual(len(pins),6)
        for kind,size in (("desk",37),("open",0)):
            parts,_=meshes(self.folder,self.d,kind=kind,size=size,include_insert=True)
            self.assertEqual(overlaps({**parts,**pins}),{})
            self.assertLess(parts["wedge_screw_0"].bounds[1,2],parts["wedge"].bounds[1,2])

    def test_downward_head_access_and_crossings(self):
        import trimesh as tm
        d=self.d
        pins=down_pins(d)
        self.assertEqual(len(pins),6)
        self.assertEqual(set(pins),{f"down_{x}_{y}" for x in [-45,0] for y in [-15,0,15]})
        paths=[]
        for pin in pins.values():
            lo,hi=pin.bounds
            access=tm.creation.cylinder((hi[0]-lo[0])/2,80,sections=64)
            paths.append(access.apply_translation([*(hi+lo)[:2]/2,hi[2]+40]))
        parts,_=meshes(self.folder,d,kind="desk",size=50)
        frame={k:parts[k] for k in ("near","far","saddle")}
        self.assertEqual(overlaps({**frame,"entry":tm.util.concatenate(paths)}),{})
        self.assertEqual(overlaps({**parts,**pins}),{})
        self.assertEqual(len(overlaps({**base_pins(d),**pins})),3)
        # Each head bears on a level annulus. A small displacement must hit the seat.
        for pin in pins.values():
            lowered=pin.copy().apply_translation([0,0,-.1])
            self.assertTrue(overlaps(dict(saddle=parts["saddle"],bolt=lowered)))
        # At the V the old transverse path must now contain solid material.
        former=tm.creation.cylinder(3.1,d["depth"],sections=48)
        former.apply_transform(tm.transformations.rotation_matrix(np.pi/2,[1,0,0]))
        former.apply_translation([0,0,d["base_z"]])
        self.assertTrue(overlaps(dict(saddle=parts["saddle"],former=former)))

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
        self.assertGreater(self.result["minimum_thread_beyond_nut_mm"],5)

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

