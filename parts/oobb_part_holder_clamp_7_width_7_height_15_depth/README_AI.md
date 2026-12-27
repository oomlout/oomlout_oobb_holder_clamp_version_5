<!-- oomp:readme:start -->
# 7 × 7 adjustable clamp build notes

[Assembly and downloads](README.md) · [Size definition](../../config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Build pipeline](../../README_AI.md)

Keep the five printed roles and their permanent indexes in [pieces.json](pieces.json). Use [the materialised record](working.yaml) to inspect derived values. Edit the size definition or the shared [populate recipe](../../working_oomp_populate.py) for changes.

From the repository root run `python action_make_all.py`. Refresh documentation from current exports with `python action_generate_readmes.py`.

The plate fit checks use 74, 89 and 104 mm. The calculated guide engagement at full opening is 12.3 mm. Check the guide shanks, screw length, retainer fit, side-loading nuts and rotation of the stepped shoulder on a physical print.

[Assembly validation](assembly/validation.json) · [Slicing results](plates.yaml) · [Assembly recipe](assembly/assembly_manifest.json) · [Revision record](history/DEVELOPMENT.md)
<!-- oomp:readme:end -->
