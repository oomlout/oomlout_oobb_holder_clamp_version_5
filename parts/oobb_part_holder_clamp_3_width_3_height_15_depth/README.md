<!-- oomp:readme:start -->
# OOBB 3 × 3 adjustable clamp

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_3_width_3_height_15_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

AI-generated CAD images and instructions. Errors possible.

## Summary

Hold an OOBB plate between two 15 mm lips. This size opens from 14 to 44 mm. Turn the yellow wheel to move the sliding jaw along the two steel guides.

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_3_width_3_height_15_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Parts CSV](assembly/parts.csv) · [Cut sheet (PDF)](assembly/cut_sheet.pdf) · [Cut list (CSV)](assembly/cut_list.csv) · [Guide template](assembly/guide.svg)

[![Assembled clamp](assembled.png)](assembled.png)

This is an entirely AI-generated coding project. The source code is largely unreadable by humans, but usable generated files are included. It is published so others can use their own AI tools to understand, modify and regenerate the design.

## Details

[![Printed parts in their assembled positions](printed.png)](printed.png)

The 3 × 1.5 base and 3 × 1.5 slider share a 15 mm grid. The 22 mm deck and 15 mm lips give a total height of 37 mm. Allow 5 mm below the deck for the wheel to turn.

Both halves are 21.5 mm long. The retainer screws sit below the guides. The M6 holes in the lips are blind to keep the drive nut and guides enclosed. There are no deck mounting recesses on this size. Leave at least 23 mm behind the fixed jaw for the projecting guide ends and screw.

[Adjustable assembly](assembly.scad) · [Exploded model](exploded.scad) · [Drive section](drive.png) · [Full print layout](3dpr.stl) · [OpenSCAD source](3dpr.scad)

[Design inputs and regeneration](README_AI.md)

<details>
<summary>Design history and videos</summary>

![Development preview](history/source_files/workbench_preview.png)

[Print layout](history/development_3dpr.mp4) · [Assembly](history/development_assembled.mp4) · [Exploded](history/development_exploded.mp4)

[Revision notes](history/DEVELOPMENT.md) · [Blender scenes](history/source_files/) · [Rebuild the videos](history/make_animation.py)

This history starts with the first layout for this size.
</details>

## Parts

[![Exploded assembly and hardware](retainer.png)](retainer.png)

### Print plates

Bambu Lab P1S · 0.4 mm nozzle · PLA

**[working.3mf](working.3mf)**

| Plate | Design | Pieces | Print notes |
| --- | --- | --- | --- |
| 1 | OOBB clamp 3x3 - 15 mm lip | 5 | Print flat. Leave the guide bores clear. Keep the countersinks on both covers facing up. |

[Plate details (YAML)](plates.yaml)

### Five printable pieces

| Preview | Piece and code | Plate | PLA | Files |
| --- | --- | --- | --- | --- |
| [<img src="part_1/3dpr.png" alt="Fixed base" width="120">](part_1/) | [Fixed base (816ugx_1)](part_1/) | 1 | Teal | [STL](3dpr_base.stl) · [SCAD](3dpr_base.scad) |
| [<img src="part_2/3dpr.png" alt="Sliding jaw" width="120">](part_2/) | [Sliding jaw (816ugx_2)](part_2/) | 1 | Teal | [STL](3dpr_slider.stl) · [SCAD](3dpr_slider.scad) |
| [<img src="part_3/3dpr.png" alt="Retaining cover" width="120">](part_3/) | [Retaining cover (816ugx_3)](part_3/) | 1 | Black | [STL](3dpr_cover.stl) · [SCAD](3dpr_cover.scad) |
| [<img src="part_4/3dpr.png" alt="Knurled thumbwheel" width="120">](part_4/) | [Knurled thumbwheel (816ugx_4)](part_4/) | 1 | Yellow | [STL](3dpr_wheel.stl) · [SCAD](3dpr_wheel.scad) |
| [<img src="part_5/3dpr.png" alt="Thumbwheel cap" width="120">](part_5/) | [Thumbwheel cap (816ugx_5)](part_5/) | 1 | Yellow | [STL](3dpr_cap.stl) · [SCAD](3dpr_cap.scad) |

