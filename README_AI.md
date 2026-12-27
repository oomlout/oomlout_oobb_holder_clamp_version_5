<!-- oomp:readme:start -->
# Rebuilding the OOBB adjustable clamps

<!-- workshop:start -->
## Recreate the featured design

[Design](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README.md) · [Part notes](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README_AI.md) · [Edit inputs](config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Resolved record](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Populated record](parts_source/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml)

Full ID `oobb_part_holder_clamp_7_width_7_height_15_depth`

Input | Value
---|---
`plate` | `2`
`width` | `7`
`height` | `7`
`dimensions.depth` | `15`
`dimensions.moving_rows` | `2`
`dimensions.deck` | `18`
`dimensions.cover` | `3`
`dimensions.lip` | `15`
`dimensions.axis` | `9`
`dimensions.guide_x` | `37.5`
`dimensions.screw_x` | `[-46.0, 46.0]`
`dimensions.screw_z` | `[0]`
`dimensions.screw_seat` | `15.5`
`dimensions.screw_length` | `20`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_holder_clamp_7_width_7_height_15_depth"
output = Path("build") / "recreate" / part.name
output.mkdir(parents=True, exist_ok=True)
cad = shutil.which("openscad")
if not cad:
    raise FileNotFoundError("OpenSCAD")
files = [
    '3dpr.scad',
    'part_1/3dpr.scad',
    'part_2/3dpr.scad',
    'part_3/3dpr.scad',
    'part_4/3dpr.scad',
    'part_5/3dpr.scad',
]
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy. See [the build entry point](action_make_all.py) for downstream stages. The project publisher also updates related records.

**Check the result** — Check the slider at both stops and measure the travel with the retaining cover installed. Confirm clearance at the screw head. This 7 × 7 clamp opens from 74 to 104 mm. Check the thickness at the grip as well as the total width.

[Layout SCAD](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/3dpr.scad) · [Layout STL](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/3dpr.stl) · [Printer project](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/working.3mf) · [Plate assignments](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/plates.yaml) · [Assembly PDF](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/assembly/assembly_instructions.pdf) · [First of 5 indexed pieces](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/part_1/)

## Rebuild the documentation

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy.

Edit [working_ai.yaml](working_ai.yaml) for descriptions, links and individual design notes. The [templates](showcase/templates/) control the layout. Install the documentation dependencies with `python -m pip install -r showcase/requirements.txt`.

Each design has its own `parts/<full-id>/README_AI.md`. Run `python working_showcase.py` to refresh the workshop sections and `python working_showcase.py --check` to detect drift. Run `python working_showcase.py --render` to rebuild the [Blender scene](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/iphone_6.blend).
<!-- workshop:end -->

[Project overview](README.md) · [Tools, scene credits and workflow](presentation/README.md)

## Source definitions

- [5 × 5 adjustable clamp](config/part_details/oobb_part_holder_clamp_5_width_5_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/README_AI.md)
- [7 × 7 adjustable clamp](config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README_AI.md)
- [7 × 5 adjustable clamp](config/part_details/oobb_part_holder_clamp_7_width_5_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_7_width_5_height_15_depth/README_AI.md)
- [3 × 3 adjustable clamp](config/part_details/oobb_part_holder_clamp_3_width_3_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_3_width_3_height_15_depth/README_AI.md)
- [Fancy clamp V1](config/part_details/oobb_part_clamp_fancy_version_1/working.yaml) · [Build notes](parts/oobb_part_clamp_fancy_version_1/README_AI.md)

The plate order is stable. Edit the per-ID definitions above for dimensions, physical pieces, hardware and illustrated steps. [Populate](working_oomp_populate.py) reads them and the [OOMP stage](working_oomp.py) materialises each complete design. The SCAD and action stages generate manufacturing files and publication outputs. The [wheel geometry](working_scad.py) includes a 0.8 mm shoulder within the 3 mm standoff.

## Regeneration

Open the offline HTML file to view the illustrated steps and save the embedded PDF or parts CSV.
After changing only the viewer, run `python working_viewers.py` to refresh all guides from their existing books.
Use `--filter` with an ID fragment for one size. Rebuild the full assembly after any design changes.

Run `python action_make_all.py` at the project root for a full rebuild. Use `python action_generate_readmes.py` to refresh the guides from existing illustrations and published files. Use `python -m unittest discover -s tests -q` to check outputs.

Check [plate reports](output/main/plates.yaml) and each assembly validation report. Confirm hardware fit and travel on printed parts before relying on the mechanism.
<!-- oomp:readme:end -->
