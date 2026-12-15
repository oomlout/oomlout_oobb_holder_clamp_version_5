# 5 × 5 clamp · 15 mm lip

![Clamp at full opening](assembled.png)

[Editable 3MF](working.3mf) · [Full print plate](3dpr.stl) · [OpenSCAD layout](3dpr.scad) · [Slice results](plates.yaml)

The closed footprint refers to the two plates on the 15 mm grid. The 18 mm deck carries 15 mm lips for 33 mm total height. The wheel extends about 7 mm below the deck. Allow clearance at the bench edge.

## Print one of each

![Print orientation](3dpr.png)

| Printed piece | PLA | Mesh | Source |
| --- | --- | --- | --- |
| Fixed base | Teal | [STL](3dpr_base.stl) | [SCAD](3dpr_base.scad) |
| Sliding jaw | Teal | [STL](3dpr_slider.stl) | [SCAD](3dpr_slider.scad) |
| Retaining cover | Black | [STL](3dpr_cover.stl) | [SCAD](3dpr_cover.scad) |
| Knurled thumbwheel | Yellow | [STL](3dpr_wheel.stl) | [SCAD](3dpr_wheel.scad) |
| Thumbwheel cap | Yellow | [STL](3dpr_cap.stl) | [SCAD](3dpr_cap.scad) |

The P1S project uses a 0.4 mm nozzle, 0.2 mm layers, four walls and 30% tri-hexagon infill. Supports are off to keep the guide ways open. Check bridging, nut entries and the fit of each guide before assembly. Both countersunk covers print face up. Slot 1 is black, slot 2 teal and slot 3 yellow. STL files carry geometry only.

## Hardware

| Quantity | Item |
| ---: | --- |
| 1 | M6 × 80 fully threaded external hex head set screw, 1 mm pitch |
| 2 | M6 partially threaded hex head bolts with at least 65 mm of smooth shank each |
| 8 | M6 nuts, 10 mm across flats and 5 mm thick. Five for the lip, two to lock together and one for the base |
| 2 | M3 × 20 countersunk screws for the retainer |
| 2 | M3 × 12 countersunk screws for the wheel cap |
| 4 | M3 nuts, 5.5 mm across flats |

The M6 heads are modelled at 10 mm across flats and 4 mm high. Measure the actual fasteners before cutting the guides.

## Assembly

[Adjustable model](assembly.scad) · [Exploded model](exploded.scad)

![Separated parts and hardware](retainer.png)

1. Remove the threaded ends from the two guide bolts. Finish each smooth shank to 65 mm from the underside of the head and deburr the cut. Check that both slide in the fixed plate.
2. Slide the five M6 nuts into the raised jaw from the outer face. Insert the two M3 retainer nuts through the side slots. Push the smooth guides through the sliding jaw until the heads sit in their hex recesses.
3. Seat the fully threaded screw head in the yellow wheel. Fit two M3 nuts into the back of the wheel. Align the knurls and secure the cap with the two shorter countersunk screws.
4. Feed the shaft through the black retainer with the countersinks facing the wheel. Thread on two M6 nuts. Lock them against each other with two thin spanners before seating them in the round pocket. The pair occupies roughly 14.2 to 24.2 mm from the underside of the hex head. Leave the wheel free to turn, with about 1.4 mm between it and the cover.
5. Fit the retainer over the heads and jam nuts. Secure it with the two longer M3 countersunk screws. Check that the locked pair rotates with the shaft inside the 11.2 mm pocket.
6. Insert the last M6 nut from beneath the fixed plate. Align the guides and turn the wheel to engage the screw. Seat the plate against both inside R7 corners on the right. A five-column plate projects 15 mm past the open left end.

![Centre section showing the screw and locked nuts](drive.png)

The CAD fit check uses 44, 59 and 74 mm openings. At 74 mm the guides still engage by 12.3 mm. There is no travel stop. Keep mounting screws clear of the three horizontal ways wherever the grid intersects them. This design has yet to be physically tested.

## Design history

[![Clamp on the Oomlout cutting mat](history/source_files/workbench_preview.png)](history/development_assembled.mp4)

| View | Movie | Blender scene |
| --- | --- | --- |
| Print layouts | [Print layout](history/development_3dpr_latest.mp4) | [Print layout](history/source_files/development_3dpr.blend) |
| Assembled clamps | [Assembled](history/development_assembled.mp4) | [Assembled](history/source_files/development_assembled.blend) |
| Exploded assemblies | [Exploded](history/development_exploded.mp4) | [Exploded](history/source_files/development_exploded.blend) |

[Revision notes and source files](history/DEVELOPMENT.md) · [Rebuild the films](history/make_animation.py)

The films use a white [A2 cutting mat](history/source_files/mat_assembled.svg) with a [black symbol](history/source_files/oomlout.svg) and a centimetre grid numbered every 5 cm. Only the pencil is yellow in the films. The wheel and cap appear teal here and print in yellow. [Scene and artwork settings](history/source_files/README.md)

Print revisions 1–5 were reconstructed from the available design records and saved pieces. Revision 6 preserves a saved layout. Assembly and exploded views through revision 20 were reconstructed. Earlier stages can have defects. Use the current print project above.