[Print orientation](3dpr.png) · [All printed parts and hardware](assembly/parts.csv) · [Illustrated inventory](assembly/pages/page_03.png)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
| 1 | [M6 × 75 hex set screw](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_75_mm_length) | [hardware_set_screw_m6_75_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_75_mm_length) | [4caoix](https://oom.lt/a/4caoix) |
| 2 | [M6 × 100 hex bolt](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_bolt_m6_100_mm_length) | [hardware_bolt_m6_100_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_bolt_m6_100_mm_length) | [4vdmqt](https://oom.lt/a/4vdmqt) |
| 2 | [M3 × 16 countersunk hex screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_16_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_16_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_16_mm_length) | [5j422v](https://oom.lt/a/5j422v) |
| 4 | [M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [hardware_nut_m3](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [3vb5bz](https://oom.lt/a/3vb5bz) |
| 6 | [M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hardware_nut_m6](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hcpsye](https://oom.lt/a/hcpsye) |
| 2 | [M3 × 12 countersunk hex screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [1qf1ul](https://oom.lt/a/1qf1ul) |

Use a fully threaded external hex head M6 set screw with 1 mm pitch. Choose partially threaded guide bolts with at least 58 mm of smooth shank. Measure before cutting. The M6 heads are 10 mm across flats and 4 mm tall. The M6 nuts are 10 mm across flats and 5 mm thick.

## Assembly

[Open the illustrated guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_3_width_3_height_15_depth/assembly/assembly_instructions.html) · [Printable PDF](assembly/assembly_instructions.pdf) · [Download offline HTML](https://github.com/oomlout/oomlout_oobb_holder_clamp_version_5/raw/refs/heads/main/parts/oobb_part_holder_clamp_3_width_3_height_15_depth/assembly/assembly_instructions.html) · [Contact sheet](assembly/contact_sheet.png)

### Preparation

Print the five parts flat. Cut the two partially threaded guide bolts to 58 mm of smooth shank measured from under the head. Deburr the cut ends. Leave the guide bores free of support material. Print the wheel with the cap face down and the stepped standoff up. The last 0.8 mm narrows from Ø14 to Ø12 mm. Only this small face can touch the retainer. The wheel body stays 13 mm deep. Both countersunk covers print face up.

### Build

1. **Load the raised jaw**. Slide 3 M6 nuts through the front slots of the raised jaw. Centre each nut under its top hole. [Sliding jaw (816ugx_2)](part_2/)

    [![Load the raised jaw](presentation/images/thumbnails/step_01.png)](assembly/cards/step_01.png)

2. **Fit the side nuts**. Slide one M3 nut in from each end. Keep the flats against the roof and floor of the slots.

    [![Fit the side nuts](presentation/images/thumbnails/step_02.png)](assembly/cards/step_02.png)

3. **Insert the guides**. Use the two G1 guides. Push both smooth shanks through the slider from the front. Seat the hex heads in the recesses.

    [![Insert the guides](presentation/images/thumbnails/step_03.png)](assembly/cards/step_03.png)

4. **Load the wheel**. Place two M3 nuts in the back of the wheel, beside the round standoff. Feed the M6 set screw through from the opposite face and seat its hex head. [Knurled thumbwheel (816ugx_4)](part_4/)

    [![Load the wheel](presentation/images/thumbnails/step_04.png)](assembly/cards/step_04.png)

5. **Secure the cap**. Align the knurls and countersinks. Fit both M3 × 12 mm screws through the cap into the wheel nuts. [Thumbwheel cap (816ugx_5)](part_5/)

    [![Secure the cap](presentation/images/thumbnails/step_05.png)](assembly/cards/step_05.png)

6. **Slide on the retainer**. Slide the black retainer over the shaft with the countersinks facing the wheel. Point its sloping edge towards the lip. [Retaining cover (816ugx_3)](part_3/)

    [![Slide on the retainer](presentation/images/thumbnails/step_06.png)](assembly/cards/step_06.png)

7. **Lock the nuts**. Thread on two M6 nuts. Lock them together with two thin spanners. For 5 mm nuts, set the pair 14.3 to 24.3 mm from the underside of the hex head.

    [![Lock the nuts](presentation/images/thumbnails/step_07.png)](assembly/cards/step_07.png)

8. **Trap the guides**. Pass the shaft through the slider and nest the nut pair in the round pocket. Match the sloping faces and secure the retainer with two M3 × 16 mm screws.

    [![Trap the guides](presentation/images/thumbnails/step_08.png)](assembly/cards/step_08.png)

9. **Load the fixed plate**. Insert the remaining M6 nut from below into the central pocket at the front of the fixed plate. Hold it in place while you turn the plate over. [Fixed base (816ugx_1)](part_1/)

    [![Load the fixed plate](presentation/images/thumbnails/step_09.png)](assembly/cards/step_09.png)

10. **Engage the screw**. Start both guides together. Turn the wheel to engage the centre screw. Check that the jaws stay parallel and the wheel turns freely.

    [![Engage the screw](presentation/images/thumbnails/step_10.png)](assembly/cards/step_10.png)

### Adjustment

[![Completed clamp](studio_thumbnail.png)](assembly/cards/step_11.png)

Centre the locked nuts in the Ø14 × 12.6 mm pocket. With 5 mm nuts, allow 1.3 mm at each end. The standoff should clear the retainer by 1.4 mm, leaving 4.4 mm behind the rim. [See the drive section](drive.png).

Start with a 14 mm wide one-row plate. Rest its flat edges against both jaws, leaving the other end free on the left. The 6.5 mm returns have 0.2 mm of extra clearance at the right-hand corners.

Stop at 44 mm. There is no mechanical travel stop. The guides still engage by 12.8 mm at this opening. Dimensions are from CAD and physical fit remains untested.
<!-- oomp:readme:end -->
