"""Fit Oomlout's iPhone 6 assembly to the current production clamp."""
import json
from pathlib import Path
import shutil
import subprocess
import numpy as np
import trimesh

from working_3mf import ROOT, records
from working_assembly import dimensions, production, steel, volume


def render_scene(config, scratch, **kwargs):
    blender = kwargs.get("blender") or shutil.which("blender")
    file = scratch / "scene.json"
    file.write_text(json.dumps(config, indent=2), encoding="utf-8")
    with (scratch / "scene.log").open("w") as log:
        subprocess.run([blender, "--background", "--factory-startup", "--python-exit-code", "1",
                        "--python", str(ROOT / "presentation/studio.py"), "--", str(file)],
                       stdout=log, stderr=subprocess.STDOUT, check=True)


def main(folder, data, **kwargs):
    setback = kwargs.get("setback", 7)
    samples = kwargs.get("samples", 64)
    resolution = kwargs.get("resolution", 2240)
    source = ROOT / "source_file/phone"
    scratch = ROOT / "build" / folder.name / "showcase"
    scratch.mkdir(parents=True, exist_ok=True)
    sizes = dimensions(data)
    case = {}
    for key in ("rear","front","volume_down","volume_up","power","phone"):
        case[key] = trimesh.load_mesh(source / (key+".stl"))
    case["phone"].apply_translation([0, 0, 2.55])
    for x in (-60,60):
        for y in (-37.5,37.5):
            for key, z in (("m3_nut",0),("m3_countersunk_12",12)):
                mesh = trimesh.load_mesh(source / (key+".stl"))
                case[f"{key}_{x}_{y}"] = mesh.apply_translation([x,y,z])
    opening = float(case["rear"].extents[1])
    gap = opening - sizes["minimum"]
    if not 1 <= gap <= sizes["max_gap"]:
        raise ValueError("Holder is outside the clamping range")
    centre = [data["width"]*7.5-.5-data["return_width"]-setback-case["rear"].extents[0]/2,
              sizes["fixed"]-data["lip"]-opening/2, data["deck"]]
    bodies = dict(production(folder, data, gap))
    bodies["steel"] = steel(folder, data, gap, threads=True)
    materials = dict(base="teal", slider="teal", cover="black", wheel="yellow", cap="yellow",
                     steel="metal", rear="graphite", front="graphite", phone="ceramic")
    checks = {}
    for key, mesh in case.items():
        # Point the top of the phone left to keep the button stems clear of both lips.
        mesh.apply_transform(np.diag([-1,-1,1,1])).apply_translation(centre)
        for role, piece in bodies.items():
            if (mesh.bounds[0] >= piece.bounds[1]).any() or (mesh.bounds[1] <= piece.bounds[0]).any():
                continue
            hit = trimesh.boolean.intersection([mesh,piece],engine="manifold")
            checks[key+" / "+role] = abs(volume(hit))
            if checks[key+" / "+role] > .001:
                raise ValueError(f"Clash at {key} / {role}")
    objects = {}
    for key, mesh in {**bodies, **case}.items():
        mesh.export(scratch / (key+".stl"))
        objects[key] = materials.get(key, "steel_dark" if key.startswith("m3_") else "black")
    report = dict(opening_mm=opening, end_setback_mm=setback, position_mm=centre, interference_mm3=checks)
    (folder/"phone_fit.json").write_text(json.dumps(report, indent=2)+"\n")
    print(report, flush=True)
    config = dict(assets=objects, centre=centre, output=str(folder), samples=samples, resolution=resolution)
    render_scene(config, scratch, **kwargs)


if __name__ == "__main__":
    main(*next(records(width=7)))
