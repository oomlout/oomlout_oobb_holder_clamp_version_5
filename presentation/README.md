# Rebuild the OOBB clamp

Use Python 3.12 with the project's OOMP and project_base modules and the [OOBB v5 library](https://github.com/oomlout/oomlout_oobb_version_5) on the Python path. Use OpenSCAD with Manifold, Blender 5, FFmpeg and Bambu Studio. Install the print dependencies in [components/print_profiles](../components/print_profiles/requirements.txt) plus NumPy, PyYAML, Pillow, SciPy, trimesh, manifold3d, resvg-py, ReportLab, PyMuPDF and svglib.

From the repository root run `python action_make_all.py`. The build generates both sizes, print projects, fit checks, catalogue images, the phone illustration, illustrated books, development records, movies and READMEs. The screen and handset are display references. Neither is included in the print projects.

## Edit a guide

Edit the operations, offsets and hardware in [guide_recipe](../working_oomp_populate.py), then run make-all. The book builder separates the touching jam nuts on their shared face and checks the number of physical pieces against every step. The M6 × 100 mm guide bolt is a stock example. Confirm 65 mm of smooth shank before cutting. Inventory images show the finished guides. The six OOMP identities match their bolt and screw catalogue records. All six short links returned the corresponding full identity when checked on 15 December 2026.

To refresh the presentation from the current materialised files, run these commands in order.

```powershell
python working_showcase.py
python working_book.py
python working_readme.py
python -m unittest discover -s tests -q
```

The assemblies use the OOBB [assembly book format](https://github.com/oomlout/oomlout_oobb_version_5/blob/main/ASSEMBLY_INSTRUCTIONS_GUIDE.md), page planner, sheet helpers and viewer template. The project-specific composer and HTML exporter adapt the [phone holder booklet](https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5/tree/4d5b03c67dd533e7ff055184617faecc55e12973/presentation). The Pages workflow publishes only the two standalone HTML guides and their index. Open a downloaded HTML file locally to use it offline. The PDFs are in reading order for landscape A4.

## Phone illustration

[Source meshes](../source_file/phone/) come from Oomlout’s [iPhone 6 holder](https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5/tree/4d5b03c67dd533e7ff055184617faecc55e12973/parts/oobb_part_phone_ios_iphone_6_phone_model_10_width_6_height_12_depth). The shell, bezel and three button inserts are the five production pieces transformed back to their assembled positions by that project’s `phone_assembly.py`. The two M3 references are instanced four times each. The handset is the holder project's dimension model based on OOMP `phone_ios_iphone_6_64_gb_gold_color_apple_a1586`.

The [showcase builder](../working_showcase.py) measures the holder width and checks each component against the assembled clamp. Its Home button faces the stops. The holder sits 7 mm short of those stops so the flat sides meet the jaws while the projecting button inserts clear the left edge. The render uses a graphite finish for the holder, teal clamp bodies, black retainer and yellow wheel. The [Cycles studio](studio.py) adds the screen, original abstract wallpaper, Home ring, earpiece, front lens and sensor. These are illustrative details. The Blender file includes the meshes and packed artwork.

### Development sources

The print, assembly and exploded sequences use the separate workbench style in [development](../development/). The white A2 mat and teal desk are specific to those films. Their pencil is the only yellow object. Select a size under [parts](../parts/) to find its history, captions, source scenes and rebuild launcher.
