# OOBB adjustable clamp

A screw-driven sliding jaw holds an OOBB plate against two right-hand stops. The open left side lets a longer plate project past the clamp. The [GUB Plus 6](https://personalelectrictransport.co.uk/shop/electric-scooter-accessories/phone-holders/gub-plus-6-phone-holder/) inspired the adjustment mechanism.

## 5 × 5 clamp · 15 mm lip

[![Assembled clamp](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/assembled.png)](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/README.md)

[Print project](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/working.3mf) · [All five parts](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/3dpr.stl) · [Hardware and assembly](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/README.md)

### Development films

[![Clamp on the Oomlout cutting mat](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/source_files/workbench_preview.png)](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/development_assembled.mp4)

[Print layout](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/development_3dpr_latest.mp4) · [Assembled](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/development_assembled.mp4) · [Exploded](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/development_exploded.mp4)

[Revision notes](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/history/DEVELOPMENT.md)

## Rebuild

Run `python action_make_all.py` with the shared OOBB version 5 modules on the Python path. Install the project_base dependencies, NumPy, trimesh, manifold3d, SciPy, PyYAML, Pillow and resvg-py. Use OpenSCAD with Manifold, Blender 5, Bambu Studio and FFmpeg. The build runs populate, OOMP, SCAD, fit checks, print projects, slicing, renders, history and this guide.

Development recording is enabled for this clamp. Change the options and development note in [populate](working_oomp_populate.py) before building each new revision.
