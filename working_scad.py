import copy
import oobb
import yaml
import os
import scad_help

def main(**kwargs):
    make_scad(**kwargs)

def make_scad(**kwargs):
    typ = scad_help.get_typ(**kwargs)
    oomp_mode = "project"
    #oomp_mode = "oobb"
    filt = ""
    kwargs.setdefault("navigation", False)  # Publish STL files after validation
    kwargs.setdefault("modes", ["3dpr", "true"])
    build_variables = scad_help.get_build_variables(typ, filter=filt)
    if True:
        kwargs.setdefault("filter", build_variables["filter"])
        kwargs.setdefault("save_type", build_variables["save_type"])
        kwargs.setdefault("navigation", build_variables["navigation"])
        kwargs.setdefault("overwrite", build_variables["overwrite"])
        kwargs.setdefault("modes", build_variables["modes"])
        kwargs["oomp_mode"] = oomp_mode
        kwargs["oomp_run"] = build_variables["oomp_run"]
    parts = get_parts(kwargs, oomp_mode)
    
    kwargs["parts"] = parts

    from pathlib import Path
    selected = kwargs.get("filter","")
    from working_oomp_populate import clamp_options, build_oomp_id
    active = {build_oomp_id(d) for d in clamp_options(**kwargs)}
    kwargs["parts"] = []
    for part in parts:
        if part["id"] not in active and part["oobb_details"].get("pieces"):
            continue
        if part["oobb_details"]["oobb_type"] == "clamp_fancy":
            if selected in part["id"]:
                import working_fancy
                import working_fancy_views
                working_fancy.export(Path("parts")/part["id"],part["oobb_details"],make_stl=typ=="all")
                working_fancy_views.main(Path("parts")/part["id"],part["oobb_details"])
        else:
            kwargs["parts"].append(part)
    scad_help.make_parts(**kwargs)

    if kwargs["navigation"]:
        oobb_style = False  
        sort = scad_help.get_navigation_sort(oobb_style=oobb_style)
        scad_help.generate_navigation(sort=sort)

def get_parts(kwargs, oomp_mode):
    import working_cad
    parts = []    

    #load parts from parts/folder/working.yaml
    parts_directory = os.path.join(os.path.dirname(__file__), "parts")
    if not os.path.isdir(parts_directory):
        return parts

    for folder in os.listdir(parts_directory):
        if folder.lower() == "first_item_second_item_none_code":
            continue
        folder_path = os.path.join(parts_directory, folder)
        if not os.path.isdir(folder_path):
            continue

        working_yaml_path = os.path.join(folder_path, "working.yaml")
        if not os.path.isfile(working_yaml_path):
            continue

        with open(working_yaml_path, "r", encoding="utf-8") as infile:
            loaded_part = yaml.safe_load(infile)

        if not isinstance(loaded_part, dict):
            continue

        oobb_details = loaded_part.get("oobb_details")
        if not isinstance(oobb_details, dict):
            continue

        if not working_cad.enabled(oobb_details, "scad"):
            continue
        part = loaded_part

        part_kwargs = copy.deepcopy(kwargs)
        part_kwargs.update(copy.deepcopy(loaded_part.get("kwargs", {})))
        part_kwargs.update(copy.deepcopy(oobb_details))
        for key in ("modes", "save_type", "overwrite", "filter", "navigation", "oomp_run"):
            if key in kwargs:
                part_kwargs[key] = copy.deepcopy(kwargs[key])
        part["kwargs"] = working_cad.geometry_parameters(part_kwargs)
        part["oobb_name"] = part.get("oobb_name", oobb_details.get("oobb_name", oobb_details.get("oobb_type", "default")))

        if oomp_mode == "oobb":
            part["kwargs"]["oomp_size"] = part["oobb_name"]

        parts.append(part)


    return parts

def get_clamp(thing, **kwargs):
    pieces = kwargs.get("pieces", [])
    single = kwargs.get("single_piece", "")
    x, y, z = kwargs.get("pos", [0, 0, 0])
    builders = {"base": get_clamp_base, "slider": get_clamp_slider, "cover": get_clamp_cover,
                "wheel": get_clamp_wheel, "cap": get_clamp_cap}

    if not pieces:
        raise ValueError("Populate the clamp before generating the print layout")
    for piece in pieces:
        role = piece["role"]
        if single and role != single:
            continue
        details = copy.deepcopy(kwargs)
        details.pop("pieces")
        details["height"] = piece["height"]
        details["pos"] = [x, y, z] if single else [x + piece.get("x", 0), y + piece["y"], z]
        builders[role](thing, **details)


