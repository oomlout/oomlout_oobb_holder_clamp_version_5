<!-- oomp:readme:start -->
# OOBB 7 × 7 adjustable clamp

<!-- workshop:start -->
[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_7_width_7_height_15_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Print project](working.3mf) · [Print layout](3dpr.stl)

**Before you print** — This 7 × 7 clamp opens from 74 to 104 mm. Check the thickness at the grip as well as the total width.

[Recreate this exact design](README_AI.md) · [Project overview](../../README.md)
<!-- workshop:end -->

AI-generated CAD images and instructions. Errors possible.

## Summary

Hold an OOBB plate between two 15 mm lips. This size opens from 74 to 104 mm. Turn the yellow wheel to move the sliding jaw along the two steel guides.

[Open assembly guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_7_width_7_height_15_depth/assembly/assembly_instructions.html) · [Full assembly guide (PDF)](assembly/assembly_instructions.pdf) · [Parts CSV](assembly/parts.csv) · [Cut sheet (PDF)](assembly/cut_sheet.pdf) · [Cut list (CSV)](assembly/cut_list.csv) · [Guide template](assembly/guide.svg)

[![7 × 7 clamp holding an iPhone 6 in its OOBB shell](iphone_6.png)](iphone_6.png)

[Editable Blender scene](iphone_6.blend) · [Oomlout iPhone 6 holder](https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5/tree/main/parts/oobb_part_phone_ios_iphone_6_phone_model_10_width_6_height_12_depth) · [CAD fit measurements](phone_fit.json)

This is an entirely AI-generated coding project. The source code is largely unreadable by humans, but usable generated files are included. It is published so others can use their own AI tools to understand, modify and regenerate the design.

## Details

[![Printed parts in their assembled positions](printed.png)](printed.png)

The 7 × 5 base and 7 × 2 slider share a 15 mm grid. The 18 mm deck and 15 mm lips give a total height of 33 mm. Allow 7 mm below the deck for the wheel to turn.

Columns 2 and 6 have matching M6 holes on both sides of the joint. The edge openings are 14 mm wide and 5.2 mm deep. Keep mounting screws clear of the three horizontal bores.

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
| 1 | OOBB clamp 7x7 - 15 mm lip | 5 | Print flat. Leave the guide bores clear. Keep the countersinks on both covers facing up. |

[Plate details (YAML)](plates.yaml)

### Five printable pieces

| Preview | Piece and code | Plate | PLA | Files |
| --- | --- | --- | --- | --- |
| [<img src="part_1/3dpr.png" alt="Fixed base" width="120">](part_1/) | [Fixed base (9b3wat_1)](part_1/) | 1 | Teal | [STL](3dpr_base.stl) · [SCAD](3dpr_base.scad) |
| [<img src="part_2/3dpr.png" alt="Sliding jaw" width="120">](part_2/) | [Sliding jaw (9b3wat_2)](part_2/) | 1 | Teal | [STL](3dpr_slider.stl) · [SCAD](3dpr_slider.scad) |
| [<img src="part_3/3dpr.png" alt="Retaining cover" width="120">](part_3/) | [Retaining cover (9b3wat_3)](part_3/) | 1 | Black | [STL](3dpr_cover.stl) · [SCAD](3dpr_cover.scad) |
| [<img src="part_4/3dpr.png" alt="Knurled thumbwheel" width="120">](part_4/) | [Knurled thumbwheel (9b3wat_4)](part_4/) | 1 | Yellow | [STL](3dpr_wheel.stl) · [SCAD](3dpr_wheel.scad) |
| [<img src="part_5/3dpr.png" alt="Thumbwheel cap" width="120">](part_5/) | [Thumbwheel cap (9b3wat_5)](part_5/) | 1 | Yellow | [STL](3dpr_cap.stl) · [SCAD](3dpr_cap.scad) |

[Print orientation](3dpr.png) · [All printed parts and hardware](assembly/parts.csv) · [Illustrated inventory](assembly/pages/page_03.png)

### Hardware for one clamp

