<!-- oomp:readme:start -->
# Fancy clamp V1 build notes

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
