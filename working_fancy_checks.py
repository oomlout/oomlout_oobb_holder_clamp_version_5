"""Check clearances using production meshes. Compare experimental arm profiles with a plane-stress model."""
import csv
import hashlib
import json
import math as m
from pathlib import Path
import subprocess
import numpy as np
import trimesh as tm
from working_fancy_assembly import SIDE, tube_height, jaw_from_bed, matrix, meshes, pose, scene, workpiece, overlaps
from working_fancy import ROOT


def arm_case(mesh,d,**kwargs):
    """Plane stress in a section through the pin shank. One arm carries half the shoe load."""
    import shapely as sh
    from scipy.spatial import Delaunay
    from scipy.sparse import coo_matrix
    from scipy.sparse.linalg import spsolve
    pitch=kwargs.get("pitch",.85)
    E=kwargs.get("modulus",d["screen_modulus_mpa"])
    nu=kwargs.get("poisson",d["screen_poisson"])
    t=d["arm_thickness"]
    # Sample between the shoulder of the beam screw and the inner shoe nut.
    section=mesh.section([0,0,1],[0,0,min(t-.15,d["shoe_lug_front"]-d["shoe_counter"]-1)])
    rings=[p[:,:2] for p in section.discrete]
    poly=sh.build_area(sh.MultiLineString(rings)).simplify(.025)
    if poly.geom_type!="Polygon" or len(poly.interiors)!=8:
        raise ValueError("Expected three M6 holes, two ties, pivot, shoe and drive slot")
    border=sh.get_coordinates(sh.segmentize(poly,pitch))
    lo,bt,hi,tp=poly.bounds
    grid=np.mgrid[lo:hi:pitch,bt:tp:pitch].reshape(2,-1).T
    xy=np.unique(np.round(np.vstack([border,grid[sh.contains_xy(poly.buffer(-.42*pitch),*grid.T)]]),6),axis=0)
    tri=Delaunay(xy).simplices
    tri=tri[sh.contains_xy(poly,*xy[tri].mean(axis=1).T)]
    coords=xy[tri]
    dx=coords[:,1,:]-coords[:,0,:]
    dy=coords[:,2,:]-coords[:,0,:]
    area=(dx[:,0]*dy[:,1]-dx[:,1]*dy[:,0])/2
    useful=area>1e-8
    tri,coords,area=tri[useful],coords[useful],area[useful]
    assert abs(area.sum()/poly.area-1)<.003 and len(np.unique(tri))==len(xy)
    # Constant strain triangle with two displacement components per vertex.
    diff=np.roll(coords,-1,axis=1)-np.roll(coords,1,axis=1)
    B=np.zeros((len(tri),3,6))
    B[:,0,::2]=B[:,2,1::2]=diff[:,:,1]
    B[:,1,1::2]=B[:,2,::2]=-diff[:,:,0]
    B/=2*area[:,None,None]
    D=E/(1-nu**2)*np.array([[1,nu,0],[nu,1,0],[0,0,(1-nu)/2]])
    ke=(B.transpose(0,2,1)@D@B)*(t*area[:,None,None])
    ix=(tri[:,:,None]*2+[0,1]).reshape(-1,6)
    K=coo_matrix((ke.ravel(),(np.repeat(ix,6,axis=1).ravel(),np.tile(ix,6).ravel())),shape=(2*len(xy),)*2).tocsr()
    pivot=np.linalg.norm(xy,axis=1)<d["bore_r"]+.12
    shoe=np.linalg.norm(xy-[d["arm_length"],0],axis=1)<d["bore_r"]+.12
    b=m.radians(d["slot_angle"])
    tangent=np.array([m.cos(b),-m.sin(b)])
    along=np.array([-m.sin(b),-m.cos(b)])
    contact=(abs(xy@tangent+d["slot_radius"])<.11)&(xy@along>d["slot_start"]-.3)&(xy@along<d["slot_end"]+.3)
    assert pivot.sum()>=6 and shoe.sum()>=6 and contact.sum()>=3
    k=np.nonzero(contact)[0]
    support=np.array([2*k,2*k+1]).T
    spring=coo_matrix((np.tile((np.outer(tangent,tangent)*E*t*1e4).ravel(),len(k)),
        (np.repeat(support,2,axis=1).ravel(),np.tile(support,2).ravel())),shape=K.shape).tocsr()
    free=np.repeat(~pivot,2)
    force=np.zeros_like(xy)
    force[shoe,1]=d["load_case_n"]/2/shoe.sum()
    u=np.zeros(K.shape[0])
    u[free]=spsolve((K+spring)[free][:,free],force.ravel()[free])
    sx,sy,sxy=(D@np.einsum("ijk,ik->ij",B,u[ix]).T)
    vm=np.sqrt(sx*sx-sx*sy+sy*sy+3*sxy*sxy)
    order=np.argsort(vm)
    p95=vm[order][np.searchsorted(np.cumsum(area[order]),area.sum()*.95)]
    return dict(mesh_pitch_mm=pitch,triangles=len(tri),shoe_motion_mm=round(u[1::2][shoe].mean(),5),
                area_p95_von_mises_mpa=round(p95,3),slot_wall_mm=round(d["tail_radius"]-d["slot_radius"],3))


