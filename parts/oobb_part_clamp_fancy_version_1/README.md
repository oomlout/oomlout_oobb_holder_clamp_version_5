<!-- oomp:readme:start -->
# OOBB Fancy clamp V1

<!-- workshop:start -->
Seat round stock in the V or fit the flat insert for a table edge.

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_clamp_fancy_version_1/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

**Before you print** — Use Ø25–54 mm tube or an 18–50 mm edge with the insert. Prototype for bench trials only, with no load rating.

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

AI-generated CAD images and instructions. Errors possible.

## Summary

Use the bare V for Ø25–54 mm tube. For table edges 18–50 mm thick, fasten the flat insert into the V from above. The upper shoe pivots to meet the work. These are simulated fits. Use this prototype for bench trials only. It has no load rating.

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_clamp_fancy_version_1/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Parts CSV](assembly/parts.csv) · [Print project](working.3mf) · [Contact sheet](contact_sheet.png)

[![Clamp on round stock](tube.png)](tube.png)

This is an entirely AI-generated coding project. The source code is largely unreadable by humans, but usable generated files are included. It is published so others can use their own AI tools to understand, modify and regenerate the design.

## Details

[![Table edge seated on the insert](desk.png)](desk.png)

The 114 × 74 mm frame follows a 15 mm grid. The screw sits 30 mm above the base. The two 14 mm arms flank the printed barrel. Its journals slide in the arms as they swing. This leaves 4.4 mm of material around the ends of the slots.

[![M6 mounting holes and recessed half-pitch fasteners](grid_detail.png)](grid_detail.png)

The base has 6 side-to-side M6 holes, 7.5 mm above the underside. Five pass through both cheeks and the saddle. The last one passes through the nose. The centre of the V has no transverse bore, so the bolts there bear on solid seats.

### Downward mounting

[![Frame viewed from above with the moving jaw removed](base_top.png)](base_top.png)

There are **two rows of three M6 holes** on 15 mm centres, 45 mm between rows. All six have straight bores and flat seats. See the [underside](base_bottom.png) for the exit positions.

| Row | Seat above underside | Bolt head |
| --- | --- | --- |
| Under the fork, nearest the wheel | 10.9 mm | M6 hex head, 10 mm across flats and at most 4 mm tall |
| Across the bottom of the V | 12.5 mm | Same hex head or a socket head up to 10 mm in diameter and 6 mm tall |

[![Section through the two flat seats with optional hex bolts installed](base_seats.png)](base_seats.png)

Install downward bolts **before the moving jaw**. The rear row crosses a side hole. Leave that side hole empty when using the rear row. Keep washers off the top seats to preserve the clearance under the fork. Turn the wheel by hand through its full travel, then check that the table insert sits flat. The illustration shows two example bolts. Choose their length for the mounting surface. They are additional to the parts list.

### Upright

The rear upright above the thumbwheel continues the grid at 7.5 mm intervals. Measure the hole centres from the underside of the frame.

| Upright | Height above base (mm) | Mounting |
| --- | --- | --- |
| M6 | 7.5, 22.5, 37.5, 52.5 | Top and bottom pass through. The middle pair take nuts on both sides of the saddle. |
| M3 | 15, 30, 45 | At wheel height (30 mm), each cheek has its own nut. The other two holes pass through. |

Measure screw reach from the outside of the frame after allowing for your accessory. Keep the nut-backed M3 screws within 13 mm of the outside face. The two nut-backed M6 mounts on the upright accept up to 20 mm of reach. Check nut engagement and jaw travel before use.

[![The four M3 nuts slide into the saddle from below](cheek_detail.png)](cheek_detail.png)

Each cheek uses two M3 × 25 mm countersunk screws. Push an M3 nut into each saddle slot from the underside. Keep the flats against the 5.8 mm slot walls. The [section through the screws](cheek_section.png) shows the two blind bores and the solid material between them.

[![Front and rear halves of the upper jaw](beam_detail.png)](beam_detail.png)

The OOBB beam measures **35 mm across** when assembled. The arms taper out to 46 mm at the fork to fit the pivot and barrel. Seat the two M3 nuts fully in the rear half. Tighten the two M3 × 25 screws evenly until the flat faces meet. Each tip projects 1.5 mm beyond its nut in the model.

