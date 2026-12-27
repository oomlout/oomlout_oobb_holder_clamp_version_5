# Rebuild the OOBB clamp

Use Python 3.12 with the project's OOMP and project_base modules and the [OOBB v5 library](https://github.com/oomlout/oomlout_oobb_version_5) on the Python path. Use OpenSCAD with Manifold, Blender 5, FFmpeg and Bambu Studio. Install the print dependencies in [components/print_profiles](../components/print_profiles/requirements.txt) plus NumPy, PyYAML, Pillow, SciPy, trimesh, manifold3d, resvg-py, ReportLab, PyMuPDF and svglib.

From the repository root run `python action_make_all.py`. The build generates the four sliding clamps and the swing clamp, print projects, fit checks, catalogue images, the phone illustration, illustrated books, development records, movies and READMEs. The screen and handset are display references. Neither is included in the print projects.

Use `python action_make_all.py --no-movies` to keep existing films. To build only the swing clamp, run `python action_make_all.py --filter oobb_part_clamp_fancy_version_1`. The section comparisons require Shapely 2 and SciPy. See the [design inputs](../config/part_details/oobb_part_clamp_fancy_version_1/working.yaml) and [fit and stiffness study](../parts/oobb_part_clamp_fancy_version_1/README_AI.md). The Blender studio renders the actual print meshes in both mounting modes. The motion preview is independent of optional development recording.

## Edit a guide

Edit the size, hardware, operations and offsets in the relevant [definition](../config/part_details/) and its `guide_recipe`, then run make-all. The book builder checks the physical inventory against every step. For the sliding clamps, confirm 58 mm of smooth shank for the 3 × 3 and 65 mm for the other sizes before cutting the M6 × 100 mm guide bolts. The swing clamp uses stock fasteners throughout.

To refresh the presentation from the current materialised files, run these commands in order.

```powershell
python working_showcase.py
python working_book.py
python action_generate_readmes.py
python -m unittest discover -s tests -q
```

The assemblies use the OOBB [assembly book format](https://github.com/oomlout/oomlout_oobb_version_5/blob/main/ASSEMBLY_INSTRUCTIONS_GUIDE.md), page planner, sheet helpers and viewer template. The project-specific composer and HTML exporter adapt the [phone holder booklet](https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5/tree/4d5b03c67dd533e7ff055184617faecc55e12973/presentation). The Pages workflow publishes the five standalone HTML guides and their index. Open a downloaded HTML file locally to use it offline. The PDFs are in reading order for landscape A4.

### Size choices

The first two plates keep their existing order. Plate 3 is the 7 × 5 with a 7 × 3 base and 7 × 2 slider. Plate 4 is the 3 × 3. Two equal 21.5 mm halves and a 1 mm joint give the compact clamp a 44 mm closed footprint. Its 22 mm deck leaves space for the two M3 slots beneath the guide shafts. Short returns clear a 14 mm plate. Keep the rear exit path clear when closing the clamp.

All four sizes use the same 13 mm wheel body and a 3 mm cap. The rear standoff starts at 14 mm diameter and ends in a 12 mm diameter, 0.8 mm high contact shoulder inspired by the [pan-tilt wheel](https://github.com/oomlout/oomlout_oobb_holder_bearing_pan_tilt_version_5). The resulting rim clearance is 4.4 mm when centred. The printed dimensions and freedom of movement still need a physical check.

The [indexed piece publisher](../working_printed_pieces.py) uses the inventory images from the same Blender run as the book. Each `part_N` directory belongs to its parent size. Use the local files for immediate downloads. The OOMP codes in the piece records identify the physical copies. Redirect publication at oom.lt is independent of this repository.

## Phone illustration

[Source meshes](../source_file/phone/) come from Oomlout’s [iPhone 6 holder](https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5/tree/4d5b03c67dd533e7ff055184617faecc55e12973/parts/oobb_part_phone_ios_iphone_6_phone_model_10_width_6_height_12_depth). The shell, bezel and three button inserts are the five production pieces transformed back to their assembled positions by that project’s `phone_assembly.py`. The two M3 references are instanced four times each. The handset is the holder project's dimension model based on OOMP `phone_ios_iphone_6_64_gb_gold_color_apple_a1586`.

The [showcase builder](../working_showcase.py) measures the holder width and checks each component against the assembled clamp. Its Home button faces the stops. The holder sits 7 mm short of those stops so the flat sides meet the jaws while the projecting button inserts clear the left edge. The render uses a graphite finish for the holder, teal clamp bodies, black retainer and yellow wheel. The [Cycles studio](studio.py) adds the screen, original abstract wallpaper, Home ring, earpiece, front lens and sensor. These are illustrative details. The Blender file includes the meshes and packed artwork.

### Development sources

The print, assembly and exploded sequences use the separate workbench style in [development](../development/). The white A2 mat and teal desk are specific to those films. Their pencil is the only yellow object. Select a size under [parts](../parts/) to find its history, captions, source scenes and rebuild launcher.