def study(folder,d):
    work=ROOT/"build"/folder.name/"trials"
    work.mkdir(parents=True,exist_ok=True)
    results={}
    for case in d["variants"]:
        if case["name"]=="reinforced":
            case=dict(name=case["name"],**{k:d[k] for k in ("arm_thickness","web","tail_radius")})
        variant={**d,**case}
        path=work/(case["name"]+".scad")
        code=(folder/"3dpr_front.scad").read_text(encoding="utf8")
        for key,value in case.items():
            if key!="name":
                code=code.replace(f"{key} = {d[key]};",f"{key} = {value};")
        path.write_text(code,encoding="utf8")
        subprocess.run(["openscad","--backend","Manifold","--export-format","binstl","-o",str(path.with_suffix(".stl")),str(path)],check=True)
        mesh=tm.load_mesh(path.with_suffix(".stl"))
        mesh.apply_transform(jaw_from_bed(variant,"front"))
        assert mesh.is_volume and abs(mesh.extents[2]-(d["depth"]/2-d["cheek"]-.5))<.001
        results[case["name"]]=dict(dimensions=case,
            floor_clearance_mm=round(d["pivot_z"]-d["slot_end"]-variant["tail_radius"]-variant["web"],3),
            comparison=[arm_case(mesh,variant,pitch=p) for p in [1,.65]])
    return results


def base_pins(d,**kwargs):
    radius=kwargs.get("gauge_radius",3.1)
    pin=tm.creation.cylinder(radius,d["depth"]+4,sections=64)
    return {f"base_pin_{x}":pin.copy().apply_transform(matrix(SIDE,[x,0,d["base_z"]]))
            for x in d["free_bores"]}


def down_pins(d,**kwargs):
    """A nominal shank from below stops just inside the top surface."""
    radius=kwargs.get("gauge_radius",3)
    reach=kwargs.get("below_base",10)
    gauges={}
    pitch=d["pitch"]
    for row,level in (("web",d["web"]),("v",d["apex"])):
        x=d[f"down_{row}_x"]
        for y in (-pitch,0,pitch):
            height=level+reach-.25
            pin=tm.creation.cylinder(radius,height,sections=48)
            gauges[f"down_{x}_{y}"]=pin.apply_translation([x,y,height/2-reach])
    return gauges


def check_base_nuts(parts,d,**kwargs):
    step=kwargs.get("step",.5)
    for key,nut in parts.items():
        if not key.startswith("base_nuts_"):continue
        level=d["web"] if "_web_" in key else d["apex"]
        if nut.bounds[1,2]>level:raise ValueError(("Proud nut",key))
        for dz in np.arange(0,d["half_v"]+d["nut_depth"]+4,step):
            if overlaps(dict(nut=nut.copy().apply_translation([0,0,dz]),host=parts["saddle"])):
                raise ValueError(("Obstructed top entry",key,dz))
        twist=tm.transformations.rotation_matrix(m.pi/6,[0,0,1],nut.bounds.mean(axis=0))
        for bad in (nut.copy().apply_transform(twist),nut.copy().apply_translation([0,0,-.1])):
            if not overlaps(dict(nut=bad,host=parts["saddle"])):
                raise ValueError(("Check nut retention",key))


