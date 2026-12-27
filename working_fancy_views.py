"""Build offline OpenSCAD assembly previews using the exact production transforms."""
import json
import numpy as np
from working_fancy_assembly import scene, TABLE, pose

def steel(shape):
    style,diam,h=shape
    r=diam/2
    af=10 if diam==6 else 5.5
    if style in ("nut","lock"):
        return f"difference(){{ cylinder(h={h},r={af}/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h={h+2},r={r+.05}); }}"
    if style=="hex":
        return f"union(){{translate([0,0,-4]) cylinder(h=4,r=10/sqrt(3),$fn=6); cylinder(h={h},r=3);}}"
    return f"difference(){{ union(){{cylinder(h=1.5,r1=3,r2=1.5);cylinder(h={h},r=1.5);}} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}}"


def main(folder,d,**kwargs):
    samples=kwargs.get("samples",120)
    tube=d["tube_range"]
    desk=d["desk_range"]
    scenes=[]
    for kind,limits in (("tube",tube),("desk",desk),("open",[0,0])):
        for size in np.arange(limits[0],limits[1]+.1,.5):
            scenes.append(scene(d,kind,size,include_insert=True))
    count=int((tube[1]-tube[0])*2)+1
    fixed_count=len(scenes)
    start=np.degrees(pose(d,"tube",tube[0])[0])
    for angle in np.linspace(start,d["jaw_stop"],samples+1):
        scenes.append(scene({**d,"jaw_stop":float(angle)},"open",0,include_insert=True))
    travel=[round(s["carrier"][1][0,3]-scenes[0]["carrier"][1][0,3],6) for s in scenes]
    code=f"""// Non-printable assembly. Use 3dpr.scad for the bed.
mode = "tube"; // [tube,desk,open]
diameter = {d['display_tube']}; // [{tube[0]}:0.5:{tube[1]}]
thickness = {d['display_board']}; // [{desk[0]}:0.5:{desk[1]}]
separation = 0; // [0:0.05:1]
show_stock = false;
show_steel = true;
/* [Hidden] */
$fn=64;
moving = !is_undef(animate_jaw) && animate_jaw;
inspect = !is_undef(check_interference) && check_interference;
n=moving?{fixed_count}+round({samples}*(1-cos(360*$t))/2):mode=="tube"?round(2*(diameter-{tube[0]})):mode=="desk"?{count}+round(2*(thickness-{desk[0]})):{fixed_count-1};
travel={json.dumps(travel)};
module spin() {{
    translate([0,0,{d['axis']}]) rotate([-360*travel[n],0,0]) translate([0,0,{-d['axis']}]) children();
}}
lip={d['half_v']};
rise=diameter/2<=lip*sqrt(2)?diameter/sqrt(2):lip+sqrt(pow(diameter/2,2)-lip*lip);
if(!moving && show_stock && mode=="tube") color("#859095") translate([0,0,{d['apex']}+rise]) rotate([90,0,0]) difference(){{
    cylinder(r=diameter/2,h=120,center=true); cylinder(r=diameter/2-2,h=122,center=true);
}}
if(!moving && show_stock && mode=="desk") color("#D7A26A") translate([{-d['table_depth']},-55,{d['apex']+d['half_v']}]) cube([86,110,thickness]);
"""
    for item in d["pieces"]:
        role=item["role"]
        body=(folder/("3dpr_"+role+".scad")).read_text(encoding="utf8")
        code+=f"module use_{role}() {{\n{body}\n}}\n"
    code+='module assembly_group(select="all") {\n'
    for k,(group,_,shape,shift,mat) in scenes[0].items():
        stages=[s[k][1].round(7).tolist() for s in scenes]
        position=json.dumps(stages[0]) if all(v==stages[0] for v in stages) else f"({json.dumps(stages)})[n]"
        tone={"metal":"#ADB5BD","black":"#121212","teal":"#00B1B7"}[mat]
        draw=steel(shape) if shape else f"use_{k}();"
        group_name="frame"
        if group in ("drive","wheel","wheel_nuts","short","jam","cap"):group_name="drive"
        if group in ("carrier","carrier_nut"):group_name="barrel"
        if group in ("front","back","shoe","padpin","pad_nut","ties","tie_nuts"):group_name="arms"
        code+=f'if(select=="all" || select=="{group_name}") '
        if group in TABLE:code+='if(!moving && (mode=="desk" || separation>0)) '
        if shape:code+='if(show_steel) '
        if group_name=="drive":code+='spin() '
        code+=f'color("{tone}") translate({shift}*separation) multmatrix({position}) {draw}\n'
    code+='''}
if(inspect) {
    %assembly_group();
    names=["frame","arms","barrel","drive"];
    for(i=[0:2], j=[i+1:3]) color("red") intersection(){
        assembly_group(names[i]);
        assembly_group(names[j]);
    }
} else assembly_group();
'''
    (folder/"assembly.scad").write_text(code,encoding="utf8")
    (folder/"exploded.scad").write_text(code.replace("separation = 0;","separation = 1;"),encoding="utf8")
    for filename,test in (("animated.scad","false"),("interference_test.scad","true")):
        (folder/filename).write_text(f"""// Keep assembly.scad alongside this file. Animate with 240 steps.
// Red volumes in the interference preview show overlaps between motion groups.
animate_jaw = true;
check_interference = {test};
include <assembly.scad>
""",encoding="utf8")

