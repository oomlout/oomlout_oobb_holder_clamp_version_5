"""Assemble print meshes around the guide axes and check real fastener envelopes."""
from pathlib import Path
import subprocess
import json

import trimesh
import numpy as np

ROOT = Path(__file__).resolve().parent


def dimensions(data, **kwargs):
    max_gap = kwargs.get("max_gap", 31)
    rows = {p["role"]: p["height"] for p in data["pieces"]}
    fixed = rows["base"] * 15 - 1
    moving = rows["slider"] * 15 - 1
    minimum = fixed + moving - 2 * data["lip"]
    return dict(fixed=fixed, moving=moving, minimum=minimum, max_gap=max_gap)


def production(folder, data, gap, **kwargs):
    explode = kwargs.get("explode", 0)
    layout = kwargs.get("layout", False)
    sizes = dimensions(data)
    outer = -gap - sizes["moving"]
    back = outer - data["wheel_standoff"]
    axis = data["axis"]
    positions = {
        "base": [0, sizes["fixed"] / 2, 0],
        "slider": [0, -gap - sizes["moving"] / 2, 0],
        "cover": [0, outer + data["cover"] - explode, axis],
        "wheel": [0, back - data["wheel_depth"] - explode * 2, axis],
        "cap": [0, back - data["wheel_depth"] - explode * 2.9, axis],
    }
    for spec in data["pieces"]:
        role = spec["role"]
        mesh = trimesh.load_mesh(folder / f"3dpr_{role}.stl")
        if role in ("cover", "wheel", "cap") and not layout:
            angle = -np.pi/2 if role == "wheel" else np.pi/2
            mesh.apply_transform(trimesh.transformations.rotation_matrix(angle, [1, 0, 0]))
        mesh.apply_translation([spec.get("x", 0), spec["y"], 0] if layout else positions[role])
        yield role, mesh


def steel(folder, data, gap, **kwargs):
    explode = kwargs.get("explode", 0)
    threads = kwargs.get("threads", False)
    opening = dimensions(data)["minimum"] + gap
    scratch = ROOT / "build" / folder.name
    scratch.mkdir(parents=True, exist_ok=True)
    target = scratch / f"hardware_{gap}_{explode}_{threads}.stl"
    subprocess.run(["openscad", "-o", str(target), "--export-format", "binstl",
                    "-D", "hardware_only=true", "-D", f"opening={opening}",
                    "-D", f"explode={explode}", "-D", f"threads={json.dumps(threads)}",
                    str(folder / "assembly.scad")], check=True)
    return trimesh.load_mesh(target)


def volume(mesh):
    # Exact face contact can leave zero-thickness sheets in a Boolean result.
    a, b, c = mesh.triangles.transpose(1, 0, 2)
    return np.einsum("ij,ij->", a, np.cross(b, c)) / 6


def check_drive_clearance(bodies, data, outer, **kwargs):
    flats = kwargs.get("flats", 10)
    radial_allowance = kwargs.get("radial_allowance", 1.1)
    end_allowance = kwargs.get("end_allowance", 1.2)
    stack = 2 * data["jam_nut_thickness"]
    seat = data["drive_seat"]
    gap = (seat - stack) / 2
    if gap < end_allowance or data["wheel_standoff"] <= gap:
        raise ValueError("Check the jam nut end clearance and thumbwheel standoff")
    # Sweep the corners through every angle and let the pair float axially.
    radius = flats / np.sqrt(3) + radial_allowance
    envelope = trimesh.creation.cylinder(radius=radius, height=stack+2*end_allowance, sections=128)
    envelope.apply_transform(trimesh.transformations.rotation_matrix(np.pi/2, [1,0,0]))
    envelope.apply_translation([0, outer+data["cover"]+seat/2, data["axis"]])
    for role in ("slider", "cover"):
        clash = trimesh.boolean.intersection([bodies[role], envelope], engine="manifold")
        if abs(volume(clash)) > .001:
            raise ValueError(f"The M6 jam nut sweep intersects the {role}")
    print(f"Jam nut sweep clear with {radial_allowance:.2f} mm extra radius and {end_allowance:.2f} mm at each end")