def check_motion(folder,d,loaded,**kwargs):
    samples=kwargs.get("samples",120)
    start=m.degrees(pose(d,"tube",d["tube_range"][0])[0])
    # Sweep the entire empty stroke with the shoe level, including the space
    # above the largest tube. Check the slotted joint against its pitch line.
    pins={**base_pins(d),**down_pins(d)}
    rows=[]
    for angle in np.linspace(start,d["jaw_stop"],samples+1):
        case={**d,"jaw_stop":float(angle)}
        parts,_=meshes(folder,case,kind="open",size=0,loaded=loaded)
        issues=overlaps({**parts,**pins})
        if issues:raise ValueError((angle,issues))
        journal=parts["carrier"].bounds.mean(axis=0)
        slot=m.radians(angle-d["slot_angle"])
        delta=journal[[0,2]]-[d["pivot_x"],d["pivot_z"]]
        distance=delta@[m.sin(slot),-m.cos(slot)]
        offset=delta@[m.cos(slot),m.sin(slot)]
        if abs(offset)>.001 or not d["slot_start"]<=distance<=d["slot_end"]:
            raise ValueError((angle,offset,distance))
        rows.append([round(angle,5),round(journal[0],5),round(distance,5),0])
    with (folder/"motion.csv").open("w",newline="") as f:
        out=csv.writer(f)
        out.writerow(["jaw_deg","barrel_x_mm","slot_position_mm","clashes"])
        out.writerows(rows)
    # Sweep the jam nuts' outer corners at all rotations and at both axial stops.
    sweep=tm.creation.cylinder(10/m.sqrt(3)+.1,d["drive_seat"]-.01,sections=128)
    sweep.apply_transform(tm.transformations.rotation_matrix(m.pi/2,[0,1,0]))
    sweep.apply_translation([d["rear"]+d["drive_seat"]/2,0,d["axis"]])
    if overlaps(dict(sweep=sweep,saddle=parts["saddle"],gate=parts["gate"])):
        raise ValueError("Insufficient room for the rotating jam nuts")
    return len(rows)


def check_cheeks(parts,groups,d,**kwargs):
    step=kwargs.get("step",.5)
    saddle=parts["saddle"]
    centre=d["depth"]/2-d["cheek"]
    measured=[]
    for name,role in groups.items():
        if role!="side_nuts":
            continue
        nut=parts[name]
        screw=parts[name.replace("side_nuts","side_screws")]
        host=parts["near" if nut.centroid[1]<0 else "far"]
        # A true across-flats insertion must clear from below, while the same
        # nut turned corner-first must be blocked in both the mouth and seat.
        twist=tm.transformations.rotation_matrix(m.pi/6,[0,1,0],nut.bounds.mean(axis=0))
        turned=nut.copy().apply_transform(twist)
        for drop in np.arange(0,d["base_z"]+4,step):
            probe=nut.copy().apply_translation([0,0,-drop])
            if overlaps(dict(probe=probe,saddle=saddle)):
                raise ValueError((name,"bottom entry obstructed",drop))
        for drop in (0,d["base_z"]*.7):
            probe=turned.copy().apply_translation([0,0,-drop])
            if not overlaps(dict(probe=probe,saddle=saddle)):
                raise ValueError((name,"nut can spin",drop))
        # Test against the real blind bore and countersink, including the
        # same-side head recess, without relying on a nominal thread length.
        y=np.abs(screw.bounds[:,1])
        beyond=np.abs(nut.bounds[:,1]).min()-y.min()
        bottom=d["side_bore_depth"]-(centre-y.min())
        sink=d["depth"]/2-y.max()
        if min(beyond,bottom)<1 or sink<0 or overlaps(dict(cheek=host,screw=screw,saddle=saddle)):
            raise ValueError((name,"check thread, seat and tip",beyond,bottom,sink))
        measured.append((beyond,bottom,sink))
    if len(measured)!=2*len(d["cheek_bores"]):
        raise ValueError("Missing side fixing")
    beyond,bottom,sink=np.min(measured,axis=0)
    return dict(count=len(measured),slot_width_mm=d["small_flats"],entry_step_mm=step,
                anti_rotation_test_deg=30,thread_past_nut_mm=round(beyond,3),
                tip_clearance_mm=round(bottom,3),head_recess_mm=round(sink,3))


