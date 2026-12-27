"""Produce the OOBB manual drawings and contact sheet from the production STL transforms."""
from collections import Counter
import copy
from pathlib import Path
import shutil
from PIL import Image,ImageDraw,ImageFont,ImageOps
import trimesh as tm
from working_3mf import ROOT
from working_phone_scene import render_scene
from working_fancy_assembly import scene, meshes, workpiece, fastener, HARDWARE, TABLE, MATERIAL

VIEWS=("assembled","tube","desk","retainer","drive","carrier_detail","3dpr","open","grid_detail","shoe_section",
       "beam_detail","keeper_detail","pin_detail","cheek_detail","cheek_section","base_top","base_bottom","base_seats")


def stage(folder,d,raw,parts,**kwargs):
    samples=kwargs.get("samples",16)
    eye=kwargs.get("eye",[-.68,-1,.59])
    scratch=ROOT/"build"/folder.name/"manual"
    scratch.mkdir(parents=True,exist_ok=True)
    raw.mkdir(parents=True,exist_ok=True)
    plan=scene(d,include_insert=True)
    pieces,groups=meshes(folder,d,include_insert=True)
    objects={}
    views={}
    def store(key,mesh,color):
        objects[key]=color
        mesh.export(scratch/(key+".stl"))
    def view(label,keys,camera=eye,w=1500,h=1090,pad=1.1):
        offsets=keys if isinstance(keys,dict) else dict.fromkeys(keys,[0,0,0])
        views[label]=dict(offsets=offsets,eye=camera,width=w,height=h,pad=pad)
    for k,part in pieces.items():
        store(k,part,plan[k][-1])
        role=HARDWARE.get(groups[k],groups[k])
        if "part_"+role not in views:
            pos=[.65,-1,.67]
            if role in ("short","long","insert","pivot"):pos=[1,-.48,.54]
            if role in ("gate","wheel","cap","drive","carrier"):pos=eye
            view("part_"+role,[k],pos,520,390)
    active=[k for k,g in groups.items() if g not in TABLE]
    view("assembled",active,w=1820,h=1350)
    view("grid_detail",active,[0,-1,.005],1800,1280,1.055)
    frame=[k for k,g in groups.items() if g in ("saddle","near","far","side_screws","side_nuts")]
    view("base_top",frame,[0,-.005,1],1610,1100,1.05)
    view("base_bottom",frame,[0,-.005,-1],1610,1100,1.05)
    # Cut through the centre of each flat bearing seat and leave the example bolts intact.
    window=tm.creation.box([90,32,60]).apply_translation([-16,16,12])
    store("seat_profile",tm.boolean.intersection([pieces["saddle"],window],engine="manifold"),"teal")
    for row in ("web","v"):
        screw=fastener(("hex",6,20)).copy()
        screw.apply_transform(tm.transformations.rotation_matrix(3.141592653589793,[1,0,0]))
        screw.apply_translation([d[f"down_{row}_x"],0,d[f"down_{row}_seat"]])
        store("example_"+row,screw,"metal")
    view("base_seats",["seat_profile","example_web","example_v"],[.1,-1,.24],1550,940,1.07)
    view("printed",[k for k in active if k in parts and k in printed_keys(d)])
    view("book_cover",active,w=1720,h=1100)
    view("retainer",{k:plan[k][3] for k in plan},[-.49,-1,.77],1900,1440)
    store("post",workpiece(d,"tube",d["display_tube"],width=126),"tube")
    view("tube",active+["post"],[.53,-1,.57],1840,1330)
    for kind,v in [("desk",d["display_board"]),("open",0)]:
        placed,_=meshes(folder,d,kind=kind,size=v)
        keys=[]
        for k,part in placed.items():
            store(kind+k,part,plan[k][-1])
            keys.append(kind+k)
        if kind=="desk":
            store("board",workpiece(d,kind,v,length=78,width=108),"oak")
            keys.append("board")
        view(kind,keys,[-.48,-1,.4],1740,1250)
    cut=[]
    box=tm.creation.box([100,65,70]).apply_translation([-68,32.5,32])
    for k in active:
        role=groups[k]
        if role in ("saddle","gate","carrier","wheel","cap"):
            strip=tm.boolean.intersection([pieces[k],box],engine="manifold")
            store("cut_"+k,strip,plan[k][-1])
            cut.append("cut_"+k)
        if role in ("drive","jam","carrier_nut"):
            cut.append(k)
    view("drive",cut,[-.18,-1,.23],1640,892)
    view("carrier_detail",{"carrier":[0,0,0],"carrier_nut_0":[0,0,20]},[-.96,-.49,.73],1160,930)
    beam={"front","back","ties","tie_nuts","shoe","padpin","pad_nut","carrier","carrier_nut"}
    view("beam_detail",{k:[0,plan[k][3][1]*.72,0] for k,g in groups.items() if g in beam},
         [-.56,-1,.65],1450,950)
    view("keeper_detail",{k:([0,0,-43] if g=="gate" else [-24,0,0] if g=="long" else [0,0,0])
        for k,g in groups.items() if g in ("near","far","saddle","gate","long","jam","drive","gate_nuts","cap","wheel","short")},
        [-1,-.48,-.38],1450,950)
    # Section through the main pivot. Leave the screw and near nut whole.
    window=tm.creation.box([36,d["depth"]+20,19]).apply_translation([d["pivot_x"],0,d["pivot_z"]-9.5])
    pins=["pivot_0","pivot_nut_0"]
    for k in ("front","back","near","far"):
        store("section_"+k,tm.boolean.intersection([pieces[k],window],engine="manifold"),plan[k][-1])
        pins.append("section_"+k)
    view("pin_detail",pins,[1,-.22,2.4],1520,906)
    # Reveal the shorter shoe pin and both inward-facing bosses at their true spacing.
    x,_,z=pieces["padpin_0"].bounds.mean(axis=0)
    window=tm.creation.box([19,d["depth"],12]).apply_translation([x,0,z-6])
    pins=["padpin_0","pad_nut_0"]
    for k in ("front","back","shoe"):
        store("pad_cut_"+k,tm.boolean.intersection([pieces[k],window],engine="manifold"),plan[k][-1])
        pins.append("pad_cut_"+k)
    view("shoe_section",pins,[1,-.19,2.6],1480,952)
    under={"saddle":[0,0,0],"near":[0,-17,0],"far":[0,17,0]}
    for k,g in groups.items():
        if g=="side_screws":under[k]=[0,plan[k][3][1]*.73,0]
        if g=="side_nuts":under[k]=[0,0,-14]
    view("cheek_detail",under,[-.7,-1,-1.2],1600,1150)
    # Cut just below the bolt centre line, looking up from the nut entrances.
    section=tm.creation.box([d["nose"]-d["rear"]+28,d["depth"]+10,6]).apply_translation(
        [(d["nose"]+d["rear"])/2-5,0,d["base_z"]+3])
    seated=[k for k,g in groups.items() if g in ("side_screws","side_nuts")]
    for key in ("near","far","saddle"):
        store("seat_"+key,tm.boolean.intersection([pieces[key],section],engine="manifold"),plan[key][-1])
        seated.append("seat_"+key)
    view("cheek_section",seated,[.08,-.26,-1.3],1600,1130)
    bed=[]
    for spec in d["pieces"]:
        k=spec["role"]
        part=tm.load_mesh(folder/f"3dpr_{k}.stl")
        store("bed_"+k,part.apply_translation([spec["x"],spec["y"],0]),MATERIAL[spec["slot"]])
        bed.append("bed_"+k)
    view("3dpr",bed,[.04,-.38,1.6],1450,1350)
    steps=copy.deepcopy(d["guide_recipe"]["steps"])
    seen=set()
    total=Counter()
    for i,step in enumerate(steps,1):
        loose=Counter()
        for role in step["add"]:
            added={k for k,g in groups.items() if g==role}
            if not added or added.intersection(seen):raise ValueError(role)
            seen.update(added)
            loose[HARDWARE.get(role,role)]+=len(added)
        positions={}
        for k,g in groups.items():
            if k not in seen:continue
            shift=list(step["offsets"].get(g,[0,0,0]))
            if i<7 and g in ("near","far","row_nuts","upright_nuts","pivot_nut"):
                shift[1]+=42 if pieces[k].centroid[1]>0 else -42
            if i==1 and g in ("row_nuts","upright_nuts"):
                shift[1]+=-14 if pieces[k].centroid[1]>0 else 14
            if i==2 and g in ("tower_nuts","gate_nuts"):
                shift[1]+=12 if pieces[k].centroid[1]>0 else -12
            if i==3 and g in ("carrier","carrier_nut"):
                shift[2]+=17
            if i==7 and g=="side_screws":
                shift[1]=plan[k][3][1]*.44
            if 8<=i<=10 and g in ("cap","wheel","wheel_nuts","drive","short","jam"):
                shift[0]-=80
            if i==10 and k=="jam_1":shift[0]+=5
            positions[k]=shift
        total.update(loose)
        key=f"step_{i:02}"
        step.update(number=i,key=key,loose_parts=dict(loose),instances=list(positions),positions_mm=positions)
        camera=step.get("eye",eye)
        if i==2:camera=[-.37,-1,-.78]
        if i==8:camera=[.46,-1,1.12]
        if i==11:camera=[-1,-.55,-.35]
        if i==12:positions={**positions,"post":[0,0,0]}
        view(key,positions,camera,1120,920)
    if seen!=set(pieces) or total!=Counter({k:p["quantity"] for k,p in parts.items()}):
        raise ValueError(f"Unreconciled BOM {total}")
    if not kwargs.get("reuse_renders"):
        config=dict(output=str(raw),assets=objects,views=views,samples=samples,soft_edges=True,save_views=["assembled"])
        render_scene(config,scratch)
    for key in VIEWS:
        with Image.open(raw/(key+".png")) as src:
            im=Image.new("RGB",src.size,"#F7F6F2")
            im.paste(src,mask=src.getchannel("A"))
            im.save(folder/(key+".png"))
    shutil.copyfile(raw/"assembled.blend",folder/"assembled.blend")
    return steps


