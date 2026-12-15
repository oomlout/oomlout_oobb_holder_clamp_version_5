"""Generate the clamp catalogue and the build guide from the published size."""
import json
import shutil

from working_3mf import ROOT, records
from working_assembly import dimensions
from print_project_readmes import render_part_print_summary
from PIL import Image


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


NOTICE = "AI-generated CAD images and instructions. Errors possible."
AI = ("This is an entirely AI-generated coding project. The source code is largely unreadable by humans, "
      "but usable generated files are included. It is published so others can use their own AI tools to "
      "understand, modify and regenerate the design.")
PAGES = "https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5"
PHONE_ID = "oobb_part_phone_ios_iphone_6_phone_model_10_width_6_height_12_depth"


def routes(folder):
    path = folder.relative_to(ROOT).as_posix()
    web = f"{PAGES}/{path}/assembly/assembly_instructions.html"
    return path, web


def films(folder, data):
    if not data.get("document_oobb_development", False):
        return ""
    links = []
    for view, label in (("3dpr", "Print layout"), ("assembled", "Assembly"), ("exploded", "Exploded")):
        file = folder / f"history/development_{view}.mp4"
        alt = file.with_name(file.stem+"_latest.mp4")
        if alt.exists() and (not file.exists() or alt.stat().st_mtime > file.stat().st_mtime):
            file = alt
        links.append(f"[{label}](history/{file.name})")
    preview = ""
    if workbench_preview(folder=folder):
        preview = "![Development preview](history/source_files/workbench_preview.png)"
    return f"""<details>
<summary>Design history and videos</summary>

{preview}

{" · ".join(links)}

[Revision notes](history/DEVELOPMENT.md) · [Blender scenes](history/source_files/) · [Rebuild the videos](history/make_animation.py)

{("The early 5 × 5 layouts and assembly views include reconstructions. Use the current print files above." if data["width"] == 5 else "This history begins with the first 7 × 7 design.")}
</details>"""


def guide(folder, data):
    path, viewer = routes(folder)
    recipe = data["guide_recipe"]
    book = json.loads((folder/"assembly/assembly_manifest.json").read_bytes())
    width = data["width"]
    sizes = dimensions(data)
    low = sizes["minimum"] + 1
    high = sizes["minimum"] + sizes["max_gap"]
    name = recipe["description"]
    illustrated = []
    for step in book["steps"]:
        key = step["key"]
        illustrated.append(f'{step["number"]}. **{step["title"]}**. {step["action"]}\n\n'
                           f'    [![{step["title"]}](presentation/images/thumbnails/{key}.png)](assembly/cards/{key}.png)')
    printed = []
    for spec in data["pieces"]:
        file = "3dpr_"+spec["role"]
        colour = {1:"Black",2:"Teal",3:"Yellow"}[spec["slot"]]
        printed.append(f'| {spec["label"]} | {colour} | [STL]({file}.stl) · [SCAD]({file}.scad) |')
    hardware = []
    for part in book["summary_inventory"]["hardware"]:
        hardware.append(f'| {part["quantity"]} | [{part["name"]}]({part["identity_source"]}) | '
                        f'[{part["id"]}]({part["identity_source"]}) | [{part["md5_6_alpha"]}]({part["short_url"]}) |')
    hero = "[![Assembled clamp](assembled.png)](assembled.png)"
    fit = "Seat a standard R7 plate against the two right-hand stops. A plate wider than the jaws can project to the left."
    if width == 7:
        hero = f"""[![7 × 7 clamp holding an iPhone 6 in its OOBB shell](iphone_6.png)](iphone_6.png)

[Editable Blender scene](iphone_6.blend) · [Oomlout iPhone 6 holder]({recipe['holder']}/tree/main/parts/{PHONE_ID}) · [CAD fit measurements](phone_fit.json)"""
        fit += (" For the illustrated iPhone 6 holder, point the Home button to the right. Leave 7 mm between the holder and the end stops "
                "so its corners clear the radii and the button inserts extend beyond the left end. Close gently on the flat edges at about 89 mm. "
                "The phone, holder and its fasteners are separate from the clamp kit.")
    text = f"""# OOBB {name}

{NOTICE}

## Summary

Hold an OOBB plate between two 15 mm lips. This size opens from {low} to {high} mm. Turn the yellow wheel to move the sliding jaw along the two steel guides.

{hero}

{AI}

## Details

[![Printed parts in their assembled positions](printed.png)](printed.png)

The {width} × {width-2} base and {width} × 2 slider share a 15 mm grid. The 18 mm deck and 15 mm lips give a total height of 33 mm. Allow 7 mm below the deck for the wheel to turn.

Columns 2 and {width-1} have matching M6 holes on both sides of the joint. The edge openings are {2*data['access_radius']:g} mm wide and {data['access_depth']:g} mm deep. Keep mounting screws clear of the three horizontal bores.

[Adjustable assembly](assembly.scad) · [Exploded model](exploded.scad) · [Drive section](drive.png) · [Full print layout](3dpr.stl) · [OpenSCAD source](3dpr.scad)

| Print one of each | PLA | Files |
| --- | --- | --- |
{chr(10).join(printed)}

{films(folder,data)}

## Parts

[![Exploded assembly and hardware](retainer.png)](retainer.png)

{render_part_print_summary(folder,folder,ROOT)}

[Print orientation](3dpr.png) · [All printed parts and hardware](assembly/parts.csv) · [Illustrated inventory](assembly/pages/page_03.png)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
{chr(10).join(hardware)}

Use a fully threaded external hex head M6 set screw with 1 mm pitch. Choose partially threaded guide bolts with at least 65 mm of smooth shank. Measure before cutting. The M6 heads are 10 mm across flats and 4 mm tall. The M6 nuts are 10 mm across flats and 5 mm thick.

## Assembly

[Open the illustrated guide]({viewer}) · [Printable PDF](assembly/assembly_instructions.pdf) · [Download offline HTML]({recipe['project']}/raw/refs/heads/main/{path}/assembly/assembly_instructions.html) · [Contact sheet](assembly/contact_sheet.png)

### Preparation

{book['book']['details'][0]} Leave the guide bores free of support material. Print the wheel with the cap face down and the Ø14 × 3 mm standoff up. The wheel stays 13 mm deep. Both countersunk covers print face up.

### Build

{(chr(10)*2).join(illustrated)}

### Adjustment

[![Completed clamp](studio_thumbnail.png)](assembly/cards/step_11.png)

Centre the locked nuts in the Ø14 × 12.6 mm pocket. With 5 mm nuts, allow 1.2 mm at each end. The standoff should clear the retainer by 1.4 mm, leaving 4.4 mm behind the rim. [See the drive section](drive.png).

{fit}

Stop at {high} mm. There is no mechanical travel stop. The guides still engage by 12.3 mm at this opening. Dimensions are from CAD and physical fit remains untested.
"""
    (folder/"README.md").write_text(text,encoding="utf8")


