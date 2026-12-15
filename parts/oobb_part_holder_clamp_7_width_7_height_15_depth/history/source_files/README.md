# OOBB development films

Double-click `make_animation.py` in the parent history folder or run it with Python 3. Install OpenSCAD, Blender 5 and FFmpeg. Install Pillow and the SVG renderer with `python -m pip install Pillow resvg-py`. Run `python -m pip install Pillow imageio-ffmpeg` to use the bundled FFmpeg fallback. Set `OPENSCAD_EXE`, `BLENDER_EXE` or `FFMPEG_EXE` if necessary.

The launcher meshes numbered SCAD sources from `3dpr/`, `assembled/` and `exploded/` in numeric order. It writes the generated meshes to `stl/` and stills to `png/` beside the launcher. Historical STL files can contain defects. Print from the current part folder.

## Three films

Each film follows the same numbered revisions in one consistent view. The scenes are editable in Blender.

| View | Movie in history | Scene in source_files |
| --- | --- | --- |
| Printable layout | `development_3dpr.mp4` | `development_3dpr.blend` |
| Assembled | `development_assembled.mp4` | `development_assembled.blend` |
| Exploded | `development_exploded.mp4` | `development_exploded.blend` |

One fixed camera looks diagonally across a landscape A2 cutting mat on a teal desk. Each model arrives from the right, moves from the rear to the front, then slides back to the left and exits. As the previous model leaves, the caption and counter slide off together. The last model stays still while the camera zooms in for one second. After a quarter-second pause it turns exactly 360 degrees in a clean shot. The current revision number changes at the midpoint of each slide. The slash and total stay fixed at bottom left. The title and note slide off the left edge together while the next caption enters from the right. Both remain fully opaque. If Windows has locked a movie for playback, the new filename ends in `_latest.mp4`.

Edit `style.json` to choose lighting, timing and desk text colour (`desk_ink`). The optional `turn_seconds` setting defaults to six seconds. The `maximum_zoom` setting caps the fitted zoom at 4.5 by default. The fitted zoom uses the full frame after the text has left. The optional `story.json` supplies a `revisions` mapping with decimal revision strings as keys. Give each entry a `title` and a short sentence as `text`. Without an override the caption comes from `development.json`. All three sets of stills are available in the PNG cache. Each film uses its own frame cache and timeline. When you append revisions, the launcher compares the earlier meshes, settings and scripts against the frame cache. It keeps unchanged shots up to the first appearance of a new model and redraws every counter and caption.

## Workbench

The mat follows the OOMP electronics measuring-mat renders in `oomp_electronic_version_5`. The black symbol retains the outline and two holes of the unshaded vector from `oomlout_media/logos/logo_vector_unshaded`. Only use the wordless symbol. Keep the logo free of lettering, URLs and accent colours. The local SVG contains only the mark.

- Edit `mat_art.py` for the 594 × 420 mm mat. Use black 1 cm grid lines with stronger rules every 5 cm and no numbers. Centre the grid with a 17 mm side border and 15 mm top and bottom borders. Place the symbol at the top. Keep the border empty and render a 5940 × 4200 texture. Omit millimetre ticks and angle guides. The script writes editable SVG, a texture and a measurement record for each view.
- Edit `workbench.py` for the desk, rounded vinyl mat, backing and props. Each Blender file packs its own mat texture. The pencil and loose nuts stay on the desk and are excluded from the print geometry and parts list.
- Edit `workbench.json` to set the camera yaw and elevation in degrees, the front clearance in millimetres and the colours. The camera fits the front mat edge above the text while captions are visible. Keep the moving captions and counter on the teal tabletop. Set front clearance to at least the largest rotation radius plus the 15 mm border. The default camera uses a 50 mm lens on a 36 mm sensor and looks down 38 degrees at an 11-degree diagonal. Distance is fitted to the tabletop at that focal length. The near corner can extend past the frame. Reserve yellow for the pencil. The film remaps the print accent to the primary material. This leaves the print profile and archive stills unchanged. Keep the scene scale at 1.0 so one metre in Blender represents a metre on the bench. Increase the camera distance for a wider view.
- Use `--preview` to check the brand mark, ruler, captions and final turn. The separate historical PNGs retain the plain catalogue background.

## Rebuilding

Run `python make_animation.py` in history to make all available films. Use `--view 3dpr`, `--view assembled` or `--view exploded` to make one. The optional `--view mixed` uses the per-revision view selection in the story. Entirely absent view sets are skipped by default. Missing revisions in a partially populated set must be recovered before making its film.

Use `--encode-only` for caption edits, `--stls-only` for meshes, `--scene-only` for Blender timelines, `--photos-only` for stills and scenes or `--preview` for a framing check. Use `--force` to remesh and rerender motion. See `blender.log` and the parent animation error log if a build fails.
