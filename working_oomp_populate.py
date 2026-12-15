from pathlib import Path

from oomp_populate_helper import build_oomp_id, write_extras

from webserver.config_app import TAXONOMY_FIELD_COUNT, taxonomy_key
from webserver.services.source_writer import load_manual_options
from webserver.services.taxonomy_builder import slugify


def manual_part(option, index):
    part = dict(option)
    keys = [taxonomy_key(level) for level in range(1, TAXONOMY_FIELD_COUNT + 1)]
    # Taxonomy segments become folder names in write_extras.
    for key in keys:
        if part.get(key):
            part[key] = slugify(part[key])

    if not any(part.get(key) for key in keys):
        if part.get("type_name") == "hole_cover":
            segments = ["oobb", "part", "hole_cover"]
            for field in ("diameter", "depth", "hole_top_diameter"):
                if part.get(field) is not None:
                    segments.append(f"{slugify(part[field])}_mm_{field}")
        else:
            segments = ["manual", f"entry_{index}"]
        part.update(zip(keys, segments))

    if part.get("type_name") == "hole_cover":
        part.setdefault("oobb_type", "hole_cover")
    return part


def clamp_options(**kwargs):
    width = kwargs.get("width", 5)
    fixed_rows = kwargs.get("fixed_rows", 3)
    moving_rows = kwargs.get("moving_rows", 2)
    depth = kwargs.get("depth", 15)  # Usable lip above the deck
    deck = kwargs.get("deck", 18)
    cover = kwargs.get("cover", 3)
    lip = kwargs.get("lip", 15)
    guide_x = kwargs.get("guide_x", 22.5)
    screw_x = kwargs.get("screw_x", [-31, 31])
    screw_z = kwargs.get("screw_z", [0])
    cover_height = kwargs.get("cover_height", deck)
    wheel_radius = kwargs.get("wheel_radius", 16)
    nut_length = kwargs.get("nut_length", 5.5)
    guide_seat = kwargs.get("guide_seat", 4.3)
    drive_seat = kwargs.get("drive_seat", 2 * nut_length + 0.2)
    nut_wall = kwargs.get("nut_wall", 3)
    screw_seat = kwargs.get("screw_seat", 15.5)

    gap = kwargs.get("print_gap", 8)
    fixed_length = fixed_rows * 15 - 1
    moving_length = moving_rows * 15 - 1
    slider_y = -(fixed_length + moving_length) / 2 - gap
    cover_y = slider_y - (moving_length + cover_height) / 2 - gap
    wheel_y = cover_y - cover_height / 2 - wheel_radius - gap
    wheel_x = wheel_radius + gap / 2

    # One orderable design. Piece order follows the print layout from back to front.
    ddict_pieces = []
    ddict_pieces.append({
        "role": "base", "label": "Fixed base", "height": fixed_rows,
        "y": 0, "slot": 2,
    })
    ddict_pieces.append({
        "role": "slider", "label": "Sliding jaw", "height": moving_rows,
        "y": slider_y, "slot": 2,
    })
    ddict_pieces.append({
        "role": "cover", "label": "Retaining cover", "height": (cover_height + 1) / 15,
        "y": cover_y, "slot": 1,
    })

    ddict_pieces.append({
        "role": "wheel", "label": "Knurled thumbwheel", "height": 2,
        "x": -wheel_x, "y": wheel_y, "slot": 3,
    })
    ddict_pieces.append({
        "role": "cap", "label": "Thumbwheel cap", "height": 2,
        "x": wheel_x, "y": wheel_y, "slot": 3,
    })

    ddict_parts = []
    ddict_parts.append({
        "oobb_type": "clamp",
        "document_oobb_development": kwargs.get("document_oobb_development", True),
        "development_note": kwargs.get("development_note", ""),
        "height": fixed_rows + moving_rows,
        "pieces": ddict_pieces,
        "guide_length": kwargs.get("guide_length", 65),
        "drive_length": kwargs.get("drive_length", 80),
        "screw_length": kwargs.get("screw_length", 20),
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "clamp",
        "taxonomy_5": f"{width}_width",
        "taxonomy_6": f"{fixed_rows + moving_rows}_height",
        "taxonomy_7": f"{depth}_depth",
        "width": width,
        "depth": depth,
        "deck": deck,
        "cover": cover,
        "lip": lip,
        "axis": kwargs.get("axis", 9),
        "return_width": kwargs.get("return_width", 15),
        "return_length": kwargs.get("return_length", 14),
        "inside_radius": kwargs.get("inside_radius", 7),
        "fit": kwargs.get("fit", 0.25),
        "corner": kwargs.get("corner", 7),
        "edge": kwargs.get("edge", 1.5),
        "blind_floor": kwargs.get("blind_floor", 14.25),
        "slot_offset": kwargs.get("slot_offset", 4.5),
        "cover_height": cover_height,
        "moving_rows": moving_rows,
        "cover_width": kwargs.get("cover_width", 74),
        "wheel_radius": wheel_radius,
        "wheel_depth": kwargs.get("wheel_depth", 13),
        "wheel_head": kwargs.get("wheel_head", 4.4),
        "wheel_screw_x": kwargs.get("wheel_screw_x", 10.5),
        "wheel_screw_length": kwargs.get("wheel_screw_length", 12),
        "wheel_standoff": kwargs.get("wheel_standoff", 1.4),
        "guide_x": guide_x,
        "screw_z": screw_z,
        "screw_x": screw_x,
        "guide_seat": guide_seat,
        "drive_seat": drive_seat,
        "nut_wall": nut_wall,
        "nut_length": nut_length,
        "screw_seat": screw_seat,
        "run_scad": True,
        "run_solidcraft": False,
    })
    return ddict_parts


def main(**kwargs):
    ddict_parts = clamp_options(**kwargs)
    options = load_manual_options(Path("working_manual.yaml"))
    for index, option in enumerate(options, start=1):
        ddict_parts.append(manual_part(option, index))

    for part in ddict_parts:
        if part.get("oobb_type"):
            details = {"run_scad": True, "run_solidcraft": False}
            details.update({key: value for key, value in part.items() if key != "oobb_details"})
            details.update(part.get("oobb_details", {}))
            part["oobb_details"] = details

    import working_oomp_populate_extra_detail
    working_oomp_populate_extra_detail.main(extras=ddict_parts)
    write_extras(ddict_parts)


if __name__ == "__main__":
    main()
