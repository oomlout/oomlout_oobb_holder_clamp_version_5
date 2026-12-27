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


def movie_path(folder, view):
    file = folder / f"history/development_{view}.mp4"
    alt = file.with_name(file.stem+"_latest.mp4")
    if alt.is_file() and (not file.is_file() or alt.stat().st_mtime > file.stat().st_mtime):
        return alt
    return file if file.is_file() else None


def films(folder, data):
    if not data.get("document_oobb_development", False):
        return ""
    links = []
    for view, label in (("3dpr", "Print layout"), ("assembled", "Assembly"), ("exploded", "Exploded")):
        file = movie_path(folder, view)
        if file:
            links.append(f"[{label}](history/{file.name})")
    preview = ""
    if workbench_preview(folder=folder):
        preview = "![Development preview](history/source_files/workbench_preview.png)"
    return f"""<details>
<summary>Design history and videos</summary>

{preview}

{" · ".join(links)}

[Revision notes](history/DEVELOPMENT.md) · [Blender scenes](history/source_files/) · [Rebuild the videos](history/make_animation.py)

{("The early 5 × 5 layouts and assembly views include reconstructions. Use the current print files above." if data["width"] == 5 else "This history starts with the first layout for this size.")}
</details>"""


def write_managed(path, text, encoding="utf8"):
    start = "<!-- oomp:readme:start -->"
    end = "<!-- oomp:readme:end -->"
    before, after = "", "\n"
    if path.exists():
        old = path.read_text(encoding=encoding)
        if start in old or end in old:
            if old.count(start)!=1 or old.count(end)!=1 or old.index(start)>old.index(end):
                raise ValueError(f"Check README boundaries in {path}")
            before, after = old.split(start)[0], old.split(end)[1]
    path.write_text(before+start+"\n"+text.strip()+"\n"+end+after,encoding=encoding)


def downloads(data, prefix=""):
    assembly = prefix + "assembly/"
    links = [f"[Offline assembly guide (HTML)]({assembly}assembly_instructions.html)",
             f"[Full assembly guide (PDF)]({assembly}assembly_instructions.pdf)",
             f"[Parts CSV]({assembly}parts.csv)"]
    if data.get("cut_stock"):
        links.extend([f"[Cut sheet (PDF)]({assembly}cut_sheet.pdf)",
                      f"[Cut list (CSV)]({assembly}cut_list.csv)", f"[Guide template]({assembly}guide.svg)"])
    return " · ".join(links)


