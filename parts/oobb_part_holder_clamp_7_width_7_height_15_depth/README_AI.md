<!-- oomp:readme:start -->
# 7 × 7 adjustable clamp build notes

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Project workflow](../../README_AI.md)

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

Edit the full-ID YAML in `config/part_details/` and preserve its taxonomy. See [the build entry point](../../action_make_all.py) for downstream stages. The project publisher also updates related records.

**Check the result** — Check the slider at both stops and measure the travel with the retaining cover installed. Confirm clearance at the screw head. This 7 × 7 clamp opens from 74 to 104 mm. Check the thickness at the grip as well as the total width.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 5 indexed pieces](part_1/)
<!-- workshop:end -->

[Assembly and downloads](README.md) · [Size definition](../../config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Build pipeline](../../README_AI.md)

Keep the five printed roles and their permanent indexes in [pieces.json](pieces.json). Use [the materialised record](working.yaml) to inspect derived values. Edit the size definition or the shared [populate recipe](../../working_oomp_populate.py) for changes.

From the repository root run `python action_make_all.py`. Refresh documentation from current exports with `python action_generate_readmes.py`.

The plate fit checks use 74, 89 and 104 mm. The calculated guide engagement at full opening is 12.3 mm. Check the guide shanks, screw length, retainer fit, side-loading nuts and rotation of the stepped shoulder on a physical print.

[Assembly validation](assembly/validation.json) · [Slicing results](plates.yaml) · [Assembly recipe](assembly/assembly_manifest.json) · [Revision record](history/DEVELOPMENT.md)
<!-- oomp:readme:end -->
