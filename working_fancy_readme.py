"""Build the two guides for the swing clamp from its checked release data."""
import json


def build(folder, d, **kwargs):
    viewer = kwargs["viewer"]
    summary = kwargs["summary"]
    hardware = "\n".join(kwargs["hardware"])
    printed = "\n".join(kwargs["printed"])
    steps = "\n\n".join(kwargs["illustrated"])
    checks = json.loads((folder/"engineering.json").read_bytes())
    joints = checks["joints"]
    seats = joints["pin_seats"]
    fixings = joints["side_fixings"]
    grid = joints["grid"]
    tube = "–".join(map(str,d["tube_range"]))
    board = "–".join(map(str,d["desk_range"]))
    width = d["nose"]-d["rear"]+d["cover_thickness"]+d["cover_land"]
    height = d["depth"]
    wall = d["tail_radius"]-d["slot_radius"]
    name = d["guide_recipe"]["description"]
    text = f"""# OOBB {name}

{kwargs['notice']}

## Summary

Use the bare V for Ø{tube} mm tube. For table edges {board} mm thick, fasten the flat insert into the V from above. The upper shoe pivots to meet the work. These are simulated fits. Use this prototype for bench trials only. It has no load rating.

{kwargs['downloads']} · [Print project](working.3mf) · [Contact sheet](contact_sheet.png)

[![Clamp on round stock](tube.png)](tube.png)

{kwargs['ai']}

## Details

[![Table edge seated on the insert](desk.png)](desk.png)

The {width:g} × {height:g} mm frame follows a {d['pitch']} mm grid. The screw sits {d['axis']:g} mm above the base. The two {d['arm_thickness']} mm arms flank the printed barrel. Its journals slide in the arms as they swing. This leaves {wall:g} mm of material around the ends of the slots.

[![M6 mounting holes and recessed half-pitch fasteners](grid_detail.png)](grid_detail.png)

The base has {len(grid['base_through_mm'])} side-to-side M6 holes, {grid['base_height_mm']:g} mm above the underside. Five pass through both cheeks and the saddle. The last one passes through the nose. The centre of the V has no transverse bore, so the bolts there bear on solid seats.

### Downward mounting

[![Frame viewed from above with the moving jaw removed](base_top.png)](base_top.png)

There are **two rows of three M6 holes** on {d['pitch']:g} mm centres, {abs(d['down_web_x']-d['down_v_x']):g} mm between rows. All six have straight bores and flat seats. See the [underside](base_bottom.png) for the exit positions.

| Row | Seat above underside | Bolt head |
| --- | --- | --- |
| Under the fork, nearest the wheel | {d['down_web_seat']:g} mm | M6 hex head, 10 mm across flats and at most 4 mm tall |
| Across the bottom of the V | {d['down_v_seat']:g} mm | Same hex head or a socket head up to 10 mm in diameter and 6 mm tall |

[![Section through the two flat seats with optional hex bolts installed](base_seats.png)](base_seats.png)

Install downward bolts **before the moving jaw**. The rear row crosses a side hole. Leave that side hole empty when using the rear row. Keep washers off the top seats to preserve the clearance under the fork. Turn the wheel by hand through its full travel, then check that the table insert sits flat. The illustration shows two example bolts. Choose their length for the mounting surface. They are additional to the parts list.

### Upright

The rear upright above the thumbwheel continues the grid at {grid['half_pitch_mm']:g} mm intervals. Measure the hole centres from the underside of the frame.

| Upright | Height above base (mm) | Mounting |
| --- | --- | --- |
| M6 | {', '.join(f"{z:g}" for z in grid['upright_m6_mm'])} | Top and bottom pass through. The middle pair take nuts on both sides of the saddle. |
| M3 | {', '.join(f"{z:g}" for z in grid['upright_m3_mm'])} | At wheel height ({d['axis']:g} mm), each cheek has its own nut. The other two holes pass through. |

Measure screw reach from the outside of the frame after allowing for your accessory. Keep the nut-backed M3 screws within {int(grid['row_m3_test_depth_mm'])} mm of the outside face. The two nut-backed M6 mounts on the upright accept up to {grid['upright_m6_test_depth_mm']:g} mm of reach. Check nut engagement and jaw travel before use.

[![The four M3 nuts slide into the saddle from below](cheek_detail.png)](cheek_detail.png)

Each cheek uses two M3 × {d['hardware_lengths']['insert']} mm countersunk screws. Push an M3 nut into each saddle slot from the underside. Keep the flats against the {fixings['slot_width_mm']:g} mm slot walls. The [section through the screws](cheek_section.png) shows the two blind bores and the solid material between them.

[![Front and rear halves of the upper jaw](beam_detail.png)](beam_detail.png)

The OOBB beam measures **{grid['beam_width_mm']:g} mm across** when assembled. The arms taper out to {grid['fork_width_mm']:g} mm at the fork to fit the pivot and barrel. Seat the two M3 nuts fully in the rear half. Tighten the two M3 × 25 screws evenly until the flat faces meet. Each tip projects {min(grid['tie_past_nut_mm']):g} mm beyond its nut in the model.

The upper jaw reaches {d['arm_length']:g} mm from pivot to shoe pin over a {2*d['half_v']:g} mm wide V. All three M6 holes remain open. The flats on the two upper tips clear the board as the jaw closes. The short ledges at the edges of the V sit level with the table insert.

[![Recessed M3 shoe pin and the two inward-facing supports](shoe_section.png)](shoe_section.png)

[![Section of the M6 pin, with the near nut and opposite socket](pin_detail.png)](pin_detail.png)

Both pins tighten into a nut in the same lug as the screw head. The other lug supports the tip in a blind bore. The M6 pin seats {seats['pivot_0']['engagement_mm']:g} mm into the rear cheek. The M3 pin seats {seats['padpin_0']['engagement_mm']:g} mm into the rear shoe lug. The arms and shoe should turn freely with the screws snug.

[![Drive section](drive.png)](drive.png)

The two locked M6 nuts turn together in a Ø{2*d['drive_radius']:g} × {d['drive_seat']:g} mm pocket. Closing the jaw pulls the [printed barrel](carrier_detail.png) towards the wheel. The nuts bear against the {joints['solid_thrust_wall_mm']:g} mm solid shoulder inside the saddle. Opening the jaw brings them against the black keeper. The wheel has a Ø{d['shoulder_diameter']:g} mm contact face.

[![Black keeper below the thumbwheel, with its notch facing up](keeper_detail.png)](keeper_detail.png)

Slide the keeper **up from below** with the notch facing the shaft. Push both ends to the stops and fit one M3 × 20 countersunk screw on each side of the wheel. The nuts slide into the sides of the saddle before the cheeks go on.

[Open position](open.png) · [Assembly](assembly.scad) · [Exploded model](exploded.scad) · [Blender scene](assembled.blend) · [Fit sweep](fit.csv) · [Arm comparisons](engineering.json) · [Build notes](README_AI.md)

Keep [assembly.scad](assembly.scad) beside the [animation](animated.scad) and [interference preview](interference_test.scad). Use OpenSCAD Animate with 240 steps. Red marks overlaps between moving groups. [Jaw travel samples](motion.csv)

## Parts

[![Exploded clamp with the flat insert](retainer.png)](retainer.png)

{summary}

### Printed pieces

| Preview | Piece and code | Plate | PLA | Files |
| --- | --- | --- | --- | --- |
{printed}

[Print orientation](3dpr.png) · [Complete STL](3dpr.stl) · [OpenSCAD source](3dpr.scad) · [Illustrated inventory](assembly/pages/page_03.png) · [Parts list](assembly/parts.csv)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
{hardware}

Measure countersunk screws over the whole head. Of the seven M3 × 25 screws, four secure the cheeks, two join the upper beam and one pins the shoe. The wheel cap takes the M3 × 12 pair. Two M3 × 20 screws secure the keeper and the third holds the table insert.

Use fully threaded M6 × {d['drive_length']} mm and M6 × {d['hardware_lengths']['pivot']} mm hex head screws for the drive and main pivot respectively. Both use 1 mm pitch. The near nut needs thread close to the head. Check the M6 nuts measure 10 mm across flats and {d['jam_nut_thickness']} mm thick. All fasteners are used at their supplied lengths.

## Assembly

[Download the offline guide](assembly/assembly_instructions.html) · [Printable PDF](assembly/assembly_instructions.pdf) · [Viewer after publication]({viewer}) · [All pages](assembly/contact_sheet.png)

Print the saddle on its base with the V facing up. Print both arms on the long top edge of the OOBB beam, as arranged in the print project. Clean the recessed holes, keeper grooves and nut pockets. Test both pins without the moving parts first. Each must tighten on its near nut with clearance at the blind end. Load the nuts in steps 1 and 2 before closing the frame. Check that the shoe and jaw swing freely before fitting the drive.

{steps}

### First fit

Check the pair can turn without binding and that the wheel clears the retainer. With the pair centred, its axial clearance is {checks['axial_play_each_end_mm']:g} mm at each end. Keep the screw engaged in the barrel as you open the jaws. The illustrated {d['jaw_stop']}° position is the limit checked in CAD. Stop if the barrel sticks, the arms flex unevenly or the shoe slips. Check for creep on scrap material before any practical use. Keep loads off the prototype during assembly and never use it for overhead support.
"""
    lines = []
    for key, trial in checks["models"].items():
        end = trial["comparison"][-1]
        lines.append(f"| {key.replace('_',' ')} | {trial['dimensions']['arm_thickness']} | {end['slot_wall_mm']} | {trial['floor_clearance_mm']} | {end['shoe_motion_mm']:.3f} |")
    notes = f"""# {name} build notes

[Guide](README.md) · [Edit the definition](../../config/part_details/{folder.name}/working.yaml) · [Build pipeline](../../README_AI.md)

Use `python action_make_all.py --filter {folder.name}` for one plate. Run `python action_make_all.py --no-movies` to refresh the full catalogue without encoding the sliding clamp films.

The [part generator](../../working_fancy.py) combines the [profiles](../../source_file/fancy.scad) with the common wheel and cap. The [assembly transforms](../../working_fancy_assembly.py) drive the [SCAD previews](../../working_fancy_views.py), [checks](../../working_fancy_checks.py) and [Blender renders](../../working_fancy_render.py). Keep the indexes in [pieces.json](pieces.json) stable across iterations.

In [assembly.scad](assembly.scad) change mode to tube, desk or open. Turn on show_stock to see the workpiece. Use separation to inspect the order of the pieces. Select tube diameter or board thickness in 0.5 mm steps.

## Fit and arm comparison

The [fit sweep](fit.csv) covers {checks['cases']} poses including the open jaw. A further [motion sweep](motion.csv) samples {checks['motion_samples']} positions. Entry checks pass the largest tube over the rim and slide the thickest board above the insert. The screw extends at least {checks['minimum_thread_beyond_nut_mm']:.2f} mm beyond the nut pocket at full opening allowing for end play. Verify this against real thread runout.

With the screws installed, a Ø{grid['gauge_diameter_mm']:g} mm virtual pin clears {grid['through_axes']} M6 bores and a Ø{grid['m3_gauge_diameter_mm']:g} mm pin clears {grid['m3_through_axes']} M3 bores. All {len(grid['base_through_mm'])} base pins stay in place during the fit and motion sweeps. The cheek probes reach {grid['row_m3_test_depth_mm']:g} mm from each side. The two middle upright M6 probes reach {grid['upright_m6_test_depth_mm']:g} mm. The keeper travels {joints['keeper_test_travel_mm']:g} mm from the {joints['keeper_entry']} in {joints['keeper_step_mm']:g} mm test steps. The length check includes the heads of all {len(grid['countersunk_m3_mm'])} M3 screws. The longest measures {max(grid['countersunk_m3_mm'])} mm.

The downward check uses a separate set of {grid['downward_axes']} pin gauges with head heights of {grid['down_web_head_height_mm']:g} mm under the fork and {grid['down_v_head_height_mm']:g} mm in the V. Check the printed seats with the intended screws. The fit and motion checks look for clashes. They do not establish the load capacity of the perforated base.

All four side nuts enter from below with 5.5 mm across flats. A {fixings['anti_rotation_test_deg']}° turn brings the corners into the walls both at the entrance and at the seat. Each side screw extends {fixings['thread_past_nut_mm']:g} mm beyond its nut with {fixings['tip_clearance_mm']:g} mm to the end of the bore. Check the countersink depth and thread engagement on a print.

The near-nut pivots follow the [six-bar hinge](https://github.com/oomlout/oomlout_oobb_part_hinge_version_5). The main and shoe pins have {seats['pivot_0']['bottom_gap_mm']:g} mm and {seats['padpin_0']['bottom_gap_mm']:g} mm of end clearance respectively. Check the thrust faces, pin seats and keeper entry again if changing screw lengths. The section model treats each arm as a constant thickness. It omits the change in width at the taper, the added stiffness of the joined shoulders and the compliance of the screws.

| Trial | Arm (mm) | Slot wall (mm) | Floor clearance (mm) | Predicted shoe movement (mm) |
| --- | ---: | ---: | ---: | ---: |
{chr(10).join(lines)}

Use the reinforced section. A negative floor clearance rules out the larger tail. See the [two mesh densities](engineering.json). The comparison models a {checks['trial_load_N']} N hypothetical load split between two isotropic plane-stress arm sections with E = {checks['modulus_mpa']} MPa and Poisson ratio {checks['poisson']}. The pivot is restrained and the slot bears against the journal. This compares arm stiffness only. Layer adhesion, bolt bearing, whole-frame flex, wear, creep and grip need physical tests.

[Slice report](plates.yaml) · [Assembly validation](assembly/validation.json) · [Assembly recipe](assembly/assembly_manifest.json)
"""
    return "\n".join(s.rstrip() for s in text.splitlines()), notes