def main(**kwargs):
    sizes = list(records(**kwargs))
    for folder, data in sizes:
        guide(folder,data)
    if kwargs.get("filter") or kwargs.get("width") or kwargs.get("widths"):
        return
    phone = next(folder for folder,data in sizes if data["width"] == 7)
    hero = phone.relative_to(ROOT).as_posix()
    with Image.open(phone/"iphone_6.png") as image:
        image.thumbnail((1120,810),Image.Resampling.LANCZOS)
        image.save(phone/"iphone_6_readme.jpg",quality=94,subsampling=0)
    recipe = sizes[0][1]["guide_recipe"]
    rows = []
    movies = []
    for folder,data in sizes:
        path, viewer = routes(folder)
        span = dimensions(data)
        low = span["minimum"]+1
        high = span["minimum"]+span["max_gap"]
        name = data["guide_recipe"]["description"]
        rows.append(f"| [![{name}]({path}/studio_thumbnail.png)]({path}/) | [{name}]({path}/) · {low}–{high} mm opening | [Build files]({path}/) | [Open guide]({viewer}) | [PDF]({path}/assembly/assembly_instructions.pdf) |")
        if data.get("document_oobb_development") and workbench_preview(folder=folder):
            movies.append(f"[![{name} on the cutting mat]({path}/history/source_files/workbench_preview.png)]({path}/history/development_assembled.mp4)")
    first = sizes[0][0].relative_to(ROOT).as_posix()
    catalogue = f"""# OOBB adjustable clamp

Hold a plate or phone holder on the 15 mm OOBB grid. A thumbwheel moves one jaw on two steel guides. The rounded stops locate the right end of the plate and the open left side lets longer parts project beyond the clamp. Choose between two sizes with openings from 44 to 104 mm.

The screw adjustment was inspired by the [Plus 6 phone holder]({recipe['inspiration']}) by [GUB]({recipe['maker']}).

{AI}

{NOTICE}

[![7 × 7 clamp holding an iPhone 6 in a black OOBB holder]({hero}/iphone_6_readme.jpg)]({hero}/iphone_6.png)

The [7 × 7 clamp]({hero}/) grips the flat sides of [Oomlout’s 10 × 6 iPhone 6 holder]({recipe['holder']}/tree/main/parts/{PHONE_ID}). The phone and holder are separate. [Blender scene]({hero}/iphone_6.blend) · [Model credits and build instructions](presentation/README.md)

## 3D Print

[Download both sizes in one 3MF](output/main/working.3mf) · [Plate summary](output/main/README.md) · [Print files](output/main/) · [Browse the OOBB catalogue](navigation_oobb/oobb/part/holder/clamp/)

Plate 1 makes the 5 × 5 clamp. Plate 2 makes the 7 × 7. Each plate contains five printable pieces. Both sizes use the same [thumbwheel]({first}/3dpr_wheel.stl) and [cap]({first}/3dpr_cap.stl). To upgrade a revision 29 clamp, print only the wheel with its standoff facing up.

The size guides list the hardware and individual CAD files. Dimensions are from CAD. Physical fit remains untested.

<details>
<summary>Development videos and source</summary>

{(chr(10)*2).join(movies)}

Each size folder includes the print layout, assembly and exploded videos under **history**. Run `python action_make_all.py` to regenerate the project. [Build instructions](presentation/README.md)
</details>

## Assembly

Choose the size by the distance between its jaws and open the illustrated guide or printable PDF.

| Clamp | Size and opening | Files | HTML | Print |
| --- | --- | --- | --- | --- |
{chr(10).join(rows)}
"""
    (ROOT/"README.md").write_text(catalogue,encoding="utf8")


if __name__ == "__main__":
    main()
