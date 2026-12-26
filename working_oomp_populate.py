from pathlib import Path

import yaml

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


def guide_recipe(**kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height",width)
    drive = kwargs.get("drive_length",75 if width == 3 else 80)
    retainer = kwargs.get("screw_length",16 if width == 3 else 20)
    span = width*15 - 1
    separation = kwargs.get("explosion_factor", 1.35)
    # Group names describe physical instances. X offsets marked "out" follow the side of the part.
    ddict_steps = []
    ddict_steps.append(dict(title="Load the raised jaw",
        action=f"Slide {width} M6 nuts through the front slots of the raised jaw. Centre each nut under its top hole.",
        add=["slider","lip"], offsets=dict(lip=[0,-14,0])))
    ddict_steps.append(dict(title="Fit the side nuts",
        action="Slide one M3 nut in from each end. Keep the flats against the roof and floor of the slots.",
        add=["side"], offsets=dict(side=["out",15,0])))
    ddict_steps.append(dict(title="Insert the guides",
        action="Push both smooth shanks through the slider from the front. Seat the hex heads in the recesses.",
        add=["guides"], offsets=dict(guides=[0,-21,0])))
    ddict_steps.append(dict(title="Load the wheel",
        action="Place two M3 nuts in the back of the wheel, beside the round standoff. Feed the M6 set screw through from the opposite face and seat its hex head.",
        add=["wheel","wheel_nuts","drive"], offsets=dict(wheel_nuts=[0,26,0],drive=[0,-25,0]), eye=[.19,-.69,1.25]))
    ddict_steps.append(dict(title="Secure the cap",
        action="Align the knurls and countersinks. Fit both M3 × 12 mm screws through the cap into the wheel nuts.",
        add=["cap","short"], offsets=dict(cap=[0,-9,0],short=[0,-23,0])))
    ddict_steps.append(dict(title="Slide on the retainer",
        action="Slide the black retainer over the shaft with the countersinks facing the wheel. Point its sloping edge towards the lip.",
        add=["cover"], offsets=dict(cover=[0,28,0])))
    ddict_steps.append(dict(title="Lock the nuts",
        action="Thread on two M6 nuts. Lock them together with two thin spanners. For 5 mm nuts, set the pair 14.3 to 24.3 mm from the underside of the hex head.",
        add=["jam"], offsets=dict(jam=[0,17,0]), eye=[.64,.95,.8]))
    ddict_steps.append(dict(title="Trap the guides",
        action=f"Pass the shaft through the slider and nest the nut pair in the round pocket. Match the sloping faces and secure the retainer with two M3 × {retainer} mm screws.",
        add=["long"], offsets=dict(long=[0,-39,0],drive_group=[0,-19,0])))
    ddict_steps.append(dict(title="Load the fixed plate",
        action="Insert the remaining M6 nut from below into the central pocket at the front of the fixed plate. Hold it in place while you turn the plate over.",
        add=["base","fixed"], offsets=dict(fixed=[0,0,-28],base_group=[0,28,0]), eye=[.43,-1,-.91]))
    ddict_steps.append(dict(title="Engage the screw",
        action="Start both guides together. Turn the wheel to engage the centre screw. Check that the jaws stay parallel and the wheel turns freely.",
        add=[], offsets=dict(base_group=[0,12,0])))
    return dict(steps=ddict_steps, explosion_factor=separation, parking_x=span+16,
                description=f"{width} × {height} adjustable clamp",
                project="https://github.com/oomlout/oomlout_oobb_holder_clamp_version_5",
                inspiration="https://personalelectrictransport.co.uk/shop/electric-scooter-accessories/phone-holders/gub-plus-6-phone-holder/",
                maker="https://gubglobal.com/", holder="https://github.com/oomlout/oomlout_oobb_part_holder_phone_version_5",
                hardware=dict(
                    m6=["M6 hex nut","hardware_nut_m6",width+3],
                    m3=["M3 hex nut","hardware_nut_m3",4],
                    guides=["M6 × 100 hex bolt","hardware_bolt_m6_100_mm_length",2],
                    drive=[f"M6 × {drive} hex set screw",f"hardware_set_screw_m6_{drive}_mm_length",1],
                    short=["M3 × 12 countersunk hex screw","hardware_screw_countersunk_hex_head_black_m3_diameter_12_mm_length",2],
                    long=[f"M3 × {retainer} countersunk hex screw",f"hardware_screw_countersunk_hex_head_black_m3_diameter_{retainer}_mm_length",2]))


def clamp_options(**kwargs):
    sizes = kwargs.get("sizes")
    config_root = Path(__file__).resolve().parent/"config/part_details"
    widths = kwargs.get("widths", (kwargs["width"],) if "width" in kwargs else None)
    height = kwargs.get("height")
    ddict_parts = []
    definitions = sorted((yaml.safe_load(p.read_bytes()) for p in config_root.glob("*/working.yaml")),
                         key=lambda record: record["plate"])
    if not definitions:
        raise ValueError("No clamp definitions in config/part_details")
    for definition in definitions:
        w,h = definition["width"],definition["height"]
        if sizes is not None and (w,h) not in sizes:
            continue
        if widths is not None and w not in widths or height is not None and h != height:
            continue
        options = dict(definition["dimensions"], **kwargs)
        part = clamp_size(**dict(options,width=w,height=h))
        if "_".join(part[f"taxonomy_{n}"] for n in range(1,8)) != definition["id"]:
            raise ValueError(f"Size differs from its permanent ID: {definition['id']}")
        ddict_parts.append(part)
    return ddict_parts


def clamp_size(**kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height",width)
    compact = (width,height) == (3,3)
    moving_rows = kwargs.get("moving_rows", 1.5 if compact else 2)
    fixed_rows = kwargs.get("fixed_rows", height - moving_rows)
    depth = kwargs.get("depth", 15)  # Usable lip above the deck
    deck = kwargs.get("deck", 22 if compact else 18)
    cover = kwargs.get("cover", 3)
    lip = kwargs.get("lip", 15)
    span = width * 15 - 1
    guide_x = kwargs.get("guide_x", 14.2 if compact else (width-2) * 7.5)
    screw_x = kwargs.get("screw_x", [-17.6,17.6] if compact else [6-span/2, span/2-6])
    screw_z = kwargs.get("screw_z", [-7.2] if compact else [0])
    cover_height = kwargs.get("cover_height", deck)
    wheel_radius = kwargs.get("wheel_radius", 16)
    nut_length = kwargs.get("nut_length", 5.5)
    guide_seat = kwargs.get("guide_seat", 4.3)
    drive_radius = kwargs.get("drive_radius", 7)
    drive_seat = kwargs.get("drive_seat", 2 * nut_length + 1.6)
    jam_nut_thickness = kwargs.get("jam_nut_thickness", 5)
    nut_wall = kwargs.get("nut_wall", 3)
    screw_seat = kwargs.get("screw_seat", 12 if compact else 15.5)
    retainer_flats = kwargs.get("retainer_flats", 5.75)
    access_radius = kwargs.get("access_radius", 7)
    access_depth = kwargs.get("access_depth", 5.2)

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

    # Stable indexes are independent of assembly order and print placement.
    indexes = dict(base=1,slider=2,cover=3,wheel=4,cap=5)
    ddict_prints = []
    for piece in ddict_pieces:
        role = piece["role"]
        ddict_prints.append(dict(index=indexes[role],role=role,name=piece["label"],slot=piece["slot"],plate=1))
    return {
        "oobb_type": "clamp",
        "printed_pieces": ddict_prints,
        "guide_recipe": guide_recipe(**kwargs),
        "document_oobb_development": kwargs.get("document_oobb_development", True),
        "development_note": kwargs.get("development_note",
            "Clear the compact R7 returns by 0.2 mm for a one-row workpiece." if compact else
            f"{width}x{height} clamp with a 12 mm contact face on the last 0.8 mm of the rear standoff."),
        "height": height,
        "pieces": ddict_pieces,
        "guide_length": kwargs.get("guide_length", 58 if compact else 65),
        "drive_length": kwargs.get("drive_length", 75 if compact else 80),
        "screw_length": kwargs.get("screw_length", 16 if compact else 20),
        "taxonomy_1": "oobb",
        "taxonomy_2": "part",
        "taxonomy_3": "holder",
        "taxonomy_4": "clamp",
        "taxonomy_5": f"{width}_width",
        "taxonomy_6": f"{height}_height",
        "taxonomy_7": f"{depth}_depth",
        "width": width,
        "depth": depth,
        "deck": deck,
        "cover": cover,
        "lip": lip,
        "axis": kwargs.get("axis", deck//2),
        "return_width": kwargs.get("return_width", 15),
        "end_clearance": kwargs.get("end_clearance", 0.2 if compact else 0),
        "return_length": kwargs.get("return_length", 6.5 if compact else 14),
        "inside_radius": kwargs.get("inside_radius", 7),
        "fit": kwargs.get("fit", 0.25),
        "compact": compact,
        "slider_corner": kwargs.get("slider_corner",3 if compact else 7),
        "corner": kwargs.get("corner", 7),
        "edge": kwargs.get("edge", 1.5),
        "blind_floor": kwargs.get("blind_floor", 14.25),
        "slot_offset": kwargs.get("slot_offset", 4.5),
        "cover_height": cover_height,
        "moving_rows": moving_rows,
        "cover_width": kwargs.get("cover_width", span),
        "wheel_radius": wheel_radius,
        "wheel_depth": kwargs.get("wheel_depth", 13),
        "boss_diameter": kwargs.get("boss_diameter", 14),
        "shoulder_diameter": kwargs.get("shoulder_diameter", 12),
        "shoulder_depth": kwargs.get("shoulder_depth", 0.8),
        "boss_depth": kwargs.get("boss_depth", 3),
        "wheel_nut_seat": kwargs.get("wheel_nut_seat", 7.5),
        "wheel_head": kwargs.get("wheel_head", 4.4),
        "wheel_screw_x": kwargs.get("wheel_screw_x", 10.5),
        "wheel_screw_length": kwargs.get("wheel_screw_length", 12),
        "wheel_standoff": kwargs.get("wheel_standoff", 1.4),
        "guide_x": guide_x,
        "screw_z": screw_z,
        "screw_x": screw_x,
        "guide_seat": guide_seat,
        "drive_seat": drive_seat,
        "drive_radius": drive_radius,
        "jam_nut_thickness": jam_nut_thickness,
        "nut_wall": nut_wall,
        "nut_length": nut_length,
        "screw_seat": screw_seat,
        "retainer_flats": retainer_flats,
        "access_radius": access_radius,
        "access_depth": access_depth,
        "run_scad": True,
        "run_solidcraft": False,
    }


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