def check_fit(folder, data, **kwargs):
    sizes = dimensions(data)
    maximum = sizes["max_gap"]
    slide = sizes["moving"] - data["cover"]
    guide = data["guide_length"] - (slide - data["guide_seat"]) - maximum
    stand = data["wheel_standoff"] + data["wheel_depth"] - data["wheel_head"]
    drive = data["drive_length"] - sizes["moving"] - stand - maximum
    spare = drive - data["nut_wall"] - data["nut_length"]
    if guide < 12 or spare < 0 or not (data["screw_seat"] + 3
                                       <= data["screw_length"] < sizes["moving"] - 1):
        raise ValueError("Check guide engagement and screw lengths")
    for gap in (1, 16, maximum):
        bodies = dict(production(folder, data, gap))
        if gap == 1:
            check_drive_clearance(bodies, data, -gap-sizes["moving"])
            from itertools import combinations
            for left, right in combinations(bodies, 2):
                clash = trimesh.boolean.intersection([bodies[left], bodies[right]], engine="manifold")
                if abs(volume(clash)) > 0.001:
                    raise ValueError(f"{left} and {right} overlap by {volume(clash)} mm3")
            for x in data["screw_x"]:
                if min(np.hypot(x,z) for z in data["screw_z"]) < data["wheel_radius"] + 3:
                    raise ValueError("The wheel obstructs a retaining screw")
        metal = steel(folder, data, gap)
        if not metal.is_volume:
            raise ValueError("Inspect purchased hardware envelopes")
        collision = trimesh.boolean.intersection(
            [trimesh.util.concatenate(list(bodies.values())), metal], engine="manifold")
        if abs(volume(collision)) > 0.001:
            raise ValueError(f"Hardware clashes at {gap} mm separation: {collision.volume} mm3")
        # Test a workpiece as wide as this size between the actual lip faces.
        corner_x = (data["width"]-1)*7.5
        opening = sizes["minimum"] + gap
        # Match the R7 corners at the same angular resolution as the jaw.
        points = []
        for a in np.linspace(0, np.pi / 2, 25):
            for sx in (-1, 1):
                for sy in (-1, 1):
                    for z in (-data["depth"]/2, data["depth"]/2):
                        points.append([sx*(corner_x + 7*np.cos(a)), sy*(opening/2 - 7 + 7*np.sin(a)), z])
        plate = trimesh.convex.convex_hull(np.array(points))
        plate.apply_translation([-data["return_width"], sizes["fixed"] - data["lip"] - opening/2,
                                 data["deck"] + data["depth"]/2])
        for role in ("base", "slider"):
            jaw = bodies[role]
            contact = jaw.vertices[(jaw.vertices[:, 2] > data["deck"] + 0.1) &
                                   (jaw.vertices[:, 0] < corner_x-data["return_width"]+.01), 1]
            face = contact.min() if role == "base" else contact.max()
            if not np.isclose(face, plate.bounds[int(role == "base"), 1]):
                raise ValueError(f"Missing {role} contact")
            if abs(volume(trimesh.boolean.intersection([plate, jaw], engine="manifold"))) > 0.001:
                raise ValueError(f"Interference with {opening} mm plate")
        print(f"Checked {opening} mm opening, both jaw faces and fasteners")
    print(f"At full opening: {guide:.2f} mm guide engagement, {spare:.2f} mm beyond nut pocket")


def main(folder, data, **kwargs):
    sizes = dimensions(data)
    low = sizes["minimum"] + 1
    high = sizes["minimum"] + sizes["max_gap"]
    keys = ("width", "axis", "screw_z", "wheel_depth", "wheel_standoff", "wheel_head", "wheel_screw_x", "wheel_nut_seat",
            "wheel_screw_length", "slot_offset", "deck", "lip", "cover", "guide_x", "guide_length", "guide_seat",
            "drive_length", "drive_seat", "drive_radius", "jam_nut_thickness",
            "nut_wall", "screw_x", "screw_seat", "screw_length")
    params = {key: data[key] for key in keys}
    params.update(sizes)
    header = f"""// Assembly preview only. Print 3dpr.stl or working.3mf.
opening = {high}; // [{low}:0.5:{high}]
explode = 0; // [0:1:30]
threads = false;
/* [Hidden] */
hardware_only = false;
"""
    for key, value in params.items():
        header += f"{key} = {json.dumps(value)};\n"
    source = (ROOT / "source_file/assembly.scad").read_text(encoding="utf-8")
    # Keep both views portable. Each carries its own copy of the exact print modules.
    for piece in data["pieces"]:
        role = piece["role"]
        code = (folder / f"3dpr_{role}.scad").read_text(encoding="utf-8")
        source = source.replace(f'import("3dpr_{role}.stl");', f'printed_{role}();')
        source += f"\nmodule printed_{role}() {{\n{code}\n}}\n"
    assembled = header + source
    (folder / "assembly.scad").write_text(assembled, encoding="utf-8")
    (folder / "exploded.scad").write_text(assembled.replace("explode = 0;", "explode = 22;"), encoding="utf-8")
    if data.get("document_oobb_development", False):
        from document_oobb_development import save_views
        save_views(folder, document_oobb_development=True, note=data.get("development_note"))
    if kwargs.get("check", True):
        check_fit(folder, data, **kwargs)