def check_grid(parts,d,**kwargs):
    radius=kwargs.get("gauge_radius",3.1)
    screws=[shape[2] for _,_,shape,_,_ in scene(d,include_insert=True).values()
            if shape and shape[:2]==("csk",3)]
    if max(screws)>25:
        raise ValueError("Use M3 countersunk screws of 25 mm or shorter")
    pitch=d["pitch"]
    m6=d["free_bores"]
    if sorted(m6+[d["down_v_x"],d["down_web_x"]])!=[d["upright_x"]+i*pitch for i in range(d["width"])]:
        raise ValueError("Irregular cheek pitch")
    for screw in d["cheek_bores"]:
        if not np.isclose(min(abs(x-screw) for x in m6),pitch/2):
            raise ValueError("Side screws must fall between M6 centres")
    angle=pose(d,"tube",d["display_tube"])[0]
    def beam_point(index):
        u,v=d["beam_x"]+pitch*index,d["beam_z"]
        return (d["pivot_x"]+u*m.cos(angle)-v*m.sin(angle),
                d["pivot_z"]+u*m.sin(angle)+v*m.cos(angle))
    # Measure the assembled width from actual outside faces, independent of hole depth.
    widths=[]
    for key in ("front","back"):
        local=parts[key].copy().apply_translation([-d["pivot_x"],0,-d["pivot_z"]])
        local.apply_transform(tm.transformations.rotation_matrix(angle,[0,1,0]))
        beam=local.vertices[local.vertices[:,2]>=d["beam_z"]-d["beam_round"]+.001]
        foot=local.vertices[local.vertices[:,2]<0]
        widths.append([np.max(np.abs(beam[:,1])),np.max(np.abs(foot[:,1]))])
    beam_width,fork_width=np.array(widths).sum(axis=0)
    if not np.allclose(widths,[d["beam_width"]/2,d["depth"]/2-d["cheek"]-.5],atol=.001):
        raise ValueError(("Check arm taper",widths))
    engagement=[]
    for i in range(2):
        centre=parts[f"ties_{i}"].bounds.mean(axis=0)[[0,2]]
        if not np.allclose(centre,beam_point(i+.5),atol=.001):
            raise ValueError("Check beam tie spacing")
        beyond=parts[f"ties_{i}"].bounds[1,1]-parts[f"tie_nuts_{i}"].bounds[1,1]
        engagement.append(round(float(beyond),3))
        if beyond<1:
            raise ValueError("Tie screw fails to engage nut fully")
    def probe(x,z,r,length,y=0,hosts=parts):
        gauge=tm.creation.cylinder(r,length,sections=64)
        gauge.apply_transform(tm.transformations.rotation_matrix(m.pi/2,[1,0,0]))
        gauge.apply_translation([x,y,z])
        for key,part in hosts.items():
            if overlaps(dict(host=part,gauge=gauge)):
                raise ValueError(("Grid interference",key,x,y,z,r))
    ux=d["upright_x"]
    h=d["axis"]
    base=d["base_z"]
    top=d["upright_top"]
    large=np.arange(base,top+.01,pitch)
    small=np.arange(base+pitch/2,top+.01,pitch)
    if ux!=m6[0] or h not in small:
        raise ValueError("Rear column must align with the first M6 station and drive")
    axes=[(u,base) for u in m6]+[beam_point(i) for i in range(3)]
    axes.extend((ux,z) for z in large if z!=base and abs(z-h)>pitch/2)
    for x,z in axes:
        probe(x,z,radius,d["depth"]+4)
    minor=[(s*pitch/2,base) for s in (-1,1)]
    minor.extend((ux,z) for z in small if z!=h)
    for x,z in minor:
        probe(x,z,1.55,d["depth"]+4)
    # Independent nut-backed seats flank the pressure screw on both sides.
    middle=d["row_mounts"]
    for side in (-1,1):
        depth=d["cheek"]-.25
        y=side*(d["depth"]-depth)/2
        probe(ux,h,1.5,depth,y)
        for x in middle:
            probe(x,base,1.5,depth,y)
    # These two holes intentionally intersect the jam-nut envelope. Test the bare frame.
    frame={key:parts[key] for key in ("near","saddle","far")}
    for sign in (-1,1):
        probe(ux,h+sign*pitch/2,radius,d["depth"]+4,hosts=frame)
        probe(ux,h+sign*pitch/2,3,d["depth"]+4,
              hosts={k:v for k,v in parts.items() if not k.startswith("jam_")})
    downward=down_pins(d)
    check_base_nuts(parts,d)
    issues=overlaps({**parts,**downward})
    if issues:raise ValueError(("Check base threads",issues))
    return dict(through_axes=len(axes),gauge_diameter_mm=2*radius,
                beam_width_mm=round(float(beam_width),3),fork_width_mm=round(float(fork_width),3),
                tie_past_nut_mm=engagement,downward_axes=len(downward),
                nut_recess_mm=round(d["nut_depth"]-5,3),shared_drive_axes=2,
                base_through_mm=m6,base_height_mm=base,
                m3_through_axes=len(minor),m3_gauge_diameter_mm=3.1,
                upright_m6_mm=large.tolist(),upright_m3_mm=small.tolist(),
                row_m3_each_side=len(middle),row_m3_test_depth_mm=d["cheek"]-.25,
                upright_m6_test_depth_mm=d["depth"]/2-d["drive_radius"]-1,
                half_pitch_mm=pitch/2,countersunk_m3_mm=sorted(screws))


