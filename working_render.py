"""Stage the actual print meshes, keeping CAD positions for Blender."""
import json
import os
from pathlib import Path
import shutil
import subprocess
import working_assembly
import trimesh

ROOT = Path(__file__).resolve().parent


def main(folder, data, **kwargs):
    blender = kwargs.get("blender", os.environ.get("BLENDER_EXE") or shutil.which("blender"))
    gap = working_assembly.dimensions(data)["max_gap"]
    if not blender:
        raise FileNotFoundError("Set BLENDER_EXE or add Blender to PATH")
    work = ROOT / "build" / folder.name
    work.mkdir(parents=True, exist_ok=True)
    jobs = {}
    for view, separation, explode in (("assembled", gap, 0), ("retainer", 16, 22), ("3dpr", 0, 0), ("drive", gap, 0)):
        bodies = dict(working_assembly.production(folder, data, separation,
                      explode=explode, layout=view == "3dpr"))
        if view != "3dpr":
            bodies["steel"] = working_assembly.steel(folder, data, separation,
                                                     explode=explode, threads=True)
        if view == "drive":
            # Cut the five printed pieces at the screw axis. Leave the drive intact.
            box = trimesh.creation.box([100, 300, 150])
            box.apply_translation([-50, 0, 0])
            hardware = bodies.pop("steel")
            bodies = {role: trimesh.boolean.intersection([mesh, box], engine="manifold")
                      for role, mesh in bodies.items()}
            centre = []
            for piece in hardware.split(only_watertight=False):
                x, y, z = piece.bounds.mean(axis=0)
                if abs(x) < 1 and abs(z - data["axis"]) < 1:
                    centre.append(piece)
            bodies["steel"] = trimesh.util.concatenate(centre)
        jobs[view] = {}
        for role, mesh in bodies.items():
            path = work / f"{view}_{role}.stl"
            mesh.export(path)
            jobs[view][role] = str(path)
    config = work / "views.json"
    config.write_text(json.dumps(jobs), encoding="utf-8")
    log = work / "blender.log"
    with log.open("w") as out:
        result = subprocess.run([blender, "--background", "--factory-startup", "--python-exit-code", "1",
                                 "--python", str(ROOT / "components/clamp_views.py"), "--",
                                 str(config), str(work)], stdout=out, stderr=subprocess.STDOUT)
    if result.returncode:
        raise RuntimeError(f"Blender failed. See {log}")
    for view in jobs:
        image = work / f"{view}.png"
        image.replace(folder / image.name)

