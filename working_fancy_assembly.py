"""One pose model for CAD previews, fit checks, exploded drawings and instruction renders."""
from pathlib import Path
from functools import lru_cache
import itertools
import math as m
import json

import numpy as np
import trimesh as tm
from working_fancy import layout, MIRRORED_ON_BED, TURN_OVER_ON_BED

MATERIAL = {1:"black",2:"teal",3:"yellow"}
TABLE = {"wedge","wedge_screw","wedge_nut"}
HARDWARE = dict(jam="m6", wedge_screw="long", carrier_nut="m6", pad_nut="m6",base_nuts="m6",long="insert",
                wedge_nut="m3", wheel_nuts="m3", gate_nuts="m3", pivot_nut="m6",
                tie_nuts="m3",ties="insert",padpin="shoe_pin",side_screws="insert",side_nuts="m3",
                row_nuts="m3",upright_nuts="m3",tower_nuts="m6")
SIDE = np.array([[1.,0,0],[0,0,-1],[0,1,0]])
DRIVE = np.array([[0.,0,1],[1,0,0],[0,1,0]])
REVERSE = DRIVE @ np.diag([1.,-1,-1])
I = np.eye(3)


def rot(a):
    c,s = m.cos(a),m.sin(a)
    return np.array([[c,-s,0],[s,c,0],[0,0,1.]])


def tube_height(d,r):
    lip=d["half_v"]
    rise=m.sqrt(2)*r if r<=lip*m.sqrt(2) else lip+m.sqrt(r*r-lip*lip)
    return d["apex"]+rise


def pose(d, kind, size):
    px,pz,L = d["pivot_x"],d["pivot_z"],d["arm_length"]
    apex,pad = d["apex"],d["shoe_drop"]
    r = size/2
    z = tube_height(d,r)
    h = m.hypot(px,z-pz)
    if kind == "tube":
        a = m.atan2(z-pz,-px)+m.acos((L*L+h*h-(r+pad)**2)/(2*L*h))
    elif kind == "desk":
        a = m.asin((size+apex+d["half_v"]+pad-pz)/L)
    else:
        a = m.radians(d["jaw_stop"])
    x = px+L*m.cos(a)
    angle = -m.asin(x/(r+pad)) if kind=="tube" else 0.
    b = a-m.radians(d["slot_angle"])
    nut = px+(pz-d["axis"])*m.tan(b)
    return a,angle,x,pz+L*m.sin(a),nut


def matrix(R, xyz):
    mat = np.eye(4)
    mat[:3,:3]=R
    mat[:3,3]=xyz
    return mat


def jaw_from_bed(d,role):
    """Local section coordinates used in the stiffness comparison."""
    _,dx,dy=layout(d)[role]
    return matrix(np.diag([-1,1,1]) if role in MIRRORED_ON_BED else I,[dx,dy,0])


