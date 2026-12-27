<!-- oomp:readme:start -->
# Rebuilding the OOBB adjustable clamps

<!-- workshop:start -->
## Recreate the featured design

[Design](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README.md) · [Part notes](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README_AI.md) · [Edit inputs](config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Resolved record](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Populated record](parts_source/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml)

Full ID `oobb_part_holder_clamp_7_width_7_height_15_depth`

Input | Value
---|---
`guide_recipe.explosion_factor` | `1.35`
`guide_recipe.parking_x` | `120`
`guide_recipe.description` | `7 × 7 adjustable clamp`
`guide_recipe.project` | `https://github.com/oomlout/oomlout_oobb_holder_clamp_version_5`
`guide_recipe.inspiration` | `https://personalelectrictransport.co.uk/shop/electric-scooter-accessories/phone-holders/gub-plus-6-phone-holder/`
`guide_recipe.maker` | `https://gubglobal.com/`
`guide_recipe.holder` | `https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5`
`guide_recipe.hardware.m6` | `['M6 hex nut', 'hardware_nut_m6', 10]`
`guide_recipe.hardware.m3` | `['M3 hex nut', 'hardware_nut_m3', 4]`
`guide_recipe.hardware.guides` | `['M6 × 100 hex bolt', 'hardware_bolt_m6_100_mm_length', 2]`
`guide_recipe.hardware.drive` | `['M6 × 80 hex set screw', 'hardware_set_screw_m6_80_mm_length', 1]`
`guide_recipe.hardware.short` | `['M3 × 12 countersunk hex screw', 'hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length', 2]`
`guide_recipe.hardware.long` | `['M3 × 20 countersunk hex screw', 'hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length', 2]`
`document_oobb_development` | `True`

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

Each design has its own `parts/<full-id>/README_AI.md`. Run `python working_showcase.py` to refresh the workshop sections and `python working_showcase.py --check` to detect drift. Run `python working_showcase.py --render` to rebuild the [Blender scene](showcase/workshop.blend).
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