def _plate(thing, **kwargs):
    width_mm = kwargs.get("width_mm", 74)
    length = kwargs.get("length", 44)
    thickness = kwargs.get("thickness", 35)
    corner = kwargs.get("corner", 7)
    edge = kwargs.get("edge", 1.5)
    pos = kwargs.get("pos", [0, 0, 0])

    p3 = copy.deepcopy(kwargs)
    p3["type"] = kwargs.get("type", "positive")
    p3["shape"] = "oobb_rounded_rectangle_rounded"
    p3["size"] = [width_mm, length, thickness]
    p3["radius"] = corner
    p3["radius_rounded"] = edge
    p3["radius_top"] = kwargs.get("top_edge", edge)
    p3["radius_bottom"] = kwargs.get("bottom_edge", edge)
    p3["pos"] = pos
    oobb.append_full(thing, **p3)


def _bore(thing, **kwargs):
    pos = kwargs.get("pos", [0, 0, 0])
    rot = kwargs.get("rot", [0, 0, 0])
    depth = kwargs.get("depth", 18)
    radius_name = kwargs.get("radius_name", "m6")

    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = "oobb_hole"
    p3["radius_name"] = "" if "radius" in kwargs else radius_name
    p3["depth"] = depth
    p3["pos"] = pos
    p3["rot"] = rot
    oobb.append_full(thing, **p3)


def _hex_seat(thing, **kwargs):
    pos = kwargs.get("pos", [0, 0, 0])
    rot = kwargs.get("rot", [-90, 0, 0])
    depth = kwargs.get("depth", 4.3)
    radius_name = kwargs.get("radius_name", "m6")
    clearance = kwargs.get("clearance", "")

    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = "oobb_nut"
    p3["radius_name"] = radius_name
    p3["overhang"] = True
    p3["clearance"] = clearance
    p3["depth"] = depth
    p3["pos"] = pos
    p3["rot"] = rot
    oobb.append_full(thing, **p3)


def _seam_cut(thing, **kwargs):
    from pathlib import Path
    span = kwargs.get("span", 74)
    profile = kwargs["profile"]
    pos = kwargs.get("pos", [0, 0, 0])
    p3 = {}
    p3["type"] = "negative"
    p3["shape"] = "raw_scad"
    p3["source"] = (Path(__file__).parent / "source_file/clamp_seam.scad").read_text()
    p3["module"] = "clamp_seam_cut"
    p3["module_kwargs"] = dict(span=span, profile=profile)
    p3["pos"] = pos
    oobb.append_full(thing, **p3)