The upper jaw reaches 55 mm from pivot to shoe pin over a 41 mm wide V. All three M6 holes remain open. The flats on the two upper tips clear the board as the jaw closes. The short ledges at the edges of the V sit level with the table insert.

[![Recessed M3 shoe pin and the two inward-facing supports](shoe_section.png)](shoe_section.png)

[![Section of the M6 pin, with the near nut and opposite socket](pin_detail.png)](pin_detail.png)

Both pins tighten into a nut in the same lug as the screw head. The other lug supports the tip in a blind bore. The M6 pin seats 9.5 mm into the rear cheek. The M3 pin seats 5.2 mm into the rear shoe lug. The arms and shoe should turn freely with the screws snug.

[![Drive section](drive.png)](drive.png)

The two locked M6 nuts turn together in a Ø14.6 × 12.6 mm pocket. Closing the jaw pulls the [printed barrel](carrier_detail.png) towards the wheel. The nuts bear against the 6.4 mm solid shoulder inside the saddle. Opening the jaw brings them against the black keeper. The wheel has a Ø12 mm contact face.

[![Black keeper below the thumbwheel, with its notch facing up](keeper_detail.png)](keeper_detail.png)

Slide the keeper **up from below** with the notch facing the shaft. Push both ends to the stops and fit one M3 × 20 countersunk screw on each side of the wheel. The nuts slide into the sides of the saddle before the cheeks go on.

[Open position](open.png) · [Assembly](assembly.scad) · [Exploded model](exploded.scad) · [Blender scene](assembled.blend) · [Fit sweep](fit.csv) · [Arm comparisons](engineering.json) · [Build notes](README_AI.md)

Keep [assembly.scad](assembly.scad) beside the [animation](animated.scad) and [interference preview](interference_test.scad). Use OpenSCAD Animate with 240 steps. Red marks overlaps between moving groups. [Jaw travel samples](motion.csv)

## Parts

[![Exploded clamp with the flat insert](retainer.png)](retainer.png)

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | Fancy clamp V1 | 11 | Print both arms on the long edge of the beam. Clear the barrel slot and drive pocket before fitting the nuts. |

[Plate details (YAML)](plates.yaml)

### Printed pieces

| Preview | Piece and code | Plate | PLA | Files |
| --- | --- | --- | --- | --- |
| [<img src="part_1/3dpr.png" alt="Front cheek" width="120">](part_1/) | [Front cheek (702lpd_1)](part_1/) | 1 | Teal | [STL](3dpr_near.stl) · [SCAD](3dpr_near.scad) |
| [<img src="part_2/3dpr.png" alt="Back cheek" width="120">](part_2/) | [Back cheek (702lpd_2)](part_2/) | 1 | Teal | [STL](3dpr_far.stl) · [SCAD](3dpr_far.scad) |
| [<img src="part_3/3dpr.png" alt="V saddle and drive block" width="120">](part_3/) | [V saddle and drive block (702lpd_3)](part_3/) | 1 | Teal | [STL](3dpr_saddle.stl) · [SCAD](3dpr_saddle.scad) |
| [<img src="part_4/3dpr.png" alt="Thumbwheel" width="120">](part_4/) | [Thumbwheel (702lpd_4)](part_4/) | 1 | Black | [STL](3dpr_wheel.stl) · [SCAD](3dpr_wheel.scad) |
| [<img src="part_5/3dpr.png" alt="Knurled cap" width="120">](part_5/) | [Knurled cap (702lpd_5)](part_5/) | 1 | Black | [STL](3dpr_cap.stl) · [SCAD](3dpr_cap.scad) |
| [<img src="part_6/3dpr.png" alt="Front beam half" width="120">](part_6/) | [Front beam half (702lpd_6)](part_6/) | 1 | Teal | [STL](3dpr_front.stl) · [SCAD](3dpr_front.scad) |
| [<img src="part_7/3dpr.png" alt="Rear beam half" width="120">](part_7/) | [Rear beam half (702lpd_7)](part_7/) | 1 | Teal | [STL](3dpr_back.stl) · [SCAD](3dpr_back.scad) |
| [<img src="part_8/3dpr.png" alt="Bottom-entry keeper" width="120">](part_8/) | [Bottom-entry keeper (702lpd_8)](part_8/) | 1 | Black | [STL](3dpr_gate.stl) · [SCAD](3dpr_gate.scad) |
| [<img src="part_9/3dpr.png" alt="Nut barrel" width="120">](part_9/) | [Nut barrel (702lpd_9)](part_9/) | 1 | Black | [STL](3dpr_carrier.stl) · [SCAD](3dpr_carrier.scad) |
| [<img src="part_10/3dpr.png" alt="Swivel shoe" width="120">](part_10/) | [Swivel shoe (702lpd_10)](part_10/) | 1 | Black | [STL](3dpr_shoe.stl) · [SCAD](3dpr_shoe.scad) |
| [<img src="part_11/3dpr.png" alt="Table insert" width="120">](part_11/) | [Table insert (702lpd_11)](part_11/) | 1 | Teal | [STL](3dpr_wedge.stl) · [SCAD](3dpr_wedge.scad) |

