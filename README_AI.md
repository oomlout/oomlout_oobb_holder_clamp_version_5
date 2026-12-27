<!-- oomp:readme:start -->
# Rebuilding the OOBB adjustable clamps

[Project overview](README.md) · [Tools, scene credits and workflow](presentation/README.md)

## Source definitions

- [5 × 5 adjustable clamp](config/part_details/oobb_part_holder_clamp_5_width_5_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_5_width_5_height_15_depth/README_AI.md)
- [7 × 7 adjustable clamp](config/part_details/oobb_part_holder_clamp_7_width_7_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_7_width_7_height_15_depth/README_AI.md)
- [7 × 5 adjustable clamp](config/part_details/oobb_part_holder_clamp_7_width_5_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_7_width_5_height_15_depth/README_AI.md)
- [3 × 3 adjustable clamp](config/part_details/oobb_part_holder_clamp_3_width_3_height_15_depth/working.yaml) · [Build notes](parts/oobb_part_holder_clamp_3_width_3_height_15_depth/README_AI.md)
- [Fancy clamp V1](config/part_details/oobb_part_clamp_fancy_version_1/working.yaml) · [Build notes](parts/oobb_part_clamp_fancy_version_1/README_AI.md)

The plate order is stable. Edit the per-ID definitions above for dimensions, physical pieces, hardware and illustrated steps. [Populate](working_oomp_populate.py) reads them and the [OOMP stage](working_oomp.py) materialises each complete design. The SCAD and action stages generate manufacturing files and publication outputs. The [wheel geometry](working_scad.py) includes a 0.8 mm shoulder within the 3 mm standoff.

## Regeneration

Open the offline HTML file to view the illustrated steps and save the embedded PDF or parts CSV.
After changing only the viewer, run `python working_viewers.py` to refresh all guides from their existing books.
Use `--filter` with an ID fragment for one size. Rebuild the full assembly after any design changes.

Run `python action_make_all.py` at the project root for a full rebuild. Use `python action_generate_readmes.py` to refresh the guides from existing illustrations and published files. Use `python -m unittest discover -s tests -q` to check outputs.

Check [plate reports](output/main/plates.yaml) and each assembly validation report. Confirm hardware fit and travel on printed parts before relying on the mechanism.
<!-- oomp:readme:end -->