def guide(folder, data):
    path, viewer = routes(folder)
    recipe = data["guide_recipe"]
    book = json.loads((folder/"assembly/assembly_manifest.json").read_bytes())
    width,height = data["width"],data["height"]
    name = recipe["description"]
    piece_rows = json.loads((folder/"pieces.json").read_bytes())
    by_role = {row["role"]:row for row in piece_rows}
    def piece_link(role):
        item = by_role[role]
        code = item["links"]["a"].rsplit("/",1)[1]
        return f'[{item["name"]} ({code})]({item["folder"]}/)'
    illustrated = []
    for step in book["steps"]:
        key = step["key"]
        new = " ".join(piece_link(role) for role in step["add"] if role in by_role)
        illustrated.append(f'{step["number"]}. **{step["title"]}**. {step["action"]} {new}\n\n'
                           f'    [![{step["title"]}](presentation/images/thumbnails/{key}.png)](assembly/cards/{key}.png)')
    printed = []
    for spec in data["pieces"]:
        file = "3dpr_"+spec["role"]
        colour = {1:"Black",2:"Teal",3:"Yellow"}[spec["slot"]]
        row = by_role[spec["role"]]
        icon = f'[<img src="{row["folder"]}/3dpr.png" alt="{row["name"]}" width="120">]({row["folder"]}/)'
        printed.append(f'| {icon} | {piece_link(spec["role"])} | {row["plate"]} | {colour} | [STL]({file}.stl) · [SCAD]({file}.scad) |')
    hardware = []
    for part in book["summary_inventory"]["hardware"]:
        hardware.append(f'| {part["quantity"]} | [{part["name"]}]({part["identity_source"]}) | '
                        f'[{part["id"]}]({part["identity_source"]}) | [{part["md5_6_alpha"]}]({part["short_url"]}) |')
    if data["oobb_type"] == "clamp_fancy":
        from working_fancy_readme import build
        readme, notes = build(folder, data, viewer=viewer, notice=NOTICE, ai=AI, downloads=downloads(data),
                              summary=render_part_print_summary(folder,folder,ROOT), printed=printed,
                              hardware=hardware, illustrated=illustrated)
        write_managed(folder/"README.md",readme)
        write_managed(folder/"README_AI.md",notes)
        return
    compact = data["compact"]
    sizes = dimensions(data)
    low = sizes["minimum"] + 1
    high = sizes["minimum"] + sizes["max_gap"]
    fixed_rows = height - data["moving_rows"]
    engagement = data["guide_length"] - sizes["moving"] + data["cover"] + data["guide_seat"] - sizes["max_gap"]
    clearance = data["wheel_radius"] - data["axis"]
    hero = "[![Assembled clamp](assembled.png)](assembled.png)"
    fit = "Seat a standard R7 plate against the two right-hand stops. A plate wider than the jaws can project to the left."
    if (width,height) == (7,7):
        hero = f"""[![7 × 7 clamp holding an iPhone 6 in its OOBB shell](iphone_6.png)](iphone_6.png)

[Editable Blender scene](iphone_6.blend) · [Oomlout iPhone 6 holder]({recipe['holder']}/tree/main/parts/{PHONE_ID}) · [CAD fit measurements](phone_fit.json)"""
        fit += (" For the illustrated iPhone 6 holder, point the Home button to the right. Leave 7 mm between the holder and the end stops "
                "so its corners clear the radii and the button inserts extend beyond the left end. Close gently on the flat edges at about 89 mm. "
                "The phone, holder and its fasteners are separate from the clamp kit.")
    if compact:
        grid = ("Both halves are 21.5 mm long. The retainer screws sit below the guides. The M6 holes in the lips are blind "
                "to keep the drive nut and guides enclosed. There are no deck mounting recesses on this size. "
                "Leave at least 23 mm behind the fixed jaw for the projecting guide ends and screw.")
        fit = ("Start with a 14 mm wide one-row plate. Rest its flat edges against both jaws, leaving the other end free on the left. "
               "The 6.5 mm returns have 0.2 mm of extra clearance at the right-hand corners.")
    else:
        grid = (f"Columns 2 and {width-1} have matching M6 holes on both sides of the joint. The edge openings are "
                f"{2*data['access_radius']:g} mm wide and {data['access_depth']:g} mm deep. Keep mounting screws clear of the three horizontal bores.")
    text = f"""# OOBB {name}

{NOTICE}

## Summary

Hold an OOBB plate between two 15 mm lips. This size opens from {low:g} to {high:g} mm. Turn the yellow wheel to move the sliding jaw along the two steel guides.

{downloads(data)}

{hero}

{AI}

## Details

[![Printed parts in their assembled positions](printed.png)](printed.png)

The {width} × {fixed_rows:g} base and {width} × {data["moving_rows"]:g} slider share a 15 mm grid. The {data["deck"]} mm deck and 15 mm lips give a total height of {data["deck"]+15} mm. Allow {clearance:g} mm below the deck for the wheel to turn.

{grid}

[Adjustable assembly](assembly.scad) · [Exploded model](exploded.scad) · [Drive section](drive.png) · [Full print layout](3dpr.stl) · [OpenSCAD source](3dpr.scad)

[Design inputs and regeneration](README_AI.md)

{films(folder,data)}

## Parts

[![Exploded assembly and hardware](retainer.png)](retainer.png)

{render_part_print_summary(folder,folder,ROOT)}

### Five printable pieces

| Preview | Piece and code | Plate | PLA | Files |
| --- | --- | --- | --- | --- |
{chr(10).join(printed)}

[Print orientation](3dpr.png) · [All printed parts and hardware](assembly/parts.csv) · [Illustrated inventory](assembly/pages/page_03.png)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
{chr(10).join(hardware)}

Use a fully threaded external hex head M6 set screw with 1 mm pitch. Choose partially threaded guide bolts with at least {data["guide_length"]} mm of smooth shank. Measure before cutting. The M6 heads are 10 mm across flats and 4 mm tall. The M6 nuts are 10 mm across flats and 5 mm thick.

## Assembly

[Open the illustrated guide]({viewer}) · [Printable PDF](assembly/assembly_instructions.pdf) · [Download offline HTML]({recipe['project']}/raw/refs/heads/main/{path}/assembly/assembly_instructions.html) · [Contact sheet](assembly/contact_sheet.png)

### Preparation

{book['book']['details'][0]} Leave the guide bores free of support material. Print the wheel with the cap face down and the stepped standoff up. The last {data["shoulder_depth"]:g} mm narrows from Ø14 to Ø{data["shoulder_diameter"]:g} mm. Only this small face can touch the retainer. The wheel body stays {data["wheel_depth"]} mm deep. Both countersunk covers print face up.

### Build

{(chr(10)*2).join(illustrated)}

### Adjustment

[![Completed clamp](studio_thumbnail.png)](assembly/cards/step_11.png)

Centre the locked nuts in the Ø14 × 12.6 mm pocket. With 5 mm nuts, allow 1.3 mm at each end. The standoff should clear the retainer by 1.4 mm, leaving 4.4 mm behind the rim. [See the drive section](drive.png).

{fit}

Stop at {high:g} mm. There is no mechanical travel stop. The guides still engage by {engagement:.1f} mm at this opening. Dimensions are from CAD and physical fit remains untested.
"""
    write_managed(folder/"README.md","\n".join(line.rstrip() for line in text.splitlines()))
    inputs = f"../../config/part_details/{folder.name}/working.yaml"
    notes = f"""# {name} build notes

[Assembly and downloads](README.md) · [Size definition]({inputs}) · [Build pipeline](../../README_AI.md)

Keep the five printed roles and their permanent indexes in [pieces.json](pieces.json). Use [the materialised record](working.yaml) to inspect derived values. Edit the size definition or the shared [populate recipe](../../working_oomp_populate.py) for changes.

From the repository root run `python action_make_all.py`. Refresh documentation from current exports with `python action_generate_readmes.py`.

The plate fit checks use {low:g}, {low+15:g} and {high:g} mm. The calculated guide engagement at full opening is {engagement:.1f} mm. Check the guide shanks, screw length, retainer fit, side-loading nuts and rotation of the stepped shoulder on a physical print.

[Assembly validation](assembly/validation.json) · [Slicing results](plates.yaml) · [Assembly recipe](assembly/assembly_manifest.json) · [Revision record](history/DEVELOPMENT.md)
"""
    write_managed(folder/"README_AI.md",notes)


