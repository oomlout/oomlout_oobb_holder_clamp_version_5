"""Build the OOBB assembly books with the same instances as the CAD assembly."""
import copy
from oomp_labels import alpha_codes
import working_cut
import csv
from collections import Counter
import hashlib
import json
from pathlib import Path
import shutil

import trimesh
import numpy as np
from PIL import Image

from working_3mf import ROOT, records
import working_printed_pieces
from working_assembly import production, steel
from working_phone_scene import render_scene
from presentation import assembly_booklet, assembly_viewer

TYPE = dict(lip="m6",fixed="m6",jam="m6",side="m3",wheel_nuts="m3")
DRIVE = {"wheel","cap","drive","short","wheel_nuts","jam","cover"}
STYLE = dict(border="000000",border_radius_mm=3,border_width_pt=3,component_border_width_pt=1.1,
             columns=2,rows=2,font_body_pt=7,font_code_pt=6.4,font_url_prefix_pt=4.8,gutter_mm=4,
             margin_mm=6,page_mm=[297,210],quantity_pt=5.8,quantity_shift_mm=1,thumbnail_height_mm=8.5)


def instances(folder, data, **kwargs):
    gap = kwargs.get("gap", 31)
    pieces = dict(production(folder,data,gap))
    groups = {key:key for key in pieces}
    hardware = steel(folder,data,gap,threads=True)
    for mesh in hardware.split(only_watertight=False):
        x,y,z = mesh.bounds.mean(axis=0)
        if z > data["deck"]:
            group = "lip"
        elif abs(x)<.1:
            group = "fixed" if y>0 else "drive" if mesh.extents[1]>40 else "jam"
        elif abs(abs(x)-data["guide_x"])<.1:
            group = "guides"
        elif abs(abs(x)-data["wheel_screw_x"])<.1:
            group = "wheel_nuts" if mesh.extents[1]<3 else "short"
        else:
            group = "side" if mesh.extents[1]<3 else "long"
        if group == "jam":
            # OpenSCAD fuses the two touching jam nuts. Split on their shared face.
            for side in (-1,1):
                box = trimesh.creation.box([16,10,16])
                box.apply_translation([x,y+5*side,z])
                nut = trimesh.boolean.intersection([mesh,box],engine="manifold")
                assert abs(nut.extents[1]-5)<.001 and nut.is_volume
                key = "jam_"+str(side)
                groups[key],pieces[key] = group,nut
            continue
        key = f"{group}_{round(x,2)}"
        if key in pieces:
            raise ValueError(key)
        groups[key],pieces[key] = group,mesh
    return pieces, groups


def inventory(folder,data):
    parts = {}
    for spec in data["pieces"]:
        key=spec["role"]
        parts[key]=dict(key=key,name=spec["label"],quantity=1,id=folder.name+"__"+key,
                        identity_source=f"3dpr_{key}.stl")
    for key,(name,identity,count) in data["guide_recipe"]["hardware"].items():
        repo = "oomp_hardware_screw_version_5" if identity.startswith("hardware_screw_") else "oomp_hardware_bolt_version_5"
        md5 = hashlib.md5(identity.encode("utf-8")).hexdigest()
        code = alpha_codes(md5)[1]
        parts[key]=dict(key=key,name=name,id=identity,quantity=count,md5=md5,md5_6_alpha=code,
                        short_url="https://oom.lt/a/"+code,short_label="oom.lt/a/"+code,
                        identity_source=f"https://github.com/oomlout/{repo}/tree/main/parts/{identity}")
    return parts


def stage(folder,data,raw,parts, **kwargs):
    eye = kwargs.get("eye", [.50,-1,.86])
    samples = kwargs.get("samples", 12)
    selected = kwargs.get("selected_views", None)
    scratch = ROOT/"build"/folder.name/"manual"
    scratch.mkdir(exist_ok=True,parents=True)
    pieces,groups = instances(folder,data)
    recipe=data["guide_recipe"]
    mat=dict(slider="teal",base="teal",wheel="yellow",cap="yellow",cover="black")
    objects={}
    views={}
    for key,mesh in pieces.items():
        objects[key]=mat.get(key,"metal")
        mesh.export(scratch/(key+".stl"))
        role=TYPE.get(groups[key],groups[key])
        thumb="part_"+role
        if thumb not in views:
            view=[.6,-1,.6] if role not in ("guides","drive","long","short") else [1,-.45,.5]
            views[thumb]=dict(offsets={key:[0,0,0]},eye=view,width=520,height=390)
    steps=copy.deepcopy(recipe["steps"])
    seen=set()
    total=Counter()
    for index,step in enumerate(steps,1):
        loose=Counter()
        for role in step["add"]:
            members=[k for k,v in groups.items() if v==role]
            if not members or seen.intersection(members):
                raise ValueError(f"Check operation {index}: {role}")
            seen.update(members)
            loose[TYPE.get(role,role)]+=len(members)
        total.update(loose)
        offsets={}
        for key,role in groups.items():
            if key not in seen:
                continue
            group = "drive_group" if role in DRIVE else "base_group" if role in ("fixed","base") else "slider_group"
            delta=list(step["offsets"].get(role,step["offsets"].get(group,[0,0,0])))
            if delta[0]=="out":
                delta=[np.sign(pieces[key].bounds.mean(axis=0)[0])*delta[1],0,0]
            if key == "jam_1" and "jam" in step["offsets"]:
                delta[1]+=8
            delta=np.array(delta,dtype=float)*recipe["explosion_factor"]
            if 4<=index<=7 and group=="slider_group":
                delta[0]+=recipe["parking_x"] * (-1 if index==7 else 1)
                delta[1]+=14
            offsets[key]=delta.tolist()
        key=f"step_{index:02}"
        step.update(number=index,key=key,loose_parts=dict(loose),instances=list(offsets),positions_mm=offsets)
        views[key]=dict(offsets=offsets,eye=step.get("eye",eye),width=1120,height=920)
    if seen!=set(pieces) or total != Counter({key:p["quantity"] for key,p in parts.items()}):
        raise ValueError(f"Parts mismatch: {total}")
    views["book_cover"]=dict(offsets=dict.fromkeys(pieces,[0,0,0]),eye=eye,width=1720,height=1100)
    views["printed"]=dict(offsets=dict.fromkeys(mat,[0,0,0]),eye=eye,width=1240,height=880)
    if selected:
        views={key:views[key] for key in selected}
    config=dict(output=str(raw),assets=objects,views=views,samples=samples)
    if not kwargs.get("reuse_renders",False):
        render_scene(config,scratch,**kwargs)
    return steps