def _jaw(thing, side, **kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height", 3)
    depth = kwargs.get("depth", 15)
    deck = kwargs.get("deck", 18)
    lip = kwargs.get("lip", 15)
    return_width = kwargs.get("return_width", 15)
    return_length = kwargs.get("return_length", 14)
    end_clearance = kwargs.get("end_clearance", 0)
    inside = kwargs.get("inside_radius", 7)
    corner = kwargs.get("corner", 7)
    edge = kwargs.get("edge", 1.5)
    guide_x = kwargs.get("guide_x", 22.5)
    axis = kwargs.get("axis", 9)
    x, y, z = kwargs.get("pos", [0, 0, 0])

    length = height * 15 - 1
    stock = dict(width_mm=width * 15 - 1, corner=kwargs.get("slider_corner",corner) if side<0 else corner, edge=edge)
    # Cut both sides of the joint from the same rounded blank.
    _plate(thing, **stock, length=length, thickness=deck, top_edge=edge, pos=[x, y, z])
    if side < 0:
        cover = kwargs.get("cover", 3)
        # Rise one layer per layer of extension over the retainer.
        reach = cover + 1
        _seam_cut(thing, span=stock["width_mm"], pos=[x, y-length/2+cover, z],
                  profile=[[-reach,-1], [0,-1], [0,deck], [-reach,deck+reach]])
    # The short leg turns in plan at the right end, never over the workpiece.
    rear = y + side * length / 2
    # OOBB's rounded rectangle is convex. Use one continuous profile for
    # the concave return so its rolled edge stays tangent to the two flats.
    from pathlib import Path
    p3 = {}
    p3["type"] = "positive"
    p3["shape"] = "raw_scad"
    p3["source"] = (Path(__file__).parent / "source_file/clamp_lip.scad").read_text()
    p3["module"] = "clamp_lip"
    p3["module_kwargs"] = dict(span=stock["width_mm"], lip=lip, stop=return_width-end_clearance,
                               reach=return_length, r=corner, inside=inside,
                               tall=depth + edge, edge=edge, side=side)
    p3["pos"] = [x, rear, z + deck - edge]
    oobb.append_full(thing, **p3)
    for dx in (-guide_x, 0, guide_x):
        _bore(thing, pos=[x + dx, y - length / 2, z + axis], rot=[-90, 0, 0], depth=length)


def _deck_access(thing, **kwargs):
    side = kwargs.get("open_side", -1)
    if kwargs.get("compact", False):
        return  # The centre column contains the lead screw and its drive nut.
    width = kwargs.get("width", 5)
    height = kwargs.get("height", 3)
    deck = kwargs.get("deck", 18)
    radius = kwargs.get("access_radius", 7)
    depth = kwargs.get("access_depth", 5.2)
    x, y, z = kwargs.get("pos", [0, 0, 0])
    row = y + side * (height-1) * 7.5
    for column in (2, width-1):
        gx = x + (column-(width+1)/2)*15
        if side > 0:  # The fixed plate already has the complete M6 grid.
            _bore(thing, pos=[gx, row, z-1], depth=deck+2)
        _bore(thing, pos=[gx, row, z+deck-depth], radius=radius, depth=depth+1)
        p3 = {}
        p3["type"] = "negative"
        p3["shape"] = "oobb_cube_center"
        p3["size"] = [2*radius, 8, depth+1]
        p3["pos"] = [gx, row+side*4, z+deck-depth]
        p3["zz"] = "bottom"
        oobb.append_full(thing, **p3)


def get_clamp_base(thing, **kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height", 3)
    axis = kwargs.get("axis", 9)
    nut_wall = kwargs.get("nut_wall", 3)
    nut_length = kwargs.get("nut_length", 5.5)
    slot_width = kwargs.get("slot_width", 10.4)
    x, y, z = kwargs.get("pos", [0, 0, 0])

    _jaw(thing, 1, **kwargs)
    _deck_access(thing, open_side=-1, **kwargs)
    front = y - (height * 15 - 1) / 2
    _hex_seat(thing, pos=[x, front + nut_wall, z + axis], rot=[0, 90, 90], depth=nut_length)
    p3 = copy.deepcopy(kwargs)
    p3["shape"] = "oobb_cube_center"
    p3["type"] = "negative"
    p3["zz"] = "bottom"
    p3["pos"] = [x, front + nut_wall + nut_length / 2, z]
    p3["size"] = [slot_width, nut_length, axis]
    oobb.append_full(thing, **p3)

    if kwargs.get("compact", False):
        # One row on the fixed lip. Keep the horizontal bores and nut pocket enclosed.
        floor = kwargs["deck"]-1.5
        for dx in (-15,0,15):
            _bore(thing, pos=[x+dx,y+(height*15-1)/2-7,z+floor],
                  depth=kwargs["deck"]+kwargs["depth"]-floor+1)
        return
    p3 = copy.deepcopy(kwargs)
    p3["shape"] = "oobb_holes"
    p3["type"] = "negative"
    p3["width"] = width
    p3["height"] = height
    p3["depth"] = 100
    p3["pos"] = [x, y, z]
    p3["holes"] = "all"
    p3["both_holes"] = False
    oobb.append_full(thing, **p3)

    # Preserve the M6 grid and omit M3 cuts that would notch the raised L.
    deck = kwargs.get("deck", 18)
    jaw_y = -front + y - kwargs.get("lip", 15)
    stop_x = (width * 15 - 1) / 2 - kwargs.get("return_width", 15)
    stop_y = jaw_y - kwargs.get("return_length", 14) - 2
    for ix in range(2 * width - 1):
        for iy in range(2 * height - 1):
            dx, dy = (ix - width + 1) * 7.5, (iy - height + 1) * 7.5
            if ix % 2 == 0 and iy % 2 == 0:
                continue
            if (dx >= stop_x - 7 and dy >= jaw_y-7) or dy + 1.8 >= jaw_y or (dx + 1.8 >= stop_x and dy + 1.8 >= stop_y):
                continue
            _bore(thing, radius_name="m3", depth=deck, pos=[x + dx, y + dy, z])


def get_clamp_slider(thing, **kwargs):
    width = kwargs.get("width", 5)
    height = kwargs.get("height", 2)
    deck = kwargs.get("deck", 18)
    depth = kwargs.get("depth", 15)
    cover = kwargs.get("cover", 3)
    guide_x = kwargs.get("guide_x", 22.5)
    guide_seat = kwargs.get("guide_seat", 4.3)
    nut_length = kwargs.get("nut_length", 5.5)
    drive_seat = kwargs.get("drive_seat", 2 * nut_length + 1.6)
    drive_radius = kwargs.get("drive_radius", 7)
    screw_x = kwargs.get("screw_x", [-31, 31])
    screw_z = kwargs.get("screw_z", [0])
    screw_seat = kwargs.get("screw_seat", 15.5)
    retainer_flats = kwargs.get("retainer_flats", 5.75)
    axis = kwargs.get("axis", 9)
    blind_floor = kwargs.get("blind_floor", 14.25)
    slot_z = deck + kwargs.get("slot_offset", 4.5)
    slot_width = kwargs.get("slot_width", 10.4)
    x, y, z = kwargs.get("pos", [0, 0, 0])

    length = height * 15 - 1
    outer = y - length / 2
    _jaw(thing, -1, **kwargs)
    _deck_access(thing, open_side=1, **kwargs)
    # All horizontal seats open onto the flat end of the slider.
    for dx in (-guide_x, guide_x):
        _hex_seat(thing, pos=[x + dx, outer + cover, z + axis], depth=guide_seat)
    _bore(thing, pos=[x, outer + cover, z + axis], rot=[-90, 0, 0],
          radius=drive_radius, depth=drive_seat)
    for dx in screw_x:
        for dz in screw_z:
            _bore(thing, pos=[x + dx, outer, z + axis + dz], rot=[-90, 0, 0],
                  depth=screw_seat + 6, radius_name="m3")
            # The OOBB side escape follows the flats. Keep the same flats
            # through the full entry instead of cutting a second, wider slot.
            for mode in ("3dpr", "true", "laser"):
                flats = retainer_flats if mode == "3dpr" else 5.5
                allowance = flats / (3 ** .5) - oobb.gv("nut_radius_m3", mode)
                _hex_seat(thing, pos=[x + dx, outer + screw_seat + 3, z + axis + dz],
                          rot=[90, 0 if dx > 0 else 180, 0], depth=3, radius_name="m3",
                          clearance="side", clearance_side_length=width*7.5-abs(dx)+1,
                          clearance_tightness=allowance, mode=mode)

    # One blind nut seat per column in the extension.
    for col in range(width):
        gx = x + (col - (width - 1) / 2) * 15
        side = -1
        gy = outer + 7
        # Only the centre hole crosses the round pocket.
        floor = max(blind_floor, deck - kwargs.get("edge", 1.5))
        if abs(gx - x) < drive_radius:
            floor = max(floor, axis + drive_radius + 1.25)
        _bore(thing, pos=[gx, gy, z + floor], depth=deck + depth - floor + 1)
        _hex_seat(thing, pos=[gx, gy, z + slot_z], rot=[0, 0, side * 90],
                  depth=nut_length, clearance="side", clearance_side_length=8)
        # Extra lead-in clearance also avoids coplanar faces on the hex flats.
        p3 = copy.deepcopy(kwargs)
        p3["shape"] = "oobb_cube_center"
        p3["type"] = "negative"
        p3["zz"] = "bottom"
        p3["size"] = [slot_width, 8.4, nut_length + 0.1]
        p3["pos"] = [gx, gy + side * 4, z + slot_z - 0.05]
        oobb.append_full(thing, **p3)


def _countersink(thing, **kwargs):
    pos = kwargs.get("pos", [0, 0, 3])
    depth = kwargs.get("depth", 3)
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = "oobb_screw_countersunk"
    p3["radius_name"] = "m3"
    p3["depth"] = depth
    p3["nut_include"] = False
    p3["overhang"] = True
    p3["pos"] = pos
    oobb.append_full(thing, **p3)


def get_clamp_cover(thing, **kwargs):
    cover = kwargs.get("cover", 3)
    height = kwargs.get("cover_height", 18)
    width = kwargs.get("cover_width", 74)
    screw_x = kwargs.get("screw_x", [-31, 31])
    screw_z = kwargs.get("screw_z", [0])
    x, y, z = kwargs.get("pos", [0, 0, 0])

    blank = kwargs.get("moving_rows", 2) * 15 - 1
    # Printed on its joint face, the retainer grows outwards at 45 degrees.
    _plate(thing, width_mm=width, length=blank, thickness=height+cover, top_edge=0,
           corner=kwargs.get("slider_corner",7),
           pos=[x, y - height / 2, z + cover - blank / 2], rot=[-90, 0, 0])
    _seam_cut(thing, span=width, pos=[x, y+height/2, z],
              profile=[[-1,-1], [cover+2,-1], [cover+2,cover+1], [cover+1,cover+1]])
    p3 = {}
    p3["type"] = "negative"
    p3["shape"] = "oobb_cube_center"
    p3["size"] = [width + 1, height + cover + 1, blank]
    p3["pos"] = [x, y + cover/2, z]
    p3["zz"] = "top"
    oobb.append_full(thing, **p3)
    _bore(thing, pos=[x, y, z], depth=cover)
    for dx in screw_x:
        for dz in screw_z:
            _countersink(thing, pos=[x + dx, y + dz, z + cover], depth=cover)


def _disc(thing, **kwargs):
    radius = kwargs.get("radius", 16)
    depth = kwargs.get("depth", 13)
    pos = kwargs.get("pos", [0, 0, 0])
    p3 = copy.deepcopy(kwargs)
    p3["shape"] = "oobb_cylinder"
    p3["type"] = "positive"
    p3["radius"] = radius
    p3["depth"] = depth
    p3["zz"] = "bottom"
    p3["pos"] = pos
    oobb.append_full(thing, **p3)


def _knurl(thing, **kwargs):
    from math import cos, sin, tau
    radius = kwargs.get("wheel_radius", 16)
    count = kwargs.get("knurls", 40)
    groove = kwargs.get("groove", 0.9)
    depth = kwargs.get("knurl_depth", 13)
    x, y, z = kwargs.get("pos", [0, 0, 0])
    for i in range(count):
        angle = tau * (i + 0.5) / count
        _bore(thing, pos=[x + radius * cos(angle), y + radius * sin(angle), z],
              radius=groove, depth=depth)


def get_clamp_wheel(thing, **kwargs):
    radius = kwargs.get("wheel_radius", 16)
    depth = kwargs.get("wheel_depth", 13)
    boss_depth = kwargs.get("boss_depth", 3)
    boss_radius = kwargs.get("boss_diameter", 14) / 2
    shoulder = kwargs.get("shoulder_depth", .8)
    contact = kwargs.get("shoulder_diameter", 12)/2
    nut_seat = kwargs.get("wheel_nut_seat", 7.5)
    head = kwargs.get("wheel_head", 4.4)
    screw_x = kwargs.get("wheel_screw_x", 10.5)
    x, y, z = kwargs.get("pos", [0, 0, 0])

    # Print on the cap face. The rear boss is inside the original wheel envelope.
    rim = depth - boss_depth
    if not (0 < boss_depth < nut_seat-2.5 and rim > head and 0 < shoulder < boss_depth and 3.25 < contact < boss_radius < screw_x-3):
        raise ValueError("Check rear boss clearance to the M6 bore and M3 nut seats")
    _disc(thing, pos=[x, y, z], radius=radius, depth=rim)
    _disc(thing, pos=[x, y, z+rim], radius=boss_radius, depth=boss_depth-shoulder)
    _disc(thing, pos=[x, y, z+depth-shoulder], radius=contact, depth=shoulder)
    _knurl(thing, knurl_depth=rim, **kwargs)
    _bore(thing, pos=[x, y, z], depth=depth)
    _hex_seat(thing, pos=[x, y, z], rot=[0, 0, 0], depth=head)
    for dx in (-screw_x, screw_x):
        _bore(thing, pos=[x + dx, y, z], depth=rim, radius_name="m3")
        _hex_seat(thing, pos=[x + dx, y, z+depth-nut_seat], rot=[0, 0, 90],
                  depth=nut_seat-boss_depth, radius_name="m3")


def get_clamp_cap(thing, **kwargs):
    radius = kwargs.get("wheel_radius", 16)
    cover = kwargs.get("cover", 3)
    screw_x = kwargs.get("wheel_screw_x", 10.5)
    x, y, z = kwargs.get("pos", [0, 0, 0])

    edge = kwargs.get("edge", 1.5)
    _plate(thing, pos=[x, y, z], width_mm=2 * radius, length=2 * radius,
           corner=radius, thickness=cover, bottom_edge=0, top_edge=edge)
    _knurl(thing, knurl_depth=cover, **kwargs)
    for dx in (-screw_x, screw_x):
        _countersink(thing, pos=[x + dx, y, z + cover], depth=cover)


def get_hole_cover(thing, **kwargs):

    prepare_print = kwargs.get("prepare_print", False)
    width = kwargs.get("width", 1)
    height = kwargs.get("height", 1)
    depth = kwargs.get("depth", 3)                    
    rot = kwargs.get("rot", [0, 0, 0])
    pos = kwargs.get("pos", [0, 0, 0])
    extra = kwargs.get("extra", "")
    
    diameter = kwargs.get("diameter", 10)
    clearance = kwargs.get("clearance", 0.5)
    thickness_wall = 2
    depth_taper = 3
    depth_top = 2
    diameter_top_extra = 10
    radius_gap=6
    diameter_top_taper = 5

    #add cylinder
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"    
    dep = depth - depth_taper 
    p3["depth"] = dep
    p3["radius"] = (diameter-clearance)/2
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)         
    pos1[2] += depth_taper + dep/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)
    
    #add cylinder taper using radius_1 and radius_2
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_taper
    p3["radius_2"] = (diameter-clearance)/2
    p3["radius_1"] = (diameter+clearance-thickness_wall)/2    
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth_taper/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)

    #add top cylinder
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "positive"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_top
    dia = diameter+diameter_top_extra
    p3["radius_2"] = (dia-diameter_top_taper)/2
    p3["radius_1"] = (dia)/2
    #p3["m"] = "#"
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth-depth_top/2
    p3["pos"] = pos1
    oobb.append_full(thing,**p3)

    

    #add hole
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth - depth_top/2
    p3["radius"] = (diameter+clearance-thickness_wall)/2    

    pos1 = copy.deepcopy(pos)
    pos1[2] += depth/2 - depth_top/2
    p3["pos"] = pos1
    #p3["m"] = "#"
    oobb.append_full(thing,**p3)

    
    #diameter_top 30
    #add hole_top
    diameter_top_hole = 30
    p3 = copy.deepcopy(kwargs)
    p3["type"] = "negative"
    p3["shape"] = f"oobb_cylinder"
    p3["depth"] = depth_top
    p3["radius"] = (diameter_top_hole)/2
    pos1 = copy.deepcopy(pos)
    pos1[2] += depth - depth_top/2

    p3["pos"] = pos1
    p3["m"] = "#"
    oobb.append_full(thing,**p3)

    pos1 = copy.deepcopy(pos)
    pos1[1] += 100



    if prepare_print:
        scad_help.prepare_base_for_print(thing, pos, **kwargs)

    
