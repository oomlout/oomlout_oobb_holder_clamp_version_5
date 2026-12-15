"""Generate the clamp catalogue and the build guide from the published size."""
import json
import shutil

from working_3mf import ROOT, records
import yaml


def workbench_preview(**kwargs):
    source = kwargs["folder"] / "history/source_files"
    view = kwargs.get("view", "assembled")
    target = source / "workbench_preview.png"
    timeline = source / f"timeline_{view}.json"
    if timeline.is_file():
        data = json.loads(timeline.read_bytes())
        if "closeup" in data:
            # The last held frame before zoom shows the final model alone on the desk.
            number = data["frames"][data["closeup"]["start"] - 1]
            frame = source / "frames" / view / f"{number:05}.png"
            if frame.is_file():
                shutil.copyfile(frame, target)
    return target.is_file()


def main(**kwargs):
    catalogue = ["# OOBB adjustable clamp", "",
                 "A screw-driven sliding jaw holds an OOBB plate against two right-hand stops. "
                 "The open left side lets a longer plate project past the clamp. "
                 "The [GUB Plus 6](https://personalelectrictransport.co.uk/shop/electric-scooter-accessories/phone-holders/gub-plus-6-phone-holder/) inspired the adjustment mechanism.", ""]
    for folder, data in records(**kwargs):
        path = folder.relative_to(ROOT).as_posix()
        label = f"{data['width']} × {data['height']} clamp · {data['depth']} mm lip"
        index = yaml.safe_load((folder / "plates.yaml").read_bytes())
        project = index["files"][0]["file"]
        catalogue.extend([f"## {label}", "", f"[![Assembled clamp]({path}/assembled.png)]({path}/README.md)", "",
                          f"[Print project]({path}/{project}) · [All five parts]({path}/3dpr.stl) · "
                          f"[Hardware and assembly]({path}/README.md)", ""])
        history = ""
        if data.get("document_oobb_development", False):
            movies = []
            scenes = []
            movie_paths = {}
            for view, title in (("3dpr","Print layout"),("assembled","Assembled"),("exploded","Exploded")):
                current = folder / f"history/development_{view}.mp4"
                alternate = current.with_name(f"development_{view}_latest.mp4")
                if alternate.is_file() and (not current.exists() or alternate.stat().st_mtime > current.stat().st_mtime):
                    current = alternate
                movie_paths[view] = f"history/{current.name}"
                movies.append(f"[{title}]({movie_paths[view]})")
                scenes.append(f"[{title}](history/source_files/development_{view}.blend)")
            catalogue.extend(["### Development films", ""])
            preview = ""
            if workbench_preview(folder=folder):
                preview = f"[![Clamp on the Oomlout cutting mat](history/source_files/workbench_preview.png)]({movie_paths['assembled']})"
                catalogue.extend([preview.replace("](history/",f"]({path}/history/"), ""])
            catalogue.extend([
                              " · ".join(movies).replace("](history/",f"]({path}/history/"), "",
                              f"[Revision notes]({path}/history/DEVELOPMENT.md)", ""])
            history = f"""
## Design history

{preview}

| View | Movie | Blender scene |
| --- | --- | --- |
| Print layouts | {movies[0]} | {scenes[0]} |
| Assembled clamps | {movies[1]} | {scenes[1]} |
| Exploded assemblies | {movies[2]} | {scenes[2]} |

[Revision notes and source files](history/DEVELOPMENT.md) · [Rebuild the films](history/make_animation.py)

The films use a white [A2 cutting mat](history/source_files/mat_assembled.svg) with a [black symbol](history/source_files/oomlout.svg) and a centimetre grid numbered every 5 cm. Only the pencil is yellow in the films. The wheel and cap appear teal here and print in yellow. [Scene and artwork settings](history/source_files/README.md)

Print revisions 1–5 were reconstructed from the available design records and saved pieces. Revision 6 preserves a saved layout. Assembly and exploded views through revision 20 were reconstructed. Earlier stages can have defects. Use the current print project above.
"""
        rows = []
        for piece in data["pieces"]:
            role = piece["role"]
            colour = {1:"Black", 2:"Teal", 3:"Yellow"}[piece["slot"]]
            rows.append(f"| {piece['label']} | {colour} | [STL](3dpr_{role}.stl) | [SCAD](3dpr_{role}.scad) |")
        guide = f"""# {label}

![Clamp at full opening](assembled.png)

[Editable 3MF]({project}) · [Full print plate](3dpr.stl) · [OpenSCAD layout](3dpr.scad) · [Slice results](plates.yaml)

The closed footprint refers to the two plates on the 15 mm grid. The 18 mm deck carries 15 mm lips for 33 mm total height. The wheel extends about 7 mm below the deck. Allow clearance at the bench edge.

## Print one of each

![Print orientation](3dpr.png)

| Printed piece | PLA | Mesh | Source |
| --- | --- | --- | --- |
{chr(10).join(rows)}

The P1S project uses a 0.4 mm nozzle, 0.2 mm layers, four walls and 30% tri-hexagon infill. Supports are off to keep the guide ways open. Check bridging, nut entries and the fit of each guide before assembly. Both countersunk covers print face up. Slot 1 is black, slot 2 teal and slot 3 yellow. STL files carry geometry only.

## Hardware

| Quantity | Item |
| ---: | --- |
| 1 | M6 × {data["drive_length"]} fully threaded external hex head set screw, 1 mm pitch |
| 2 | M6 partially threaded hex head bolts with at least {data["guide_length"]} mm of smooth shank each |
| 8 | M6 nuts, 10 mm across flats and 5 mm thick. Five for the lip, two to lock together and one for the base |
| 2 | M3 × {data["screw_length"]} countersunk screws for the retainer |
| 2 | M3 × {data["wheel_screw_length"]} countersunk screws for the wheel cap |
| 4 | M3 nuts, 5.5 mm across flats |

The M6 heads are modelled at 10 mm across flats and 4 mm high. Measure the actual fasteners before cutting the guides.

## Assembly

[Adjustable model](assembly.scad) · [Exploded model](exploded.scad)

![Separated parts and hardware](retainer.png)

1. Remove the threaded ends from the two guide bolts. Finish each smooth shank to {data["guide_length"]} mm from the underside of the head and deburr the cut. Check that both slide in the fixed plate.
2. Slide the five M6 nuts into the raised jaw from the outer face. Insert the two M3 retainer nuts through the side slots. Push the smooth guides through the sliding jaw until the heads sit in their hex recesses.
3. Seat the fully threaded screw head in the yellow wheel. Fit two M3 nuts into the back of the wheel. Align the knurls and secure the cap with the two shorter countersunk screws.
4. Feed the shaft through the black retainer with the countersinks facing the wheel. Thread on two M6 nuts. Lock them against each other with two thin spanners before seating them in the round pocket. The pair occupies roughly 14.2 to 24.2 mm from the underside of the hex head. Leave the wheel free to turn, with about 1.4 mm between it and the cover.
5. Fit the retainer over the heads and jam nuts. Secure it with the two longer M3 countersunk screws. Check that the locked pair rotates with the shaft inside the 11.2 mm pocket.
6. Insert the last M6 nut from beneath the fixed plate. Align the guides and turn the wheel to engage the screw. Seat the plate against both inside R7 corners on the right. A five-column plate projects 15 mm past the open left end.

![Centre section showing the screw and locked nuts](drive.png)

The CAD fit check uses 44, 59 and 74 mm openings. At 74 mm the guides still engage by 12.3 mm. There is no travel stop. Keep mounting screws clear of the three horizontal ways wherever the grid intersects them. This design has yet to be physically tested.
{history}"""
        (folder / "README.md").write_text(guide, encoding="utf-8")
    if not kwargs.get("filter"):
        catalogue.extend(["## Rebuild", "",
                          "Run `python action_make_all.py` with the shared OOBB version 5 modules on the Python path. "
                          "Install the project_base dependencies, NumPy, trimesh, manifold3d, SciPy, PyYAML, Pillow and resvg-py. "
                          "Use OpenSCAD with Manifold, Blender 5, Bambu Studio and FFmpeg. "
                          "The build runs populate, OOMP, SCAD, fit checks, print projects, slicing, renders, history and this guide.",
                          "", "Development recording is enabled for this clamp. Change the options and development note in "
                          "[populate](working_oomp_populate.py) before building each new revision.", ""])
        (ROOT / "README.md").write_text("\n".join(catalogue), encoding="utf-8")


if __name__ == "__main__":
    main()
