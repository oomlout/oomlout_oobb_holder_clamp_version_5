# OOBB development

Use [3dpr.scad](../3dpr.scad) for the current design. Numbered files are historical and can contain known defects.

The date records when the snapshot was saved. Reconstructed entries describe earlier work.

Run [make_animation.py](make_animation.py) to regenerate the STL and PNG views and the three separate Blender scenes and movies for the print layout, assembled design and exploded design.

| Print | Assembly | Exploded | Origin | Change |
| --- | --- | --- | --- | --- |
| [3dpr_1.scad](3dpr/3dpr_1.scad) | [Reconstructed](assembled/assembled_1.scad) | [Reconstructed](exploded/exploded_1.scad) | Reconstructed | First three separate part recipes collected on one sheet for review. The original M6 side cutter left coincident nut-slot faces. Historical geometry only. |
| [3dpr_2.scad](3dpr/3dpr_2.scad) | [Reconstructed](assembled/assembled_2.scad) | [Reconstructed](exploded/exploded_2.scad) | Reconstructed | Replaced the underside entry with a 10.4 mm slot and increased circle resolution from 50 to 96. |
| [3dpr_3.scad](3dpr/3dpr_3.scad) | [Reconstructed](assembled/assembled_3.scad) | [Reconstructed](exploded/exploded_3.scad) | Recovered pieces | Recovered the three saved SCAD exports after switching to OOBB hole arrays. Only their placement was reconstructed. |
| [3dpr_4.scad](3dpr/3dpr_4.scad) | [Reconstructed](assembled/assembled_4.scad) | [Reconstructed](exploded/exploded_4.scad) | Reconstructed | Consolidated the fixed body, sliding body and cover under one 5 by 5 ID. Replayed the 8 mm print spacing and combined boolean operation. |
| [3dpr_5.scad](3dpr/3dpr_5.scad) | [Reconstructed](assembled/assembled_5.scad) | [Reconstructed](exploded/exploded_5.scad) | Reconstructed | Five pieces. Added rounded catches, full base grid, ten side-fed slider nuts, 35 mm deck, recessed cover, jam nut pair and capped thumbwheel. This first slot design produced degenerate faces. |
| [3dpr_6.scad](3dpr/3dpr_6.scad) | [Reconstructed](assembled/assembled_6.scad) | [Reconstructed](exploded/exploded_6.scad) | Saved export | Extended the ten loading cuts by 0.4 mm and relieved each face by 0.05 mm. The five solids passed mesh checks and Bambu Studio slicing. |
| [3dpr_7.scad](3dpr/3dpr_7.scad) | [Reconstructed](assembled/assembled_7.scad) | [Reconstructed](exploded/exploded_7.scad) | Generated | Squared the mating edges on the deck, raised lip and cover. Kept 7 mm plan corners and 1.5 mm edge rounds on exposed surfaces. |
| [3dpr_8.scad](3dpr/3dpr_8.scad) | [Reconstructed](assembled/assembled_8.scad) | [Reconstructed](exploded/exploded_8.scad) | Generated | Moved the five edge-loading M6 nut pockets into the raised slider lip. Kept the five inner holes blind and plain. |
| [3dpr_9.scad](3dpr/3dpr_9.scad) | [Reconstructed](assembled/assembled_9.scad) | [Reconstructed](exploded/exploded_9.scad) | Generated | Replaced both overhead hooks with 12 mm returns in plan at the right ends. Left the top and left side open. |
| [3dpr_10.scad](3dpr/3dpr_10.scad) | [Reconstructed](assembled/assembled_10.scad) | [Reconstructed](exploded/exploded_10.scad) | Generated | Restored the 18 mm deck and 9 mm shaft centreline. Stopped plain M6 holes at Z14.25 and left extra material above the round double-nut recess. |
| [3dpr_11.scad](3dpr/3dpr_11.scad) | [Reconstructed](assembled/assembled_11.scad) | [Reconstructed](exploded/exploded_11.scad) | Generated | Removed the inset. The guide retaining plate now fits over the flat outside end, under the raised lip. Kept the covered slider 29 mm long. |
| [3dpr_12.scad](3dpr/3dpr_12.scad) | [Reconstructed](assembled/assembled_12.scad) | [Reconstructed](exploded/exploded_12.scad) | Generated | Added two split snap pins and stepped sockets at the end. Reversed the retainer print orientation to put the pins upright and the four countersinks against the bed. |
| [3dpr_13.scad](3dpr/3dpr_13.scad) | [Reconstructed](assembled/assembled_13.scad) | [Reconstructed](exploded/exploded_13.scad) | Generated | Limited the overlap between the rounded return and the lip to avoid duplicate triangles at the right corner. |
| [3dpr_14.scad](3dpr/3dpr_14.scad) | [Reconstructed](assembled/assembled_14.scad) | [Reconstructed](exploded/exploded_14.scad) | Generated | Extended the overlapping length to 13 mm so the return has full support beside the corner hole. Kept the outer radii 2 mm apart. |
| [3dpr_15.scad](3dpr/3dpr_15.scad) | [Reconstructed](assembled/assembled_15.scad) | [Reconstructed](exploded/exploded_15.scad) | Generated | Moved the retaining screws to X plus and minus 31.5 mm on the centreline so both drivers clear the thumbwheel. The split pins retain the centre. |
| [3dpr_16.scad](3dpr/3dpr_16.scad) | [Reconstructed](assembled/assembled_16.scad) | [Reconstructed](exploded/exploded_16.scad) | Generated | Removed the M3 holes that cut into either raised leg of the fixed jaw. Preserved the M6 pattern and the M3 holes on the exposed deck. |
| [3dpr_17.scad](3dpr/3dpr_17.scad) | [Reconstructed](assembled/assembled_17.scad) | [Reconstructed](exploded/exploded_17.scad) | Generated | Removed the snap pins and sockets. The retainer now prints flat with its two M3 countersinks up. |
| [3dpr_18.scad](3dpr/3dpr_18.scad) | [Reconstructed](assembled/assembled_18.scad) | [Reconstructed](exploded/exploded_18.scad) | Generated | Added two narrow M3 nut slots accessed from the left and right sides. The retainer now takes M3 by 20 mm countersunk screws. |
| [3dpr_19.scad](3dpr/3dpr_19.scad) | [Reconstructed](assembled/assembled_19.scad) | [Reconstructed](exploded/exploded_19.scad) | Generated | Cut the end cover and slider from one continuous rounded outline. Their joining faces are flat and the 7 mm ends flow across the seam. |
| [3dpr_20.scad](3dpr/3dpr_20.scad) | [Reconstructed](assembled/assembled_20.scad) | [Reconstructed](exploded/exploded_20.scad) | Generated | Rounded exposed deck edges by 1.5 mm. Extended both uprights down through the round so the deck still meets each jaw at 90 degrees. |
| [3dpr_21.scad](3dpr/3dpr_21.scad) | [Generated](assembled/assembled_21.scad) | [Generated](exploded/exploded_21.scad) | Generated | Added a concave R7 seat inside each right-hand return. Extended the return to 14 mm to meet the outer R7 end tangentially. |
| [3dpr_22.scad](3dpr/3dpr_22.scad) | [Generated](assembled/assembled_22.scad) | [Generated](exploded/exploded_22.scad) | Generated | Removed all five unused blind holes from the slider deck. Only the raised row has M6 holes and side-loading nut pockets. |
| [3dpr_23.scad](3dpr/3dpr_23.scad) | [Generated](assembled/assembled_23.scad) | [Generated](exploded/exploded_23.scad) | Generated | Matched the cap to the 32 mm wheel and lined up all 40 rounded knurl grooves across the joint. |
| [3dpr_24.scad](3dpr/3dpr_24.scad) | [Generated](assembled/assembled_24.scad) | [Generated](exploded/exploded_24.scad) | Generated | Rolled the exposed cap rim to R1.5. Kept the mating face flat and left the two countersunk screw seats clear. |
| [3dpr_25.scad](3dpr/3dpr_25.scad) | [Generated](assembled/assembled_25.scad) | [Generated](exploded/exploded_25.scad) | Generated | Changed the thumbwheel and cap to OOBB yellow in the print project, previews and assembly. The retainer stays black. |

See [development.json](development.json) for UTC capture times and SHA-256 hashes.