| Qty | Specification | OOMP ID | Short link |
| ---: | --- | --- | --- |
| 1 | [M6 × 80 hex set screw](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_80_mm_length) | [hardware_set_screw_m6_80_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_set_screw_m6_80_mm_length) | [88xh8q](https://oom.lt/a/88xh8q) |
| 2 | [M6 × 100 hex bolt](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_bolt_m6_100_mm_length) | [hardware_bolt_m6_100_mm_length](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_bolt_m6_100_mm_length) | [4vdmqt](https://oom.lt/a/4vdmqt) |
| 2 | [M3 × 20 countersunk hex screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_20_mm_length) | [7oupvw](https://oom.lt/a/7oupvw) |
| 4 | [M3 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [hardware_nut_m3](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m3) | [3vb5bz](https://oom.lt/a/3vb5bz) |
| 10 | [M6 hex nut](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hardware_nut_m6](https://github.com/oomlout/oomp_hardware_bolt_version_5/tree/main/parts/hardware_nut_m6) | [hcpsye](https://oom.lt/a/hcpsye) |
| 2 | [M3 × 12 countersunk hex screw](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length](https://github.com/oomlout/oomp_hardware_screw_version_5/tree/main/parts/hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length) | [1qf1ul](https://oom.lt/a/1qf1ul) |

Use a fully threaded external hex head M6 set screw with 1 mm pitch. Choose partially threaded guide bolts with at least 65 mm of smooth shank. Measure before cutting. The M6 heads are 10 mm across flats and 4 mm tall. The M6 nuts are 10 mm across flats and 5 mm thick.

## Assembly

[Open the illustrated guide](https://oomlout.github.io/oomlout_oobb_holder_clamp_version_5/parts/oobb_part_holder_clamp_7_width_7_height_15_depth/assembly/assembly_instructions.html) · [Printable PDF](assembly/assembly_instructions.pdf) · [Download offline HTML](https://github.com/oomlout/oomlout_oobb_holder_clamp_version_5/raw/refs/heads/main/parts/oobb_part_holder_clamp_7_width_7_height_15_depth/assembly/assembly_instructions.html) · [Contact sheet](assembly/contact_sheet.png)

### Preparation

Print the five parts flat. Cut the two partially threaded guide bolts to 65 mm of smooth shank measured from under the head. Deburr the cut ends. Leave the guide bores free of support material. Print the wheel with the cap face down and the stepped standoff up. The last 0.8 mm narrows from Ø14 to Ø12 mm. Only this small face can touch the retainer. The wheel body stays 13 mm deep. Both countersunk covers print face up.

### Build

1. **Load the raised jaw**. Slide 7 M6 nuts through the front slots of the raised jaw. Centre each nut under its top hole. [Sliding jaw (9b3wat_2)](part_2/)

    [![Load the raised jaw](presentation/images/thumbnails/step_01.png)](assembly/cards/step_01.png)

2. **Fit the side nuts**. Slide one M3 nut in from each end. Keep the flats against the roof and floor of the slots.

    [![Fit the side nuts](presentation/images/thumbnails/step_02.png)](assembly/cards/step_02.png)

3. **Insert the guides**. Use the two G1 guides. Push both smooth shanks through the slider from the front. Seat the hex heads in the recesses.

    [![Insert the guides](presentation/images/thumbnails/step_03.png)](assembly/cards/step_03.png)

4. **Load the wheel**. Place two M3 nuts in the back of the wheel, beside the round standoff. Feed the M6 set screw through from the opposite face and seat its hex head. [Knurled thumbwheel (9b3wat_4)](part_4/)

    [![Load the wheel](presentation/images/thumbnails/step_04.png)](assembly/cards/step_04.png)

5. **Secure the cap**. Align the knurls and countersinks. Fit both M3 × 12 mm screws through the cap into the wheel nuts. [Thumbwheel cap (9b3wat_5)](part_5/)

    [![Secure the cap](presentation/images/thumbnails/step_05.png)](assembly/cards/step_05.png)

6. **Slide on the retainer**. Slide the black retainer over the shaft with the countersinks facing the wheel. Point its sloping edge towards the lip. [Retaining cover (9b3wat_3)](part_3/)

    [![Slide on the retainer](presentation/images/thumbnails/step_06.png)](assembly/cards/step_06.png)

7. **Lock the nuts**. Thread on two M6 nuts. Lock them together with two thin spanners. For 5 mm nuts, set the pair 14.3 to 24.3 mm from the underside of the hex head.

    [![Lock the nuts](presentation/images/thumbnails/step_07.png)](assembly/cards/step_07.png)

8. **Trap the guides**. Pass the shaft through the slider and nest the nut pair in the round pocket. Match the sloping faces and secure the retainer with two M3 × 20 mm screws.

    [![Trap the guides](presentation/images/thumbnails/step_08.png)](assembly/cards/step_08.png)

9. **Load the fixed plate**. Insert the remaining M6 nut from below into the central pocket at the front of the fixed plate. Hold it in place while you turn the plate over. [Fixed base (9b3wat_1)](part_1/)

    [![Load the fixed plate](presentation/images/thumbnails/step_09.png)](assembly/cards/step_09.png)

10. **Engage the screw**. Start both guides together. Turn the wheel to engage the centre screw. Check that the jaws stay parallel and the wheel turns freely.

    [![Engage the screw](presentation/images/thumbnails/step_10.png)](assembly/cards/step_10.png)

### Adjustment

[![Completed clamp](studio_thumbnail.png)](assembly/cards/step_11.png)

Centre the locked nuts in the Ø14 × 12.6 mm pocket. With 5 mm nuts, allow 1.3 mm at each end. The standoff should clear the retainer by 1.4 mm, leaving 4.4 mm behind the rim. [See the drive section](drive.png).

Seat a standard R7 plate against the two right-hand stops. A plate wider than the jaws can project to the left. For the illustrated iPhone 6 holder, point the Home button to the right. Leave 7 mm between the holder and the end stops so its corners clear the radii and the button inserts extend beyond the left end. Close gently on the flat edges at about 89 mm. The phone, holder and its fasteners are separate from the clamp kit.

Stop at 104 mm. There is no mechanical travel stop. The guides still engage by 12.3 mm at this opening. Dimensions are from CAD and physical fit remains untested.
<!-- oomp:readme:end -->