def printed_keys(d):
    return {piece["role"] for piece in d["pieces"]}


def sheet(folder,d,**kwargs):
    font=lambda name,size:ImageFont.truetype(name+".ttf",size)
    ink="#142d32"
    teal="#006c73"
    im=Image.new("RGB",(2170,2417),"white")
    pen=ImageDraw.Draw(im)
    pen.text((65,38),"OOBB fancy clamp",font=font("segoeuib",62),fill=ink)
    pen.text((68,126),"Version 1     /     Swing jaw with a reversible M6 drive",font=font("segoeui",33),fill=teal)
    pen.text((2100,64),f'{d["nose"]-d["rear"]+d["cover_thickness"]+d["cover_land"]} × {d["depth"]} mm frame',anchor="rt",fill=ink,font=font("segoeuib",36))
    pen.text((2100,126),"Teal frame    ·    Black drive    ·    Steel hardware",anchor="rt",fill=ink,font=font("segoeui",27))
    tiles=[("assembled","Swing jaw","Joined beam on a captive M6 pin"),("tube","Round stock",f'Ø{d["display_tube"]} mm tube in the bare V'),
           ("desk","Table edge",f'{d["display_board"]} mm board on the insert'),("cheek_detail","Side fixings","Four M3 nuts slide up from below"),
           ("base_top","Downward mounts","Two rows of three plain M6 holes"),
           ("base_seats","Flat bolt seats","Section through two optional hex bolts"),
           ("beam_detail",f'{d["beam_width"]} mm beam',"Two M3 × 25 screws join the halves"),("keeper_detail","Bottom-entry keeper","Slide up with the notch facing the screw"),
           ("grid_detail","Side mounting","Solid below the centre of the V"),("drive","Drive section","Closing force bears on the solid saddle"),
           ("retainer","Exploded assembly","Frame, drive and moving jaw"),
           ("3dpr","Print layout",f'{len(d["pieces"])} pieces on one plate')]
    for n,(image,title,subtitle) in enumerate(tiles):
        x=65+n%3*685
        y=211+(n//3)*537
        crop(im,folder/image,x,y,662,409)
        pen.text((x,y+416),title,font=font("segoeuib",32),fill=ink)
        pen.text((x,y+461),subtitle,font=font("segoeui",26),fill=ink)
    pen.line((65,2331,2100,2331),fill="#abc2c4",width=2)
    pen.text((65,2347),"CAD prototype    ·    No physical load rating    ·    AI-generated illustrations",font=font("segoeui",26),fill=ink)
    im.save(folder/"contact_sheet.png")


def crop(im,path,x,y,w,h):
    with Image.open(path.with_suffix(".png")) as src:
        fitted=ImageOps.contain(src,(w,h),Image.Resampling.LANCZOS)
        im.paste("#F7F6F2",(x,y,x+w,y+h))
        im.paste(fitted,(x+(w-fitted.width)//2,y+(h-fitted.height)//2))