def scene(d, kind="tube", size=None, **kwargs):
    include_insert = kwargs.get("include_insert", kind=="desk")
    size = size if size is not None else d["display_tube"]
    a,t,x,z,nut=pose(d,kind,size)
    px,pz,h=d["pivot_x"],d["pivot_z"],d["axis"]
    end,front=d["rear"],d["rear"]-d["cover_thickness"]
    rim=front-d["wheel_standoff"]-d["wheel_depth"]
    head=rim+d["wheel_head"]
    outside=d["depth"]/2
    inner=outside-d["cheek"]
    track=inner-.5
    arm_gap=track-d["shoe_lug_front"]
    far_gap=track-d["shoe_lug_back"]
    lengths=d["hardware_lengths"]
    positions={}
    origins=layout(d)
    slots={p["role"]:p["slot"] for p in d["pieces"]}
    def add(key, group, R, xyz, shape, shift):
        positions[key]=(group,matrix(R,xyz),shape,shift,MATERIAL.get(slots.get(key),"metal"))
    def part(key,R,xyz,shift,angle=0.):
        orientation=R@rot(angle)
        dx,dy=origins.get(key,(None,0,0))[1:]
        centre=np.array(xyz)+orientation@[dx,dy,0]
        if key in MIRRORED_ON_BED:
            orientation=orientation@np.diag([-1,1,1])
        if key in TURN_OVER_ON_BED:
            centre+=orientation@[0,0,d["cheek"]]
            orientation=orientation@np.diag([1,-1,-1])
        if not np.isclose(np.linalg.det(orientation),1):
            raise ValueError(f"{key} would require reflecting a printed part")
        add(key,key,orientation,centre,None,shift)
    def metal(group,number,R,xyz,shape,shift,turn=0):
        key=f"{group}_{number}"
        add(key,group,R@rot(m.radians(turn)),xyz,shape,shift)
    part("saddle",I,[0,inner,0],[0,0,0])
    part("gate",REVERSE,[end,0,h],[0,0,-48])
    part("wheel",DRIVE,[rim,0,h],[-52,0,0])
    part("cap",REVERSE,[rim,0,h],[-68,0,0])
    part("shoe",SIDE,[x,(far_gap-arm_gap+d["shoe_width"])/2,z],[6,0,24],t)
    part("carrier",SIDE,[nut,d["barrel_span"]/2,h],[0,0,8])
    if include_insert:
        part("wedge",SIDE,[0,d["insert_width"]/2,0],[22,0,14])
        metal("wedge_nut",0,I,[d["insert_x"],d["insert_y"],d["insert_nut_z"]],("nut",3,2.5),[40,0,0])
        seat=d["apex"]+d["half_v"]-d["insert_recess"]
        metal("wedge_screw",0,np.diag([1,-1,-1]),[d["insert_x"],d["insert_y"],seat],("csk",3,lengths["long"]),[22,0,32])
    for side in (-1,1):
        face=SIDE@np.diag([1,1,-side])
        part("near" if side<0 else "far",face,[0,side*inner,0],[0,side*45,0])
        arm_face=SIDE@np.diag([1,1,side])
        part("front" if side<0 else "back",arm_face,[px,side*track,pz],[0,side*24,8],a)
        metal("wheel_nuts",side,DRIVE,[rim+d["wheel_depth"]-d["wheel_nut_seat"],side*d["wheel_screw_x"],h],("nut",3,2.5),[-43,0,0],90)
        metal("short",side,DRIVE,[rim-d["cover"]+.45,side*d["wheel_screw_x"],h],("csk",3,lengths["short"]),[-83,0,0])
        metal("long",side,DRIVE,[front+.45,side*d["cover_spacing"],h],("csk",3,lengths["insert"]),[-48,0,-48])
        metal("gate_nuts",side,DRIVE,[d["cover_nut_x"]-1.25,side*d["cover_spacing"],h],("nut",3,2.5),[0,side*20,0])
        metal("upright_nuts",side,face,[d["upright_x"],side*(inner+d["small_nut_depth"]-2.5),h],
              ("nut",3,2.5),[0,side*29,0])
        for i,u in enumerate(d["row_mounts"]):
            metal("row_nuts",f"{side}_{i}",face,[u,side*(inner+d["small_nut_depth"]-2.5),d["base_z"]],
                  ("nut",3,2.5),[0,side*29,0])
        for s in (-1,1):
            metal("tower_nuts",f"{side}_{s}",face,[d["upright_x"],side*(inner-d["pivot_nut_depth"]),h+s*d["pitch"]/2],
                  ("nut",6,5),[0,side*20,0])
    for row,level in (("web",d["web"]),("v",d["apex"])):
        for i in (-1,0,1):
            metal("base_nuts",f"{row}_{i}",I,[d[f"down_{row}_x"],i*d["pitch"],level-d["nut_depth"]],("nut",6,5),[0,0,25])
    metal("carrier_nut",0,DRIVE,[nut+d["barrel_nut_start"]+.2,0,h],("nut",6,5),[0,0,25],30)
    metal("drive",0,DRIVE,[head,0,h],("hex",6,d["drive_length"]),[-52,0,0])
    for i in range(2):
        thick=d["jam_nut_thickness"]
        metal("jam",i,DRIVE,[end+d["drive_seat"]/2+(i-1)*thick,0,h],("nut",6,thick),[-22+6*i,0,0],20*i)
    forward=SIDE@np.diag([1,-1,-1])
    for side in (-1,1):
        toward_centre=SIDE if side>0 else forward
        for i,u in enumerate(d["cheek_bores"]):
            key=f"{side}_{i}"
            metal("side_screws",key,toward_centre,[u,side*(outside-.45),d["base_z"]],
                  ("csk",3,lengths["insert"]),[0,side*74,0])
            metal("side_nuts",key,toward_centre,[u,side*(inner-d["side_nut_inset"]),d["base_z"]],
                  ("nut",3,2.5),[0,0,-18],30)
    metal("pivot",0,forward,[px,-outside,pz],("hex",6,lengths["pivot"]),[0,-86,0])
    metal("pivot_nut",0,SIDE,[px,-inner-d["pivot_nut_depth"]+5,pz],("nut",6,5),[0,-36,0],30)
    metal("padpin",0,forward,[x,-track,z],("hex",6,lengths["shoe_pin"]),[6,-55,24])
    metal("pad_nut",0,SIDE@rot(a),[x,-arm_gap-d["shoe_counter"]+5,z],("nut",6,5),[6,-15,24])
    for i in range(2):
        u=d["beam_x"]+(i+.5)*d["pitch"]
        v=d["beam_z"]
        tx=px+u*m.cos(a)-v*m.sin(a)
        tz=pz+v*m.cos(a)+u*m.sin(a)
        half=d["beam_width"]/2
        metal("ties",i,forward,[tx,-half+d["tie_sink"]+.50,tz],("csk",3,lengths["insert"]),[0,-56,8])
        metal("tie_nuts",i,SIDE@rot(a),[tx,half-d["tie_nut_seat"]+2.5,tz],("nut",3,2.5),[0,44,8])
    return positions