def check_joints(folder,d,**kwargs):
    step=kwargs.get("step",.5)
    parts,groups=meshes(folder,d)
    # Remove just the two keeper screws. The locked drive is already in the barrel.
    hosts={k:v for k,v in parts.items() if groups[k] not in ("long","gate")
           and v.bounds[0,0] < d["rear"]+.01}
    travel_z=d["axis"]+d["cover_height"]/2+2
    for drop in np.arange(0,travel_z+step,step):
        keeper=parts["gate"].copy().apply_translation([0,0,-drop])
        issues=overlaps({**hosts,"keeper":keeper})
        if issues:raise ValueError(("keeper entry",drop,issues))
    stop=parts["gate"].copy().apply_translation([0,0,d["slot_slack"]+.4])
    for cheek in ("near","far"):
        if not overlaps(dict(gate=stop,cheek=parts[cheek])):
            raise ValueError("Missing keeper stop")
    for key,group in groups.items():
        if group not in ("gate_nuts","tower_nuts","upright_nuts","row_nuts"):continue
        side=np.sign(parts[key].centroid[1])
        inside=group in ("upright_nuts","row_nuts")
        host=("near" if side<0 else "far") if inside else "saddle"
        direction=-side if inside else side
        for offset in np.arange(0,12,step):
            nut=parts[key].copy().apply_translation([0,direction*offset,0])
            if overlaps(dict(host=parts[host],nut=nut)):raise ValueError(("Mount nut entry",key,offset))
        if group=="gate_nuts":
            centre=parts[key].bounds.mean(axis=0)
            turned=parts[key].copy().apply_transform(tm.transformations.rotation_matrix(m.pi/6,[1,0,0],centre))
            if not overlaps(dict(host=parts[host],nut=turned)):raise ValueError("Keeper nut turns")
    for key,host,sign in (("pivot_nut_0","near",1),("pad_nut_0","front",1),
                          ("tie_nuts_0","back",1),("tie_nuts_1","back",1)):
        for offset in np.arange(0,max(16,d["tie_nut_seat"]+1),step):
            nut=parts[key].copy().apply_translation([0,sign*offset,0])
            if overlaps(dict(nut=nut,host=parts[host])):raise ValueError((key,offset))
    seats={}
    for key,nut,outer,front,rear,hosts in (
            ("pivot_0","pivot_nut_0",d["depth"]/2,d["cheek"],d["cheek"],("near","front","back","far")),
            ("padpin_0","pad_nut_0",d["beam_width"]/2,d["shoe_lug_front"],d["shoe_lug_back"],("front","shoe","back"))):
        tip=parts[key].bounds[1,1]
        seat=min(tip,outer)-(outer-rear)
        if not (seat>3 and parts[nut].bounds[1,1]<=front-outer):
            raise ValueError(f"Check {key} engagement and near nut")
        # Check both exits independently of the chosen bolt length.
        x,_,z=parts[key].bounds.mean(axis=0)
        gauge=tm.creation.cylinder(radius=3.25,sections=64,
            segment=[[x,-outer-1,z],[x,outer+1,z]])
        for host in hosts:
            if overlaps(dict(gauge=gauge,host=parts[host])):
                raise ValueError(f"Blocked {key} through hole in {host}")
        seats[key]=dict(engagement_mm=round(seat,3),tip_from_outer_face_mm=round(tip-outer,3))
    # On closing, the barrel travels towards the wheel. Its reaction pushes
    # the screw in +X, towards the solid annular seat inside the saddle.
    if pose(d,"tube",min(d["tube_range"]))[-1]>=pose(d,"open",0)[-1]:
        raise ValueError("Check drive direction")
    closing_face=d["rear"]+d["drive_seat"]
    web=d["tower_end"]-closing_face
    if web<5:raise ValueError("Thin screw thrust wall")
    for key,target,side in (("jam_1","saddle",1),("jam_0","gate",-1)):
        travel=(d["drive_seat"]-2*d["jam_nut_thickness"])/2
        for delta in (-.05,.05):
            nut=parts[key].copy().apply_translation([(travel+delta)*side,0,0])
            if bool(overlaps(dict(nut=nut,stop=parts[target])))!=(delta>0):
                raise ValueError(("Check thrust face",key))
    return dict(pin_seats=seats,side_fixings=check_cheeks(parts,groups,d,step=step),grid=check_grid(parts,d),
                keeper_entry="bottom",keeper_test_travel_mm=travel_z,keeper_step_mm=step,closing_stop="saddle",
                opening_stop="gate",solid_thrust_wall_mm=round(web,3))


