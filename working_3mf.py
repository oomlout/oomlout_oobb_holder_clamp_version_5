"""Build the editable P1S project from the complete, print-oriented STL."""
import argparse
import json
from pathlib import Path
import sys
from zipfile import ZipFile

import numpy as np
import trimesh
import yaml

from working_oomp_populate import build_oomp_id, clamp_options

ROOT = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT / "components/print_profiles"))
from print_projects import publish_print_projects, slice_print_projects
from project_summary import SummaryPlate


def records(**kwargs):
    selected = kwargs.get("filter", "")
    for option in clamp_options(**kwargs):
        part_id = build_oomp_id(option)
        if selected in part_id:
            folder = ROOT / "parts" / part_id
            data = yaml.safe_load((folder / "working.yaml").read_bytes())
            if data["id"] != part_id:
                raise ValueError(f"Unexpected part in {folder}")
            yield folder, data["oobb_details"]


def print_template(**kwargs):
    supports = kwargs.get("supports", False)
    walls = kwargs.get("walls", 6)
    tower_x = kwargs.get("tower_x", 211)
    tower_y = kwargs.get("tower_y", 49)
    plate_count = kwargs.get("plate_count", 1)
    source = ROOT / "source_file/print_profiles/default.3mf"
    target = source.with_name("clamp.3mf")
    # Keep the shared starter intact. Avoid supports inside the horizontal ways.
    with ZipFile(source) as src, ZipFile(target, "w") as dst:
        for member in src.infolist():
            payload = src.read(member)
            if member.filename == "Metadata/project_settings.config":
                settings = json.loads(payload)
                settings["enable_support"] = "1" if supports else "0"
                settings["wall_loops"] = str(walls)
                # Reserve the front right corner beside the arms, clear of both cheeks.
                settings["wipe_tower_x"] = [str(tower_x)] * plate_count
                settings["wipe_tower_y"] = [str(tower_y)] * plate_count
                payload = json.dumps(settings, indent=4).encode()
            dst.writestr(member, payload)
    return target


def build_plate(folder, data, **kwargs):
    tolerance = kwargs.get("tolerance", 0.001)
    source = folder / "3dpr.stl"
    layout = trimesh.load_mesh(source)
    bodies = layout.split(only_watertight=False, repair=False)
    bodies = list(bodies)
    pieces = []
    slots = []
    if len(bodies)!=len(data["pieces"]):
        raise ValueError(f"Body count disagrees with print inventory in {folder}")
    for spec in data["pieces"]:
        individual = trimesh.load_mesh(folder / f"3dpr_{spec['role']}.stl")
        individual.apply_translation([spec.get("x", 0), spec["y"], 0])
        body = bodies.pop(min(range(len(bodies)), key=lambda i:np.linalg.norm(bodies[i].bounds-individual.bounds)))
        if not body.is_volume or not individual.is_volume or individual.body_count != 1:
            raise ValueError(f"Open or disconnected mesh in {spec['role']}")
        if abs(body.bounds[0, 2]) > tolerance or not np.allclose(
                body.bounds, individual.bounds, atol=tolerance) or not np.isclose(
                body.volume, individual.volume, rtol=1e-6):
            raise ValueError(f"Check layout against {spec['role']}")
        pieces.append((spec["label"], body))
        slots.append(spec["slot"])
    fancy = data["oobb_type"]=="clamp_fancy"
    return SummaryPlate(
        part_id=folder.name,
        name=data["guide_recipe"]["description"] if fancy else f"OOBB clamp {data['width']}x{data['height']} - {data['depth']} mm lip",
        pieces=pieces, filaments=slots, keep_layout=True,
        source_stls=[source.relative_to(ROOT).as_posix()],
        notes=("Print both arms on the long edge of the beam. Clear the barrel slot and drive pocket before fitting the nuts." if fancy else
               "Print flat. Leave the guide bores clear. Keep the countersinks on both covers facing up."),
    )


def main(**kwargs):
    selected = kwargs.get("filter", "")
    slice_profiles = kwargs.get("slice_profiles", False)
    plates = []
    for folder, data in records(**kwargs):
        plates.append(build_plate(folder, data))
    indexes = publish_print_projects(
        repo_root=ROOT, title="OOBB adjustable clamp", plates=plates,
        template=print_template(**dict(kwargs, plate_count=len(plates))), full_catalogue=not selected and not any(k in kwargs for k in ("width","height","widths","sizes")),
    )
    if slice_profiles:
        slice_print_projects(indexes)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--filter", default="")
    parser.add_argument("--slice", action="store_true", dest="slice_profiles")
    main(**vars(parser.parse_args()))