@lru_cache(None)
def fastener(spec):
    style,diam,length=spec
    r=diam/2
    flats=10 if diam==6 else 5.5
    if style in ("nut","lock"):
        shape=tm.creation.cylinder(flats/m.sqrt(3),length,sections=6)
        bore=tm.creation.cylinder(r+.05,length+2,sections=48)
        return tm.boolean.difference([shape,bore],engine="manifold").apply_translation([0,0,length/2])
    if style=="hex":
        head=tm.creation.cylinder(10/m.sqrt(3),4,sections=6).apply_translation([0,0,-2])
        shaft=tm.creation.cylinder(r,length,sections=48).apply_translation([0,0,length/2])
        return tm.boolean.union([shaft,head],engine="manifold")
    outline=np.array([[0,0],[3,0],[1.5,1.5],[1.5,length],[0,length],[0,0]])
    screw=tm.creation.revolve(outline,sections=48)
    socket=tm.creation.cylinder(2/m.sqrt(3),2,sections=6).apply_translation([0,0,.2])
    return tm.boolean.difference([screw,socket],engine="manifold")


def meshes(folder,d,**kwargs):
    kind=kwargs.get("kind","tube")
    size=kwargs.get("size",d["display_tube"])
    explode=kwargs.get("explode",0)
    insert=kwargs.get("include_insert",kind=="desk")
    loaded=kwargs.get("loaded",{})
    result={}
    groups={}
    for key,(group,T,shape,offset,color) in scene(d,kind,size,include_insert=insert).items():
        if shape:
            model=fastener(shape)
        elif key in loaded:
            model=loaded[key]
        else:
            model=tm.load_mesh(folder/f"3dpr_{key}.stl")
        T[:3,3]+=np.array(offset)*explode
        result[key]=model.copy().apply_transform(T)
        groups[key]=group
    return result,groups


def workpiece(d,kind,size,**kwargs):
    width=kwargs.get("width",98)
    if kind=="tube":
        pipe=tm.creation.annulus(size/2-2,size/2,width,sections=160)
        pipe.apply_transform(matrix(SIDE,[0,0,tube_height(d,size/2)]))
        return pipe
    length=kwargs.get("length",90)
    return tm.creation.box([length,width,size]).apply_translation(
        [length/2-d["table_depth"],0,d["apex"]+d["half_v"]+size/2])


def overlaps(parts, **kwargs):
    tol=kwargs.get("tol",.001)
    import manifold3d as mf
    shapes={}
    bounds={k:o.bounds for k,o in parts.items()}
    issues={}
    for a,b in itertools.combinations(parts,2):
        if np.any(np.minimum(bounds[a][1],bounds[b][1])-np.maximum(bounds[a][0],bounds[b][0])<1e-5):
            continue
        for k in (a,b):
            if k not in shapes:
                model=parts[k]
                shapes[k]=mf.Manifold(mf.Mesh(np.array(model.vertices,dtype=np.float32),np.array(model.faces,dtype=np.uint32)))
                if shapes[k].status()!=mf.Error.NoError:
                    raise ValueError(k)
        volume=(shapes[a]^shapes[b]).volume()
        if volume>tol:
            issues[a+" / "+b]=round(volume,5)
    return issues