def main(**kwargs):
    sizes = list(records(**kwargs))
    for folder, data in sizes:
        guide(folder,data)
    if kwargs.get("filter") or any(k in kwargs for k in ("width","height","widths","sizes")):
        return
    phone = next(folder for folder,data in sizes if (data["width"],data["height"]) == (7,7))
    hero = phone.relative_to(ROOT).as_posix()
    with Image.open(phone/"iphone_6.png") as image:
        image.thumbnail((1120,810),Image.Resampling.LANCZOS)
        image.save(phone/"iphone_6_readme.jpg",quality=94,subsampling=0)
    recipe = sizes[0][1]["guide_recipe"]
    rows = []
    movies = []
    plates = []
    guides = []
    highlight = ""
    for folder,data in sizes:
        path, viewer = routes(folder)
        name = data["guide_recipe"]["description"]
        guides.append(f"- [{name}]({path}/) · {downloads(data,path+'/')}")
        if data["oobb_type"]=="clamp_fancy":
            opening = "Ø{}–{} mm tube, {}–{} mm board".format(*data["tube_range"],*data["desk_range"])
            plates.append(f"| {len(plates)+1} | [{name}]({path}/) | {opening} | [3MF]({path}/working.3mf) |")
            rows.append(f"| [![{name}]({path}/studio_thumbnail.png)]({path}/) | [{name}]({path}/) · {opening} | [Build files]({path}/) | [Offline]({path}/assembly/assembly_instructions.html) · [Pages after publication]({viewer}) | [PDF]({path}/assembly/assembly_instructions.pdf) |")
            highlight = f"""The [{name}]({path}/) uses a pivoting jaw. Seat a tube in the V or bolt in the flat table insert. The screw turns in a double-nut pocket and moves a printed barrel that carries a standard M6 nut.

[![Swing clamp on a tube and table, with the drive and printed parts]({path}/contact_sheet.png)]({path}/contact_sheet.png)"""
            continue
        span = dimensions(data)
        low = span["minimum"]+1
        high = span["minimum"]+span["max_gap"]
        name = data["guide_recipe"]["description"]
        plates.append(f"| {len(plates)+1} | [{name}]({path}/) | {low:g}–{high:g} mm | [3MF]({path}/working.3mf) |")
        rows.append(f"| [![{name}]({path}/studio_thumbnail.png)]({path}/) | [{name}]({path}/) · {low:g}–{high:g} mm opening | [Build files]({path}/) | [Open guide]({viewer}) | [PDF]({path}/assembly/assembly_instructions.pdf) |")
        movie = movie_path(folder, "assembled")
        if data.get("document_oobb_development") and movie and workbench_preview(folder=folder):
            movies.append(f"[![{name} on the cutting mat]({path}/history/source_files/workbench_preview.png)]({path}/history/{movie.name})")
    first = sizes[0][0].relative_to(ROOT).as_posix()
    catalogue = f"""# OOBB adjustable clamps

{chr(10).join(guides)}

{highlight}

Hold a plate or phone holder on the 15 mm OOBB grid. A thumbwheel moves one jaw on two steel guides. The rounded stops locate the right end of the plate and the open left side lets longer parts project beyond the clamp. Choose from four sizes covering 14 to 104 mm.

The screw adjustment was inspired by the [Plus 6 phone holder]({recipe['inspiration']}) by [GUB]({recipe['maker']}).

{AI}

{NOTICE}

[![7 × 7 clamp holding an iPhone 6 in a black OOBB holder]({hero}/iphone_6_readme.jpg)]({hero}/iphone_6.png)

The [7 × 7 clamp]({hero}/) grips the flat sides of [Oomlout’s 10 × 6 iPhone 6 holder]({recipe['holder']}/tree/main/parts/{PHONE_ID}). The phone and holder are separate. [Blender scene]({hero}/iphone_6.blend) · [Model credits and build instructions](presentation/README.md) · [Design inputs](README_AI.md)

## 3D Print

[Download all clamps in one 3MF](output/main/working.3mf) · [Plate summary](output/main/README.md) · [Print files](output/main/) · [Browse the OOBB catalogue](navigation_oobb/oobb/part/)

| Plate | Clamp | Jaw opening | Print project |
| --- | --- | --- | --- |
{chr(10).join(plates)}

The four sliding clamps have five printed pieces each. The swing clamp has eleven, including the removable insert. They share the [thumbwheel]({first}/3dpr_wheel.stl) and [cap]({first}/3dpr_cap.stl). To upgrade the wheel on a 5 × 5 or 7 × 7 clamp, print only the wheel with its Ø12 mm shoulder facing up. The original cap and screws still fit.

The size guides list the hardware and individual CAD files. Dimensions are from CAD. Physical fit remains untested.

<details>
<summary>Development videos and source</summary>

{(chr(10)*2).join(movies)}

The four sliding clamps include a **history** folder with the sources for the print layout, assembly and exploded videos. Run `python action_make_all.py` to regenerate the project. [Build instructions](presentation/README.md)
</details>

## Assembly

Choose the size by the distance between its jaws and open the illustrated guide or printable PDF.

| Clamp | Size and opening | Files | HTML | Print |
| --- | --- | --- | --- | --- |
{chr(10).join(rows)}
"""
    write_managed(ROOT/"README.md",catalogue)
    entries = "\n".join(f"- [{data['guide_recipe']['description']}](config/part_details/{folder.name}/working.yaml) · [Build notes](parts/{folder.name}/README_AI.md)" for folder,data in sizes)
    write_managed(ROOT/"README_AI.md",f"""# Rebuilding the OOBB adjustable clamps

[Project overview](README.md) · [Tools, scene credits and workflow](presentation/README.md)

## Source definitions

{entries}

The plate order is stable. Edit the per-ID definitions above for dimensions, physical pieces, hardware and illustrated steps. [Populate](working_oomp_populate.py) reads them and the [OOMP stage](working_oomp.py) materialises each complete design. The SCAD and action stages generate manufacturing files and publication outputs. The [wheel geometry](working_scad.py) includes a 0.8 mm shoulder within the 3 mm standoff.

## Regeneration

Open the offline HTML file to view the illustrated steps and save the embedded PDF or parts CSV.
After changing only the viewer, run `python working_viewers.py` to refresh all guides from their existing books.
Use `--filter` with an ID fragment for one size. Rebuild the full assembly after any design changes.

Run `python action_make_all.py` at the project root for a full rebuild. Use `python action_generate_readmes.py` to refresh the guides from existing illustrations and published files. Use `python -m unittest discover -s tests -q` to check outputs.

Check [plate reports](output/main/plates.yaml) and each assembly validation report. Confirm hardware fit and travel on printed parts before relying on the mechanism.
""", encoding="utf8")


if __name__ == "__main__":
    main()
