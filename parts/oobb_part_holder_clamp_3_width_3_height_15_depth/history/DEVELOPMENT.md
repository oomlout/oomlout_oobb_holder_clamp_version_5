# OOBB development

Use [3dpr.scad](../3dpr.scad) for the current design. Numbered files are historical and can contain known defects.

The date records when the snapshot was saved. Reconstructed entries describe earlier work.

Run [make_animation.py](make_animation.py) to regenerate the STL and PNG views and the three separate Blender scenes and movies for the print layout, assembled design and exploded design.

| Print | Assembly | Exploded | Origin | Change |
| --- | --- | --- | --- | --- |
| [3dpr_1.scad](3dpr/3dpr_1.scad) | [Generated](assembled/assembled_1.scad) | [Generated](exploded/exploded_1.scad) | Generated | 3x3 clamp with a 12 mm contact face on the last 0.8 mm of the rear standoff. |
| [3dpr_2.scad](3dpr/3dpr_2.scad) | [Generated](assembled/assembled_2.scad) | [Generated](exploded/exploded_2.scad) | Generated | Clear the compact R7 returns by 0.2 mm for a one-row workpiece. |

See [development.json](development.json) for UTC capture times and SHA-256 hashes.
