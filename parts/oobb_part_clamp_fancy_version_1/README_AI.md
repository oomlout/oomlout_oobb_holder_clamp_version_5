<!-- oomp:readme:start -->
# Fancy clamp V1 build notes

<!-- workshop:start -->
## Recreate this design

[Design](README.md) · [Edit inputs](../../config/part_details/oobb_part_clamp_fancy_version_1/working.yaml) · [Resolved record](working.yaml) · [Populated record](../../parts_source/oobb_part_clamp_fancy_version_1/working.yaml) · [Project workflow](../../README_AI.md)

Full ID `oobb_part_clamp_fancy_version_1`

Input | Value
---|---
`plate` | `5`
`document_oobb_development` | `False`
`operations` | `['assemble']`
`material` | `PLA prototype with six wall loops`
`width` | `7`
`height` | `5`
`depth` | `74`
`pitch` | `15`
`edge` | `1.5`
`corner` | `7`
`rear` | `-82`
`nose` | `22`
`axis` | `30`
`pivot_x` | `-42`

Run from the repository root with Python 3.12 and OpenSCAD on PATH. The output goes to `build/recreate/` under this ID. This exports the committed geometry. Use the source workflow below after changing parameters.

```python
from pathlib import Path
import subprocess
import shutil

part = Path("parts") / "oobb_part_clamp_fancy_version_1"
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
    'part_6/3dpr.scad',
    'part_7/3dpr.scad',
    'part_8/3dpr.scad',
    'part_9/3dpr.scad',
    'part_10/3dpr.scad',
    'part_11/3dpr.scad',
]
for name in files:
    dst = output / Path(name).with_suffix(".stl")
    dst.parent.mkdir(parents=True, exist_ok=True)
    subprocess.run([cad, "-o", str(dst), str(part / name)], check=True)
    assert dst.stat().st_size > 84, dst
```

After editing the input record, run `python action_make_all.py --filter oobb_part_clamp_fancy_version_1 --no-movies` from the repository root. Check the tube and flat-insert poses in the resulting assembly book.

**Check the result** — Rotate the shoe on its pin and check contact on both V faces. Verify barrel-nut travel and check the insert screw clears the pivot. Use Ø25–54 mm tube or an 18–50 mm edge with the insert. Prototype for bench trials only, with no load rating.

[Layout SCAD](3dpr.scad) · [Layout STL](3dpr.stl) · [Printer project](working.3mf) · [Plate assignments](plates.yaml) · [Assembly PDF](assembly/assembly_instructions.pdf) · [First of 11 indexed pieces](part_1/)
<!-- workshop:end -->

[Guide](README.md) · [Edit the definition](../../config/part_details/oobb_part_clamp_fancy_version_1/working.yaml) · [Build pipeline](../../README_AI.md)

Use `python action_make_all.py --filter oobb_part_clamp_fancy_version_1` for one plate. Run `python action_make_all.py --no-movies` to refresh the full catalogue without encoding the sliding clamp films.

The [part generator](../../working_fancy.py) combines the [profiles](../../source_file/fancy.scad) with the common wheel and cap. The [assembly transforms](../../working_fancy_assembly.py) drive the [SCAD previews](../../working_fancy_views.py), [checks](../../working_fancy_checks.py) and [Blender renders](../../working_fancy_render.py). Keep the indexes in [pieces.json](pieces.json) stable across iterations.

In [assembly.scad](assembly.scad) change mode to tube, desk or open. Turn on show_stock to see the workpiece. Use separation to inspect the order of the pieces. Select tube diameter or board thickness in 0.5 mm steps.

## Fit and arm comparison

The [fit sweep](fit.csv) covers 125 poses including the open jaw. A further [motion sweep](motion.csv) samples 121 positions. Entry checks pass the largest tube over the rim and slide the thickest board above the insert. The screw extends at least 5.03 mm beyond the nut pocket at full opening allowing for end play. Verify this against real thread runout.

With the screws installed, a Ø6.2 mm virtual pin clears 10 M6 bores and a Ø3.1 mm pin clears 4 M3 bores. All 6 base pins stay in place during the fit and motion sweeps. The cheek probes reach 13.25 mm from each side. The two middle upright M6 probes reach 20 mm. The keeper travels 44 mm from the bottom in 0.5 mm test steps. The length check includes the heads of all 12 M3 screws. The longest measures 25 mm.

The downward check uses a separate set of 6 pin gauges with head heights of 4.1 mm under the fork and 6.1 mm in the V. Check the printed seats with the intended screws. The fit and motion checks look for clashes. They do not establish the load capacity of the perforated base.

All four side nuts enter from below with 5.5 mm across flats. A 30° turn brings the corners into the walls both at the entrance and at the seat. Each side screw extends 2.25 mm beyond its nut with 1.3 mm to the end of the bore. Check the countersink depth and thread engagement on a print.

The near-nut pivots follow the [six-bar hinge](https://github.com/oomlout/oomlout_oobb_part_hinge_version_5). The main and shoe pins have 2 mm and 1.3 mm of end clearance respectively. Check the thrust faces, pin seats and keeper entry again if changing screw lengths. The section model treats each arm as a constant thickness. It omits the change in width at the taper, the added stiffness of the joined shoulders and the compliance of the screws.

| Trial | Arm (mm) | Slot wall (mm) | Floor clearance (mm) | Predicted shoe movement (mm) |
| --- | ---: | ---: | ---: | ---: |
| thin | 12 | 4.4 | 1.2 | 0.301 |
| reinforced | 14 | 4.4 | 1.2 | 0.258 |
| clearance trial | 14 | 6.2 | -2.0 | 0.231 |

Use the reinforced section. A negative floor clearance rules out the larger tail. See the [two mesh densities](engineering.json). The comparison models a 50 N hypothetical load split between two isotropic plane-stress arm sections with E = 2000 MPa and Poisson ratio 0.35. The pivot is restrained and the slot bears against the journal. This compares arm stiffness only. Layer adhesion, bolt bearing, whole-frame flex, wear, creep and grip need physical tests.

[Slice report](plates.yaml) · [Assembly validation](assembly/validation.json) · [Assembly recipe](assembly/assembly_manifest.json)
<!-- oomp:readme:end -->