def main(folder,d,**kwargs):
    loaded={r["role"]:tm.load_mesh(folder/("3dpr_"+r["role"]+".stl")) for r in d["pieces"]}
    pins={**base_pins(d),**down_pins(d)}
    all_rows=[]
    for kind,limits in (("tube",d["tube_range"]),("desk",d["desk_range"]),("open",[0,0])):
        for size in np.arange(limits[0],limits[1]+.1,.5):
            a,t,x,z,c=pose(d,kind,size)
            body,groups=meshes(folder,d,kind=kind,size=size,loaded=loaded)
            if size:
                body["work"]=workpiece(d,kind,size)
                if abs(x)+d["shoe_half"]>min(d["nose"],d["table_depth"]) and kind=="desk":raise ValueError("Pad misses table")
            issues=overlaps({**body,**pins})
            if issues:raise ValueError((kind,size,issues))
            radius=m.hypot(d["pivot_x"]-c,d["pivot_z"]-d["axis"])
            if not d["slot_start"]<=radius<=d["slot_end"]:raise ValueError("Pin at slot end")
            all_rows.append([kind,size,*[round(v,4) for v in [m.degrees(a),m.degrees(t),x,z,c,radius]],0])
    with (folder/"fit.csv").open("w",newline="") as f:
        out=csv.writer(f)
        out.writerow(["mode","size_mm","jaw_deg","pad_deg","shoe_x","shoe_z","carrier_x","slot_radius","clashes"])
        out.writerows(all_rows)
    # Slide the thickest board into the open jaw with the insert installed.
    board=d["desk_range"][-1]
    jaws,_=meshes(folder,d,kind="open",size=0,loaded=loaded,include_insert=True)
    stock=workpiece(d,"desk",board)
    for dx in np.arange(0,d["table_depth"]+d["nose"]+1,.5):
        test=stock.copy().apply_translation([dx,0,1])
        issues=overlaps({k:jaws[k] for k in ["near","saddle","shoe","front","far","back","wedge"]}|{"board":test})
        if issues:raise ValueError(("board entry",dx,issues))
    # Sample entry over the rim and down the V using the largest tube.
    size=d["tube_range"][-1]
    pipe=workpiece(d,"tube",size)
    r=size/2
    lip=d["half_v"]
    for u in np.arange(0,lip+r+1,.5):
        h=lip+r if u>=lip else lip+m.sqrt(r*r-(lip-u)**2) if u>lip-r/m.sqrt(2) else u+m.sqrt(2)*r
        entry=pipe.copy().apply_translation([u,0,h+d["apex"]-tube_height(d,r)])
        issues=overlaps({k:body[k] for k in ["near","saddle","shoe","front","far","back"]}|{"tube":entry})
        if issues:raise ValueError(issues)
    # A nut must pass its mouth and the parallel escape without spinning.
    for name,host,vec in [("carrier_nut_0","carrier",[0,0,1]),
                          ("wedge_nut_0","saddle",[1,0,0])]:
        for offset in range(1,32):
            trial=jaws[name].copy().apply_translation(np.array(vec)*offset)
            if overlaps({"nut":trial,"host":jaws[host]}):raise ValueError((name,offset))
    tip,head=jaws["wedge_screw_0"].bounds[:,2]
    if head>=d["apex"]+d["half_v"] or tip>d["insert_nut_z"]-1:
        raise ValueError("Check insert screw recess and nut engagement")
    if d["nut_flats"]>=20/m.sqrt(3) or d["small_flats"]>=11/m.sqrt(3):
        raise ValueError("Nut can turn across corners")
    jam_endplay=(d["drive_seat"]-2*d["jam_nut_thickness"])/2
    tip=d["rear"]-d["cover_thickness"]-d["wheel_standoff"]-d["wheel_depth"]+d["wheel_head"]+d["drive_length"]
    margin=tip-jam_endplay-(c+d["barrel_nut_start"]+d["nut_depth"])
    if margin<1 or tip+jam_endplay>=-d["land_rear"]:
        raise ValueError(("Drive reach",margin,tip+jam_endplay))
    assert 0<jam_endplay<d["wheel_standoff"] and d["drive_radius"]>10/m.sqrt(3) and margin>0
    motion=check_motion(folder,d,loaded,**kwargs)
    trials=study(folder,d)
    report=dict(cases=len(all_rows),motion_samples=motion,threshold_mm3=.001,entry_tube_mm=size,
        entry_board_mm=board,board_entry_gap_mm=1,hardware_clashes=0,
        joints=check_joints(folder,d),
        layout_sha256=hashlib.sha256((folder/"3dpr.stl").read_bytes()).hexdigest(),
        axial_play_each_end_mm=round(jam_endplay,3),minimum_thread_beyond_nut_mm=round(margin,3),
        trial_load_N=d["load_case_n"],modulus_mpa=d["screen_modulus_mpa"],poisson=d["screen_poisson"],
        models=trials,limitations="Linear elastic 2D section. No print anisotropy, creep, interface or capacity prediction. No physical load test.")
    (folder/"engineering.json").write_text(json.dumps(report,indent=2)+"\n")
    print(json.dumps(report,indent=2))
    return report