[Print orientation](3dpr.png) · [Complete STL](3dpr.stl) · [OpenSCAD source](3dpr.scad) · [Illustrated inventory](assembly/pages/page_03.png) · [Parts list](assembly/parts.csv)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
| 1 | [M6 × 75 hex set screw](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_75_mm_length) | [hardware_set_screw_m6_75_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_75_mm_length) | [4caoix](https://oom.lt/a/4caoix) |
| 7 | [M3 × 25 countersunk screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_25_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_25_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_25_mm_length) | [8vzgma](https://oom.lt/a/8vzgma) |
| 3 | [M3 × 20 countersunk screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length) | [7oupvw](https://oom.lt/a/7oupvw) |
| 18 | [M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [hardware_nut_m3](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [3vb5bz](https://oom.lt/a/3vb5bz) |
| 8 | [M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hardware_nut_m6](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hcpsye](https://oom.lt/a/hcpsye) |
| 1 | [M6 × 70 hex set screw](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_70_mm_length) | [hardware_set_screw_m6_70_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_70_mm_length) | [11eclq](https://oom.lt/a/11eclq) |
| 2 | [M3 × 12 countersunk screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [1qf1ul](https://oom.lt/a/1qf1ul) |

Measure countersunk screws over the whole head. Of the seven M3 × 25 screws, four secure the cheeks, two join the upper beam and one pins the shoe. The wheel cap takes the M3 × 12 pair. Two M3 × 20 screws secure the keeper and the third holds the table insert.

Use fully threaded M6 × 75 mm and M6 × 70 mm hex head screws for the drive and main pivot respectively. Both use 1 mm pitch. The near nut needs thread close to the head. Check the M6 nuts measure 10 mm across flats and 5 mm thick. All fasteners are used at their supplied lengths.

## Assembly

[Download the offline guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_clamp_fancy_version_1/assembly/assembly_instructions.html) · [Printable PDF](assembly/assembly_instructions.pdf) · [Viewer after publication](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_clamp_fancy_version_1/assembly/assembly_instructions.html) · [All pages](assembly/contact_sheet.png)

Print the saddle on its base with the V facing up. Print both arms on the long top edge of the OOBB beam, as arranged in the print project. Clean the recessed holes, keeper grooves and nut pockets. Test both pins without the moving parts first. Each must tighten on its near nut with clearance at the blind end. Load the nuts in steps 1 and 2 before closing the frame. Check that the shoe and jaw swing freely before fitting the drive.

1. **Prepare the cheeks**. Fit optional downward M6 bolts first. Use low heads under the fork. Seat two M3 nuts low on each cheek and one at wheel height. Fit the front pivot nut. [Front cheek (702lpd_1)](part_1/) [Back cheek (702lpd_2)](part_2/)

    [![Prepare the cheeks](presentation/images/thumbnails/step_01.png)](assembly/cards/step_01.png)

2. **Load the frame nuts**. Push four M3 nuts up into the saddle. On each side seat two M6 nuts in the upright and slide one M3 nut between them for the keeper. Leave the bottom row of M6 holes open. [V saddle and drive block (702lpd_3)](part_3/)

    [![Load the frame nuts](presentation/images/thumbnails/step_02.png)](assembly/cards/step_02.png)

3. **Load the barrel**. Slide one M6 nut down through the barrel slot. Face the thread towards the drive block. [Nut barrel (702lpd_9)](part_9/)

    [![Load the barrel](presentation/images/thumbnails/step_03.png)](assembly/cards/step_03.png)

4. **Fit the two halves**. Press one M3 nut into the inner face of the front shoe lug. Slip both beam halves over the barrel journals. Bring the flat shoulders together. [Front beam half (702lpd_6)](part_6/) [Rear beam half (702lpd_7)](part_7/)

    [![Fit the two halves](presentation/images/thumbnails/step_04.png)](assembly/cards/step_04.png)

5. **Join the beam**. Seat two M3 nuts in the rear pockets. Draw the 35 mm beam together evenly with two M3 x 25 screws. Check both tips pass the nuts. Leave all three M6 bores clear.

    [![Join the beam](presentation/images/thumbnails/step_05.png)](assembly/cards/step_05.png)

6. **Pin the shoe**. Fit the swivel shoe between the raised bosses. Turn an M3 x 25 screw through the near nut into the blind rear seat. Tighten against the near lug. Check the shoe swings freely. [Swivel shoe (702lpd_10)](part_10/)

    [![Pin the shoe](presentation/images/thumbnails/step_06.png)](assembly/cards/step_06.png)

7. **Fasten both cheeks**. Fit two M3 x 25 screws per cheek between the M6 centres. Tighten evenly. Pin the jaw with the fully threaded M6 x 70 through the near nut into the blind socket.

    [![Fasten both cheeks](presentation/images/thumbnails/step_07.png)](assembly/cards/step_07.png)

8. **Load the wheel**. Fit two M3 nuts at the shoulder. Seat the hex head of the fully threaded M6 screw in the other face. [Thumbwheel (702lpd_4)](part_4/)

    [![Load the wheel](presentation/images/thumbnails/step_08.png)](assembly/cards/step_08.png)

9. **Close the wheel**. Line up the knurls and fit the cap with the two M3 × 12 screws. Check the head cannot slip. [Knurled cap (702lpd_5)](part_5/)

    [![Close the wheel](presentation/images/thumbnails/step_09.png)](assembly/cards/step_09.png)

10. **Lock the drive nuts**. Lock two 5 mm M6 nuts together with thin spanners. Set the pair 17.7 to 27.7 mm from under the screw head. Leave the keeper off.

    [![Lock the drive nuts](presentation/images/thumbnails/step_10.png)](assembly/cards/step_10.png)

11. **Slide the keeper up**. Thread the drive into the barrel. Seat the jam nuts. Slide the keeper up from below with the notch facing the shaft. Hold it against the stops and fit two M3 x 20 screws. [Bottom-entry keeper (702lpd_8)](part_8/)

    [![Slide the keeper up](presentation/images/thumbnails/step_11.png)](assembly/cards/step_11.png)

12. **Grip a tube**. With the V bare, open the jaw only until the tube fits. Centre the pad. Close by hand and stop at first firm contact.

    [![Grip a tube](presentation/images/thumbnails/step_12.png)](assembly/cards/step_12.png)

13. **Fit the table insert**. Slide an M3 nut in from the tip below the V. Align the insert hole with the nut. Fit an M3 × 20 screw from above. Check that the head sits below the flat face. [Table insert (702lpd_11)](part_11/)

    [![Fit the table insert](presentation/images/thumbnails/step_13.png)](assembly/cards/step_13.png)

### First fit

Check the pair can turn without binding and that the wheel clears the retainer. With the pair centred, its axial clearance is 1.3 mm at each end. Keep the screw engaged in the barrel as you open the jaws. The illustrated 58° position is the limit checked in CAD. Stop if the barrel sticks, the arms flex unevenly or the shoe slips. Check for creep on scrap material before any practical use. Keep loads off the prototype during assembly and never use it for overhead support.
<!-- oomp:readme:end -->