def get_plate(thing, **kwargs):

    prepare_print = kwargs.get("prepare_print", False)
    width = kwargs.get("width", 1)
    height = kwargs.get("height", 1)
    depth = kwargs.get("depth", 3)
    rot = kwargs.get("rot", [0, 0, 0])
    pos = kwargs.get("pos", [0, 0, 0])
    extra = kwargs.get("extra", "")



    #add plate
    if True:
        if width == 1 and height == 1:
            p3 = copy.deepcopy(kwargs)
            p3["type"] = "positive"
            p3["shape"] = f"oobb_plate"
            p3["depth"] = depth
            #p3["holes"] = True         uncomment to include default holes
            #p3["m"] = "#"
            pos1 = copy.deepcopy(pos)
            p3["pos"] = pos1
            oobb.append_full(thing,**p3)
        else:
            p3 = copy.deepcopy(kwargs)
            p3["type"] = "positive"
            p3["shape"] = f"oobb_rounded_rectangle_rounded"
            wid = (width *15)-1
            hei = (height *15)-1
            dep = depth
            size = [wid, hei, dep]
            p3["radius_rounded"] = 1.5
            p3["size"] = size
            #p3["holes"] = True         uncomment to include default holes
            #p3["m"] = "#"
            pos1 = copy.deepcopy(pos)
            p3["pos"] = pos1
            oobb.append_full(thing,**p3)

    #add holes seperate
    if True:
        p3 = copy.deepcopy(kwargs)
        p3["type"] = "p"
        p3["shape"] = f"oobb_holes"
        p3["both_holes"] = True
        p3["depth"] = depth
        p3["holes"] = "all"
        #p3["m"] = "#"
        pos1 = copy.deepcopy(pos)
        p3["pos"] = pos1
        oobb.append_full(thing,**p3)

    if prepare_print:
        scad_help.prepare_base_for_print(thing, pos, **kwargs)


if __name__ == '__main__':
    main()
