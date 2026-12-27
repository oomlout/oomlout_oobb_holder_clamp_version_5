<!-- oomp:readme:start -->
# 7 × 7 adjustable clamp build notes

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Project workflow](../../README_AI.md)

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
