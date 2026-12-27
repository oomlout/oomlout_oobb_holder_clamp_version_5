"""Compose standalone SCAD files for the low drive clamp, including the shared OOBB wheel."""
from pathlib import Path
import json
import subprocess

ROOT = Path(__file__).resolve().parent
MIRRORED_ON_BED = {"far","front"}
TURN_OVER_ON_BED = {"near","far"}


def layout(data, **kwargs):
    centre = (data["rear"]-data["cover_thickness"]-data["cover_land"]+data["cheek_end"])/2
    level = (data["upright_top"]+data["corner"])/2
    z = (data["apex"]+data["half_v"]*.5)
    return {
        "near":("frame_side(true)", centre,level),
        "far":("frame_side(false)",centre,level),
        "saddle":("rotate([90,0,0]) fixed_saddle()",(data["rear"]+data["nose"])/2,data["cheek"]-data["depth"]/2),
        "front":("jaw(true)",16,-5.5),
        "back":("jaw(false)",16,-5.5),
        "shoe":("shoe()",0,0),
        "carrier":("barrel()",0,0),
        "wedge":("table_insert()",0,z),
        "gate":("retainer()",0,0),
    }


def export(folder,data,**kwargs):
    make_stl = kwargs.get("make_stl",True)
    import working_scad
    import oobb
    from scad_help import export_geometry
    folder.mkdir(parents=True,exist_ok=True)
    source = (ROOT/"source_file/fancy.scad").read_text(encoding="utf8")
    header = "// Dimensions in millimetres. Generated from the part definition.\n"
    for key,value in data.items():
        if type(value) in (int,float) or key in ("cheek_bores","row_mounts","free_bores"):
            header += f"{key} = {json.dumps(value)};\n"
    code = ""
    roles = layout(data)
    for piece in data["pieces"]:
        role = piece["role"]
        stem = "3dpr_"+role
        path = folder/(stem+".scad")
        if role in ("cap","wheel"):
            thing = oobb.get_default_thing(type="clamp",**data)
            getattr(working_scad,"get_clamp_"+role)(thing,**data)
            export_geometry(str(folder),stem,thing["components"],"3dpr","none",True)
            body = path.read_text(encoding="utf8").replace('#FEC600','#121212')
        else:
            call,x,z = roles[role]
            mirror = "mirror([1,0,0]) " if role in MIRRORED_ON_BED else ""
            turn = "translate([0,0,cheek]) rotate([180,0,0]) " if role in TURN_OVER_ON_BED else ""
            body = header + source + f"\n{turn}{mirror}translate([{-x},{-z},0]) {call};\n"
        path.write_text(body,encoding="utf8")
        name = "print_"+role
        color = {1:"#121212",2:"#00B1B7",3:"#FEC600"}[piece["slot"]]
        code += f'module {name}() {{\n{body}\n}}\ncolor("{color}") translate([{piece["x"]},{piece["y"]},0]) {name}();\n'
    (folder/"3dpr.scad").write_text(code,encoding="utf8")
    if make_stl:
        for stem in ["3dpr_"+item["role"] for item in data["pieces"]]+["3dpr"]:
            subprocess.run(["openscad","--backend","Manifold","--export-format","binstl","-o",
                            str(folder/(stem+".stl")),str(folder/(stem+".scad"))],check=True)
        if folder.name==data.get("id",folder.name) and (folder/"working.yaml").exists() and data.get("printed_pieces"):
            from working_printed_pieces import describe
            import shutil
            for row in describe(folder,data["printed_pieces"]):
                leaf=folder/row["folder"]
                if (leaf/"piece.yaml").exists():
                    for ext in ("scad","stl"):
                        shutil.copyfile(folder/f"3dpr_{row['role']}.{ext}",leaf/f"3dpr.{ext}")
    (folder/"true.scad").write_text(code,encoding="utf8")