def main(folder,data, **kwargs):
    recipe=data["guide_recipe"]
    output=folder/"assembly"
    raw=ROOT/"build"/folder.name/"manual"/"render/raw"
    raw.mkdir(exist_ok=True,parents=True)
    output.mkdir(exist_ok=True)
    parts=inventory(folder,data)
    fancy=data["oobb_type"]=="clamp_fancy"
    if fancy:
        import working_fancy_render
        steps=working_fancy_render.stage(folder,data,raw,parts,**kwargs)
        working_fancy_render.sheet(folder,data)
    else:
        steps=stage(folder,data,raw,parts,**kwargs)
    cut=working_cut.publish(folder,data)
    printed=working_printed_pieces.publish(folder,data["printed_pieces"])
    for item in printed:
        parts[item["role"]]["links"]=item["links"]
        ref=working_printed_pieces.book_part(item,recipe["project"])
        ref.update(short_url=ref["identity_source"],code_prefix="part/",short_label="part/"+ref["md5_6_alpha"])
        parts[item["role"]].update(ref)
    title=recipe["description"]
    prep="Print both arms and both cheeks with their outer faces down. Check that the barrel slides freely in both slots." if fancy else f"Print the five parts flat. Cut the two partially threaded guide bolts to {data['guide_length']} mm of smooth shank measured from under the head. Deburr the cut ends."
    adjustment=(f"The {data['shoulder_diameter']:g} mm contact face projects {data['shoulder_depth']:g} mm beyond the standoff. "
                "Centre the nut pair and check that the rim clears the retainer through a full turn.")
    if data.get("compact",False):
        adjustment += " Leave 23 mm clear behind the fixed jaw for the guides and screw when fully closed."
    book=dict(cover_title=title,cover_subtitle="OOBB / V seat and flat insert / M6 drive" if fancy else "OOBB / 15 mm lips / M6 adjustment",
              project_name="oomlout_oobb_holder_clamp_version_5",project_url=recipe["project"],
              logo_svg="source_file/assembly/oomlout-LOGO-unshaded-vector.svg",logo_symbol_subpaths=3,
              details_title="Print and assembly",details=[prep,*[s["action"] for s in steps],adjustment,
                  "AI-generated CAD images and instructions. Errors possible. Physical fit remains untested."],
              summary_title="Printed parts",hardware_title="Hardware",summary_view="book_cover",
              signature_pages=4,summary_step=True,viewer_layout="a4-landscape-four-step")
    manifest=dict(cut=cut,files=dict(guide="assembly_instructions.pdf",viewer="assembly_instructions.html",cut_files=["cut_sheet.pdf","cut_list.csv","guide.svg"] if cut else []),configuration_title=title,style=STYLE,book=book,parts=parts,steps=steps,
                  printed_keys=[p["role"] for p in data["pieces"]],
                  physical_item_count=sum(p["quantity"] for p in parts.values()),
                  print_layout_sha256=hashlib.sha256((folder/"3dpr.stl").read_bytes()).hexdigest())
    assembly_booklet.publish(output=output,data=manifest,raw=raw)
    assembly_booklet.review_outputs(output=output,data=manifest)
    shutil.copyfile(raw/"printed.png",folder/"printed.png")
    columns=["key","name","quantity","id","md5","md5_6_alpha","short_url","identity_source"]
    with (output/"parts.csv").open("w",newline="",encoding="utf-8") as f:
        writer=csv.DictWriter(f,fieldnames=columns,extrasaction="ignore",lineterminator="\n")
        writer.writeheader()
        writer.writerows(parts.values())
    assembly_viewer.publish(output=output,data=manifest)
    for step in steps:
        with Image.open(output/"cards"/(step["key"]+".png")) as image:
            image.thumbnail((480,480),Image.Resampling.LANCZOS)
            dest=folder/"presentation/images/thumbnails"
            dest.mkdir(exist_ok=True,parents=True)
            image.save(dest/(step["key"]+".png"))
    with Image.open(raw/"book_cover.png") as pic:
        pic.thumbnail((480,480),Image.Resampling.LANCZOS)
        pic.save(folder/"studio_thumbnail.png")
    print(folder.name,len(steps),"operations",manifest["physical_item_count"],"items",flush=True)


if __name__=="__main__":
    for folder,data in records():
        main(folder,data)
