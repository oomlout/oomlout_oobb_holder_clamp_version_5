// Non-printable assembly. Use 3dpr.scad for the bed.
mode = "tube"; // [tube,desk,open]
diameter = 50; // [25:0.5:54]
thickness = 50; // [18:0.5:50]
separation = 1; // [0:0.05:1]
show_stock = false;
show_steel = true;
/* [Hidden] */
$fn=64;
moving = !is_undef(animate_jaw) && animate_jaw;
inspect = !is_undef(check_interference) && check_interference;
n=moving?125+round(120*(1-cos(360*$t))/2):mode=="tube"?round(2*(diameter-25)):mode=="desk"?59+round(2*(thickness-18)):124;
travel=[0.0, 0.277111, 0.552175, 0.825267, 1.096463, 1.365833, 1.63345, 1.899383, 2.163702, 2.426474, 2.687767, 2.947648, 3.206182, 3.463433, 3.719466, 3.974345, 4.228132, 4.48089, 4.732681, 4.983567, 5.233608, 5.482867, 5.731403, 5.979277, 6.226549, 6.473279, 6.719528, 6.965354, 7.210819, 7.455981, 7.700902, 7.94564, 8.190256, 8.43481, 8.679363, 8.923975, 9.168708, 9.413622, 9.65878, 9.904243, 10.150075, 10.396337, 10.643094, 10.890409, 11.138348, 11.386976, 11.636358, 11.886562, 12.137654, 12.389704, 12.642781, 12.896955, 13.152298, 13.408881, 13.666778, 13.926063, 14.186813, 14.449105, 14.713017, 4.848749, 5.019075, 5.189009, 5.3586, 5.527895, 5.696943, 5.865791, 6.034488, 6.203083, 6.371624, 6.540161, 6.708743, 6.877422, 7.046248, 7.215273, 7.38455, 7.554133, 7.724076, 7.894436, 8.065269, 8.236634, 8.408591, 8.581203, 8.754532, 8.928644, 9.103608, 9.279492, 9.456371, 9.634318, 9.813414, 9.993738, 10.175376, 10.358418, 10.542956, 10.729087, 10.916914, 11.106545, 11.298093, 11.491677, 11.687424, 11.885469, 12.085952, 12.289026, 12.494852, 12.7036, 12.915456, 13.130616, 13.349291, 13.571711, 13.798119, 14.028784, 14.263992, 14.504059, 14.749326, 15.000167, 15.256995, 15.520261, 15.790466, 16.068163, 16.353972, 16.648582, 16.952771, 17.267415, 17.593512, 17.932198, 18.760836, 0.0, 0.185111, 0.368555, 0.550379, 0.73063, 0.909354, 1.086595, 1.262396, 1.436799, 1.609845, 1.781574, 1.952024, 2.121235, 2.289243, 2.456084, 2.621793, 2.786406, 2.949957, 3.112477, 3.274001, 3.434559, 3.594183, 3.752902, 3.910748, 4.06775, 4.223935, 4.379333, 4.533971, 4.687876, 4.841075, 4.993595, 5.145461, 5.296699, 5.447334, 5.597391, 5.746894, 5.895867, 6.044334, 6.192318, 6.339843, 6.486931, 6.633606, 6.779889, 6.925802, 7.071368, 7.216608, 7.361544, 7.506196, 7.650588, 7.794738, 7.938669, 8.082401, 8.225955, 8.369351, 8.51261, 8.655752, 8.798797, 8.941767, 9.08468, 9.227558, 9.37042, 9.513287, 9.656178, 9.799115, 9.942117, 10.085204, 10.228398, 10.371717, 10.515183, 10.658816, 10.802637, 10.946666, 11.090925, 11.235434, 11.380214, 11.525287, 11.670674, 11.816397, 11.962477, 12.108937, 12.255799, 12.403085, 12.550819, 12.699022, 12.847719, 12.996932, 13.146687, 13.297006, 13.447916, 13.599439, 13.751603, 13.904431, 14.057952, 14.212191, 14.367174, 14.522931, 14.679488, 14.836874, 14.995118, 15.15425, 15.314299, 15.475297, 15.637275, 15.800265, 15.9643, 16.129412, 16.295638, 16.463011, 16.631567, 16.801343, 16.972376, 17.144706, 17.318371, 17.493411, 17.669869, 17.847786, 18.027206, 18.208175, 18.390738, 18.574942, 18.760836];
module spin() {
    translate([0,0,30]) rotate([-360*travel[n],0,0]) translate([0,0,-30]) children();
}
if(!moving && show_stock && mode=="tube") color("#859095") translate([0,0,15+diameter/sqrt(2)]) rotate([90,0,0]) difference(){
    cylinder(r=diameter/2,h=120,center=true); cylinder(r=diameter/2-2,h=122,center=true);
}
if(!moving && show_stock && mode=="desk") color("#D7A26A") translate([-22,-55,35.5]) cube([86,110,thickness]);
module use_near() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([47.75,-29.75,0]) frame_side(true);

}
module use_far() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([47.75,-29.75,0]) frame_side(false);

}
module use_saddle() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([30.0,23.5,0]) rotate([90,0,0]) fixed_saddle();

}
module use_wheel() {
$fn = 48;

color("#121212") difference() {
	union() {
		cylinder(h = 10, r = 16);
		translate(v = [0, 0, 10.0]) {
			cylinder(h = 2.2, r = 7.0);
		}
		translate(v = [0, 0, 12.2]) {
			cylinder(h = 0.8, r = 6.0);
		}
	}
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.4]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.7]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						linear_extrude(height = 4.4) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.4]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.7]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.4]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.7]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-10.5, 0, 5.5]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 4.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [10.5, 0, 5.5]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 4.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 4.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 4.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.950677339730047, 1.255345531645519, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [15.557918726362825, 3.7351258216944863, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [14.782072520180588, 6.1229349178414365, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [13.642242629665477, 8.35997703545518, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [12.166495449600495, 10.391168773282939, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [10.39116877328294, 12.166495449600493, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [8.359977035455183, 13.642242629665475, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [6.122934917841437, 14.782072520180588, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [3.7351258216944876, 15.557918726362825, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [1.25534553164552, 15.950677339730047, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-1.255345531645518, 15.950677339730047, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-3.7351258216944854, 15.557918726362827, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-6.122934917841436, 14.782072520180588, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-8.35997703545518, 13.642242629665477, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-10.391168773282937, 12.166495449600495, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-12.166495449600495, 10.39116877328294, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-13.642242629665475, 8.359977035455183, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-14.782072520180588, 6.122934917841438, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-15.557918726362825, 3.7351258216944885, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-15.950677339730047, 1.255345531645521, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-15.95067733973005, -1.25534553164551, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-15.557918726362827, -3.7351258216944845, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-14.78207252018059, -6.122934917841435, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-13.642242629665473, -8.359977035455186, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-12.166495449600502, -10.391168773282931, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-10.391168773282946, -12.16649544960049, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-8.359977035455177, -13.642242629665478, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-6.122934917841432, -14.78207252018059, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-3.735125821694496, -15.557918726362823, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-1.255345531645529, -15.950677339730047, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [1.2553455316455233, -15.950677339730047, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [3.7351258216944907, -15.557918726362825, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [6.122934917841427, -14.782072520180591, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [8.359977035455174, -13.64224262966548, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [10.391168773282942, -12.166495449600493, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [12.166495449600497, -10.391168773282935, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [13.64224262966547, -8.359977035455191, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [14.782072520180584, -6.122934917841446, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [15.557918726362827, -3.735125821694483, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [15.950677339730047, -1.255345531645516, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		cylinder(h = 13, r = 3.25);
		translate(v = [-10.5, 0, 0]) {
			cylinder(h = 10, r = 1.8);
		}
		translate(v = [10.5, 0, 0]) {
			cylinder(h = 10, r = 1.8);
		}
	}
}

}
module use_cap() {
$fn = 48;

module oobb_rounded_rectangle_edges(size, radius, radius_top, radius_bottom) {
      rt=radius_top; rb=radius_bottom; depth=size[2]; n=16;
      lower=rb==0 ? [[radius,0]] :
        [for(i=[0:n]) let(a=-90+90*i/n) [radius-rb+rb*cos(a),rb+rb*sin(a)]];
      upper=rt==0 ? [[radius,depth]] :
        [for(i=[0:n]) let(a=90*i/n) [radius-rt+rt*cos(a),depth-rt+rt*sin(a)]];
      hull() for(x=[-size[0]/2+radius,size[0]/2-radius])
        for(y=[-size[1]/2+radius,size[1]/2-radius])
          translate([x,y,0]) rotate_extrude()
            polygon(concat([[0,0]],lower,upper,[[0,depth]]));
    }

color("#121212") difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 16, radius_bottom = 0, radius_top = 1.5, size = [32, 32, 3]);
					}
					union();
				}
			}
		}
	}
	union() {
		translate(v = [-10.5, 0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [10.5, 0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -1.9]) {
							cylinder(h = 1.9, r1 = 1.8, r2 = 3.6);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.950677339730047, 1.255345531645519, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [15.557918726362825, 3.7351258216944863, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [14.782072520180588, 6.1229349178414365, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [13.642242629665477, 8.35997703545518, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [12.166495449600495, 10.391168773282939, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [10.39116877328294, 12.166495449600493, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [8.359977035455183, 13.642242629665475, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [6.122934917841437, 14.782072520180588, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [3.7351258216944876, 15.557918726362825, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [1.25534553164552, 15.950677339730047, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-1.255345531645518, 15.950677339730047, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-3.7351258216944854, 15.557918726362827, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-6.122934917841436, 14.782072520180588, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-8.35997703545518, 13.642242629665477, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-10.391168773282937, 12.166495449600495, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-12.166495449600495, 10.39116877328294, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-13.642242629665475, 8.359977035455183, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-14.782072520180588, 6.122934917841438, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-15.557918726362825, 3.7351258216944885, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-15.950677339730047, 1.255345531645521, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-15.95067733973005, -1.25534553164551, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-15.557918726362827, -3.7351258216944845, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-14.78207252018059, -6.122934917841435, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-13.642242629665473, -8.359977035455186, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-12.166495449600502, -10.391168773282931, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-10.391168773282946, -12.16649544960049, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-8.359977035455177, -13.642242629665478, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-6.122934917841432, -14.78207252018059, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-3.735125821694496, -15.557918726362823, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [-1.255345531645529, -15.950677339730047, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [1.2553455316455233, -15.950677339730047, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [3.7351258216944907, -15.557918726362825, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [6.122934917841427, -14.782072520180591, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [8.359977035455174, -13.64224262966548, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [10.391168773282942, -12.166495449600493, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [12.166495449600497, -10.391168773282935, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [13.64224262966547, -8.359977035455191, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [14.782072520180584, -6.122934917841446, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [15.557918726362827, -3.735125821694483, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [15.950677339730047, -1.255345531645516, 0]) {
			cylinder(h = 3, r = 0.9);
		}
	}
}

}
module use_front() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([-16,-11.5,0]) print_jaw(true);

}
module use_back() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([-16,-11.5,0]) print_jaw(false);

}
module use_gate() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([0,0,0]) retainer();

}
module use_carrier() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([0,0,0]) barrel();

}
module use_shoe() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([0,0,0]) shoe();

}
module use_wedge() {
// Dimensions in millimetres. Generated from the part definition.
apex = 15;
arm_length = 55;
arm_rib = 14;
arm_thickness = 14;
axis = 30;
barrel_centre = 17.2;
barrel_nut_start = -2.7;
barrel_pin = 7;
barrel_radius = 10;
barrel_span = 45.6;
base_z = 7.5;
beam_round = 7;
beam_width = 35;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 31;
cheek_shoulder = -35.5;
cheek_step = 17.5;
cheek_top = 58;
corner = 7;
cover = 3;
cover_height = 24;
cover_land = 4;
cover_nut_x = -70.5;
cover_spacing = 19.5;
cover_thickness = 6;
cover_width = 64;
depth = 74;
display_board = 50;
display_tube = 50;
down_head_r = 6.2;
down_v_seat = 12.5;
down_v_x = 0;
down_web_seat = 10.9;
down_web_x = -45;
drive_length = 75;
drive_radius = 7.3;
drive_seat = 12.6;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -45, -30, -15, 15];
half_v = 20.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 23;
load_case_n = 50;
m3_r = 1.7;
nose = 22;
nut_depth = 5.55;
nut_flats = 10.5;
pad_home = 6.5;
pad_sink = 9.6;
pin_clearance = 1.8;
pitch = 15;
pivot_home = 11.5;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -82;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_boss = 2.5;
shoe_counter = 3;
shoe_drop = 7;
shoe_half = 9;
shoe_width = 12.3;
shoulder_depth = 0.8;
shoulder_diameter = 12;
side_bore_depth = 13.25;
side_nut_depth = 3;
side_nut_inset = 7.2;
slot_angle = 29;
slot_end = 20;
slot_radius = 7.3;
slot_slack = 0.25;
slot_start = 16.4;
small_flats = 5.8;
small_nut_depth = 3;
table_depth = 22;
tail_radius = 11.7;
tie_nut_seat = 8.5;
tie_sink = 5;
tip_angle = 55;
tip_flat = 5.3;
tip_r = 6.2;
tower_end = -63;
tower_height = 42.5;
upright_m6_depth = 8;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
v_floor = 19.25;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 1.8;
width = 7;
// Local XY is the load plane. Rotate the beam and saddle into their print orientations.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    // A flat bridge at the roof of a horizontal hex, with no support down the tap.
    assert(overhang);
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
}
module countersink(x,y,h){
    bore([x,y],m3_r,h);
    translate([x,y,h-1.8]) cylinder(h=1.85,r1=m3_r,r2=m3_r+1.85);
}
module fillet(r=2){offset(r=r) offset(delta=-r) children();}
module slab(h,roll=edge) {
    // Leave the inner mating face flat. Round the exposed edge in small steps.
    linear_extrude(h-roll) children();
    for(i=[0:11]) translate([0,0,h-roll+roll*i/12-.01])
        linear_extrude(roll/12+.01) offset(delta=roll*(sqrt(1-pow((i+.5)/12,2))-1)) children();
}
keeper_front=rear-cover_thickness-cover_land;
track=mid-.5;
module upright(){
    hull(){
        translate([upright_x,upright_top]) circle(r=corner);
        translate([rear,axis+3]) square([tower_end-rear,tower_height-axis-3]);
    }
}
module upright_through(h) {
    for(z=[base_z+pitch:pitch:upright_top])
        if(abs(z-axis)>pitch/2) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(s=[-1,1]) bore([upright_x,axis+s*pitch/2],bore_r,cheek);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        translate([pivot_x,pivot_z,-eps]) if(front) {
            cylinder(r=bore_r,h=cheek+1);
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
        } else cylinder(r=bore_r,h=pivot_home+eps);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
        cylinder(h=upright_m6_depth+eps,r=bore_r);
        hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
    along_x(rear-1,axis,mid-cover_spacing,m3_r,tower_end-rear+2);
    translate([cover_nut_x-small_nut_depth/2,axis,mid-cover_spacing]){
        rotate([0,90,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
        translate([0,-small_flats/2,cover_spacing-mid-1])
            cube([small_nut_depth,small_flats,mid-cover_spacing+1]);
    }
}
module cheek_mount(u) {
    // Work inwards from one face. Parallel flats span X, entry is from -Y.
    translate([u,base_z,-eps]) cylinder(r=m3_r,h=side_bore_depth+eps);
    translate([u,base_z,side_nut_inset]){
        rotate([0,0,30]) hex_pocket(small_flats,side_nut_depth,overhang=true);
        translate([-small_flats/2,-base_z-eps,0])
            cube([small_flats,base_z+eps,side_nut_depth]);
    }
}
module fork_relief(angle) {
    // Outer faces follow the fork at its limiting angles. Preserve the
    // central thrust washer seat and the roofs above the bottom nut slots.
    reach=mid-(track-arm_thickness)+.35;
    u=pivot_x+slot_end*sin(angle-slot_angle);
    v=pivot_z-slot_end*cos(angle-slot_angle);
    for (z=[-eps,core-reach])
        translate([u,v,z]) cylinder(r=tail_radius+fork_clearance,h=reach+eps);
}
module down_bore(u,y,top){
    // A straight clearance hole with a level bearing face for a flat-bottomed head.
    // Stagger the facets so the transverse and vertical cutters share no tangent edges.
    translate([u,-1,mid-y]) rotate([-90,0,0]) rotate([0,0,180/$fn])
        cylinder(r=bore_r,h=top+1+eps);
    along_y(u,top,mid-y,down_head_r,seat-top+1);
}
module fixed_saddle() {
    difference(){
        linear_extrude(core) union(){
            fillet(v_edge) square_profile();
            upright();
            // Reinforce both inside corners below the sweep of the fork.
            translate([tower_end-.1,web-.1]) polygon([[0,0],[3,0],[0,3]]);
            translate([-land_rear+.1,web-.1]) polygon([[0,0],[-4,0],[0,6]]);
        }
        for(u=free_bores) bore([u,base_z],bore_r,core);
        for(y=[-pitch,0,pitch]){
            down_bore(down_web_x,y,down_web_seat);
            down_bore(down_v_x,y,down_v_seat);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        // Clearance behind the rear land for the end of the M6 drive.
        along_x(-land_rear-1,axis,mid,bore_r,5);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-2,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[v_floor-apex,v_floor],[apex-v_floor,v_floor],[-half_v,seat],
        [-land_rear,seat],[-land_rear,web],[tower_end,web],[tower_end,tower_height],[rear,tower_height]]);
}
module beam_profile() {
    hull() for(x=[beam_x,beam_x+2*pitch]) translate([x,beam_z]) circle(r=beam_round);
}
module recessed_screw(x,y,sink){
    bore([x,y],m3_r,track);
    translate([x,y,-eps]) cylinder(h=sink+eps,r=3.55);
    translate([x,y,sink-eps]) cylinder(h=1.85+eps,r1=3.55,r2=m3_r);
}
module tip_profile() {
    // The chord is parallel to a thick board near the top of the stroke.
    difference(){
        circle(r=tip_r);
        rotate(-tip_angle) translate([-2*tip_r,-tip_flat-2*tip_r]) square([4*tip_r,2*tip_r]);
    }
}
module jaw_web(inset) {
    // Both faces taper together to preserve the thickness of each arm.
    hi=beam_z-beam_round;
    lo=hi-inset;
    span=arm_length+slot_end+2*tail_radius;
    intersection(){
        linear_extrude(arm_thickness+inset) union(){
            beam_profile();
            rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
            hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
            hull(){
                translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
                translate([arm_length,0]) tip_profile();
            }
        }
        translate([-span,0,0]) rotate([90,0,90]) linear_extrude(2*span)
            polygon([[-span,0],[lo,0],[hi,inset],[span,inset],[span,arm_thickness+inset],
                     [hi,arm_thickness+inset],[lo,arm_thickness],[-span,arm_thickness]]);
    }
}
module jaw(front=true) {
    inset=track-beam_width/2;
    assert(inset>=0 && beam_width/2>=arm_thickness && beam_z-beam_round-inset>=tip_r);
    difference(){
        union(){
            jaw_web(inset);
            translate([0,0,inset]) linear_extrude(beam_width/2) beam_profile();
            translate([arm_length,0,arm_thickness-eps])
                linear_extrude(shoe_boss+eps) tip_profile();
        }
        bore([0,0],bore_r,arm_thickness);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,arm_thickness);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,inset+tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,inset-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        if(front) {
            recessed_screw(arm_length,0,pad_sink);
            translate([arm_length,0,arm_thickness+shoe_boss-shoe_counter])
                hex_pocket(small_flats,shoe_counter+eps,overhang=true);
        } else {
            translate([arm_length,0,arm_thickness+shoe_boss-pad_home]) cylinder(r=pin_clearance,h=pad_home+eps);
        }
    }
}
module print_jaw(front){
    translate([0,0,beam_z+beam_round]) rotate([-90,0,0]) jaw(front);
}
module barrel() {
    difference(){
        union(){
            cylinder(h=barrel_span,r=barrel_pin);
            ramp=barrel_radius-barrel_pin;
            translate([0,0,(barrel_span-barrel_centre)/2]){
                cylinder(h=ramp,r1=barrel_pin,r2=barrel_radius);
                translate([0,0,ramp]) cylinder(h=barrel_centre-2*ramp,r=barrel_radius);
                translate([0,0,barrel_centre-ramp]) cylinder(h=ramp,r1=barrel_radius,r2=barrel_pin);
            }
        }
        along_x(-barrel_radius-1,0,barrel_span/2,bore_r,2*barrel_radius+2);
        translate([barrel_nut_start,0,barrel_span/2]){
            rotate([0,90,0]) rotate([0,0,30]) hex_pocket(nut_flats,nut_depth,overhang=true);
            translate([0,0,-nut_flats/2]) cube([nut_depth,barrel_radius+1,nut_flats]);
        }
    }
}
module shoe(){
    difference(){
        linear_extrude(shoe_width) hull(){
            circle(r=5.25);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,v_floor+.45]) square([2*half_v,seat-v_floor-.45]);
        }
        along_y(insert_x,0,insert_width/2-insert_y,m3_r,seat+1);
        translate([insert_x,seat-insert_recess-1.85,insert_width/2-insert_y]) rotate([-90,0,0]){
            cylinder(h=1.85+eps,r1=m3_r,r2=m3_r+1.85+eps);
            translate([0,0,1.85]) cylinder(h=insert_recess+eps,r=m3_r+1.85);
        }
    }
}
module retainer(){
    difference(){
        slab(cover_thickness,1) fillet(2) square([cover_width,cover_height],center=true);
        bore([0,0],bore_r,cover_thickness);
        translate([-bore_r,-cover_height,-1]) cube([2*bore_r,cover_height,cover_thickness+2]);
        for(s=[-1,1]) countersink(s*cover_spacing,0,cover_thickness);
    }
}

translate([0,-25.25,0]) table_insert();

}
module assembly_group(select="all") {
if(select=="all" || select=="frame") color("#00B1B7") translate([0, 0, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -30.0], [0.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 0.0], [0.0, 0.0, 0.0, 1.0]]) use_saddle();
if(select=="all" || select=="frame") color("#121212") translate([0, 0, -48]*separation) multmatrix([[0.0, 0.0, -1.0, -82.0], [1.0, 0.0, 0.0, 0.0], [0.0, -1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_gate();
if(select=="all" || select=="drive") spin() color("#121212") translate([-52, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -102.8], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_wheel();
if(select=="all" || select=="drive") spin() color("#121212") translate([-68, 0, 0]*separation) multmatrix([[0.0, 0.0, -1.0, -102.8], [1.0, 0.0, 0.0, 0.0], [0.0, -1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_cap();
if(select=="all" || select=="arms") color("#121212") translate([6, 0, 24]*separation) multmatrix(([[[0.7453748, 0.6666456, 0.0, 12.9995896], [0.0, 0.0, -1.0, 6.15], [-0.6666456, 0.7453748, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[0.7531489, 0.6578501, 0.0, 12.9925388], [0.0, 0.0, -1.0, 6.15], [-0.6578501, 0.7531489, 0.0, 47.9059141], [0.0, 0.0, 0.0, 1.0]], [[0.7609324, 0.6488311, 0.0, 12.9766226], [0.0, 0.0, -1.0, 6.15], [-0.6488311, 0.7609324, 0.0, 48.603425], [0.0, 0.0, 0.0, 1.0]], [[0.7687167, 0.6395894, 0.0, 12.9516851], [0.0, 0.0, -1.0, 6.15], [-0.6395894, 0.7687167, 0.0, 49.3048435], [0.0, 0.0, 0.0, 1.0]], [[0.7764933, 0.6301256, 0.0, 12.917574], [0.0, 0.0, -1.0, 6.15], [-0.6301256, 0.7764933, 0.0, 50.0099949], [0.0, 0.0, 0.0, 1.0]], [[0.7842535, 0.6204405, 0.0, 12.8741405], [0.0, 0.0, -1.0, 6.15], [-0.6204405, 0.7842535, 0.0, 50.718697], [0.0, 0.0, 0.0, 1.0]], [[0.7919891, 0.6105352, 0.0, 12.82124], [0.0, 0.0, -1.0, 6.15], [-0.6105352, 0.7919891, 0.0, 51.4307608], [0.0, 0.0, 0.0, 1.0]], [[0.7996916, 0.6004109, 0.0, 12.7587325], [0.0, 0.0, -1.0, 6.15], [-0.6004109, 0.7996916, 0.0, 52.1459904], [0.0, 0.0, 0.0, 1.0]], [[0.8073529, 0.5900689, 0.0, 12.6864824], [0.0, 0.0, -1.0, 6.15], [-0.5900689, 0.8073529, 0.0, 52.8641831], [0.0, 0.0, 0.0, 1.0]], [[0.8149646, 0.5795108, 0.0, 12.6043594], [0.0, 0.0, -1.0, 6.15], [-0.5795108, 0.8149646, 0.0, 53.5851295], [0.0, 0.0, 0.0, 1.0]], [[0.8225187, 0.5687381, 0.0, 12.5122386], [0.0, 0.0, -1.0, 6.15], [-0.5687381, 0.8225187, 0.0, 54.308614], [0.0, 0.0, 0.0, 1.0]], [[0.8300071, 0.5577528, 0.0, 12.4100008], [0.0, 0.0, -1.0, 6.15], [-0.5577528, 0.8300071, 0.0, 55.0344145], [0.0, 0.0, 0.0, 1.0]], [[0.8374219, 0.546557, 0.0, 12.2975326], [0.0, 0.0, -1.0, 6.15], [-0.546557, 0.8374219, 0.0, 55.762303], [0.0, 0.0, 0.0, 1.0]], [[0.8447552, 0.5351528, 0.0, 12.1747272], [0.0, 0.0, -1.0, 6.15], [-0.5351528, 0.8447552, 0.0, 56.4920455], [0.0, 0.0, 0.0, 1.0]], [[0.8519994, 0.5235428, 0.0, 12.0414844], [0.0, 0.0, -1.0, 6.15], [-0.5235428, 0.8519994, 0.0, 57.2234026], [0.0, 0.0, 0.0, 1.0]], [[0.8591466, 0.5117295, 0.0, 11.8977108], [0.0, 0.0, -1.0, 6.15], [-0.5117295, 0.8591466, 0.0, 57.9561294], [0.0, 0.0, 0.0, 1.0]], [[0.8661895, 0.4997158, 0.0, 11.7433202], [0.0, 0.0, -1.0, 6.15], [-0.4997158, 0.8661895, 0.0, 58.6899759], [0.0, 0.0, 0.0, 1.0]], [[0.8731204, 0.4875046, 0.0, 11.5782339], [0.0, 0.0, -1.0, 6.15], [-0.4875046, 0.8731204, 0.0, 59.4246873], [0.0, 0.0, 0.0, 1.0]], [[0.8799322, 0.4750992, 0.0, 11.4023809], [0.0, 0.0, -1.0, 6.15], [-0.4750992, 0.8799322, 0.0, 60.1600043], [0.0, 0.0, 0.0, 1.0]], [[0.8866177, 0.462503, 0.0, 11.2156983], [0.0, 0.0, -1.0, 6.15], [-0.462503, 0.8866177, 0.0, 60.8956633], [0.0, 0.0, 0.0, 1.0]], [[0.8931698, 0.4497196, 0.0, 11.0181311], [0.0, 0.0, -1.0, 6.15], [-0.4497196, 0.8931698, 0.0, 61.6313968], [0.0, 0.0, 0.0, 1.0]], [[0.8995815, 0.4367529, 0.0, 10.8096331], [0.0, 0.0, -1.0, 6.15], [-0.4367529, 0.8995815, 0.0, 62.3669338], [0.0, 0.0, 0.0, 1.0]], [[0.9058462, 0.4236067, 0.0, 10.5901663], [0.0, 0.0, -1.0, 6.15], [-0.4236067, 0.9058462, 0.0, 63.102], [0.0, 0.0, 0.0, 1.0]], [[0.9119573, 0.4102852, 0.0, 10.359702], [0.0, 0.0, -1.0, 6.15], [-0.4102852, 0.9119573, 0.0, 63.8363182], [0.0, 0.0, 0.0, 1.0]], [[0.9179081, 0.3967929, 0.0, 10.11822], [0.0, 0.0, -1.0, 6.15], [-0.3967929, 0.9179081, 0.0, 64.5696086], [0.0, 0.0, 0.0, 1.0]], [[0.9236926, 0.3831344, 0.0, 9.8657095], [0.0, 0.0, -1.0, 6.15], [-0.3831344, 0.9236926, 0.0, 65.3015894], [0.0, 0.0, 0.0, 1.0]], [[0.9293046, 0.3693142, 0.0, 9.602169], [0.0, 0.0, -1.0, 6.15], [-0.3693142, 0.9293046, 0.0, 66.0319771], [0.0, 0.0, 0.0, 1.0]], [[0.9347381, 0.3553374, 0.0, 9.3276063], [0.0, 0.0, -1.0, 6.15], [-0.3553374, 0.9347381, 0.0, 66.7604866], [0.0, 0.0, 0.0, 1.0]], [[0.9399875, 0.341209, 0.0, 9.0420387], [0.0, 0.0, -1.0, 6.15], [-0.341209, 0.9399875, 0.0, 67.486832], [0.0, 0.0, 0.0, 1.0]], [[0.9450471, 0.3269343, 0.0, 8.7454931], [0.0, 0.0, -1.0, 6.15], [-0.3269343, 0.9450471, 0.0, 68.2107268], [0.0, 0.0, 0.0, 1.0]], [[0.9499116, 0.3125187, 0.0, 8.438006], [0.0, 0.0, -1.0, 6.15], [-0.3125187, 0.9499116, 0.0, 68.9318843], [0.0, 0.0, 0.0, 1.0]], [[0.9545759, 0.2979678, 0.0, 8.1196237], [0.0, 0.0, -1.0, 6.15], [-0.2979678, 0.9545759, 0.0, 69.6500181], [0.0, 0.0, 0.0, 1.0]], [[0.9590351, 0.2832873, 0.0, 7.790402], [0.0, 0.0, -1.0, 6.15], [-0.2832873, 0.9590351, 0.0, 70.3648427], [0.0, 0.0, 0.0, 1.0]], [[0.9632844, 0.2684831, 0.0, 7.4504064], [0.0, 0.0, -1.0, 6.15], [-0.2684831, 0.9632844, 0.0, 71.0760733], [0.0, 0.0, 0.0, 1.0]], [[0.9673194, 0.2535612, 0.0, 7.0997124], [0.0, 0.0, -1.0, 6.15], [-0.2535612, 0.9673194, 0.0, 71.7834268], [0.0, 0.0, 0.0, 1.0]], [[0.9711357, 0.2385276, 0.0, 6.7384046], [0.0, 0.0, -1.0, 6.15], [-0.2385276, 0.9711357, 0.0, 72.4866223], [0.0, 0.0, 0.0, 1.0]], [[0.9747294, 0.2233887, 0.0, 6.3665776], [0.0, 0.0, -1.0, 6.15], [-0.2233887, 0.9747294, 0.0, 73.1853808], [0.0, 0.0, 0.0, 1.0]], [[0.9780967, 0.2081508, 0.0, 5.9843353], [0.0, 0.0, -1.0, 6.15], [-0.2081508, 0.9780967, 0.0, 73.8794265], [0.0, 0.0, 0.0, 1.0]], [[0.9812341, 0.1928204, 0.0, 5.5917908], [0.0, 0.0, -1.0, 6.15], [-0.1928204, 0.9812341, 0.0, 74.5684865], [0.0, 0.0, 0.0, 1.0]], [[0.9841381, 0.177404, 0.0, 5.1890668], [0.0, 0.0, -1.0, 6.15], [-0.177404, 0.9841381, 0.0, 75.2522915], [0.0, 0.0, 0.0, 1.0]], [[0.9868058, 0.1619083, 0.0, 4.7762947], [0.0, 0.0, -1.0, 6.15], [-0.1619083, 0.9868058, 0.0, 75.9305765], [0.0, 0.0, 0.0, 1.0]], [[0.9892344, 0.14634, 0.0, 4.353615], [0.0, 0.0, -1.0, 6.15], [-0.14634, 0.9892344, 0.0, 76.6030805], [0.0, 0.0, 0.0, 1.0]], [[0.9914212, 0.1307059, 0.0, 3.921177], [0.0, 0.0, -1.0, 6.15], [-0.1307059, 0.9914212, 0.0, 77.2695475], [0.0, 0.0, 0.0, 1.0]], [[0.993364, 0.1150128, 0.0, 3.4791383], [0.0, 0.0, -1.0, 6.15], [-0.1150128, 0.993364, 0.0, 77.9297265], [0.0, 0.0, 0.0, 1.0]], [[0.9950608, 0.0992677, 0.0, 3.027665], [0.0, 0.0, -1.0, 6.15], [-0.0992677, 0.9950608, 0.0, 78.583372], [0.0, 0.0, 0.0, 1.0]], [[0.9965097, 0.0834774, 0.0, 2.5669311], [0.0, 0.0, -1.0, 6.15], [-0.0834774, 0.9965097, 0.0, 79.2302444], [0.0, 0.0, 0.0, 1.0]], [[0.9977092, 0.067649, 0.0, 2.0971185], [0.0, 0.0, -1.0, 6.15], [-0.067649, 0.9977092, 0.0, 79.8701102], [0.0, 0.0, 0.0, 1.0]], [[0.998658, 0.0517893, 0.0, 1.6184164], [0.0, 0.0, -1.0, 6.15], [-0.0517893, 0.998658, 0.0, 80.5027424], [0.0, 0.0, 0.0, 1.0]], [[0.9993552, 0.0359054, 0.0, 1.1310216], [0.0, 0.0, -1.0, 6.15], [-0.0359054, 0.9993552, 0.0, 81.1279208], [0.0, 0.0, 0.0, 1.0]], [[0.9997999, 0.0200043, 0.0, 0.6351373], [0.0, 0.0, -1.0, 6.15], [-0.0200043, 0.9997999, 0.0, 81.7454323], [0.0, 0.0, 0.0, 1.0]], [[0.9999916, 0.0040929, 0.0, 0.1309738], [0.0, 0.0, -1.0, 6.15], [-0.0040929, 0.9999916, 0.0, 82.355071], [0.0, 0.0, 0.0, 1.0]], [[0.9999301, -0.0118218, 0.0, -0.3812527], [0.0, 0.0, -1.0, 6.15], [0.0118218, 0.9999301, 0.0, 82.9566388], [0.0, 0.0, 0.0, 1.0]], [[0.9996154, -0.0277329, 0.0, -0.90132], [0.0, 0.0, -1.0, 6.15], [0.0277329, 0.9996154, 0.0, 83.5499453], [0.0, 0.0, 0.0, 1.0]], [[0.9990476, -0.0436336, 0.0, -1.4290002], [0.0, 0.0, -1.0, 6.15], [0.0436336, 0.9990476, 0.0, 84.1348082], [0.0, 0.0, 0.0, 1.0]], [[0.9982273, -0.059517, 0.0, -1.9640604], [0.0, 0.0, -1.0, 6.15], [0.059517, 0.9982273, 0.0, 84.7110533], [0.0, 0.0, 0.0, 1.0]], [[0.9971552, -0.0753763, 0.0, -2.5062627], [0.0, 0.0, -1.0, 6.15], [0.0753763, 0.9971552, 0.0, 85.278515], [0.0, 0.0, 0.0, 1.0]], [[0.9958321, -0.0912049, 0.0, -3.0553648], [0.0, 0.0, -1.0, 6.15], [0.0912049, 0.9958321, 0.0, 85.8370363], [0.0, 0.0, 0.0, 1.0]], [[0.9942594, -0.1069962, 0.0, -3.6111203], [0.0, 0.0, -1.0, 6.15], [0.1069962, 0.9942594, 0.0, 86.3864687], [0.0, 0.0, 0.0, 1.0]], [[0.9924384, -0.1227435, 0.0, -4.1732792], [0.0, 0.0, -1.0, 6.15], [0.1227435, 0.9924384, 0.0, 86.9266727], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3174456], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.1883446], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0542176], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9150262], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7707305], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6212885], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4666561], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3067873], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.141634], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9711458], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.7952701], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6139516], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.4271329], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2347538], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0367515], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8330601], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6236111], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4083326], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1871497], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.959984], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7267534], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4873721], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.2417506], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9897949], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7314067], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4664833], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.1949167], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.9165942], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6313972], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3392015], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0398767], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7332858], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.4192848], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.0977223], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.7684389], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.4312668], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.0860289], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.7325385], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3705984], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.6205227], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2319326], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8339818], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4264069], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0089276], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.4187542], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8569568], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.3060201], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.7663077], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.2382093], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7221436], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.2185611], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7279475], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.2508278], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7877708], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3393944], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9063718], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4894382], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.0893999], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7071436], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3436484], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6774073], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3772234], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.1009709], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9995896], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.995862], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 47.6746581], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9882506], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 48.1367901], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.976756], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 48.5988418], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.961379], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 49.0607806], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9421206], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 49.5225739], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9189823], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 49.9841891], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8919656], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 50.4455935], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8610724], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 50.9067545], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.826305], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 51.3676397], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7876658], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 51.8282164], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7451575], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 52.2884522], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6987832], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 52.7483145], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.648546], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 53.2077709], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5944496], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 53.6667888], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5364978], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 54.125336], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4746946], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 54.58338], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4090444], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 55.0408884], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.3395519], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 55.497829], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.266222], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 55.9541695], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1890598], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 56.4098776], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1080708], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 56.8649213], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.0232608], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 57.3192682], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.9346356], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 57.7728865], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8422016], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 58.2257439], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.7459653], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 58.6778086], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.6459335], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 59.1290486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5421132], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 59.5794321], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4345118], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 60.0289272], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3231369], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 60.4775022], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.2079964], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 60.9251255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0890983], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 61.3717653], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9664511], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 61.8173903], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.8400635], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 62.2619688], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7099443], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 62.7054696], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5761027], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 63.1478612], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4385483], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 63.5891125], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.2972907], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 64.0291922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.1523398], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 64.4680694], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.003706], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 64.905713], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.8513998], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 65.3420921], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6954318], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 65.7771759], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.5358131], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 66.2109336], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.3725549], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 66.6433347], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2056689], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 67.0743486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0351667], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 67.5039449], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8610605], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 67.9320931], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6833625], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 68.3587632], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.5020853], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 68.7839249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.3172416], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 69.2075482], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1288445], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 69.6296033], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.9369074], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 70.0500602], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7414438], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 70.4688894], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.5424674], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 70.8860612], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.3399924], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 71.3015462], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.134033], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 71.7153151], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9246038], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 72.1273385], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7117196], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 72.5375875], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4953953], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 72.946033], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.2756464], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 73.3526463], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.0524883], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 73.7573985], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.8259367], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 74.1602611], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.5960076], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 74.5612057], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3627174], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 74.9602039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.1260824], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 75.3572276], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.8861194], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 75.7522487], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.6428454], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 76.1452393], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.3962774], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 76.5361718], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.146433], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 76.9250184], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.8933297], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 77.3117517], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.6369855], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 77.6963444], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.3774184], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 78.0787693], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.1146467], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 78.4589995], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.8486891], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 78.8370081], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.5795643], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 79.2127683], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3072914], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 79.5862537], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0318894], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 79.9574379], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.753378], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 80.3262946], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.4717767], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 80.6927979], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.1871055], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 81.0569218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8993844], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 81.4186406], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.6086338], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 81.7779287], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.3148742], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 82.1347609], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0181263], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 82.4891119], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.2815889], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 82.8409567], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.5842502], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 83.1902704], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8898363], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 83.5370283], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.1983255], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 83.881206], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.5096961], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 84.2227792], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.8239262], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 84.5617238], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.1409934], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 84.8980157], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.4608755], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 85.2316313], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7835498], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 85.562547], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.1089935], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 85.8907395], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.4371838], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 86.2161855], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7680973], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 86.5388621], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.1017107], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 86.8587464], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.4380004], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 87.175816], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7769428], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 87.4900483], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.1185139], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 87.8014213], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.4626895], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 88.1099129], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.8094453], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 88.4155014], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.158757], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 88.7181651], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.5105997], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.0178827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8649486], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.314633], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.2217788], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.608395], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5810649], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 89.8991481], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.9427818], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 90.1868717], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3069037], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 90.4715454], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.673405], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 90.7531492], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0422598], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.0316632], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.4134421], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.3070677], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.7869257], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.5793432], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.1626841], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 91.8484706], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.5406908], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.1144308], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.9209192], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.377205], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3033423], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.6367747], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.6879333], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 92.8931216], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.0746649], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 93.1462275], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4635097], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 93.3960746], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, -1.0, 6.15], [0.0, 1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) use_shoe();
if(select=="all" || select=="barrel") color("#121212") translate([0, 0, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -51.3375823], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -51.0604717], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.7854076], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.5123148], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.2411195], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.9717492], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.7041325], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.4381993], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.1738806], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.9111082], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.6498148], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.3899341], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.1314006], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.8741494], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.6181162], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.3632376], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.1094506], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.8566925], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.6049014], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.3540157], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.1039741], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.8547156], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.6061797], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.3583057], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.1110337], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8643033], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.6180548], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.3722281], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.1267634], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.8816009], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.6366806], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.3919426], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1473266], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.9027724], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.6582195], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.4136073], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.1688746], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.9239602], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.6788023], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.433339], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1875076], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9412453], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6944884], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.4471728], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.199234], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9506065], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.7012244], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4510208], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.1999281], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.9478779], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.6948009], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4406269], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1852845], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.9287016], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.6708045], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4115189], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1507689], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8884772], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.6245656], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.4888331], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.3185072], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.1485728], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.978982], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.8096869], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.6406393], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.4717912], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.3030941], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.1344996], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.9659585], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.7974217], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.6288391], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4601603], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.2913343], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.122309], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.9530318], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.783449], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.6135058], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.4431463], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2723133], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1009482], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.9289909], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.7563795], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.5830504], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.4089381], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.2339746], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.05809], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8812115], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.7032639], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5241687], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.3438444], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1622058], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9791642], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7946264], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6084951], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.4206679], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2310371], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.0394895], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8459052], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6501579], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4521136], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.25163], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.048556], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.8427307], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.633982], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4221263], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.2069665], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.9882909], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7658717], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.5394629], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3087986], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.0735901], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8335235], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5882566], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.3374148], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0805872], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8173212], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5471167], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2694191], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.9836105], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.6890001], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3848113], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.0701668], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7440706], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.4053845], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.5767461], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -51.3375823], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -51.1524711], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.9690275], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.7872034], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.6069521], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.4282281], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.2509872], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.0751863], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.9007834], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.7277375], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.5560087], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.3855579], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.2163473], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.0483397], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.8814987], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.7157891], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.551176], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.3876257], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.225105], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.0635816], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.9030235], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.7433998], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.5846799], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.4268339], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.2698326], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.1136472], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.9582494], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.8036115], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.6497063], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.496507], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.3439872], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.1921211], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.0408831], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.8902481], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.7401914], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.5906885], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.4417155], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.2932485], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.1452641], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.9977392], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8506508], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.7039765], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.5576937], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4117804], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.2662145], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.1209745], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.9760387], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.8313858], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.6869946], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.542844], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.3989131], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2551811], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1116274], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.9682314], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.8249726], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.6818305], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.538785], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3958156], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.2529022], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.1100245], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.9671623], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8242955], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.6814039], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5384672], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.3954653], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.252378], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1091848], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9658654], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.8223995], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6787664], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.5349455], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.3909162], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2466576], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.1021487], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9573684], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8122954], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6669083], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.5211854], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.375105], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.2286449], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.0817831], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.9344968], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.7867636], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.6385602], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4898635], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.3406498], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1908954], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.0405758], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8896667], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7381431], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.5859797], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4331508], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.2796303], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1253916], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.9704078], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8146514], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.6580944], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5007084], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.3424644], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1833327], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0232833], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8622853], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7003074], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5373174], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.3732827], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2081698], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0419444], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8745715], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.7060154], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5362394], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3652059], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.1928765], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.0192117], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.8441713], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6677137], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.4897964], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.3103759], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.1294072], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.9468445], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.7626403], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.5767461], [0.0, 0.0, -1.0, 22.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]])[n]) use_carrier();
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) color("#00B1B7") translate([22, 0, 14]*separation) multmatrix([[1.0, 0.0, 0.0, 0.0], [0.0, 0.0, -1.0, 18.0], [0.0, 1.0, 0.0, 25.25], [0.0, 0.0, 0.0, 1.0]]) use_wedge();
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) if(show_steel) color("#ADB5BD") translate([40, 0, 0]*separation) multmatrix([[1.0, 0.0, 0.0, 8.5], [0.0, 1.0, 0.0, -7.5], [0.0, 0.0, 1.0, 15.8], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) if(show_steel) color("#ADB5BD") translate([22, 0, 32]*separation) multmatrix([[1.0, 0.0, 0.0, 8.5], [0.0, -1.0, 0.0, -7.5], [0.0, 0.0, -1.0, 34.7], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=20,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") color("#00B1B7") translate([0, -45, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -47.75], [0.0, 0.0, -1.0, -23.5], [0.0, 1.0, 0.0, 29.75], [0.0, 0.0, 0.0, 1.0]]) use_near();
if(select=="all" || select=="arms") color("#00B1B7") translate([0, -24, 8]*separation) multmatrix(([[[0.9999925, 0.0, 0.0038632, -26.1005638], [0.0, 1.0, 0.0, -11.5], [0.0038632, 0.0, -0.9999925, 73.0616179], [0.0, 0.0, 0.0, 1.0]], [[0.9998643, 0.0, 0.0164712, -26.4304208], [0.0, 1.0, 0.0, -11.5], [0.0164712, 0.0, -0.9998643, 73.2600115], [0.0, 0.0, 0.0, 1.0]], [[0.999575, 0.0, 0.0291532, -26.7647834], [0.0, 1.0, 0.0, -11.5], [0.0291532, 0.0, -0.999575, 73.4553997], [0.0, 0.0, 0.0, 1.0]], [[0.9991215, 0.0, 0.0419062, -27.1036176], [0.0, 1.0, 0.0, -11.5], [0.0419062, 0.0, -0.9991215, 73.6476602], [0.0, 0.0, 0.0, 1.0]], [[0.9985013, 0.0, 0.0547272, -27.4468851], [0.0, 1.0, 0.0, -11.5], [0.0547272, 0.0, -0.9985013, 73.8366698], [0.0, 0.0, 0.0, 1.0]], [[0.9977116, 0.0, 0.0676127, -27.7945432], [0.0, 1.0, 0.0, -11.5], [0.0676127, 0.0, -0.9977116, 74.0223055], [0.0, 0.0, 0.0, 1.0]], [[0.9967498, 0.0, 0.0805593, -28.1465444], [0.0, 1.0, 0.0, -11.5], [0.0805593, 0.0, -0.9967498, 74.2044439], [0.0, 0.0, 0.0, 1.0]], [[0.9956133, 0.0, 0.0935635, -28.5028369], [0.0, 1.0, 0.0, -11.5], [0.0935635, 0.0, -0.9956133, 74.3829617], [0.0, 0.0, 0.0, 1.0]], [[0.9942997, 0.0, 0.1066215, -28.8633644], [0.0, 1.0, 0.0, -11.5], [0.1066215, 0.0, -0.9942997, 74.5577358], [0.0, 0.0, 0.0, 1.0]], [[0.9928065, 0.0, 0.1197296, -29.2280658], [0.0, 1.0, 0.0, -11.5], [0.1197296, 0.0, -0.9928065, 74.728644], [0.0, 0.0, 0.0, 1.0]], [[0.9911316, 0.0, 0.1328839, -29.5968754], [0.0, 1.0, 0.0, -11.5], [0.1328839, 0.0, -0.9911316, 74.8955642], [0.0, 0.0, 0.0, 1.0]], [[0.9892727, 0.0, 0.1460803, -29.969723], [0.0, 1.0, 0.0, -11.5], [0.1460803, 0.0, -0.9892727, 75.0583755], [0.0, 0.0, 0.0, 1.0]], [[0.9872279, 0.0, 0.1593146, -30.3465338], [0.0, 1.0, 0.0, -11.5], [0.1593146, 0.0, -0.9872279, 75.2169581], [0.0, 0.0, 0.0, 1.0]], [[0.984995, 0.0, 0.1725826, -30.7272281], [0.0, 1.0, 0.0, -11.5], [0.1725826, 0.0, -0.984995, 75.3711934], [0.0, 0.0, 0.0, 1.0]], [[0.9825724, 0.0, 0.18588, -31.1117221], [0.0, 1.0, 0.0, -11.5], [0.18588, 0.0, -0.9825724, 75.5209643], [0.0, 0.0, 0.0, 1.0]], [[0.9799584, 0.0, 0.1992024, -31.4999271], [0.0, 1.0, 0.0, -11.5], [0.1992024, 0.0, -0.9799584, 75.6661555], [0.0, 0.0, 0.0, 1.0]], [[0.9771513, 0.0, 0.212545, -31.89175], [0.0, 1.0, 0.0, -11.5], [0.212545, 0.0, -0.9771513, 75.8066534], [0.0, 0.0, 0.0, 1.0]], [[0.9741497, 0.0, 0.2259034, -32.2870932], [0.0, 1.0, 0.0, -11.5], [0.2259034, 0.0, -0.9741497, 75.9423469], [0.0, 0.0, 0.0, 1.0]], [[0.9709524, 0.0, 0.2392728, -32.6858549], [0.0, 1.0, 0.0, -11.5], [0.2392728, 0.0, -0.9709524, 76.0731268], [0.0, 0.0, 0.0, 1.0]], [[0.9675582, 0.0, 0.2526484, -33.0879286], [0.0, 1.0, 0.0, -11.5], [0.2526484, 0.0, -0.9675582, 76.1988867], [0.0, 0.0, 0.0, 1.0]], [[0.963966, 0.0, 0.2660254, -33.493204], [0.0, 1.0, 0.0, -11.5], [0.2660254, 0.0, -0.963966, 76.3195229], [0.0, 0.0, 0.0, 1.0]], [[0.9601751, 0.0, 0.2793988, -33.9015664], [0.0, 1.0, 0.0, -11.5], [0.2793988, 0.0, -0.9601751, 76.4349346], [0.0, 0.0, 0.0, 1.0]], [[0.9561848, 0.0, 0.2927636, -34.3128971], [0.0, 1.0, 0.0, -11.5], [0.2927636, 0.0, -0.9561848, 76.5450241], [0.0, 0.0, 0.0, 1.0]], [[0.9519946, 0.0, 0.3061149, -34.7270735], [0.0, 1.0, 0.0, -11.5], [0.3061149, 0.0, -0.9519946, 76.6496971], [0.0, 0.0, 0.0, 1.0]], [[0.947604, 0.0, 0.3194474, -35.1439692], [0.0, 1.0, 0.0, -11.5], [0.3194474, 0.0, -0.947604, 76.7488629], [0.0, 0.0, 0.0, 1.0]], [[0.9430129, 0.0, 0.3327562, -35.5634541], [0.0, 1.0, 0.0, -11.5], [0.3327562, 0.0, -0.9430129, 76.8424342], [0.0, 0.0, 0.0, 1.0]], [[0.9382213, 0.0, 0.3460359, -35.9853946], [0.0, 1.0, 0.0, -11.5], [0.3460359, 0.0, -0.9382213, 76.9303278], [0.0, 0.0, 0.0, 1.0]], [[0.9332292, 0.0, 0.3592816, -36.4096536], [0.0, 1.0, 0.0, -11.5], [0.3592816, 0.0, -0.9332292, 77.0124645], [0.0, 0.0, 0.0, 1.0]], [[0.9280371, 0.0, 0.3724879, -36.8360911], [0.0, 1.0, 0.0, -11.5], [0.3724879, 0.0, -0.9280371, 77.0887694], [0.0, 0.0, 0.0, 1.0]], [[0.9226453, 0.0, 0.3856496, -37.2645638], [0.0, 1.0, 0.0, -11.5], [0.3856496, 0.0, -0.9226453, 77.1591718], [0.0, 0.0, 0.0, 1.0]], [[0.9170547, 0.0, 0.3987615, -37.6949254], [0.0, 1.0, 0.0, -11.5], [0.3987615, 0.0, -0.9170547, 77.2236055], [0.0, 0.0, 0.0, 1.0]], [[0.9112659, 0.0, 0.4118185, -38.1270271], [0.0, 1.0, 0.0, -11.5], [0.4118185, 0.0, -0.9112659, 77.2820092], [0.0, 0.0, 0.0, 1.0]], [[0.90528, 0.0, 0.4248153, -38.5607178], [0.0, 1.0, 0.0, -11.5], [0.4248153, 0.0, -0.90528, 77.3343261], [0.0, 0.0, 0.0, 1.0]], [[0.8990983, 0.0, 0.4377468, -38.9958437], [0.0, 1.0, 0.0, -11.5], [0.4377468, 0.0, -0.8990983, 77.3805044], [0.0, 0.0, 0.0, 1.0]], [[0.892722, 0.0, 0.4506078, -39.4322491], [0.0, 1.0, 0.0, -11.5], [0.4506078, 0.0, -0.892722, 77.4204973], [0.0, 0.0, 0.0, 1.0]], [[0.8861528, 0.0, 0.4633931, -39.8697765], [0.0, 1.0, 0.0, -11.5], [0.4633931, 0.0, -0.8861528, 77.4542632], [0.0, 0.0, 0.0, 1.0]], [[0.8793923, 0.0, 0.4760978, -40.3082665], [0.0, 1.0, 0.0, -11.5], [0.4760978, 0.0, -0.8793923, 77.4817657], [0.0, 0.0, 0.0, 1.0]], [[0.8724425, 0.0, 0.4887168, -40.7475586], [0.0, 1.0, 0.0, -11.5], [0.4887168, 0.0, -0.8724425, 77.5029735], [0.0, 0.0, 0.0, 1.0]], [[0.8653053, 0.0, 0.5012452, -41.1874908], [0.0, 1.0, 0.0, -11.5], [0.5012452, 0.0, -0.8653053, 77.5178608], [0.0, 0.0, 0.0, 1.0]], [[0.857983, 0.0, 0.513678, -41.6279002], [0.0, 1.0, 0.0, -11.5], [0.513678, 0.0, -0.857983, 77.5264073], [0.0, 0.0, 0.0, 1.0]], [[0.8504781, 0.0, 0.5260105, -42.0686232], [0.0, 1.0, 0.0, -11.5], [0.5260105, 0.0, -0.8504781, 77.5285979], [0.0, 0.0, 0.0, 1.0]], [[0.842793, 0.0, 0.5382378, -42.5094955], [0.0, 1.0, 0.0, -11.5], [0.5382378, 0.0, -0.842793, 77.5244232], [0.0, 0.0, 0.0, 1.0]], [[0.8349305, 0.0, 0.5503554, -42.9503528], [0.0, 1.0, 0.0, -11.5], [0.5503554, 0.0, -0.8349305, 77.5138793], [0.0, 0.0, 0.0, 1.0]], [[0.8268934, 0.0, 0.5623587, -43.3910305], [0.0, 1.0, 0.0, -11.5], [0.5623587, 0.0, -0.8268934, 77.4969676], [0.0, 0.0, 0.0, 1.0]], [[0.8186848, 0.0, 0.5742431, -43.8313642], [0.0, 1.0, 0.0, -11.5], [0.5742431, 0.0, -0.8186848, 77.4736953], [0.0, 0.0, 0.0, 1.0]], [[0.8103078, 0.0, 0.5860044, -44.2711901], [0.0, 1.0, 0.0, -11.5], [0.5860044, 0.0, -0.8103078, 77.4440749], [0.0, 0.0, 0.0, 1.0]], [[0.8017658, 0.0, 0.5976384, -44.7103449], [0.0, 1.0, 0.0, -11.5], [0.5976384, 0.0, -0.8017658, 77.4081244], [0.0, 0.0, 0.0, 1.0]], [[0.7930621, 0.0, 0.6091408, -45.1486662], [0.0, 1.0, 0.0, -11.5], [0.6091408, 0.0, -0.7930621, 77.3658674], [0.0, 0.0, 0.0, 1.0]], [[0.7842004, 0.0, 0.6205077, -45.5859927], [0.0, 1.0, 0.0, -11.5], [0.6205077, 0.0, -0.7842004, 77.3173326], [0.0, 0.0, 0.0, 1.0]], [[0.7751843, 0.0, 0.6317351, -46.0221644], [0.0, 1.0, 0.0, -11.5], [0.6317351, 0.0, -0.7751843, 77.2625543], [0.0, 0.0, 0.0, 1.0]], [[0.7660177, 0.0, 0.6428195, -46.457023], [0.0, 1.0, 0.0, -11.5], [0.6428195, 0.0, -0.7660177, 77.2015719], [0.0, 0.0, 0.0, 1.0]], [[0.7567045, 0.0, 0.6537571, -46.8904119], [0.0, 1.0, 0.0, -11.5], [0.6537571, 0.0, -0.7567045, 77.13443], [0.0, 0.0, 0.0, 1.0]], [[0.7472487, 0.0, 0.6645445, -47.3221763], [0.0, 1.0, 0.0, -11.5], [0.6645445, 0.0, -0.7472487, 77.0611783], [0.0, 0.0, 0.0, 1.0]], [[0.7376545, 0.0, 0.6751783, -47.7521639], [0.0, 1.0, 0.0, -11.5], [0.6751783, 0.0, -0.7376545, 76.9818714], [0.0, 0.0, 0.0, 1.0]], [[0.7279262, 0.0, 0.6856555, -48.1802246], [0.0, 1.0, 0.0, -11.5], [0.6856555, 0.0, -0.7279262, 76.8965688], [0.0, 0.0, 0.0, 1.0]], [[0.718068, 0.0, 0.695973, -48.6062108], [0.0, 1.0, 0.0, -11.5], [0.695973, 0.0, -0.718068, 76.8053347], [0.0, 0.0, 0.0, 1.0]], [[0.7080843, 0.0, 0.7061279, -49.0299778], [0.0, 1.0, 0.0, -11.5], [0.7061279, 0.0, -0.7080843, 76.7082381], [0.0, 0.0, 0.0, 1.0]], [[0.6979796, 0.0, 0.7161176, -49.4513838], [0.0, 1.0, 0.0, -11.5], [0.7161176, 0.0, -0.6979796, 76.6053522], [0.0, 0.0, 0.0, 1.0]], [[0.6877586, 0.0, 0.7259395, -49.8702901], [0.0, 1.0, 0.0, -11.5], [0.7259395, 0.0, -0.6877586, 76.4967546], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, 0.0, 0.2454545, -32.8712886], [0.0, 1.0, 0.0, -11.5], [0.2454545, 0.0, -0.9694081, 76.1318834], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, 0.0, 0.2545455, -33.1452088], [0.0, 1.0, 0.0, -11.5], [0.2545455, 0.0, -0.9670608, 76.2163084], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, 0.0, 0.2636364, -33.4205913], [0.0, 1.0, 0.0, -11.5], [0.2636364, 0.0, -0.9646221, 76.2983574], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, 0.0, 0.2727273, -33.6974469], [0.0, 1.0, 0.0, -11.5], [0.2727273, 0.0, -0.9620914, 76.3780124], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, 0.0, 0.2818182, -33.9757875], [0.0, 1.0, 0.0, -11.5], [0.2818182, 0.0, -0.9594678, 76.4552544], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, 0.0, 0.2909091, -34.2556252], [0.0, 1.0, 0.0, -11.5], [0.2909091, 0.0, -0.9567507, 76.5300636], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, 0.0, 0.3, -34.5369728], [0.0, 1.0, 0.0, -11.5], [0.3, 0.0, -0.9539392, 76.6024192], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, 0.0, 0.3090909, -34.8198437], [0.0, 1.0, 0.0, -11.5], [0.3090909, 0.0, -0.9510325, 76.6722995], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, 0.0, 0.3181818, -35.1042519], [0.0, 1.0, 0.0, -11.5], [0.3181818, 0.0, -0.9480297, 76.7396815], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, 0.0, 0.3272727, -35.3902121], [0.0, 1.0, 0.0, -11.5], [0.3272727, 0.0, -0.9449299, 76.8045417], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, 0.0, 0.3363636, -35.6777396], [0.0, 1.0, 0.0, -11.5], [0.3363636, 0.0, -0.9417322, 76.8668549], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, 0.0, 0.3454545, -35.9668504], [0.0, 1.0, 0.0, -11.5], [0.3454545, 0.0, -0.9384355, 76.9265953], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, 0.0, 0.3545455, -36.2575613], [0.0, 1.0, 0.0, -11.5], [0.3545455, 0.0, -0.9350388, 76.9837356], [0.0, 0.0, 0.0, 1.0]], [[0.931541, 0.0, 0.3636364, -36.5498898], [0.0, 1.0, 0.0, -11.5], [0.3636364, 0.0, -0.931541, 77.0382473], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, 0.0, 0.3727273, -36.8438541], [0.0, 1.0, 0.0, -11.5], [0.3727273, 0.0, -0.9279409, 77.0901007], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, 0.0, 0.3818182, -37.1394734], [0.0, 1.0, 0.0, -11.5], [0.3818182, 0.0, -0.9242375, 77.1392648], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, 0.0, 0.3909091, -37.4367677], [0.0, 1.0, 0.0, -11.5], [0.3909091, 0.0, -0.9204293, 77.1857071], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, 0.0, 0.4, -37.7357578], [0.0, 1.0, 0.0, -11.5], [0.4, 0.0, -0.9165151, 77.2293936], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, 0.0, 0.4090909, -38.0364655], [0.0, 1.0, 0.0, -11.5], [0.4090909, 0.0, -0.9124936, 77.270289], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, 0.0, 0.4181818, -38.3389137], [0.0, 1.0, 0.0, -11.5], [0.4181818, 0.0, -0.9083633, 77.3083561], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, 0.0, 0.4272727, -38.6431263], [0.0, 1.0, 0.0, -11.5], [0.4272727, 0.0, -0.9041228, 77.3435561], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, 0.0, 0.4363636, -38.9491281], [0.0, 1.0, 0.0, -11.5], [0.4363636, 0.0, -0.8997704, 77.3758486], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, 0.0, 0.4454545, -39.2569453], [0.0, 1.0, 0.0, -11.5], [0.4454545, 0.0, -0.8953046, 77.4051912], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, 0.0, 0.4545455, -39.5666051], [0.0, 1.0, 0.0, -11.5], [0.4545455, 0.0, -0.8907235, 77.4315394], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, 0.0, 0.4636364, -39.8781362], [0.0, 1.0, 0.0, -11.5], [0.4636364, 0.0, -0.8860256, 77.4548468], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, 0.0, 0.4727273, -40.1915685], [0.0, 1.0, 0.0, -11.5], [0.4727273, 0.0, -0.8812088, 77.4750648], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, 0.0, 0.4818182, -40.5069333], [0.0, 1.0, 0.0, -11.5], [0.4818182, 0.0, -0.8762712, 77.4921425], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, 0.0, 0.4909091, -40.8242635], [0.0, 1.0, 0.0, -11.5], [0.4909091, 0.0, -0.8712108, 77.5060264], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, 0.0, 0.5, -41.1435935], [0.0, 1.0, 0.0, -11.5], [0.5, 0.0, -0.8660254, 77.5166605], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, 0.0, 0.5090909, -41.4649596], [0.0, 1.0, 0.0, -11.5], [0.5090909, 0.0, -0.8607128, 77.5239862], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, 0.0, 0.5181818, -41.7883995], [0.0, 1.0, 0.0, -11.5], [0.5181818, 0.0, -0.8552705, 77.5279417], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, 0.0, 0.5272727, -42.1139532], [0.0, 1.0, 0.0, -11.5], [0.5272727, 0.0, -0.8496961, 77.5284624], [0.0, 0.0, 0.0, 1.0]], [[0.843987, 0.0, 0.5363636, -42.4416626], [0.0, 1.0, 0.0, -11.5], [0.5363636, 0.0, -0.843987, 77.5254801], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, 0.0, 0.5454545, -42.7715717], [0.0, 1.0, 0.0, -11.5], [0.5454545, 0.0, -0.8381404, 77.5189233], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, 0.0, 0.5545455, -43.1037269], [0.0, 1.0, 0.0, -11.5], [0.5545455, 0.0, -0.8321534, 77.5087166], [0.0, 0.0, 0.0, 1.0]], [[0.826023, 0.0, 0.5636364, -43.4381769], [0.0, 1.0, 0.0, -11.5], [0.5636364, 0.0, -0.826023, 77.4947807], [0.0, 0.0, 0.0, 1.0]], [[0.819746, 0.0, 0.5727273, -43.7749734], [0.0, 1.0, 0.0, -11.5], [0.5727273, 0.0, -0.819746, 77.4770318], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, 0.0, 0.5818182, -44.1141706], [0.0, 1.0, 0.0, -11.5], [0.5818182, 0.0, -0.8133189, 77.4553818], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, 0.0, 0.5909091, -44.4558259], [0.0, 1.0, 0.0, -11.5], [0.5909091, 0.0, -0.8067382, 77.4297374], [0.0, 0.0, 0.0, 1.0]], [[0.8, 0.0, 0.6, -44.8], [0.0, 1.0, 0.0, -11.5], [0.6, 0.0, -0.8, 77.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, 0.0, 0.6090909, -45.146757], [0.0, 1.0, 0.0, -11.5], [0.6090909, 0.0, -0.7931004, 77.3660653], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, 0.0, 0.6181818, -45.496165], [0.0, 1.0, 0.0, -11.5], [0.6181818, 0.0, -0.7860351, 77.3278227], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, 0.0, 0.6272727, -45.8482962], [0.0, 1.0, 0.0, -11.5], [0.6272727, 0.0, -0.7787997, 77.2851551], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, 0.0, 0.6363636, -46.2032271], [0.0, 1.0, 0.0, -11.5], [0.6363636, 0.0, -0.7713892, 77.2379378], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, 0.0, 0.6454545, -46.5610392], [0.0, 1.0, 0.0, -11.5], [0.6454545, 0.0, -0.7637987, 77.1860385], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, 0.0, 0.6545455, -46.9218194], [0.0, 1.0, 0.0, -11.5], [0.6545455, 0.0, -0.7560227, 77.1293162], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, 0.0, 0.6636364, -47.2856602], [0.0, 1.0, 0.0, -11.5], [0.6636364, 0.0, -0.7480553, 77.0676204], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, 0.0, 0.6727273, -47.6526604], [0.0, 1.0, 0.0, -11.5], [0.6727273, 0.0, -0.7398905, 77.0007905], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, 0.0, 0.6818182, -48.0229259], [0.0, 1.0, 0.0, -11.5], [0.6818182, 0.0, -0.7315217, 76.9286546], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, 0.0, 0.6909091, -48.39657], [0.0, 1.0, 0.0, -11.5], [0.6909091, 0.0, -0.7229416, 76.8510283], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, 0.0, 0.7, -48.7737145], [0.0, 1.0, 0.0, -11.5], [0.7, 0.0, -0.7141428, 76.7677139], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, 0.0, 0.7090909, -49.1544905], [0.0, 1.0, 0.0, -11.5], [0.7090909, 0.0, -0.7051171, 76.6784984], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, 0.0, 0.7181818, -49.5390393], [0.0, 1.0, 0.0, -11.5], [0.7181818, 0.0, -0.6958555, 76.5831521], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, 0.0, 0.7272727, -49.9275135], [0.0, 1.0, 0.0, -11.5], [0.7272727, 0.0, -0.6863486, 76.4814268], [0.0, 0.0, 0.0, 1.0]], [[0.676586, 0.0, 0.7363636, -50.3200788], [0.0, 1.0, 0.0, -11.5], [0.7363636, 0.0, -0.676586, 76.3730538], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, 0.0, 0.7454545, -50.7169147], [0.0, 1.0, 0.0, -11.5], [0.7454545, 0.0, -0.6665565, 76.2577408], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, 0.0, 0.7545455, -51.1182172], [0.0, 1.0, 0.0, -11.5], [0.7545455, 0.0, -0.6562478, 76.1351697], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, 0.0, 0.7636364, -51.5242002], [0.0, 1.0, 0.0, -11.5], [0.7636364, 0.0, -0.6456466, 76.0049929], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, 0.0, 0.7727273, -51.9350981], [0.0, 1.0, 0.0, -11.5], [0.7727273, 0.0, -0.6347382, 75.8668291], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, 0.0, 0.7818182, -52.351169], [0.0, 1.0, 0.0, -11.5], [0.7818182, 0.0, -0.6235065, 75.7202594], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, 0.0, 0.7909091, -52.7726977], [0.0, 1.0, 0.0, -11.5], [0.7909091, 0.0, -0.6119337, 75.5648207], [0.0, 0.0, 0.0, 1.0]], [[0.6, 0.0, 0.8, -53.2], [0.0, 1.0, 0.0, -11.5], [0.8, 0.0, -0.6, 75.4], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, 0.0, 0.8090909, -53.6334276], [0.0, 1.0, 0.0, -11.5], [0.8090909, 0.0, -0.5876835, 75.2252256], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, 0.0, 0.8181818, -54.0733741], [0.0, 1.0, 0.0, -11.5], [0.8181818, 0.0, -0.5749596, 75.039858], [0.0, 0.0, 0.0, 1.0]], [[0.5618005, 0.0, 0.8272727, -54.5202824], [0.0, 1.0, 0.0, -11.5], [0.8272727, 0.0, -0.5618005, 74.8431774], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, 0.0, 0.8480481, -55.5705423], [0.0, 1.0, 0.0, -11.5], [0.8480481, 0.0, -0.5299193, 74.3466704], [0.0, 0.0, 0.0, 1.0]], [[0.9999925, 0.0, 0.0038632, -26.1005638], [0.0, 1.0, 0.0, -11.5], [0.0038632, 0.0, -0.9999925, 73.0616179], [0.0, 0.0, 0.0, 1.0]], [[0.9999248, 0.0, 0.0122665, -26.3201331], [0.0, 1.0, 0.0, -11.5], [0.0122665, 0.0, -0.9999248, 73.194308], [0.0, 0.0, 0.0, 1.0]], [[0.9997864, 0.0, 0.0206689, -26.5408097], [0.0, 1.0, 0.0, -11.5], [0.0206689, 0.0, -0.9997864, 73.3251483], [0.0, 0.0, 0.0, 1.0]], [[0.9995774, 0.0, 0.0290699, -26.762578], [0.0, 1.0, 0.0, -11.5], [0.0290699, 0.0, -0.9995774, 73.4541296], [0.0, 0.0, 0.0, 1.0]], [[0.9992978, 0.0, 0.0374687, -26.9854224], [0.0, 1.0, 0.0, -11.5], [0.0374687, 0.0, -0.9992978, 73.5812426], [0.0, 0.0, 0.0, 1.0]], [[0.9989476, 0.0, 0.045865, -27.2093271], [0.0, 1.0, 0.0, -11.5], [0.045865, 0.0, -0.9989476, 73.7064785], [0.0, 0.0, 0.0, 1.0]], [[0.998527, 0.0, 0.054258, -27.4342763], [0.0, 1.0, 0.0, -11.5], [0.054258, 0.0, -0.998527, 73.8298284], [0.0, 0.0, 0.0, 1.0]], [[0.9980357, 0.0, 0.0626472, -27.6602542], [0.0, 1.0, 0.0, -11.5], [0.0626472, 0.0, -0.9980357, 73.9512836], [0.0, 0.0, 0.0, 1.0]], [[0.997474, 0.0, 0.0710319, -27.8872447], [0.0, 1.0, 0.0, -11.5], [0.0710319, 0.0, -0.997474, 74.0708356], [0.0, 0.0, 0.0, 1.0]], [[0.9968419, 0.0, 0.0794116, -28.1152318], [0.0, 1.0, 0.0, -11.5], [0.0794116, 0.0, -0.9968419, 74.1884757], [0.0, 0.0, 0.0, 1.0]], [[0.9961394, 0.0, 0.0877858, -28.3441995], [0.0, 1.0, 0.0, -11.5], [0.0877858, 0.0, -0.9961394, 74.3041959], [0.0, 0.0, 0.0, 1.0]], [[0.9953665, 0.0, 0.0961537, -28.5741316], [0.0, 1.0, 0.0, -11.5], [0.0961537, 0.0, -0.9953665, 74.4179878], [0.0, 0.0, 0.0, 1.0]], [[0.9945233, 0.0, 0.1045148, -28.8050117], [0.0, 1.0, 0.0, -11.5], [0.1045148, 0.0, -0.9945233, 74.5298435], [0.0, 0.0, 0.0, 1.0]], [[0.9936099, 0.0, 0.1128686, -29.0368237], [0.0, 1.0, 0.0, -11.5], [0.1128686, 0.0, -0.9936099, 74.6397551], [0.0, 0.0, 0.0, 1.0]], [[0.9926264, 0.0, 0.1212143, -29.2695512], [0.0, 1.0, 0.0, -11.5], [0.1212143, 0.0, -0.9926264, 74.7477147], [0.0, 0.0, 0.0, 1.0]], [[0.9915727, 0.0, 0.1295516, -29.5031777], [0.0, 1.0, 0.0, -11.5], [0.1295516, 0.0, -0.9915727, 74.8537149], [0.0, 0.0, 0.0, 1.0]], [[0.990449, 0.0, 0.1378796, -29.7376867], [0.0, 1.0, 0.0, -11.5], [0.1378796, 0.0, -0.990449, 74.957748], [0.0, 0.0, 0.0, 1.0]], [[0.9892554, 0.0, 0.146198, -29.9730616], [0.0, 1.0, 0.0, -11.5], [0.146198, 0.0, -0.9892554, 75.0598067], [0.0, 0.0, 0.0, 1.0]], [[0.9879919, 0.0, 0.154506, -30.2092859], [0.0, 1.0, 0.0, -11.5], [0.154506, 0.0, -0.9879919, 75.1598839], [0.0, 0.0, 0.0, 1.0]], [[0.9866586, 0.0, 0.1628031, -30.4463428], [0.0, 1.0, 0.0, -11.5], [0.1628031, 0.0, -0.9866586, 75.2579724], [0.0, 0.0, 0.0, 1.0]], [[0.9852556, 0.0, 0.1710887, -30.6842157], [0.0, 1.0, 0.0, -11.5], [0.1710887, 0.0, -0.9852556, 75.3540654], [0.0, 0.0, 0.0, 1.0]], [[0.9837831, 0.0, 0.1793622, -30.9228876], [0.0, 1.0, 0.0, -11.5], [0.1793622, 0.0, -0.9837831, 75.448156], [0.0, 0.0, 0.0, 1.0]], [[0.9822411, 0.0, 0.1876231, -31.1623419], [0.0, 1.0, 0.0, -11.5], [0.1876231, 0.0, -0.9822411, 75.5402377], [0.0, 0.0, 0.0, 1.0]], [[0.9806297, 0.0, 0.1958707, -31.4025614], [0.0, 1.0, 0.0, -11.5], [0.1958707, 0.0, -0.9806297, 75.6303038], [0.0, 0.0, 0.0, 1.0]], [[0.9789491, 0.0, 0.2041044, -31.6435294], [0.0, 1.0, 0.0, -11.5], [0.2041044, 0.0, -0.9789491, 75.7183481], [0.0, 0.0, 0.0, 1.0]], [[0.9771994, 0.0, 0.2123238, -31.8852287], [0.0, 1.0, 0.0, -11.5], [0.2123238, 0.0, -0.9771994, 75.8043643], [0.0, 0.0, 0.0, 1.0]], [[0.9753806, 0.0, 0.2205282, -32.1276423], [0.0, 1.0, 0.0, -11.5], [0.2205282, 0.0, -0.9753806, 75.8883463], [0.0, 0.0, 0.0, 1.0]], [[0.973493, 0.0, 0.2287169, -32.3707531], [0.0, 1.0, 0.0, -11.5], [0.2287169, 0.0, -0.973493, 75.9702883], [0.0, 0.0, 0.0, 1.0]], [[0.9715366, 0.0, 0.2368896, -32.614544], [0.0, 1.0, 0.0, -11.5], [0.2368896, 0.0, -0.9715366, 76.0501844], [0.0, 0.0, 0.0, 1.0]], [[0.9695116, 0.0, 0.2450455, -32.8589976], [0.0, 1.0, 0.0, -11.5], [0.2450455, 0.0, -0.9695116, 76.128029], [0.0, 0.0, 0.0, 1.0]], [[0.9674181, 0.0, 0.2531841, -33.1040967], [0.0, 1.0, 0.0, -11.5], [0.2531841, 0.0, -0.9674181, 76.2038166], [0.0, 0.0, 0.0, 1.0]], [[0.9652563, 0.0, 0.2613048, -33.3498241], [0.0, 1.0, 0.0, -11.5], [0.2613048, 0.0, -0.9652563, 76.2775419], [0.0, 0.0, 0.0, 1.0]], [[0.9630264, 0.0, 0.2694071, -33.5961624], [0.0, 1.0, 0.0, -11.5], [0.2694071, 0.0, -0.9630264, 76.3491995], [0.0, 0.0, 0.0, 1.0]], [[0.9607284, 0.0, 0.2774903, -33.8430941], [0.0, 1.0, 0.0, -11.5], [0.2774903, 0.0, -0.9607284, 76.4187846], [0.0, 0.0, 0.0, 1.0]], [[0.9583626, 0.0, 0.285554, -34.0906018], [0.0, 1.0, 0.0, -11.5], [0.285554, 0.0, -0.9583626, 76.4862921], [0.0, 0.0, 0.0, 1.0]], [[0.9559291, 0.0, 0.2935975, -34.3386681], [0.0, 1.0, 0.0, -11.5], [0.2935975, 0.0, -0.9559291, 76.5517173], [0.0, 0.0, 0.0, 1.0]], [[0.9534282, 0.0, 0.3016202, -34.5872755], [0.0, 1.0, 0.0, -11.5], [0.3016202, 0.0, -0.9534282, 76.6150556], [0.0, 0.0, 0.0, 1.0]], [[0.9508598, 0.0, 0.3096217, -34.8364063], [0.0, 1.0, 0.0, -11.5], [0.3096217, 0.0, -0.9508598, 76.6763024], [0.0, 0.0, 0.0, 1.0]], [[0.9482244, 0.0, 0.3176013, -35.086043], [0.0, 1.0, 0.0, -11.5], [0.3176013, 0.0, -0.9482244, 76.7354536], [0.0, 0.0, 0.0, 1.0]], [[0.9455219, 0.0, 0.3255584, -35.336168], [0.0, 1.0, 0.0, -11.5], [0.3255584, 0.0, -0.9455219, 76.7925048], [0.0, 0.0, 0.0, 1.0]], [[0.9427527, 0.0, 0.3334926, -35.5867636], [0.0, 1.0, 0.0, -11.5], [0.3334926, 0.0, -0.9427527, 76.8474521], [0.0, 0.0, 0.0, 1.0]], [[0.9399169, 0.0, 0.3414032, -35.8378121], [0.0, 1.0, 0.0, -11.5], [0.3414032, 0.0, -0.9399169, 76.9002916], [0.0, 0.0, 0.0, 1.0]], [[0.9370148, 0.0, 0.3492897, -36.0892957], [0.0, 1.0, 0.0, -11.5], [0.3492897, 0.0, -0.9370148, 76.9510196], [0.0, 0.0, 0.0, 1.0]], [[0.9340465, 0.0, 0.3571515, -36.3411968], [0.0, 1.0, 0.0, -11.5], [0.3571515, 0.0, -0.9340465, 76.9996324], [0.0, 0.0, 0.0, 1.0]], [[0.9310122, 0.0, 0.3649882, -36.5934975], [0.0, 1.0, 0.0, -11.5], [0.3649882, 0.0, -0.9310122, 77.0461267], [0.0, 0.0, 0.0, 1.0]], [[0.9279121, 0.0, 0.372799, -36.84618], [0.0, 1.0, 0.0, -11.5], [0.372799, 0.0, -0.9279121, 77.0904992], [0.0, 0.0, 0.0, 1.0]], [[0.9247466, 0.0, 0.3805835, -37.0992264], [0.0, 1.0, 0.0, -11.5], [0.3805835, 0.0, -0.9247466, 77.1327466], [0.0, 0.0, 0.0, 1.0]], [[0.9215157, 0.0, 0.3883411, -37.352619], [0.0, 1.0, 0.0, -11.5], [0.3883411, 0.0, -0.9215157, 77.1728661], [0.0, 0.0, 0.0, 1.0]], [[0.9182197, 0.0, 0.3960714, -37.6063397], [0.0, 1.0, 0.0, -11.5], [0.3960714, 0.0, -0.9182197, 77.2108548], [0.0, 0.0, 0.0, 1.0]], [[0.9148589, 0.0, 0.4037736, -37.8603707], [0.0, 1.0, 0.0, -11.5], [0.4037736, 0.0, -0.9148589, 77.2467101], [0.0, 0.0, 0.0, 1.0]], [[0.9114335, 0.0, 0.4114473, -38.114694], [0.0, 1.0, 0.0, -11.5], [0.4114473, 0.0, -0.9114335, 77.2804293], [0.0, 0.0, 0.0, 1.0]], [[0.9079438, 0.0, 0.419092, -38.3692918], [0.0, 1.0, 0.0, -11.5], [0.419092, 0.0, -0.9079438, 77.3120101], [0.0, 0.0, 0.0, 1.0]], [[0.9043899, 0.0, 0.4267071, -38.6241459], [0.0, 1.0, 0.0, -11.5], [0.4267071, 0.0, -0.9043899, 77.3414503], [0.0, 0.0, 0.0, 1.0]], [[0.9007721, 0.0, 0.434292, -38.8792384], [0.0, 1.0, 0.0, -11.5], [0.434292, 0.0, -0.9007721, 77.3687479], [0.0, 0.0, 0.0, 1.0]], [[0.8970908, 0.0, 0.4418463, -39.1345513], [0.0, 1.0, 0.0, -11.5], [0.4418463, 0.0, -0.8970908, 77.3939008], [0.0, 0.0, 0.0, 1.0]], [[0.8933461, 0.0, 0.4493694, -39.3900666], [0.0, 1.0, 0.0, -11.5], [0.4493694, 0.0, -0.8933461, 77.4169073], [0.0, 0.0, 0.0, 1.0]], [[0.8895383, 0.0, 0.4568607, -39.6457662], [0.0, 1.0, 0.0, -11.5], [0.4568607, 0.0, -0.8895383, 77.4377657], [0.0, 0.0, 0.0, 1.0]], [[0.8856676, 0.0, 0.4643198, -39.901632], [0.0, 1.0, 0.0, -11.5], [0.4643198, 0.0, -0.8856676, 77.4564747], [0.0, 0.0, 0.0, 1.0]], [[0.8817345, 0.0, 0.4717461, -40.1576461], [0.0, 1.0, 0.0, -11.5], [0.4717461, 0.0, -0.8817345, 77.4730329], [0.0, 0.0, 0.0, 1.0]], [[0.877739, 0.0, 0.479139, -40.4137902], [0.0, 1.0, 0.0, -11.5], [0.479139, 0.0, -0.877739, 77.487439], [0.0, 0.0, 0.0, 1.0]], [[0.8736816, 0.0, 0.4864982, -40.6700463], [0.0, 1.0, 0.0, -11.5], [0.4864982, 0.0, -0.8736816, 77.4996922], [0.0, 0.0, 0.0, 1.0]], [[0.8695625, 0.0, 0.4938229, -40.9263964], [0.0, 1.0, 0.0, -11.5], [0.4938229, 0.0, -0.8695625, 77.5097915], [0.0, 0.0, 0.0, 1.0]], [[0.865382, 0.0, 0.5011128, -41.1828223], [0.0, 1.0, 0.0, -11.5], [0.5011128, 0.0, -0.865382, 77.5177362], [0.0, 0.0, 0.0, 1.0]], [[0.8611403, 0.0, 0.5083673, -41.4393059], [0.0, 1.0, 0.0, -11.5], [0.5083673, 0.0, -0.8611403, 77.5235257], [0.0, 0.0, 0.0, 1.0]], [[0.8568379, 0.0, 0.515586, -41.6958291], [0.0, 1.0, 0.0, -11.5], [0.515586, 0.0, -0.8568379, 77.5271597], [0.0, 0.0, 0.0, 1.0]], [[0.8524749, 0.0, 0.5227682, -41.9523737], [0.0, 1.0, 0.0, -11.5], [0.5227682, 0.0, -0.8524749, 77.5286379], [0.0, 0.0, 0.0, 1.0]], [[0.8480517, 0.0, 0.5299134, -42.2089218], [0.0, 1.0, 0.0, -11.5], [0.5299134, 0.0, -0.8480517, 77.5279602], [0.0, 0.0, 0.0, 1.0]], [[0.8435687, 0.0, 0.5370213, -42.465455], [0.0, 1.0, 0.0, -11.5], [0.5370213, 0.0, -0.8435687, 77.5251266], [0.0, 0.0, 0.0, 1.0]], [[0.8390261, 0.0, 0.5440912, -42.7219555], [0.0, 1.0, 0.0, -11.5], [0.5440912, 0.0, -0.8390261, 77.5201373], [0.0, 0.0, 0.0, 1.0]], [[0.8344242, 0.0, 0.5511228, -42.9784049], [0.0, 1.0, 0.0, -11.5], [0.5511228, 0.0, -0.8344242, 77.5129927], [0.0, 0.0, 0.0, 1.0]], [[0.8297634, 0.0, 0.5581154, -43.2347852], [0.0, 1.0, 0.0, -11.5], [0.5581154, 0.0, -0.8297634, 77.5036933], [0.0, 0.0, 0.0, 1.0]], [[0.825044, 0.0, 0.5650685, -43.4910783], [0.0, 1.0, 0.0, -11.5], [0.5650685, 0.0, -0.825044, 77.4922398], [0.0, 0.0, 0.0, 1.0]], [[0.8202663, 0.0, 0.5719818, -43.7472662], [0.0, 1.0, 0.0, -11.5], [0.5719818, 0.0, -0.8202663, 77.4786329], [0.0, 0.0, 0.0, 1.0]], [[0.8154307, 0.0, 0.5788547, -44.0033306], [0.0, 1.0, 0.0, -11.5], [0.5788547, 0.0, -0.8154307, 77.4628736], [0.0, 0.0, 0.0, 1.0]], [[0.8105375, 0.0, 0.5856867, -44.2592536], [0.0, 1.0, 0.0, -11.5], [0.5856867, 0.0, -0.8105375, 77.444963], [0.0, 0.0, 0.0, 1.0]], [[0.8055871, 0.0, 0.5924773, -44.515017], [0.0, 1.0, 0.0, -11.5], [0.5924773, 0.0, -0.8055871, 77.4249025], [0.0, 0.0, 0.0, 1.0]], [[0.8005798, 0.0, 0.5992261, -44.7706028], [0.0, 1.0, 0.0, -11.5], [0.5992261, 0.0, -0.8005798, 77.4026933], [0.0, 0.0, 0.0, 1.0]], [[0.795516, 0.0, 0.6059326, -45.025993], [0.0, 1.0, 0.0, -11.5], [0.6059326, 0.0, -0.795516, 77.3783371], [0.0, 0.0, 0.0, 1.0]], [[0.7903959, 0.0, 0.6125963, -45.2811694], [0.0, 1.0, 0.0, -11.5], [0.6125963, 0.0, -0.7903959, 77.3518356], [0.0, 0.0, 0.0, 1.0]], [[0.7852201, 0.0, 0.6192168, -45.5361142], [0.0, 1.0, 0.0, -11.5], [0.6192168, 0.0, -0.7852201, 77.3231907], [0.0, 0.0, 0.0, 1.0]], [[0.7799888, 0.0, 0.6257935, -45.7908092], [0.0, 1.0, 0.0, -11.5], [0.6257935, 0.0, -0.7799888, 77.2924044], [0.0, 0.0, 0.0, 1.0]], [[0.7747024, 0.0, 0.632326, -46.0452365], [0.0, 1.0, 0.0, -11.5], [0.632326, 0.0, -0.7747024, 77.2594789], [0.0, 0.0, 0.0, 1.0]], [[0.7693613, 0.0, 0.6388138, -46.2993781], [0.0, 1.0, 0.0, -11.5], [0.6388138, 0.0, -0.7693613, 77.2244164], [0.0, 0.0, 0.0, 1.0]], [[0.7639659, 0.0, 0.6452566, -46.5532162], [0.0, 1.0, 0.0, -11.5], [0.6452566, 0.0, -0.7639659, 77.1872195], [0.0, 0.0, 0.0, 1.0]], [[0.7585166, 0.0, 0.6516538, -46.8067326], [0.0, 1.0, 0.0, -11.5], [0.6516538, 0.0, -0.7585166, 77.1478908], [0.0, 0.0, 0.0, 1.0]], [[0.7530136, 0.0, 0.6580049, -47.0599097], [0.0, 1.0, 0.0, -11.5], [0.6580049, 0.0, -0.7530136, 77.1064331], [0.0, 0.0, 0.0, 1.0]], [[0.7474575, 0.0, 0.6643096, -47.3127294], [0.0, 1.0, 0.0, -11.5], [0.6643096, 0.0, -0.7474575, 77.0628493], [0.0, 0.0, 0.0, 1.0]], [[0.7418486, 0.0, 0.6705674, -47.5651739], [0.0, 1.0, 0.0, -11.5], [0.6705674, 0.0, -0.7418486, 77.0171424], [0.0, 0.0, 0.0, 1.0]], [[0.7361873, 0.0, 0.6767778, -47.8172254], [0.0, 1.0, 0.0, -11.5], [0.6767778, 0.0, -0.7361873, 76.9693158], [0.0, 0.0, 0.0, 1.0]], [[0.7304741, 0.0, 0.6829404, -48.0688661], [0.0, 1.0, 0.0, -11.5], [0.6829404, 0.0, -0.7304741, 76.9193727], [0.0, 0.0, 0.0, 1.0]], [[0.7247092, 0.0, 0.6890548, -48.3200782], [0.0, 1.0, 0.0, -11.5], [0.6890548, 0.0, -0.7247092, 76.8673168], [0.0, 0.0, 0.0, 1.0]], [[0.7188932, 0.0, 0.6951206, -48.570844], [0.0, 1.0, 0.0, -11.5], [0.6951206, 0.0, -0.7188932, 76.8131516], [0.0, 0.0, 0.0, 1.0]], [[0.7130264, 0.0, 0.7011372, -48.8211458], [0.0, 1.0, 0.0, -11.5], [0.7011372, 0.0, -0.7130264, 76.7568811], [0.0, 0.0, 0.0, 1.0]], [[0.7071092, 0.0, 0.7071044, -49.0709659], [0.0, 1.0, 0.0, -11.5], [0.7071044, 0.0, -0.7071092, 76.6985091], [0.0, 0.0, 0.0, 1.0]], [[0.7011421, 0.0, 0.7130216, -49.3202866], [0.0, 1.0, 0.0, -11.5], [0.7130216, 0.0, -0.7011421, 76.6380398], [0.0, 0.0, 0.0, 1.0]], [[0.6951255, 0.0, 0.7188884, -49.5690904], [0.0, 1.0, 0.0, -11.5], [0.7188884, 0.0, -0.6951255, 76.5754775], [0.0, 0.0, 0.0, 1.0]], [[0.6890598, 0.0, 0.7247045, -49.8173596], [0.0, 1.0, 0.0, -11.5], [0.7247045, 0.0, -0.6890598, 76.5108266], [0.0, 0.0, 0.0, 1.0]], [[0.6829454, 0.0, 0.7304694, -50.0650768], [0.0, 1.0, 0.0, -11.5], [0.7304694, 0.0, -0.6829454, 76.4440917], [0.0, 0.0, 0.0, 1.0]], [[0.6767829, 0.0, 0.7361827, -50.3122244], [0.0, 1.0, 0.0, -11.5], [0.7361827, 0.0, -0.6767829, 76.3752775], [0.0, 0.0, 0.0, 1.0]], [[0.6705725, 0.0, 0.741844, -50.558785], [0.0, 1.0, 0.0, -11.5], [0.741844, 0.0, -0.6705725, 76.3043887], [0.0, 0.0, 0.0, 1.0]], [[0.6643147, 0.0, 0.747453, -50.8047412], [0.0, 1.0, 0.0, -11.5], [0.747453, 0.0, -0.6643147, 76.2314305], [0.0, 0.0, 0.0, 1.0]], [[0.6580101, 0.0, 0.7530091, -51.0500757], [0.0, 1.0, 0.0, -11.5], [0.7530091, 0.0, -0.6580101, 76.1564081], [0.0, 0.0, 0.0, 1.0]], [[0.651659, 0.0, 0.7585121, -51.294771], [0.0, 1.0, 0.0, -11.5], [0.7585121, 0.0, -0.651659, 76.0793266], [0.0, 0.0, 0.0, 1.0]], [[0.6452618, 0.0, 0.7639615, -51.5388099], [0.0, 1.0, 0.0, -11.5], [0.7639615, 0.0, -0.6452618, 76.0001915], [0.0, 0.0, 0.0, 1.0]], [[0.6388191, 0.0, 0.769357, -51.7821752], [0.0, 1.0, 0.0, -11.5], [0.769357, 0.0, -0.6388191, 75.9190084], [0.0, 0.0, 0.0, 1.0]], [[0.6323313, 0.0, 0.7746981, -52.0248497], [0.0, 1.0, 0.0, -11.5], [0.7746981, 0.0, -0.6323313, 75.8357831], [0.0, 0.0, 0.0, 1.0]], [[0.6257988, 0.0, 0.7799845, -52.2668162], [0.0, 1.0, 0.0, -11.5], [0.7799845, 0.0, -0.6257988, 75.7505215], [0.0, 0.0, 0.0, 1.0]], [[0.6192221, 0.0, 0.7852158, -52.5080577], [0.0, 1.0, 0.0, -11.5], [0.7852158, 0.0, -0.6192221, 75.6632295], [0.0, 0.0, 0.0, 1.0]], [[0.6126018, 0.0, 0.7903917, -52.7485571], [0.0, 1.0, 0.0, -11.5], [0.7903917, 0.0, -0.6126018, 75.5739133], [0.0, 0.0, 0.0, 1.0]], [[0.6059381, 0.0, 0.7955118, -52.9882975], [0.0, 1.0, 0.0, -11.5], [0.7955118, 0.0, -0.6059381, 75.4825792], [0.0, 0.0, 0.0, 1.0]], [[0.5992316, 0.0, 0.8005757, -53.2272618], [0.0, 1.0, 0.0, -11.5], [0.8005757, 0.0, -0.5992316, 75.3892337], [0.0, 0.0, 0.0, 1.0]], [[0.5924829, 0.0, 0.805583, -53.4654333], [0.0, 1.0, 0.0, -11.5], [0.805583, 0.0, -0.5924829, 75.2938834], [0.0, 0.0, 0.0, 1.0]], [[0.5856923, 0.0, 0.8105335, -53.7027952], [0.0, 1.0, 0.0, -11.5], [0.8105335, 0.0, -0.5856923, 75.196535], [0.0, 0.0, 0.0, 1.0]], [[0.5788603, 0.0, 0.8154267, -53.9393306], [0.0, 1.0, 0.0, -11.5], [0.8154267, 0.0, -0.5788603, 75.0971953], [0.0, 0.0, 0.0, 1.0]], [[0.5719874, 0.0, 0.8202624, -54.1750228], [0.0, 1.0, 0.0, -11.5], [0.8202624, 0.0, -0.5719874, 74.9958715], [0.0, 0.0, 0.0, 1.0]], [[0.5650742, 0.0, 0.8250401, -54.4098552], [0.0, 1.0, 0.0, -11.5], [0.8250401, 0.0, -0.5650742, 74.8925706], [0.0, 0.0, 0.0, 1.0]], [[0.558121, 0.0, 0.8297595, -54.6438113], [0.0, 1.0, 0.0, -11.5], [0.8297595, 0.0, -0.558121, 74.7872999], [0.0, 0.0, 0.0, 1.0]], [[0.5511285, 0.0, 0.8344204, -54.8768744], [0.0, 1.0, 0.0, -11.5], [0.8344204, 0.0, -0.5511285, 74.6800669], [0.0, 0.0, 0.0, 1.0]], [[0.544097, 0.0, 0.8390223, -55.1090283], [0.0, 1.0, 0.0, -11.5], [0.8390223, 0.0, -0.544097, 74.5708792], [0.0, 0.0, 0.0, 1.0]], [[0.5370271, 0.0, 0.843565, -55.3402563], [0.0, 1.0, 0.0, -11.5], [0.843565, 0.0, -0.5370271, 74.4597444], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, 0.0, 0.8480481, -55.5705423], [0.0, 1.0, 0.0, -11.5], [0.8480481, 0.0, -0.5299193, 74.3466704], [0.0, 0.0, 0.0, 1.0]]])[n]) use_front();
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-43, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -97.3], [0.0, -1.0, 0.0, -10.5], [1.0, 0.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-83, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -105.35], [1.0, 0.0, 0.0, -10.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=12,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([-48, 0, -48]*separation) multmatrix([[0.0, 0.0, 1.0, -87.55], [1.0, 0.0, 0.0, -19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=20,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -71.75], [1.0, 0.0, 0.0, -19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -52.5], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -37.5], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -17.9], [0.0, 1.0, 0.0, 22.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -17.9], [0.0, 1.0, 0.0, 37.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") color("#00B1B7") translate([0, 45, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -47.75], [0.0, 0.0, 1.0, 23.5], [0.0, 1.0, 0.0, 29.75], [0.0, 0.0, 0.0, 1.0]]) use_far();
if(select=="all" || select=="arms") color("#00B1B7") translate([0, 24, 8]*separation) multmatrix(([[[0.9999925, 0.0, 0.0038632, -26.1005638], [0.0, -1.0, 0.0, 11.5], [0.0038632, 0.0, -0.9999925, 73.0616179], [0.0, 0.0, 0.0, 1.0]], [[0.9998643, 0.0, 0.0164712, -26.4304208], [0.0, -1.0, 0.0, 11.5], [0.0164712, 0.0, -0.9998643, 73.2600115], [0.0, 0.0, 0.0, 1.0]], [[0.999575, 0.0, 0.0291532, -26.7647834], [0.0, -1.0, 0.0, 11.5], [0.0291532, 0.0, -0.999575, 73.4553997], [0.0, 0.0, 0.0, 1.0]], [[0.9991215, 0.0, 0.0419062, -27.1036176], [0.0, -1.0, 0.0, 11.5], [0.0419062, 0.0, -0.9991215, 73.6476602], [0.0, 0.0, 0.0, 1.0]], [[0.9985013, 0.0, 0.0547272, -27.4468851], [0.0, -1.0, 0.0, 11.5], [0.0547272, 0.0, -0.9985013, 73.8366698], [0.0, 0.0, 0.0, 1.0]], [[0.9977116, 0.0, 0.0676127, -27.7945432], [0.0, -1.0, 0.0, 11.5], [0.0676127, 0.0, -0.9977116, 74.0223055], [0.0, 0.0, 0.0, 1.0]], [[0.9967498, 0.0, 0.0805593, -28.1465444], [0.0, -1.0, 0.0, 11.5], [0.0805593, 0.0, -0.9967498, 74.2044439], [0.0, 0.0, 0.0, 1.0]], [[0.9956133, 0.0, 0.0935635, -28.5028369], [0.0, -1.0, 0.0, 11.5], [0.0935635, 0.0, -0.9956133, 74.3829617], [0.0, 0.0, 0.0, 1.0]], [[0.9942997, 0.0, 0.1066215, -28.8633644], [0.0, -1.0, 0.0, 11.5], [0.1066215, 0.0, -0.9942997, 74.5577358], [0.0, 0.0, 0.0, 1.0]], [[0.9928065, 0.0, 0.1197296, -29.2280658], [0.0, -1.0, 0.0, 11.5], [0.1197296, 0.0, -0.9928065, 74.728644], [0.0, 0.0, 0.0, 1.0]], [[0.9911316, 0.0, 0.1328839, -29.5968754], [0.0, -1.0, 0.0, 11.5], [0.1328839, 0.0, -0.9911316, 74.8955642], [0.0, 0.0, 0.0, 1.0]], [[0.9892727, 0.0, 0.1460803, -29.969723], [0.0, -1.0, 0.0, 11.5], [0.1460803, 0.0, -0.9892727, 75.0583755], [0.0, 0.0, 0.0, 1.0]], [[0.9872279, 0.0, 0.1593146, -30.3465338], [0.0, -1.0, 0.0, 11.5], [0.1593146, 0.0, -0.9872279, 75.2169581], [0.0, 0.0, 0.0, 1.0]], [[0.984995, 0.0, 0.1725826, -30.7272281], [0.0, -1.0, 0.0, 11.5], [0.1725826, 0.0, -0.984995, 75.3711934], [0.0, 0.0, 0.0, 1.0]], [[0.9825724, 0.0, 0.18588, -31.1117221], [0.0, -1.0, 0.0, 11.5], [0.18588, 0.0, -0.9825724, 75.5209643], [0.0, 0.0, 0.0, 1.0]], [[0.9799584, 0.0, 0.1992024, -31.4999271], [0.0, -1.0, 0.0, 11.5], [0.1992024, 0.0, -0.9799584, 75.6661555], [0.0, 0.0, 0.0, 1.0]], [[0.9771513, 0.0, 0.212545, -31.89175], [0.0, -1.0, 0.0, 11.5], [0.212545, 0.0, -0.9771513, 75.8066534], [0.0, 0.0, 0.0, 1.0]], [[0.9741497, 0.0, 0.2259034, -32.2870932], [0.0, -1.0, 0.0, 11.5], [0.2259034, 0.0, -0.9741497, 75.9423469], [0.0, 0.0, 0.0, 1.0]], [[0.9709524, 0.0, 0.2392728, -32.6858549], [0.0, -1.0, 0.0, 11.5], [0.2392728, 0.0, -0.9709524, 76.0731268], [0.0, 0.0, 0.0, 1.0]], [[0.9675582, 0.0, 0.2526484, -33.0879286], [0.0, -1.0, 0.0, 11.5], [0.2526484, 0.0, -0.9675582, 76.1988867], [0.0, 0.0, 0.0, 1.0]], [[0.963966, 0.0, 0.2660254, -33.493204], [0.0, -1.0, 0.0, 11.5], [0.2660254, 0.0, -0.963966, 76.3195229], [0.0, 0.0, 0.0, 1.0]], [[0.9601751, 0.0, 0.2793988, -33.9015664], [0.0, -1.0, 0.0, 11.5], [0.2793988, 0.0, -0.9601751, 76.4349346], [0.0, 0.0, 0.0, 1.0]], [[0.9561848, 0.0, 0.2927636, -34.3128971], [0.0, -1.0, 0.0, 11.5], [0.2927636, 0.0, -0.9561848, 76.5450241], [0.0, 0.0, 0.0, 1.0]], [[0.9519946, 0.0, 0.3061149, -34.7270735], [0.0, -1.0, 0.0, 11.5], [0.3061149, 0.0, -0.9519946, 76.6496971], [0.0, 0.0, 0.0, 1.0]], [[0.947604, 0.0, 0.3194474, -35.1439692], [0.0, -1.0, 0.0, 11.5], [0.3194474, 0.0, -0.947604, 76.7488629], [0.0, 0.0, 0.0, 1.0]], [[0.9430129, 0.0, 0.3327562, -35.5634541], [0.0, -1.0, 0.0, 11.5], [0.3327562, 0.0, -0.9430129, 76.8424342], [0.0, 0.0, 0.0, 1.0]], [[0.9382213, 0.0, 0.3460359, -35.9853946], [0.0, -1.0, 0.0, 11.5], [0.3460359, 0.0, -0.9382213, 76.9303278], [0.0, 0.0, 0.0, 1.0]], [[0.9332292, 0.0, 0.3592816, -36.4096536], [0.0, -1.0, 0.0, 11.5], [0.3592816, 0.0, -0.9332292, 77.0124645], [0.0, 0.0, 0.0, 1.0]], [[0.9280371, 0.0, 0.3724879, -36.8360911], [0.0, -1.0, 0.0, 11.5], [0.3724879, 0.0, -0.9280371, 77.0887694], [0.0, 0.0, 0.0, 1.0]], [[0.9226453, 0.0, 0.3856496, -37.2645638], [0.0, -1.0, 0.0, 11.5], [0.3856496, 0.0, -0.9226453, 77.1591718], [0.0, 0.0, 0.0, 1.0]], [[0.9170547, 0.0, 0.3987615, -37.6949254], [0.0, -1.0, 0.0, 11.5], [0.3987615, 0.0, -0.9170547, 77.2236055], [0.0, 0.0, 0.0, 1.0]], [[0.9112659, 0.0, 0.4118185, -38.1270271], [0.0, -1.0, 0.0, 11.5], [0.4118185, 0.0, -0.9112659, 77.2820092], [0.0, 0.0, 0.0, 1.0]], [[0.90528, 0.0, 0.4248153, -38.5607178], [0.0, -1.0, 0.0, 11.5], [0.4248153, 0.0, -0.90528, 77.3343261], [0.0, 0.0, 0.0, 1.0]], [[0.8990983, 0.0, 0.4377468, -38.9958437], [0.0, -1.0, 0.0, 11.5], [0.4377468, 0.0, -0.8990983, 77.3805044], [0.0, 0.0, 0.0, 1.0]], [[0.892722, 0.0, 0.4506078, -39.4322491], [0.0, -1.0, 0.0, 11.5], [0.4506078, 0.0, -0.892722, 77.4204973], [0.0, 0.0, 0.0, 1.0]], [[0.8861528, 0.0, 0.4633931, -39.8697765], [0.0, -1.0, 0.0, 11.5], [0.4633931, 0.0, -0.8861528, 77.4542632], [0.0, 0.0, 0.0, 1.0]], [[0.8793923, 0.0, 0.4760978, -40.3082665], [0.0, -1.0, 0.0, 11.5], [0.4760978, 0.0, -0.8793923, 77.4817657], [0.0, 0.0, 0.0, 1.0]], [[0.8724425, 0.0, 0.4887168, -40.7475586], [0.0, -1.0, 0.0, 11.5], [0.4887168, 0.0, -0.8724425, 77.5029735], [0.0, 0.0, 0.0, 1.0]], [[0.8653053, 0.0, 0.5012452, -41.1874908], [0.0, -1.0, 0.0, 11.5], [0.5012452, 0.0, -0.8653053, 77.5178608], [0.0, 0.0, 0.0, 1.0]], [[0.857983, 0.0, 0.513678, -41.6279002], [0.0, -1.0, 0.0, 11.5], [0.513678, 0.0, -0.857983, 77.5264073], [0.0, 0.0, 0.0, 1.0]], [[0.8504781, 0.0, 0.5260105, -42.0686232], [0.0, -1.0, 0.0, 11.5], [0.5260105, 0.0, -0.8504781, 77.5285979], [0.0, 0.0, 0.0, 1.0]], [[0.842793, 0.0, 0.5382378, -42.5094955], [0.0, -1.0, 0.0, 11.5], [0.5382378, 0.0, -0.842793, 77.5244232], [0.0, 0.0, 0.0, 1.0]], [[0.8349305, 0.0, 0.5503554, -42.9503528], [0.0, -1.0, 0.0, 11.5], [0.5503554, 0.0, -0.8349305, 77.5138793], [0.0, 0.0, 0.0, 1.0]], [[0.8268934, 0.0, 0.5623587, -43.3910305], [0.0, -1.0, 0.0, 11.5], [0.5623587, 0.0, -0.8268934, 77.4969676], [0.0, 0.0, 0.0, 1.0]], [[0.8186848, 0.0, 0.5742431, -43.8313642], [0.0, -1.0, 0.0, 11.5], [0.5742431, 0.0, -0.8186848, 77.4736953], [0.0, 0.0, 0.0, 1.0]], [[0.8103078, 0.0, 0.5860044, -44.2711901], [0.0, -1.0, 0.0, 11.5], [0.5860044, 0.0, -0.8103078, 77.4440749], [0.0, 0.0, 0.0, 1.0]], [[0.8017658, 0.0, 0.5976384, -44.7103449], [0.0, -1.0, 0.0, 11.5], [0.5976384, 0.0, -0.8017658, 77.4081244], [0.0, 0.0, 0.0, 1.0]], [[0.7930621, 0.0, 0.6091408, -45.1486662], [0.0, -1.0, 0.0, 11.5], [0.6091408, 0.0, -0.7930621, 77.3658674], [0.0, 0.0, 0.0, 1.0]], [[0.7842004, 0.0, 0.6205077, -45.5859927], [0.0, -1.0, 0.0, 11.5], [0.6205077, 0.0, -0.7842004, 77.3173326], [0.0, 0.0, 0.0, 1.0]], [[0.7751843, 0.0, 0.6317351, -46.0221644], [0.0, -1.0, 0.0, 11.5], [0.6317351, 0.0, -0.7751843, 77.2625543], [0.0, 0.0, 0.0, 1.0]], [[0.7660177, 0.0, 0.6428195, -46.457023], [0.0, -1.0, 0.0, 11.5], [0.6428195, 0.0, -0.7660177, 77.2015719], [0.0, 0.0, 0.0, 1.0]], [[0.7567045, 0.0, 0.6537571, -46.8904119], [0.0, -1.0, 0.0, 11.5], [0.6537571, 0.0, -0.7567045, 77.13443], [0.0, 0.0, 0.0, 1.0]], [[0.7472487, 0.0, 0.6645445, -47.3221763], [0.0, -1.0, 0.0, 11.5], [0.6645445, 0.0, -0.7472487, 77.0611783], [0.0, 0.0, 0.0, 1.0]], [[0.7376545, 0.0, 0.6751783, -47.7521639], [0.0, -1.0, 0.0, 11.5], [0.6751783, 0.0, -0.7376545, 76.9818714], [0.0, 0.0, 0.0, 1.0]], [[0.7279262, 0.0, 0.6856555, -48.1802246], [0.0, -1.0, 0.0, 11.5], [0.6856555, 0.0, -0.7279262, 76.8965688], [0.0, 0.0, 0.0, 1.0]], [[0.718068, 0.0, 0.695973, -48.6062108], [0.0, -1.0, 0.0, 11.5], [0.695973, 0.0, -0.718068, 76.8053347], [0.0, 0.0, 0.0, 1.0]], [[0.7080843, 0.0, 0.7061279, -49.0299778], [0.0, -1.0, 0.0, 11.5], [0.7061279, 0.0, -0.7080843, 76.7082381], [0.0, 0.0, 0.0, 1.0]], [[0.6979796, 0.0, 0.7161176, -49.4513838], [0.0, -1.0, 0.0, 11.5], [0.7161176, 0.0, -0.6979796, 76.6053522], [0.0, 0.0, 0.0, 1.0]], [[0.6877586, 0.0, 0.7259395, -49.8702901], [0.0, -1.0, 0.0, 11.5], [0.7259395, 0.0, -0.6877586, 76.4967546], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, 0.0, 0.2454545, -32.8712886], [0.0, -1.0, 0.0, 11.5], [0.2454545, 0.0, -0.9694081, 76.1318834], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, 0.0, 0.2545455, -33.1452088], [0.0, -1.0, 0.0, 11.5], [0.2545455, 0.0, -0.9670608, 76.2163084], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, 0.0, 0.2636364, -33.4205913], [0.0, -1.0, 0.0, 11.5], [0.2636364, 0.0, -0.9646221, 76.2983574], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, 0.0, 0.2727273, -33.6974469], [0.0, -1.0, 0.0, 11.5], [0.2727273, 0.0, -0.9620914, 76.3780124], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, 0.0, 0.2818182, -33.9757875], [0.0, -1.0, 0.0, 11.5], [0.2818182, 0.0, -0.9594678, 76.4552544], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, 0.0, 0.2909091, -34.2556252], [0.0, -1.0, 0.0, 11.5], [0.2909091, 0.0, -0.9567507, 76.5300636], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, 0.0, 0.3, -34.5369728], [0.0, -1.0, 0.0, 11.5], [0.3, 0.0, -0.9539392, 76.6024192], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, 0.0, 0.3090909, -34.8198437], [0.0, -1.0, 0.0, 11.5], [0.3090909, 0.0, -0.9510325, 76.6722995], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, 0.0, 0.3181818, -35.1042519], [0.0, -1.0, 0.0, 11.5], [0.3181818, 0.0, -0.9480297, 76.7396815], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, 0.0, 0.3272727, -35.3902121], [0.0, -1.0, 0.0, 11.5], [0.3272727, 0.0, -0.9449299, 76.8045417], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, 0.0, 0.3363636, -35.6777396], [0.0, -1.0, 0.0, 11.5], [0.3363636, 0.0, -0.9417322, 76.8668549], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, 0.0, 0.3454545, -35.9668504], [0.0, -1.0, 0.0, 11.5], [0.3454545, 0.0, -0.9384355, 76.9265953], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, 0.0, 0.3545455, -36.2575613], [0.0, -1.0, 0.0, 11.5], [0.3545455, 0.0, -0.9350388, 76.9837356], [0.0, 0.0, 0.0, 1.0]], [[0.931541, 0.0, 0.3636364, -36.5498898], [0.0, -1.0, 0.0, 11.5], [0.3636364, 0.0, -0.931541, 77.0382473], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, 0.0, 0.3727273, -36.8438541], [0.0, -1.0, 0.0, 11.5], [0.3727273, 0.0, -0.9279409, 77.0901007], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, 0.0, 0.3818182, -37.1394734], [0.0, -1.0, 0.0, 11.5], [0.3818182, 0.0, -0.9242375, 77.1392648], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, 0.0, 0.3909091, -37.4367677], [0.0, -1.0, 0.0, 11.5], [0.3909091, 0.0, -0.9204293, 77.1857071], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, 0.0, 0.4, -37.7357578], [0.0, -1.0, 0.0, 11.5], [0.4, 0.0, -0.9165151, 77.2293936], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, 0.0, 0.4090909, -38.0364655], [0.0, -1.0, 0.0, 11.5], [0.4090909, 0.0, -0.9124936, 77.270289], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, 0.0, 0.4181818, -38.3389137], [0.0, -1.0, 0.0, 11.5], [0.4181818, 0.0, -0.9083633, 77.3083561], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, 0.0, 0.4272727, -38.6431263], [0.0, -1.0, 0.0, 11.5], [0.4272727, 0.0, -0.9041228, 77.3435561], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, 0.0, 0.4363636, -38.9491281], [0.0, -1.0, 0.0, 11.5], [0.4363636, 0.0, -0.8997704, 77.3758486], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, 0.0, 0.4454545, -39.2569453], [0.0, -1.0, 0.0, 11.5], [0.4454545, 0.0, -0.8953046, 77.4051912], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, 0.0, 0.4545455, -39.5666051], [0.0, -1.0, 0.0, 11.5], [0.4545455, 0.0, -0.8907235, 77.4315394], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, 0.0, 0.4636364, -39.8781362], [0.0, -1.0, 0.0, 11.5], [0.4636364, 0.0, -0.8860256, 77.4548468], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, 0.0, 0.4727273, -40.1915685], [0.0, -1.0, 0.0, 11.5], [0.4727273, 0.0, -0.8812088, 77.4750648], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, 0.0, 0.4818182, -40.5069333], [0.0, -1.0, 0.0, 11.5], [0.4818182, 0.0, -0.8762712, 77.4921425], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, 0.0, 0.4909091, -40.8242635], [0.0, -1.0, 0.0, 11.5], [0.4909091, 0.0, -0.8712108, 77.5060264], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, 0.0, 0.5, -41.1435935], [0.0, -1.0, 0.0, 11.5], [0.5, 0.0, -0.8660254, 77.5166605], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, 0.0, 0.5090909, -41.4649596], [0.0, -1.0, 0.0, 11.5], [0.5090909, 0.0, -0.8607128, 77.5239862], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, 0.0, 0.5181818, -41.7883995], [0.0, -1.0, 0.0, 11.5], [0.5181818, 0.0, -0.8552705, 77.5279417], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, 0.0, 0.5272727, -42.1139532], [0.0, -1.0, 0.0, 11.5], [0.5272727, 0.0, -0.8496961, 77.5284624], [0.0, 0.0, 0.0, 1.0]], [[0.843987, 0.0, 0.5363636, -42.4416626], [0.0, -1.0, 0.0, 11.5], [0.5363636, 0.0, -0.843987, 77.5254801], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, 0.0, 0.5454545, -42.7715717], [0.0, -1.0, 0.0, 11.5], [0.5454545, 0.0, -0.8381404, 77.5189233], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, 0.0, 0.5545455, -43.1037269], [0.0, -1.0, 0.0, 11.5], [0.5545455, 0.0, -0.8321534, 77.5087166], [0.0, 0.0, 0.0, 1.0]], [[0.826023, 0.0, 0.5636364, -43.4381769], [0.0, -1.0, 0.0, 11.5], [0.5636364, 0.0, -0.826023, 77.4947807], [0.0, 0.0, 0.0, 1.0]], [[0.819746, 0.0, 0.5727273, -43.7749734], [0.0, -1.0, 0.0, 11.5], [0.5727273, 0.0, -0.819746, 77.4770318], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, 0.0, 0.5818182, -44.1141706], [0.0, -1.0, 0.0, 11.5], [0.5818182, 0.0, -0.8133189, 77.4553818], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, 0.0, 0.5909091, -44.4558259], [0.0, -1.0, 0.0, 11.5], [0.5909091, 0.0, -0.8067382, 77.4297374], [0.0, 0.0, 0.0, 1.0]], [[0.8, 0.0, 0.6, -44.8], [0.0, -1.0, 0.0, 11.5], [0.6, 0.0, -0.8, 77.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, 0.0, 0.6090909, -45.146757], [0.0, -1.0, 0.0, 11.5], [0.6090909, 0.0, -0.7931004, 77.3660653], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, 0.0, 0.6181818, -45.496165], [0.0, -1.0, 0.0, 11.5], [0.6181818, 0.0, -0.7860351, 77.3278227], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, 0.0, 0.6272727, -45.8482962], [0.0, -1.0, 0.0, 11.5], [0.6272727, 0.0, -0.7787997, 77.2851551], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, 0.0, 0.6363636, -46.2032271], [0.0, -1.0, 0.0, 11.5], [0.6363636, 0.0, -0.7713892, 77.2379378], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, 0.0, 0.6454545, -46.5610392], [0.0, -1.0, 0.0, 11.5], [0.6454545, 0.0, -0.7637987, 77.1860385], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, 0.0, 0.6545455, -46.9218194], [0.0, -1.0, 0.0, 11.5], [0.6545455, 0.0, -0.7560227, 77.1293162], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, 0.0, 0.6636364, -47.2856602], [0.0, -1.0, 0.0, 11.5], [0.6636364, 0.0, -0.7480553, 77.0676204], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, 0.0, 0.6727273, -47.6526604], [0.0, -1.0, 0.0, 11.5], [0.6727273, 0.0, -0.7398905, 77.0007905], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, 0.0, 0.6818182, -48.0229259], [0.0, -1.0, 0.0, 11.5], [0.6818182, 0.0, -0.7315217, 76.9286546], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, 0.0, 0.6909091, -48.39657], [0.0, -1.0, 0.0, 11.5], [0.6909091, 0.0, -0.7229416, 76.8510283], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, 0.0, 0.7, -48.7737145], [0.0, -1.0, 0.0, 11.5], [0.7, 0.0, -0.7141428, 76.7677139], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, 0.0, 0.7090909, -49.1544905], [0.0, -1.0, 0.0, 11.5], [0.7090909, 0.0, -0.7051171, 76.6784984], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, 0.0, 0.7181818, -49.5390393], [0.0, -1.0, 0.0, 11.5], [0.7181818, 0.0, -0.6958555, 76.5831521], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, 0.0, 0.7272727, -49.9275135], [0.0, -1.0, 0.0, 11.5], [0.7272727, 0.0, -0.6863486, 76.4814268], [0.0, 0.0, 0.0, 1.0]], [[0.676586, 0.0, 0.7363636, -50.3200788], [0.0, -1.0, 0.0, 11.5], [0.7363636, 0.0, -0.676586, 76.3730538], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, 0.0, 0.7454545, -50.7169147], [0.0, -1.0, 0.0, 11.5], [0.7454545, 0.0, -0.6665565, 76.2577408], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, 0.0, 0.7545455, -51.1182172], [0.0, -1.0, 0.0, 11.5], [0.7545455, 0.0, -0.6562478, 76.1351697], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, 0.0, 0.7636364, -51.5242002], [0.0, -1.0, 0.0, 11.5], [0.7636364, 0.0, -0.6456466, 76.0049929], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, 0.0, 0.7727273, -51.9350981], [0.0, -1.0, 0.0, 11.5], [0.7727273, 0.0, -0.6347382, 75.8668291], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, 0.0, 0.7818182, -52.351169], [0.0, -1.0, 0.0, 11.5], [0.7818182, 0.0, -0.6235065, 75.7202594], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, 0.0, 0.7909091, -52.7726977], [0.0, -1.0, 0.0, 11.5], [0.7909091, 0.0, -0.6119337, 75.5648207], [0.0, 0.0, 0.0, 1.0]], [[0.6, 0.0, 0.8, -53.2], [0.0, -1.0, 0.0, 11.5], [0.8, 0.0, -0.6, 75.4], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, 0.0, 0.8090909, -53.6334276], [0.0, -1.0, 0.0, 11.5], [0.8090909, 0.0, -0.5876835, 75.2252256], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, 0.0, 0.8181818, -54.0733741], [0.0, -1.0, 0.0, 11.5], [0.8181818, 0.0, -0.5749596, 75.039858], [0.0, 0.0, 0.0, 1.0]], [[0.5618005, 0.0, 0.8272727, -54.5202824], [0.0, -1.0, 0.0, 11.5], [0.8272727, 0.0, -0.5618005, 74.8431774], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, 0.0, 0.8480481, -55.5705423], [0.0, -1.0, 0.0, 11.5], [0.8480481, 0.0, -0.5299193, 74.3466704], [0.0, 0.0, 0.0, 1.0]], [[0.9999925, 0.0, 0.0038632, -26.1005638], [0.0, -1.0, 0.0, 11.5], [0.0038632, 0.0, -0.9999925, 73.0616179], [0.0, 0.0, 0.0, 1.0]], [[0.9999248, 0.0, 0.0122665, -26.3201331], [0.0, -1.0, 0.0, 11.5], [0.0122665, 0.0, -0.9999248, 73.194308], [0.0, 0.0, 0.0, 1.0]], [[0.9997864, 0.0, 0.0206689, -26.5408097], [0.0, -1.0, 0.0, 11.5], [0.0206689, 0.0, -0.9997864, 73.3251483], [0.0, 0.0, 0.0, 1.0]], [[0.9995774, 0.0, 0.0290699, -26.762578], [0.0, -1.0, 0.0, 11.5], [0.0290699, 0.0, -0.9995774, 73.4541296], [0.0, 0.0, 0.0, 1.0]], [[0.9992978, 0.0, 0.0374687, -26.9854224], [0.0, -1.0, 0.0, 11.5], [0.0374687, 0.0, -0.9992978, 73.5812426], [0.0, 0.0, 0.0, 1.0]], [[0.9989476, 0.0, 0.045865, -27.2093271], [0.0, -1.0, 0.0, 11.5], [0.045865, 0.0, -0.9989476, 73.7064785], [0.0, 0.0, 0.0, 1.0]], [[0.998527, 0.0, 0.054258, -27.4342763], [0.0, -1.0, 0.0, 11.5], [0.054258, 0.0, -0.998527, 73.8298284], [0.0, 0.0, 0.0, 1.0]], [[0.9980357, 0.0, 0.0626472, -27.6602542], [0.0, -1.0, 0.0, 11.5], [0.0626472, 0.0, -0.9980357, 73.9512836], [0.0, 0.0, 0.0, 1.0]], [[0.997474, 0.0, 0.0710319, -27.8872447], [0.0, -1.0, 0.0, 11.5], [0.0710319, 0.0, -0.997474, 74.0708356], [0.0, 0.0, 0.0, 1.0]], [[0.9968419, 0.0, 0.0794116, -28.1152318], [0.0, -1.0, 0.0, 11.5], [0.0794116, 0.0, -0.9968419, 74.1884757], [0.0, 0.0, 0.0, 1.0]], [[0.9961394, 0.0, 0.0877858, -28.3441995], [0.0, -1.0, 0.0, 11.5], [0.0877858, 0.0, -0.9961394, 74.3041959], [0.0, 0.0, 0.0, 1.0]], [[0.9953665, 0.0, 0.0961537, -28.5741316], [0.0, -1.0, 0.0, 11.5], [0.0961537, 0.0, -0.9953665, 74.4179878], [0.0, 0.0, 0.0, 1.0]], [[0.9945233, 0.0, 0.1045148, -28.8050117], [0.0, -1.0, 0.0, 11.5], [0.1045148, 0.0, -0.9945233, 74.5298435], [0.0, 0.0, 0.0, 1.0]], [[0.9936099, 0.0, 0.1128686, -29.0368237], [0.0, -1.0, 0.0, 11.5], [0.1128686, 0.0, -0.9936099, 74.6397551], [0.0, 0.0, 0.0, 1.0]], [[0.9926264, 0.0, 0.1212143, -29.2695512], [0.0, -1.0, 0.0, 11.5], [0.1212143, 0.0, -0.9926264, 74.7477147], [0.0, 0.0, 0.0, 1.0]], [[0.9915727, 0.0, 0.1295516, -29.5031777], [0.0, -1.0, 0.0, 11.5], [0.1295516, 0.0, -0.9915727, 74.8537149], [0.0, 0.0, 0.0, 1.0]], [[0.990449, 0.0, 0.1378796, -29.7376867], [0.0, -1.0, 0.0, 11.5], [0.1378796, 0.0, -0.990449, 74.957748], [0.0, 0.0, 0.0, 1.0]], [[0.9892554, 0.0, 0.146198, -29.9730616], [0.0, -1.0, 0.0, 11.5], [0.146198, 0.0, -0.9892554, 75.0598067], [0.0, 0.0, 0.0, 1.0]], [[0.9879919, 0.0, 0.154506, -30.2092859], [0.0, -1.0, 0.0, 11.5], [0.154506, 0.0, -0.9879919, 75.1598839], [0.0, 0.0, 0.0, 1.0]], [[0.9866586, 0.0, 0.1628031, -30.4463428], [0.0, -1.0, 0.0, 11.5], [0.1628031, 0.0, -0.9866586, 75.2579724], [0.0, 0.0, 0.0, 1.0]], [[0.9852556, 0.0, 0.1710887, -30.6842157], [0.0, -1.0, 0.0, 11.5], [0.1710887, 0.0, -0.9852556, 75.3540654], [0.0, 0.0, 0.0, 1.0]], [[0.9837831, 0.0, 0.1793622, -30.9228876], [0.0, -1.0, 0.0, 11.5], [0.1793622, 0.0, -0.9837831, 75.448156], [0.0, 0.0, 0.0, 1.0]], [[0.9822411, 0.0, 0.1876231, -31.1623419], [0.0, -1.0, 0.0, 11.5], [0.1876231, 0.0, -0.9822411, 75.5402377], [0.0, 0.0, 0.0, 1.0]], [[0.9806297, 0.0, 0.1958707, -31.4025614], [0.0, -1.0, 0.0, 11.5], [0.1958707, 0.0, -0.9806297, 75.6303038], [0.0, 0.0, 0.0, 1.0]], [[0.9789491, 0.0, 0.2041044, -31.6435294], [0.0, -1.0, 0.0, 11.5], [0.2041044, 0.0, -0.9789491, 75.7183481], [0.0, 0.0, 0.0, 1.0]], [[0.9771994, 0.0, 0.2123238, -31.8852287], [0.0, -1.0, 0.0, 11.5], [0.2123238, 0.0, -0.9771994, 75.8043643], [0.0, 0.0, 0.0, 1.0]], [[0.9753806, 0.0, 0.2205282, -32.1276423], [0.0, -1.0, 0.0, 11.5], [0.2205282, 0.0, -0.9753806, 75.8883463], [0.0, 0.0, 0.0, 1.0]], [[0.973493, 0.0, 0.2287169, -32.3707531], [0.0, -1.0, 0.0, 11.5], [0.2287169, 0.0, -0.973493, 75.9702883], [0.0, 0.0, 0.0, 1.0]], [[0.9715366, 0.0, 0.2368896, -32.614544], [0.0, -1.0, 0.0, 11.5], [0.2368896, 0.0, -0.9715366, 76.0501844], [0.0, 0.0, 0.0, 1.0]], [[0.9695116, 0.0, 0.2450455, -32.8589976], [0.0, -1.0, 0.0, 11.5], [0.2450455, 0.0, -0.9695116, 76.128029], [0.0, 0.0, 0.0, 1.0]], [[0.9674181, 0.0, 0.2531841, -33.1040967], [0.0, -1.0, 0.0, 11.5], [0.2531841, 0.0, -0.9674181, 76.2038166], [0.0, 0.0, 0.0, 1.0]], [[0.9652563, 0.0, 0.2613048, -33.3498241], [0.0, -1.0, 0.0, 11.5], [0.2613048, 0.0, -0.9652563, 76.2775419], [0.0, 0.0, 0.0, 1.0]], [[0.9630264, 0.0, 0.2694071, -33.5961624], [0.0, -1.0, 0.0, 11.5], [0.2694071, 0.0, -0.9630264, 76.3491995], [0.0, 0.0, 0.0, 1.0]], [[0.9607284, 0.0, 0.2774903, -33.8430941], [0.0, -1.0, 0.0, 11.5], [0.2774903, 0.0, -0.9607284, 76.4187846], [0.0, 0.0, 0.0, 1.0]], [[0.9583626, 0.0, 0.285554, -34.0906018], [0.0, -1.0, 0.0, 11.5], [0.285554, 0.0, -0.9583626, 76.4862921], [0.0, 0.0, 0.0, 1.0]], [[0.9559291, 0.0, 0.2935975, -34.3386681], [0.0, -1.0, 0.0, 11.5], [0.2935975, 0.0, -0.9559291, 76.5517173], [0.0, 0.0, 0.0, 1.0]], [[0.9534282, 0.0, 0.3016202, -34.5872755], [0.0, -1.0, 0.0, 11.5], [0.3016202, 0.0, -0.9534282, 76.6150556], [0.0, 0.0, 0.0, 1.0]], [[0.9508598, 0.0, 0.3096217, -34.8364063], [0.0, -1.0, 0.0, 11.5], [0.3096217, 0.0, -0.9508598, 76.6763024], [0.0, 0.0, 0.0, 1.0]], [[0.9482244, 0.0, 0.3176013, -35.086043], [0.0, -1.0, 0.0, 11.5], [0.3176013, 0.0, -0.9482244, 76.7354536], [0.0, 0.0, 0.0, 1.0]], [[0.9455219, 0.0, 0.3255584, -35.336168], [0.0, -1.0, 0.0, 11.5], [0.3255584, 0.0, -0.9455219, 76.7925048], [0.0, 0.0, 0.0, 1.0]], [[0.9427527, 0.0, 0.3334926, -35.5867636], [0.0, -1.0, 0.0, 11.5], [0.3334926, 0.0, -0.9427527, 76.8474521], [0.0, 0.0, 0.0, 1.0]], [[0.9399169, 0.0, 0.3414032, -35.8378121], [0.0, -1.0, 0.0, 11.5], [0.3414032, 0.0, -0.9399169, 76.9002916], [0.0, 0.0, 0.0, 1.0]], [[0.9370148, 0.0, 0.3492897, -36.0892957], [0.0, -1.0, 0.0, 11.5], [0.3492897, 0.0, -0.9370148, 76.9510196], [0.0, 0.0, 0.0, 1.0]], [[0.9340465, 0.0, 0.3571515, -36.3411968], [0.0, -1.0, 0.0, 11.5], [0.3571515, 0.0, -0.9340465, 76.9996324], [0.0, 0.0, 0.0, 1.0]], [[0.9310122, 0.0, 0.3649882, -36.5934975], [0.0, -1.0, 0.0, 11.5], [0.3649882, 0.0, -0.9310122, 77.0461267], [0.0, 0.0, 0.0, 1.0]], [[0.9279121, 0.0, 0.372799, -36.84618], [0.0, -1.0, 0.0, 11.5], [0.372799, 0.0, -0.9279121, 77.0904992], [0.0, 0.0, 0.0, 1.0]], [[0.9247466, 0.0, 0.3805835, -37.0992264], [0.0, -1.0, 0.0, 11.5], [0.3805835, 0.0, -0.9247466, 77.1327466], [0.0, 0.0, 0.0, 1.0]], [[0.9215157, 0.0, 0.3883411, -37.352619], [0.0, -1.0, 0.0, 11.5], [0.3883411, 0.0, -0.9215157, 77.1728661], [0.0, 0.0, 0.0, 1.0]], [[0.9182197, 0.0, 0.3960714, -37.6063397], [0.0, -1.0, 0.0, 11.5], [0.3960714, 0.0, -0.9182197, 77.2108548], [0.0, 0.0, 0.0, 1.0]], [[0.9148589, 0.0, 0.4037736, -37.8603707], [0.0, -1.0, 0.0, 11.5], [0.4037736, 0.0, -0.9148589, 77.2467101], [0.0, 0.0, 0.0, 1.0]], [[0.9114335, 0.0, 0.4114473, -38.114694], [0.0, -1.0, 0.0, 11.5], [0.4114473, 0.0, -0.9114335, 77.2804293], [0.0, 0.0, 0.0, 1.0]], [[0.9079438, 0.0, 0.419092, -38.3692918], [0.0, -1.0, 0.0, 11.5], [0.419092, 0.0, -0.9079438, 77.3120101], [0.0, 0.0, 0.0, 1.0]], [[0.9043899, 0.0, 0.4267071, -38.6241459], [0.0, -1.0, 0.0, 11.5], [0.4267071, 0.0, -0.9043899, 77.3414503], [0.0, 0.0, 0.0, 1.0]], [[0.9007721, 0.0, 0.434292, -38.8792384], [0.0, -1.0, 0.0, 11.5], [0.434292, 0.0, -0.9007721, 77.3687479], [0.0, 0.0, 0.0, 1.0]], [[0.8970908, 0.0, 0.4418463, -39.1345513], [0.0, -1.0, 0.0, 11.5], [0.4418463, 0.0, -0.8970908, 77.3939008], [0.0, 0.0, 0.0, 1.0]], [[0.8933461, 0.0, 0.4493694, -39.3900666], [0.0, -1.0, 0.0, 11.5], [0.4493694, 0.0, -0.8933461, 77.4169073], [0.0, 0.0, 0.0, 1.0]], [[0.8895383, 0.0, 0.4568607, -39.6457662], [0.0, -1.0, 0.0, 11.5], [0.4568607, 0.0, -0.8895383, 77.4377657], [0.0, 0.0, 0.0, 1.0]], [[0.8856676, 0.0, 0.4643198, -39.901632], [0.0, -1.0, 0.0, 11.5], [0.4643198, 0.0, -0.8856676, 77.4564747], [0.0, 0.0, 0.0, 1.0]], [[0.8817345, 0.0, 0.4717461, -40.1576461], [0.0, -1.0, 0.0, 11.5], [0.4717461, 0.0, -0.8817345, 77.4730329], [0.0, 0.0, 0.0, 1.0]], [[0.877739, 0.0, 0.479139, -40.4137902], [0.0, -1.0, 0.0, 11.5], [0.479139, 0.0, -0.877739, 77.487439], [0.0, 0.0, 0.0, 1.0]], [[0.8736816, 0.0, 0.4864982, -40.6700463], [0.0, -1.0, 0.0, 11.5], [0.4864982, 0.0, -0.8736816, 77.4996922], [0.0, 0.0, 0.0, 1.0]], [[0.8695625, 0.0, 0.4938229, -40.9263964], [0.0, -1.0, 0.0, 11.5], [0.4938229, 0.0, -0.8695625, 77.5097915], [0.0, 0.0, 0.0, 1.0]], [[0.865382, 0.0, 0.5011128, -41.1828223], [0.0, -1.0, 0.0, 11.5], [0.5011128, 0.0, -0.865382, 77.5177362], [0.0, 0.0, 0.0, 1.0]], [[0.8611403, 0.0, 0.5083673, -41.4393059], [0.0, -1.0, 0.0, 11.5], [0.5083673, 0.0, -0.8611403, 77.5235257], [0.0, 0.0, 0.0, 1.0]], [[0.8568379, 0.0, 0.515586, -41.6958291], [0.0, -1.0, 0.0, 11.5], [0.515586, 0.0, -0.8568379, 77.5271597], [0.0, 0.0, 0.0, 1.0]], [[0.8524749, 0.0, 0.5227682, -41.9523737], [0.0, -1.0, 0.0, 11.5], [0.5227682, 0.0, -0.8524749, 77.5286379], [0.0, 0.0, 0.0, 1.0]], [[0.8480517, 0.0, 0.5299134, -42.2089218], [0.0, -1.0, 0.0, 11.5], [0.5299134, 0.0, -0.8480517, 77.5279602], [0.0, 0.0, 0.0, 1.0]], [[0.8435687, 0.0, 0.5370213, -42.465455], [0.0, -1.0, 0.0, 11.5], [0.5370213, 0.0, -0.8435687, 77.5251266], [0.0, 0.0, 0.0, 1.0]], [[0.8390261, 0.0, 0.5440912, -42.7219555], [0.0, -1.0, 0.0, 11.5], [0.5440912, 0.0, -0.8390261, 77.5201373], [0.0, 0.0, 0.0, 1.0]], [[0.8344242, 0.0, 0.5511228, -42.9784049], [0.0, -1.0, 0.0, 11.5], [0.5511228, 0.0, -0.8344242, 77.5129927], [0.0, 0.0, 0.0, 1.0]], [[0.8297634, 0.0, 0.5581154, -43.2347852], [0.0, -1.0, 0.0, 11.5], [0.5581154, 0.0, -0.8297634, 77.5036933], [0.0, 0.0, 0.0, 1.0]], [[0.825044, 0.0, 0.5650685, -43.4910783], [0.0, -1.0, 0.0, 11.5], [0.5650685, 0.0, -0.825044, 77.4922398], [0.0, 0.0, 0.0, 1.0]], [[0.8202663, 0.0, 0.5719818, -43.7472662], [0.0, -1.0, 0.0, 11.5], [0.5719818, 0.0, -0.8202663, 77.4786329], [0.0, 0.0, 0.0, 1.0]], [[0.8154307, 0.0, 0.5788547, -44.0033306], [0.0, -1.0, 0.0, 11.5], [0.5788547, 0.0, -0.8154307, 77.4628736], [0.0, 0.0, 0.0, 1.0]], [[0.8105375, 0.0, 0.5856867, -44.2592536], [0.0, -1.0, 0.0, 11.5], [0.5856867, 0.0, -0.8105375, 77.444963], [0.0, 0.0, 0.0, 1.0]], [[0.8055871, 0.0, 0.5924773, -44.515017], [0.0, -1.0, 0.0, 11.5], [0.5924773, 0.0, -0.8055871, 77.4249025], [0.0, 0.0, 0.0, 1.0]], [[0.8005798, 0.0, 0.5992261, -44.7706028], [0.0, -1.0, 0.0, 11.5], [0.5992261, 0.0, -0.8005798, 77.4026933], [0.0, 0.0, 0.0, 1.0]], [[0.795516, 0.0, 0.6059326, -45.025993], [0.0, -1.0, 0.0, 11.5], [0.6059326, 0.0, -0.795516, 77.3783371], [0.0, 0.0, 0.0, 1.0]], [[0.7903959, 0.0, 0.6125963, -45.2811694], [0.0, -1.0, 0.0, 11.5], [0.6125963, 0.0, -0.7903959, 77.3518356], [0.0, 0.0, 0.0, 1.0]], [[0.7852201, 0.0, 0.6192168, -45.5361142], [0.0, -1.0, 0.0, 11.5], [0.6192168, 0.0, -0.7852201, 77.3231907], [0.0, 0.0, 0.0, 1.0]], [[0.7799888, 0.0, 0.6257935, -45.7908092], [0.0, -1.0, 0.0, 11.5], [0.6257935, 0.0, -0.7799888, 77.2924044], [0.0, 0.0, 0.0, 1.0]], [[0.7747024, 0.0, 0.632326, -46.0452365], [0.0, -1.0, 0.0, 11.5], [0.632326, 0.0, -0.7747024, 77.2594789], [0.0, 0.0, 0.0, 1.0]], [[0.7693613, 0.0, 0.6388138, -46.2993781], [0.0, -1.0, 0.0, 11.5], [0.6388138, 0.0, -0.7693613, 77.2244164], [0.0, 0.0, 0.0, 1.0]], [[0.7639659, 0.0, 0.6452566, -46.5532162], [0.0, -1.0, 0.0, 11.5], [0.6452566, 0.0, -0.7639659, 77.1872195], [0.0, 0.0, 0.0, 1.0]], [[0.7585166, 0.0, 0.6516538, -46.8067326], [0.0, -1.0, 0.0, 11.5], [0.6516538, 0.0, -0.7585166, 77.1478908], [0.0, 0.0, 0.0, 1.0]], [[0.7530136, 0.0, 0.6580049, -47.0599097], [0.0, -1.0, 0.0, 11.5], [0.6580049, 0.0, -0.7530136, 77.1064331], [0.0, 0.0, 0.0, 1.0]], [[0.7474575, 0.0, 0.6643096, -47.3127294], [0.0, -1.0, 0.0, 11.5], [0.6643096, 0.0, -0.7474575, 77.0628493], [0.0, 0.0, 0.0, 1.0]], [[0.7418486, 0.0, 0.6705674, -47.5651739], [0.0, -1.0, 0.0, 11.5], [0.6705674, 0.0, -0.7418486, 77.0171424], [0.0, 0.0, 0.0, 1.0]], [[0.7361873, 0.0, 0.6767778, -47.8172254], [0.0, -1.0, 0.0, 11.5], [0.6767778, 0.0, -0.7361873, 76.9693158], [0.0, 0.0, 0.0, 1.0]], [[0.7304741, 0.0, 0.6829404, -48.0688661], [0.0, -1.0, 0.0, 11.5], [0.6829404, 0.0, -0.7304741, 76.9193727], [0.0, 0.0, 0.0, 1.0]], [[0.7247092, 0.0, 0.6890548, -48.3200782], [0.0, -1.0, 0.0, 11.5], [0.6890548, 0.0, -0.7247092, 76.8673168], [0.0, 0.0, 0.0, 1.0]], [[0.7188932, 0.0, 0.6951206, -48.570844], [0.0, -1.0, 0.0, 11.5], [0.6951206, 0.0, -0.7188932, 76.8131516], [0.0, 0.0, 0.0, 1.0]], [[0.7130264, 0.0, 0.7011372, -48.8211458], [0.0, -1.0, 0.0, 11.5], [0.7011372, 0.0, -0.7130264, 76.7568811], [0.0, 0.0, 0.0, 1.0]], [[0.7071092, 0.0, 0.7071044, -49.0709659], [0.0, -1.0, 0.0, 11.5], [0.7071044, 0.0, -0.7071092, 76.6985091], [0.0, 0.0, 0.0, 1.0]], [[0.7011421, 0.0, 0.7130216, -49.3202866], [0.0, -1.0, 0.0, 11.5], [0.7130216, 0.0, -0.7011421, 76.6380398], [0.0, 0.0, 0.0, 1.0]], [[0.6951255, 0.0, 0.7188884, -49.5690904], [0.0, -1.0, 0.0, 11.5], [0.7188884, 0.0, -0.6951255, 76.5754775], [0.0, 0.0, 0.0, 1.0]], [[0.6890598, 0.0, 0.7247045, -49.8173596], [0.0, -1.0, 0.0, 11.5], [0.7247045, 0.0, -0.6890598, 76.5108266], [0.0, 0.0, 0.0, 1.0]], [[0.6829454, 0.0, 0.7304694, -50.0650768], [0.0, -1.0, 0.0, 11.5], [0.7304694, 0.0, -0.6829454, 76.4440917], [0.0, 0.0, 0.0, 1.0]], [[0.6767829, 0.0, 0.7361827, -50.3122244], [0.0, -1.0, 0.0, 11.5], [0.7361827, 0.0, -0.6767829, 76.3752775], [0.0, 0.0, 0.0, 1.0]], [[0.6705725, 0.0, 0.741844, -50.558785], [0.0, -1.0, 0.0, 11.5], [0.741844, 0.0, -0.6705725, 76.3043887], [0.0, 0.0, 0.0, 1.0]], [[0.6643147, 0.0, 0.747453, -50.8047412], [0.0, -1.0, 0.0, 11.5], [0.747453, 0.0, -0.6643147, 76.2314305], [0.0, 0.0, 0.0, 1.0]], [[0.6580101, 0.0, 0.7530091, -51.0500757], [0.0, -1.0, 0.0, 11.5], [0.7530091, 0.0, -0.6580101, 76.1564081], [0.0, 0.0, 0.0, 1.0]], [[0.651659, 0.0, 0.7585121, -51.294771], [0.0, -1.0, 0.0, 11.5], [0.7585121, 0.0, -0.651659, 76.0793266], [0.0, 0.0, 0.0, 1.0]], [[0.6452618, 0.0, 0.7639615, -51.5388099], [0.0, -1.0, 0.0, 11.5], [0.7639615, 0.0, -0.6452618, 76.0001915], [0.0, 0.0, 0.0, 1.0]], [[0.6388191, 0.0, 0.769357, -51.7821752], [0.0, -1.0, 0.0, 11.5], [0.769357, 0.0, -0.6388191, 75.9190084], [0.0, 0.0, 0.0, 1.0]], [[0.6323313, 0.0, 0.7746981, -52.0248497], [0.0, -1.0, 0.0, 11.5], [0.7746981, 0.0, -0.6323313, 75.8357831], [0.0, 0.0, 0.0, 1.0]], [[0.6257988, 0.0, 0.7799845, -52.2668162], [0.0, -1.0, 0.0, 11.5], [0.7799845, 0.0, -0.6257988, 75.7505215], [0.0, 0.0, 0.0, 1.0]], [[0.6192221, 0.0, 0.7852158, -52.5080577], [0.0, -1.0, 0.0, 11.5], [0.7852158, 0.0, -0.6192221, 75.6632295], [0.0, 0.0, 0.0, 1.0]], [[0.6126018, 0.0, 0.7903917, -52.7485571], [0.0, -1.0, 0.0, 11.5], [0.7903917, 0.0, -0.6126018, 75.5739133], [0.0, 0.0, 0.0, 1.0]], [[0.6059381, 0.0, 0.7955118, -52.9882975], [0.0, -1.0, 0.0, 11.5], [0.7955118, 0.0, -0.6059381, 75.4825792], [0.0, 0.0, 0.0, 1.0]], [[0.5992316, 0.0, 0.8005757, -53.2272618], [0.0, -1.0, 0.0, 11.5], [0.8005757, 0.0, -0.5992316, 75.3892337], [0.0, 0.0, 0.0, 1.0]], [[0.5924829, 0.0, 0.805583, -53.4654333], [0.0, -1.0, 0.0, 11.5], [0.805583, 0.0, -0.5924829, 75.2938834], [0.0, 0.0, 0.0, 1.0]], [[0.5856923, 0.0, 0.8105335, -53.7027952], [0.0, -1.0, 0.0, 11.5], [0.8105335, 0.0, -0.5856923, 75.196535], [0.0, 0.0, 0.0, 1.0]], [[0.5788603, 0.0, 0.8154267, -53.9393306], [0.0, -1.0, 0.0, 11.5], [0.8154267, 0.0, -0.5788603, 75.0971953], [0.0, 0.0, 0.0, 1.0]], [[0.5719874, 0.0, 0.8202624, -54.1750228], [0.0, -1.0, 0.0, 11.5], [0.8202624, 0.0, -0.5719874, 74.9958715], [0.0, 0.0, 0.0, 1.0]], [[0.5650742, 0.0, 0.8250401, -54.4098552], [0.0, -1.0, 0.0, 11.5], [0.8250401, 0.0, -0.5650742, 74.8925706], [0.0, 0.0, 0.0, 1.0]], [[0.558121, 0.0, 0.8297595, -54.6438113], [0.0, -1.0, 0.0, 11.5], [0.8297595, 0.0, -0.558121, 74.7872999], [0.0, 0.0, 0.0, 1.0]], [[0.5511285, 0.0, 0.8344204, -54.8768744], [0.0, -1.0, 0.0, 11.5], [0.8344204, 0.0, -0.5511285, 74.6800669], [0.0, 0.0, 0.0, 1.0]], [[0.544097, 0.0, 0.8390223, -55.1090283], [0.0, -1.0, 0.0, 11.5], [0.8390223, 0.0, -0.544097, 74.5708792], [0.0, 0.0, 0.0, 1.0]], [[0.5370271, 0.0, 0.843565, -55.3402563], [0.0, -1.0, 0.0, 11.5], [0.843565, 0.0, -0.5370271, 74.4597444], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, 0.0, 0.8480481, -55.5705423], [0.0, -1.0, 0.0, 11.5], [0.8480481, 0.0, -0.5299193, 74.3466704], [0.0, 0.0, 0.0, 1.0]]])[n]) use_back();
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-43, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -97.3], [0.0, -1.0, 0.0, 10.5], [1.0, 0.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-83, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -105.35], [1.0, 0.0, 0.0, 10.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=12,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([-48, 0, -48]*separation) multmatrix([[0.0, 0.0, 1.0, -87.55], [1.0, 0.0, 0.0, 19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=20,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -71.75], [1.0, 0.0, 0.0, 19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -52.5], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -37.5], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 17.9], [0.0, 1.0, 0.0, 22.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 17.9], [0.0, 1.0, 0.0, 37.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="barrel") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix(([[[0.0, 0.0, 1.0, -53.8375823], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.5604717], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.2854076], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.0123148], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.7411195], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.4717492], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.2041325], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.9381993], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.6738806], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.4111082], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.1498148], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.8899341], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.6314006], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.3741494], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.1181162], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.8632376], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.6094506], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.3566925], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.1049014], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.8540157], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.6039741], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.3547156], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.1061797], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.8583057], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.6110337], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.3643033], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.1180548], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.8722281], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.6267634], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.3816009], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.1366806], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.8919426], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.6473266], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.4027724], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.1582195], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.9136073], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.6688746], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.4239602], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.1788023], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.933339], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.6875076], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4412453], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1944884], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.9471728], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.699234], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.4506065], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.2012244], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.9510208], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.6999281], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.4478779], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.1948009], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9406269], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.6852845], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.4287016], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.1708045], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.9115189], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.6507689], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3884772], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.1245656], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.9888331], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.8185072], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.6485728], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.478982], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.3096869], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.1406393], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.9717912], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.8030941], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.6344996], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.4659585], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.2974217], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.1288391], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.9601603], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.7913343], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.622309], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.4530318], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.283449], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.1135058], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.9431463], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.7723133], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.6009482], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.4289909], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.2563795], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.0830504], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.9089381], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.7339746], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.55809], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.3812115], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.2032639], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.0241687], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.8438444], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.6622058], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4791642], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.2946264], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1084951], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.9206679], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.7310371], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.5394895], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.3459052], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.1501579], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.9521136], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.75163], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.548556], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.3427307], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.133982], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9221263], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.7069665], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.4882909], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.2658717], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.0394629], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.8087986], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.5735901], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3335235], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.0882566], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.8374148], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.5805872], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.3173212], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.0471167], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.7694191], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.4836105], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.1890001], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.8848113], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.5701668], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.2440706], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.9053845], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.0767461], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.8375823], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.6524711], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.4690275], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.2872034], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -53.1069521], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.9282281], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.7509872], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.5751863], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.4007834], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.2277375], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.0560087], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.8855579], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.7163473], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.5483397], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.3814987], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.2157891], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.051176], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.8876257], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.725105], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.5635816], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.4030235], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.2433998], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.0846799], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.9268339], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.7698326], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.6136472], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.4582494], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.3036115], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.1497063], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.996507], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.8439872], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.6921211], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.5408831], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.3902481], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.2401914], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.0906885], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.9417155], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.7932485], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.6452641], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.4977392], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.3506508], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.2039765], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.0576937], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.9117804], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.7662145], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.6209745], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.4760387], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.3313858], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.1869946], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.042844], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.8989131], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.7551811], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.6116274], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.4682314], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.3249726], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.1818305], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.038785], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.8958156], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.7529022], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.6100245], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.4671623], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.3242955], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.1814039], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.0384672], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.8954653], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.752378], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.6091848], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4658654], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.3223995], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1787664], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.0349455], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.8909162], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.7466576], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.6021487], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.4573684], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.3122954], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.1669083], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.0211854], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.875105], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.7286449], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.5817831], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.4344968], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.2867636], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.1385602], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9898635], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.8406498], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.6908954], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.5405758], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.3896667], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.2381431], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.0859797], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.9331508], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.7796303], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.6253916], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.4704078], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3146514], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.1580944], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.0007084], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.8424644], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.6833327], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.5232833], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.3622853], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.2003074], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.0373174], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.8732827], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.7081698], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.5419444], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.3745715], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.2060154], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.0362394], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.8652059], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.6928765], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.5192117], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.3441713], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.1677137], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.9897964], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.8103759], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.6294072], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.4468445], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.2626403], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.0767461], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-52, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -98.4], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) union(){translate([0,0,-4]) cylinder(h=4,r=10/sqrt(3),$fn=6); cylinder(h=75,r=3);}
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-22, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -80.7], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-16, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -75.7], [0.9396926, -0.3420201, 0.0, 0.0], [0.3420201, 0.9396926, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -74, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -67.5], [0.0, 0.0, 1.0, -36.55], [0.0, -1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, -18]*separation) multmatrix([[0.8660254, -0.5, 0.0, -67.5], [0.0, 0.0, 1.0, -16.3], [-0.5, -0.8660254, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -74, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -22.5], [0.0, 0.0, 1.0, -36.55], [0.0, -1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, -18]*separation) multmatrix([[0.8660254, -0.5, 0.0, -22.5], [0.0, 0.0, 1.0, -16.3], [-0.5, -0.8660254, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 74, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -67.5], [0.0, 0.0, -1.0, 36.55], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, -18]*separation) multmatrix([[0.8660254, -0.5, 0.0, -67.5], [0.0, 0.0, -1.0, 16.3], [0.5, 0.8660254, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 74, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -22.5], [0.0, 0.0, -1.0, 36.55], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, -18]*separation) multmatrix([[0.8660254, -0.5, 0.0, -22.5], [0.0, 0.0, -1.0, 16.3], [0.5, 0.8660254, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -86, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -42.0], [0.0, 0.0, 1.0, -37.0], [0.0, -1.0, 0.0, 47.0], [0.0, 0.0, 0.0, 1.0]]) union(){translate([0,0,-4]) cylinder(h=4,r=10/sqrt(3),$fn=6); cylinder(h=70,r=3);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -36, 0]*separation) multmatrix([[0.8660254, -0.5, 0.0, -42.0], [0.0, 0.0, -1.0, -24.1], [0.5, 0.8660254, 0.0, 47.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([6, -55, 24]*separation) multmatrix(([[[1.0, 0.0, 0.0, 12.9995896], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9925388], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 47.9059141], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9766226], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 48.603425], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9516851], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 49.3048435], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.917574], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 50.0099949], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8741405], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 50.718697], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.82124], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 51.4307608], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7587325], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 52.1459904], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6864824], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 52.8641831], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6043594], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 53.5851295], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5122386], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 54.308614], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4100008], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 55.0344145], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.2975326], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 55.762303], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1747272], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 56.4920455], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.0414844], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 57.2234026], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8977108], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 57.9561294], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.7433202], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 58.6899759], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5782339], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 59.4246873], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4023809], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.1600043], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.2156983], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.8956633], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0181311], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 61.6313968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.8096331], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 62.3669338], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5901663], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.102], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.359702], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.8363182], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.11822], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.5696086], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.8657095], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 65.3015894], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.602169], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.0319771], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.3276063], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.7604866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0420387], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.486832], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.7454931], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.2107268], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.438006], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.9318843], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1196237], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 69.6500181], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.790402], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.3648427], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4504064], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.0760733], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.0997124], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.7834268], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7384046], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.4866223], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.3665776], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.1853808], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.9843353], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.8794265], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.5917908], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.5684865], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.1890668], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.2522915], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7762947], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.9305765], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.353615], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.6030805], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.921177], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.2695475], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.4791383], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.9297265], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.027665], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.583372], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.5669311], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.2302444], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0971185], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.8701102], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.6184164], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 80.5027424], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.1310216], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.1279208], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.6351373], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.7454323], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.1309738], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.355071], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.3812527], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.9566388], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.90132], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.5499453], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.4290002], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.1348082], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.9640604], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.7110533], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.5062627], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.278515], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.0553648], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.8370363], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.6111203], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.3864687], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.1732792], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.9266727], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3174456], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.1883446], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0542176], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9150262], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7707305], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6212885], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4666561], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3067873], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.141634], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9711458], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.7952701], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6139516], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.4271329], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2347538], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0367515], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8330601], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6236111], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4083326], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1871497], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.959984], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7267534], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4873721], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.2417506], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9897949], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7314067], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4664833], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.1949167], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.9165942], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6313972], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3392015], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0398767], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7332858], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.4192848], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.0977223], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.7684389], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.4312668], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.0860289], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.7325385], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3705984], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.6205227], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2319326], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8339818], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4264069], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0089276], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.4187542], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8569568], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.3060201], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.7663077], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.2382093], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7221436], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.2185611], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7279475], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.2508278], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7877708], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3393944], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9063718], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4894382], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.0893999], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7071436], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3436484], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6774073], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3772234], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.1009709], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9995896], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.995862], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 47.6746581], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9882506], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 48.1367901], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.976756], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 48.5988418], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.961379], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 49.0607806], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9421206], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 49.5225739], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.9189823], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 49.9841891], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8919656], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 50.4455935], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8610724], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 50.9067545], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.826305], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 51.3676397], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7876658], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 51.8282164], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7451575], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 52.2884522], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6987832], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 52.7483145], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.648546], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 53.2077709], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5944496], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 53.6667888], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5364978], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 54.125336], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4746946], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 54.58338], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4090444], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 55.0408884], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.3395519], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 55.497829], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.266222], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 55.9541695], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1890598], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 56.4098776], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1080708], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 56.8649213], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.0232608], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 57.3192682], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.9346356], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 57.7728865], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8422016], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 58.2257439], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.7459653], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 58.6778086], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.6459335], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 59.1290486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5421132], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 59.5794321], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4345118], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.0289272], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3231369], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.4775022], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.2079964], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 60.9251255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0890983], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 61.3717653], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9664511], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 61.8173903], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.8400635], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 62.2619688], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7099443], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 62.7054696], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5761027], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.1478612], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4385483], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 63.5891125], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.2972907], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.0291922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.1523398], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.4680694], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.003706], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 64.905713], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.8513998], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 65.3420921], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6954318], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 65.7771759], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.5358131], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.2109336], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.3725549], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 66.6433347], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2056689], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.0743486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0351667], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.5039449], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8610605], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 67.9320931], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6833625], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.3587632], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.5020853], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 68.7839249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.3172416], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 69.2075482], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1288445], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 69.6296033], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.9369074], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.0500602], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7414438], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.4688894], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.5424674], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 70.8860612], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.3399924], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.3015462], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.134033], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 71.7153151], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9246038], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.1273385], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7117196], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.5375875], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4953953], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 72.946033], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.2756464], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.3526463], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.0524883], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 73.7573985], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.8259367], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.1602611], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.5960076], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.5612057], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3627174], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 74.9602039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.1260824], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.3572276], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.8861194], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 75.7522487], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.6428454], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.1452393], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.3962774], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.5361718], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.146433], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 76.9250184], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.8933297], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.3117517], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.6369855], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 77.6963444], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.3774184], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.0787693], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.1146467], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.4589995], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.8486891], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 78.8370081], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.5795643], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.2127683], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3072914], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.5862537], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0318894], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 79.9574379], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.753378], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 80.3262946], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.4717767], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 80.6927979], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.1871055], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.0569218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8993844], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.4186406], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.6086338], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 81.7779287], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.3148742], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.1347609], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0181263], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.4891119], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.2815889], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 82.8409567], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.5842502], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.1902704], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8898363], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.5370283], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.1983255], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 83.881206], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.5096961], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.2227792], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.8239262], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.5617238], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.1409934], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 84.8980157], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.4608755], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.2316313], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7835498], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.562547], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.1089935], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 85.8907395], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.4371838], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.2161855], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7680973], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.5388621], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.1017107], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 86.8587464], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.4380004], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 87.175816], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7769428], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 87.4900483], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.1185139], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 87.8014213], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.4626895], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 88.1099129], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.8094453], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 88.4155014], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.158757], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 88.7181651], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.5105997], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.0178827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8649486], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.314633], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.2217788], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.608395], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5810649], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 89.8991481], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.9427818], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 90.1868717], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3069037], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 90.4715454], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.673405], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 90.7531492], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0422598], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.0316632], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.4134421], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.3070677], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.7869257], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.5793432], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.1626841], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 91.8484706], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.5406908], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.1144308], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.9209192], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.377205], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3033423], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.6367747], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.6879333], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 92.8931216], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.0746649], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 93.1462275], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4635097], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 93.3960746], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, 1.0, -13.3], [0.0, -1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([6, -15, 24]*separation) multmatrix(([[[0.9999925, -0.0038632, 0.0, 12.9995896], [0.0, 0.0, -1.0, -7.0], [0.0038632, 0.9999925, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[0.9998643, -0.0164712, 0.0, 12.9925388], [0.0, 0.0, -1.0, -7.0], [0.0164712, 0.9998643, 0.0, 47.9059141], [0.0, 0.0, 0.0, 1.0]], [[0.999575, -0.0291532, 0.0, 12.9766226], [0.0, 0.0, -1.0, -7.0], [0.0291532, 0.999575, 0.0, 48.603425], [0.0, 0.0, 0.0, 1.0]], [[0.9991215, -0.0419062, 0.0, 12.9516851], [0.0, 0.0, -1.0, -7.0], [0.0419062, 0.9991215, 0.0, 49.3048435], [0.0, 0.0, 0.0, 1.0]], [[0.9985013, -0.0547272, 0.0, 12.917574], [0.0, 0.0, -1.0, -7.0], [0.0547272, 0.9985013, 0.0, 50.0099949], [0.0, 0.0, 0.0, 1.0]], [[0.9977116, -0.0676127, 0.0, 12.8741405], [0.0, 0.0, -1.0, -7.0], [0.0676127, 0.9977116, 0.0, 50.718697], [0.0, 0.0, 0.0, 1.0]], [[0.9967498, -0.0805593, 0.0, 12.82124], [0.0, 0.0, -1.0, -7.0], [0.0805593, 0.9967498, 0.0, 51.4307608], [0.0, 0.0, 0.0, 1.0]], [[0.9956133, -0.0935635, 0.0, 12.7587325], [0.0, 0.0, -1.0, -7.0], [0.0935635, 0.9956133, 0.0, 52.1459904], [0.0, 0.0, 0.0, 1.0]], [[0.9942997, -0.1066215, 0.0, 12.6864824], [0.0, 0.0, -1.0, -7.0], [0.1066215, 0.9942997, 0.0, 52.8641831], [0.0, 0.0, 0.0, 1.0]], [[0.9928065, -0.1197296, 0.0, 12.6043594], [0.0, 0.0, -1.0, -7.0], [0.1197296, 0.9928065, 0.0, 53.5851295], [0.0, 0.0, 0.0, 1.0]], [[0.9911316, -0.1328839, 0.0, 12.5122386], [0.0, 0.0, -1.0, -7.0], [0.1328839, 0.9911316, 0.0, 54.308614], [0.0, 0.0, 0.0, 1.0]], [[0.9892727, -0.1460803, 0.0, 12.4100008], [0.0, 0.0, -1.0, -7.0], [0.1460803, 0.9892727, 0.0, 55.0344145], [0.0, 0.0, 0.0, 1.0]], [[0.9872279, -0.1593146, 0.0, 12.2975326], [0.0, 0.0, -1.0, -7.0], [0.1593146, 0.9872279, 0.0, 55.762303], [0.0, 0.0, 0.0, 1.0]], [[0.984995, -0.1725826, 0.0, 12.1747272], [0.0, 0.0, -1.0, -7.0], [0.1725826, 0.984995, 0.0, 56.4920455], [0.0, 0.0, 0.0, 1.0]], [[0.9825724, -0.18588, 0.0, 12.0414844], [0.0, 0.0, -1.0, -7.0], [0.18588, 0.9825724, 0.0, 57.2234026], [0.0, 0.0, 0.0, 1.0]], [[0.9799584, -0.1992024, 0.0, 11.8977108], [0.0, 0.0, -1.0, -7.0], [0.1992024, 0.9799584, 0.0, 57.9561294], [0.0, 0.0, 0.0, 1.0]], [[0.9771513, -0.212545, 0.0, 11.7433202], [0.0, 0.0, -1.0, -7.0], [0.212545, 0.9771513, 0.0, 58.6899759], [0.0, 0.0, 0.0, 1.0]], [[0.9741497, -0.2259034, 0.0, 11.5782339], [0.0, 0.0, -1.0, -7.0], [0.2259034, 0.9741497, 0.0, 59.4246873], [0.0, 0.0, 0.0, 1.0]], [[0.9709524, -0.2392728, 0.0, 11.4023809], [0.0, 0.0, -1.0, -7.0], [0.2392728, 0.9709524, 0.0, 60.1600043], [0.0, 0.0, 0.0, 1.0]], [[0.9675582, -0.2526484, 0.0, 11.2156983], [0.0, 0.0, -1.0, -7.0], [0.2526484, 0.9675582, 0.0, 60.8956633], [0.0, 0.0, 0.0, 1.0]], [[0.963966, -0.2660254, 0.0, 11.0181311], [0.0, 0.0, -1.0, -7.0], [0.2660254, 0.963966, 0.0, 61.6313968], [0.0, 0.0, 0.0, 1.0]], [[0.9601751, -0.2793988, 0.0, 10.8096331], [0.0, 0.0, -1.0, -7.0], [0.2793988, 0.9601751, 0.0, 62.3669338], [0.0, 0.0, 0.0, 1.0]], [[0.9561848, -0.2927636, 0.0, 10.5901663], [0.0, 0.0, -1.0, -7.0], [0.2927636, 0.9561848, 0.0, 63.102], [0.0, 0.0, 0.0, 1.0]], [[0.9519946, -0.3061149, 0.0, 10.359702], [0.0, 0.0, -1.0, -7.0], [0.3061149, 0.9519946, 0.0, 63.8363182], [0.0, 0.0, 0.0, 1.0]], [[0.947604, -0.3194474, 0.0, 10.11822], [0.0, 0.0, -1.0, -7.0], [0.3194474, 0.947604, 0.0, 64.5696086], [0.0, 0.0, 0.0, 1.0]], [[0.9430129, -0.3327562, 0.0, 9.8657095], [0.0, 0.0, -1.0, -7.0], [0.3327562, 0.9430129, 0.0, 65.3015894], [0.0, 0.0, 0.0, 1.0]], [[0.9382213, -0.3460359, 0.0, 9.602169], [0.0, 0.0, -1.0, -7.0], [0.3460359, 0.9382213, 0.0, 66.0319771], [0.0, 0.0, 0.0, 1.0]], [[0.9332292, -0.3592816, 0.0, 9.3276063], [0.0, 0.0, -1.0, -7.0], [0.3592816, 0.9332292, 0.0, 66.7604866], [0.0, 0.0, 0.0, 1.0]], [[0.9280371, -0.3724879, 0.0, 9.0420387], [0.0, 0.0, -1.0, -7.0], [0.3724879, 0.9280371, 0.0, 67.486832], [0.0, 0.0, 0.0, 1.0]], [[0.9226453, -0.3856496, 0.0, 8.7454931], [0.0, 0.0, -1.0, -7.0], [0.3856496, 0.9226453, 0.0, 68.2107268], [0.0, 0.0, 0.0, 1.0]], [[0.9170547, -0.3987615, 0.0, 8.438006], [0.0, 0.0, -1.0, -7.0], [0.3987615, 0.9170547, 0.0, 68.9318843], [0.0, 0.0, 0.0, 1.0]], [[0.9112659, -0.4118185, 0.0, 8.1196237], [0.0, 0.0, -1.0, -7.0], [0.4118185, 0.9112659, 0.0, 69.6500181], [0.0, 0.0, 0.0, 1.0]], [[0.90528, -0.4248153, 0.0, 7.790402], [0.0, 0.0, -1.0, -7.0], [0.4248153, 0.90528, 0.0, 70.3648427], [0.0, 0.0, 0.0, 1.0]], [[0.8990983, -0.4377468, 0.0, 7.4504064], [0.0, 0.0, -1.0, -7.0], [0.4377468, 0.8990983, 0.0, 71.0760733], [0.0, 0.0, 0.0, 1.0]], [[0.892722, -0.4506078, 0.0, 7.0997124], [0.0, 0.0, -1.0, -7.0], [0.4506078, 0.892722, 0.0, 71.7834268], [0.0, 0.0, 0.0, 1.0]], [[0.8861528, -0.4633931, 0.0, 6.7384046], [0.0, 0.0, -1.0, -7.0], [0.4633931, 0.8861528, 0.0, 72.4866223], [0.0, 0.0, 0.0, 1.0]], [[0.8793923, -0.4760978, 0.0, 6.3665776], [0.0, 0.0, -1.0, -7.0], [0.4760978, 0.8793923, 0.0, 73.1853808], [0.0, 0.0, 0.0, 1.0]], [[0.8724425, -0.4887168, 0.0, 5.9843353], [0.0, 0.0, -1.0, -7.0], [0.4887168, 0.8724425, 0.0, 73.8794265], [0.0, 0.0, 0.0, 1.0]], [[0.8653053, -0.5012452, 0.0, 5.5917908], [0.0, 0.0, -1.0, -7.0], [0.5012452, 0.8653053, 0.0, 74.5684865], [0.0, 0.0, 0.0, 1.0]], [[0.857983, -0.513678, 0.0, 5.1890668], [0.0, 0.0, -1.0, -7.0], [0.513678, 0.857983, 0.0, 75.2522915], [0.0, 0.0, 0.0, 1.0]], [[0.8504781, -0.5260105, 0.0, 4.7762947], [0.0, 0.0, -1.0, -7.0], [0.5260105, 0.8504781, 0.0, 75.9305765], [0.0, 0.0, 0.0, 1.0]], [[0.842793, -0.5382378, 0.0, 4.353615], [0.0, 0.0, -1.0, -7.0], [0.5382378, 0.842793, 0.0, 76.6030805], [0.0, 0.0, 0.0, 1.0]], [[0.8349305, -0.5503554, 0.0, 3.921177], [0.0, 0.0, -1.0, -7.0], [0.5503554, 0.8349305, 0.0, 77.2695475], [0.0, 0.0, 0.0, 1.0]], [[0.8268934, -0.5623587, 0.0, 3.4791383], [0.0, 0.0, -1.0, -7.0], [0.5623587, 0.8268934, 0.0, 77.9297265], [0.0, 0.0, 0.0, 1.0]], [[0.8186848, -0.5742431, 0.0, 3.027665], [0.0, 0.0, -1.0, -7.0], [0.5742431, 0.8186848, 0.0, 78.583372], [0.0, 0.0, 0.0, 1.0]], [[0.8103078, -0.5860044, 0.0, 2.5669311], [0.0, 0.0, -1.0, -7.0], [0.5860044, 0.8103078, 0.0, 79.2302444], [0.0, 0.0, 0.0, 1.0]], [[0.8017658, -0.5976384, 0.0, 2.0971185], [0.0, 0.0, -1.0, -7.0], [0.5976384, 0.8017658, 0.0, 79.8701102], [0.0, 0.0, 0.0, 1.0]], [[0.7930621, -0.6091408, 0.0, 1.6184164], [0.0, 0.0, -1.0, -7.0], [0.6091408, 0.7930621, 0.0, 80.5027424], [0.0, 0.0, 0.0, 1.0]], [[0.7842004, -0.6205077, 0.0, 1.1310216], [0.0, 0.0, -1.0, -7.0], [0.6205077, 0.7842004, 0.0, 81.1279208], [0.0, 0.0, 0.0, 1.0]], [[0.7751843, -0.6317351, 0.0, 0.6351373], [0.0, 0.0, -1.0, -7.0], [0.6317351, 0.7751843, 0.0, 81.7454323], [0.0, 0.0, 0.0, 1.0]], [[0.7660177, -0.6428195, 0.0, 0.1309738], [0.0, 0.0, -1.0, -7.0], [0.6428195, 0.7660177, 0.0, 82.355071], [0.0, 0.0, 0.0, 1.0]], [[0.7567045, -0.6537571, 0.0, -0.3812527], [0.0, 0.0, -1.0, -7.0], [0.6537571, 0.7567045, 0.0, 82.9566388], [0.0, 0.0, 0.0, 1.0]], [[0.7472487, -0.6645445, 0.0, -0.90132], [0.0, 0.0, -1.0, -7.0], [0.6645445, 0.7472487, 0.0, 83.5499453], [0.0, 0.0, 0.0, 1.0]], [[0.7376545, -0.6751783, 0.0, -1.4290002], [0.0, 0.0, -1.0, -7.0], [0.6751783, 0.7376545, 0.0, 84.1348082], [0.0, 0.0, 0.0, 1.0]], [[0.7279262, -0.6856555, 0.0, -1.9640604], [0.0, 0.0, -1.0, -7.0], [0.6856555, 0.7279262, 0.0, 84.7110533], [0.0, 0.0, 0.0, 1.0]], [[0.718068, -0.695973, 0.0, -2.5062627], [0.0, 0.0, -1.0, -7.0], [0.695973, 0.718068, 0.0, 85.278515], [0.0, 0.0, 0.0, 1.0]], [[0.7080843, -0.7061279, 0.0, -3.0553648], [0.0, 0.0, -1.0, -7.0], [0.7061279, 0.7080843, 0.0, 85.8370363], [0.0, 0.0, 0.0, 1.0]], [[0.6979796, -0.7161176, 0.0, -3.6111203], [0.0, 0.0, -1.0, -7.0], [0.7161176, 0.6979796, 0.0, 86.3864687], [0.0, 0.0, 0.0, 1.0]], [[0.6877586, -0.7259395, 0.0, -4.1732792], [0.0, 0.0, -1.0, -7.0], [0.7259395, 0.6877586, 0.0, 86.9266727], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, 11.3174456], [0.0, 0.0, -1.0, -7.0], [0.2454545, 0.9694081, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, 11.1883446], [0.0, 0.0, -1.0, -7.0], [0.2545455, 0.9670608, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, 11.0542176], [0.0, 0.0, -1.0, -7.0], [0.2636364, 0.9646221, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, 10.9150262], [0.0, 0.0, -1.0, -7.0], [0.2727273, 0.9620914, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, 10.7707305], [0.0, 0.0, -1.0, -7.0], [0.2818182, 0.9594678, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, 10.6212885], [0.0, 0.0, -1.0, -7.0], [0.2909091, 0.9567507, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, 10.4666561], [0.0, 0.0, -1.0, -7.0], [0.3, 0.9539392, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, 10.3067873], [0.0, 0.0, -1.0, -7.0], [0.3090909, 0.9510325, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, 10.141634], [0.0, 0.0, -1.0, -7.0], [0.3181818, 0.9480297, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, 9.9711458], [0.0, 0.0, -1.0, -7.0], [0.3272727, 0.9449299, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, 9.7952701], [0.0, 0.0, -1.0, -7.0], [0.3363636, 0.9417322, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, 9.6139516], [0.0, 0.0, -1.0, -7.0], [0.3454545, 0.9384355, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, 9.4271329], [0.0, 0.0, -1.0, -7.0], [0.3545455, 0.9350388, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, 9.2347538], [0.0, 0.0, -1.0, -7.0], [0.3636364, 0.931541, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, 9.0367515], [0.0, 0.0, -1.0, -7.0], [0.3727273, 0.9279409, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, 8.8330601], [0.0, 0.0, -1.0, -7.0], [0.3818182, 0.9242375, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, 8.6236111], [0.0, 0.0, -1.0, -7.0], [0.3909091, 0.9204293, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, 8.4083326], [0.0, 0.0, -1.0, -7.0], [0.4, 0.9165151, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, 8.1871497], [0.0, 0.0, -1.0, -7.0], [0.4090909, 0.9124936, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, 7.959984], [0.0, 0.0, -1.0, -7.0], [0.4181818, 0.9083633, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, 7.7267534], [0.0, 0.0, -1.0, -7.0], [0.4272727, 0.9041228, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, 7.4873721], [0.0, 0.0, -1.0, -7.0], [0.4363636, 0.8997704, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, 7.2417506], [0.0, 0.0, -1.0, -7.0], [0.4454545, 0.8953046, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, 6.9897949], [0.0, 0.0, -1.0, -7.0], [0.4545455, 0.8907235, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, 6.7314067], [0.0, 0.0, -1.0, -7.0], [0.4636364, 0.8860256, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, 6.4664833], [0.0, 0.0, -1.0, -7.0], [0.4727273, 0.8812088, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, 6.1949167], [0.0, 0.0, -1.0, -7.0], [0.4818182, 0.8762712, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, 5.9165942], [0.0, 0.0, -1.0, -7.0], [0.4909091, 0.8712108, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, 5.6313972], [0.0, 0.0, -1.0, -7.0], [0.5, 0.8660254, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, 5.3392015], [0.0, 0.0, -1.0, -7.0], [0.5090909, 0.8607128, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, 5.0398767], [0.0, 0.0, -1.0, -7.0], [0.5181818, 0.8552705, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, 4.7332858], [0.0, 0.0, -1.0, -7.0], [0.5272727, 0.8496961, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, 4.4192848], [0.0, 0.0, -1.0, -7.0], [0.5363636, 0.843987, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, 4.0977223], [0.0, 0.0, -1.0, -7.0], [0.5454545, 0.8381404, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, 3.7684389], [0.0, 0.0, -1.0, -7.0], [0.5545455, 0.8321534, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, 3.4312668], [0.0, 0.0, -1.0, -7.0], [0.5636364, 0.826023, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, 3.0860289], [0.0, 0.0, -1.0, -7.0], [0.5727273, 0.819746, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, 2.7325385], [0.0, 0.0, -1.0, -7.0], [0.5818182, 0.8133189, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, 2.3705984], [0.0, 0.0, -1.0, -7.0], [0.5909091, 0.8067382, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, 2.0], [0.0, 0.0, -1.0, -7.0], [0.6, 0.8, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, 1.6205227], [0.0, 0.0, -1.0, -7.0], [0.6090909, 0.7931004, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, 1.2319326], [0.0, 0.0, -1.0, -7.0], [0.6181818, 0.7860351, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, 0.8339818], [0.0, 0.0, -1.0, -7.0], [0.6272727, 0.7787997, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, 0.4264069], [0.0, 0.0, -1.0, -7.0], [0.6363636, 0.7713892, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, 0.0089276], [0.0, 0.0, -1.0, -7.0], [0.6454545, 0.7637987, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -0.4187542], [0.0, 0.0, -1.0, -7.0], [0.6545455, 0.7560227, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -0.8569568], [0.0, 0.0, -1.0, -7.0], [0.6636364, 0.7480553, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -1.3060201], [0.0, 0.0, -1.0, -7.0], [0.6727273, 0.7398905, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -1.7663077], [0.0, 0.0, -1.0, -7.0], [0.6818182, 0.7315217, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -2.2382093], [0.0, 0.0, -1.0, -7.0], [0.6909091, 0.7229416, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -2.7221436], [0.0, 0.0, -1.0, -7.0], [0.7, 0.7141428, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -3.2185611], [0.0, 0.0, -1.0, -7.0], [0.7090909, 0.7051171, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -3.7279475], [0.0, 0.0, -1.0, -7.0], [0.7181818, 0.6958555, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -4.2508278], [0.0, 0.0, -1.0, -7.0], [0.7272727, 0.6863486, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -4.7877708], [0.0, 0.0, -1.0, -7.0], [0.7363636, 0.676586, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -5.3393944], [0.0, 0.0, -1.0, -7.0], [0.7454545, 0.6665565, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -5.9063718], [0.0, 0.0, -1.0, -7.0], [0.7545455, 0.6562478, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -6.4894382], [0.0, 0.0, -1.0, -7.0], [0.7636364, 0.6456466, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -7.0893999], [0.0, 0.0, -1.0, -7.0], [0.7727273, 0.6347382, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -7.7071436], [0.0, 0.0, -1.0, -7.0], [0.7818182, 0.6235065, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -8.3436484], [0.0, 0.0, -1.0, -7.0], [0.7909091, 0.6119337, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -9.0], [0.0, 0.0, -1.0, -7.0], [0.8, 0.6, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -9.6774073], [0.0, 0.0, -1.0, -7.0], [0.8090909, 0.5876835, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -10.3772234], [0.0, 0.0, -1.0, -7.0], [0.8181818, 0.5749596, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[0.5618005, -0.8272727, 0.0, -11.1009709], [0.0, 0.0, -1.0, -7.0], [0.8272727, 0.5618005, 0.0, 92.5], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -12.8544405], [0.0, 0.0, -1.0, -7.0], [0.8480481, 0.5299193, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[0.9999925, -0.0038632, 0.0, 12.9995896], [0.0, 0.0, -1.0, -7.0], [0.0038632, 0.9999925, 0.0, 47.2124785], [0.0, 0.0, 0.0, 1.0]], [[0.9999248, -0.0122665, 0.0, 12.995862], [0.0, 0.0, -1.0, -7.0], [0.0122665, 0.9999248, 0.0, 47.6746581], [0.0, 0.0, 0.0, 1.0]], [[0.9997864, -0.0206689, 0.0, 12.9882506], [0.0, 0.0, -1.0, -7.0], [0.0206689, 0.9997864, 0.0, 48.1367901], [0.0, 0.0, 0.0, 1.0]], [[0.9995774, -0.0290699, 0.0, 12.976756], [0.0, 0.0, -1.0, -7.0], [0.0290699, 0.9995774, 0.0, 48.5988418], [0.0, 0.0, 0.0, 1.0]], [[0.9992978, -0.0374687, 0.0, 12.961379], [0.0, 0.0, -1.0, -7.0], [0.0374687, 0.9992978, 0.0, 49.0607806], [0.0, 0.0, 0.0, 1.0]], [[0.9989476, -0.045865, 0.0, 12.9421206], [0.0, 0.0, -1.0, -7.0], [0.045865, 0.9989476, 0.0, 49.5225739], [0.0, 0.0, 0.0, 1.0]], [[0.998527, -0.054258, 0.0, 12.9189823], [0.0, 0.0, -1.0, -7.0], [0.054258, 0.998527, 0.0, 49.9841891], [0.0, 0.0, 0.0, 1.0]], [[0.9980357, -0.0626472, 0.0, 12.8919656], [0.0, 0.0, -1.0, -7.0], [0.0626472, 0.9980357, 0.0, 50.4455935], [0.0, 0.0, 0.0, 1.0]], [[0.997474, -0.0710319, 0.0, 12.8610724], [0.0, 0.0, -1.0, -7.0], [0.0710319, 0.997474, 0.0, 50.9067545], [0.0, 0.0, 0.0, 1.0]], [[0.9968419, -0.0794116, 0.0, 12.826305], [0.0, 0.0, -1.0, -7.0], [0.0794116, 0.9968419, 0.0, 51.3676397], [0.0, 0.0, 0.0, 1.0]], [[0.9961394, -0.0877858, 0.0, 12.7876658], [0.0, 0.0, -1.0, -7.0], [0.0877858, 0.9961394, 0.0, 51.8282164], [0.0, 0.0, 0.0, 1.0]], [[0.9953665, -0.0961537, 0.0, 12.7451575], [0.0, 0.0, -1.0, -7.0], [0.0961537, 0.9953665, 0.0, 52.2884522], [0.0, 0.0, 0.0, 1.0]], [[0.9945233, -0.1045148, 0.0, 12.6987832], [0.0, 0.0, -1.0, -7.0], [0.1045148, 0.9945233, 0.0, 52.7483145], [0.0, 0.0, 0.0, 1.0]], [[0.9936099, -0.1128686, 0.0, 12.648546], [0.0, 0.0, -1.0, -7.0], [0.1128686, 0.9936099, 0.0, 53.2077709], [0.0, 0.0, 0.0, 1.0]], [[0.9926264, -0.1212143, 0.0, 12.5944496], [0.0, 0.0, -1.0, -7.0], [0.1212143, 0.9926264, 0.0, 53.6667888], [0.0, 0.0, 0.0, 1.0]], [[0.9915727, -0.1295516, 0.0, 12.5364978], [0.0, 0.0, -1.0, -7.0], [0.1295516, 0.9915727, 0.0, 54.125336], [0.0, 0.0, 0.0, 1.0]], [[0.990449, -0.1378796, 0.0, 12.4746946], [0.0, 0.0, -1.0, -7.0], [0.1378796, 0.990449, 0.0, 54.58338], [0.0, 0.0, 0.0, 1.0]], [[0.9892554, -0.146198, 0.0, 12.4090444], [0.0, 0.0, -1.0, -7.0], [0.146198, 0.9892554, 0.0, 55.0408884], [0.0, 0.0, 0.0, 1.0]], [[0.9879919, -0.154506, 0.0, 12.3395519], [0.0, 0.0, -1.0, -7.0], [0.154506, 0.9879919, 0.0, 55.497829], [0.0, 0.0, 0.0, 1.0]], [[0.9866586, -0.1628031, 0.0, 12.266222], [0.0, 0.0, -1.0, -7.0], [0.1628031, 0.9866586, 0.0, 55.9541695], [0.0, 0.0, 0.0, 1.0]], [[0.9852556, -0.1710887, 0.0, 12.1890598], [0.0, 0.0, -1.0, -7.0], [0.1710887, 0.9852556, 0.0, 56.4098776], [0.0, 0.0, 0.0, 1.0]], [[0.9837831, -0.1793622, 0.0, 12.1080708], [0.0, 0.0, -1.0, -7.0], [0.1793622, 0.9837831, 0.0, 56.8649213], [0.0, 0.0, 0.0, 1.0]], [[0.9822411, -0.1876231, 0.0, 12.0232608], [0.0, 0.0, -1.0, -7.0], [0.1876231, 0.9822411, 0.0, 57.3192682], [0.0, 0.0, 0.0, 1.0]], [[0.9806297, -0.1958707, 0.0, 11.9346356], [0.0, 0.0, -1.0, -7.0], [0.1958707, 0.9806297, 0.0, 57.7728865], [0.0, 0.0, 0.0, 1.0]], [[0.9789491, -0.2041044, 0.0, 11.8422016], [0.0, 0.0, -1.0, -7.0], [0.2041044, 0.9789491, 0.0, 58.2257439], [0.0, 0.0, 0.0, 1.0]], [[0.9771994, -0.2123238, 0.0, 11.7459653], [0.0, 0.0, -1.0, -7.0], [0.2123238, 0.9771994, 0.0, 58.6778086], [0.0, 0.0, 0.0, 1.0]], [[0.9753806, -0.2205282, 0.0, 11.6459335], [0.0, 0.0, -1.0, -7.0], [0.2205282, 0.9753806, 0.0, 59.1290486], [0.0, 0.0, 0.0, 1.0]], [[0.973493, -0.2287169, 0.0, 11.5421132], [0.0, 0.0, -1.0, -7.0], [0.2287169, 0.973493, 0.0, 59.5794321], [0.0, 0.0, 0.0, 1.0]], [[0.9715366, -0.2368896, 0.0, 11.4345118], [0.0, 0.0, -1.0, -7.0], [0.2368896, 0.9715366, 0.0, 60.0289272], [0.0, 0.0, 0.0, 1.0]], [[0.9695116, -0.2450455, 0.0, 11.3231369], [0.0, 0.0, -1.0, -7.0], [0.2450455, 0.9695116, 0.0, 60.4775022], [0.0, 0.0, 0.0, 1.0]], [[0.9674181, -0.2531841, 0.0, 11.2079964], [0.0, 0.0, -1.0, -7.0], [0.2531841, 0.9674181, 0.0, 60.9251255], [0.0, 0.0, 0.0, 1.0]], [[0.9652563, -0.2613048, 0.0, 11.0890983], [0.0, 0.0, -1.0, -7.0], [0.2613048, 0.9652563, 0.0, 61.3717653], [0.0, 0.0, 0.0, 1.0]], [[0.9630264, -0.2694071, 0.0, 10.9664511], [0.0, 0.0, -1.0, -7.0], [0.2694071, 0.9630264, 0.0, 61.8173903], [0.0, 0.0, 0.0, 1.0]], [[0.9607284, -0.2774903, 0.0, 10.8400635], [0.0, 0.0, -1.0, -7.0], [0.2774903, 0.9607284, 0.0, 62.2619688], [0.0, 0.0, 0.0, 1.0]], [[0.9583626, -0.285554, 0.0, 10.7099443], [0.0, 0.0, -1.0, -7.0], [0.285554, 0.9583626, 0.0, 62.7054696], [0.0, 0.0, 0.0, 1.0]], [[0.9559291, -0.2935975, 0.0, 10.5761027], [0.0, 0.0, -1.0, -7.0], [0.2935975, 0.9559291, 0.0, 63.1478612], [0.0, 0.0, 0.0, 1.0]], [[0.9534282, -0.3016202, 0.0, 10.4385483], [0.0, 0.0, -1.0, -7.0], [0.3016202, 0.9534282, 0.0, 63.5891125], [0.0, 0.0, 0.0, 1.0]], [[0.9508598, -0.3096217, 0.0, 10.2972907], [0.0, 0.0, -1.0, -7.0], [0.3096217, 0.9508598, 0.0, 64.0291922], [0.0, 0.0, 0.0, 1.0]], [[0.9482244, -0.3176013, 0.0, 10.1523398], [0.0, 0.0, -1.0, -7.0], [0.3176013, 0.9482244, 0.0, 64.4680694], [0.0, 0.0, 0.0, 1.0]], [[0.9455219, -0.3255584, 0.0, 10.003706], [0.0, 0.0, -1.0, -7.0], [0.3255584, 0.9455219, 0.0, 64.905713], [0.0, 0.0, 0.0, 1.0]], [[0.9427527, -0.3334926, 0.0, 9.8513998], [0.0, 0.0, -1.0, -7.0], [0.3334926, 0.9427527, 0.0, 65.3420921], [0.0, 0.0, 0.0, 1.0]], [[0.9399169, -0.3414032, 0.0, 9.6954318], [0.0, 0.0, -1.0, -7.0], [0.3414032, 0.9399169, 0.0, 65.7771759], [0.0, 0.0, 0.0, 1.0]], [[0.9370148, -0.3492897, 0.0, 9.5358131], [0.0, 0.0, -1.0, -7.0], [0.3492897, 0.9370148, 0.0, 66.2109336], [0.0, 0.0, 0.0, 1.0]], [[0.9340465, -0.3571515, 0.0, 9.3725549], [0.0, 0.0, -1.0, -7.0], [0.3571515, 0.9340465, 0.0, 66.6433347], [0.0, 0.0, 0.0, 1.0]], [[0.9310122, -0.3649882, 0.0, 9.2056689], [0.0, 0.0, -1.0, -7.0], [0.3649882, 0.9310122, 0.0, 67.0743486], [0.0, 0.0, 0.0, 1.0]], [[0.9279121, -0.372799, 0.0, 9.0351667], [0.0, 0.0, -1.0, -7.0], [0.372799, 0.9279121, 0.0, 67.5039449], [0.0, 0.0, 0.0, 1.0]], [[0.9247466, -0.3805835, 0.0, 8.8610605], [0.0, 0.0, -1.0, -7.0], [0.3805835, 0.9247466, 0.0, 67.9320931], [0.0, 0.0, 0.0, 1.0]], [[0.9215157, -0.3883411, 0.0, 8.6833625], [0.0, 0.0, -1.0, -7.0], [0.3883411, 0.9215157, 0.0, 68.3587632], [0.0, 0.0, 0.0, 1.0]], [[0.9182197, -0.3960714, 0.0, 8.5020853], [0.0, 0.0, -1.0, -7.0], [0.3960714, 0.9182197, 0.0, 68.7839249], [0.0, 0.0, 0.0, 1.0]], [[0.9148589, -0.4037736, 0.0, 8.3172416], [0.0, 0.0, -1.0, -7.0], [0.4037736, 0.9148589, 0.0, 69.2075482], [0.0, 0.0, 0.0, 1.0]], [[0.9114335, -0.4114473, 0.0, 8.1288445], [0.0, 0.0, -1.0, -7.0], [0.4114473, 0.9114335, 0.0, 69.6296033], [0.0, 0.0, 0.0, 1.0]], [[0.9079438, -0.419092, 0.0, 7.9369074], [0.0, 0.0, -1.0, -7.0], [0.419092, 0.9079438, 0.0, 70.0500602], [0.0, 0.0, 0.0, 1.0]], [[0.9043899, -0.4267071, 0.0, 7.7414438], [0.0, 0.0, -1.0, -7.0], [0.4267071, 0.9043899, 0.0, 70.4688894], [0.0, 0.0, 0.0, 1.0]], [[0.9007721, -0.434292, 0.0, 7.5424674], [0.0, 0.0, -1.0, -7.0], [0.434292, 0.9007721, 0.0, 70.8860612], [0.0, 0.0, 0.0, 1.0]], [[0.8970908, -0.4418463, 0.0, 7.3399924], [0.0, 0.0, -1.0, -7.0], [0.4418463, 0.8970908, 0.0, 71.3015462], [0.0, 0.0, 0.0, 1.0]], [[0.8933461, -0.4493694, 0.0, 7.134033], [0.0, 0.0, -1.0, -7.0], [0.4493694, 0.8933461, 0.0, 71.7153151], [0.0, 0.0, 0.0, 1.0]], [[0.8895383, -0.4568607, 0.0, 6.9246038], [0.0, 0.0, -1.0, -7.0], [0.4568607, 0.8895383, 0.0, 72.1273385], [0.0, 0.0, 0.0, 1.0]], [[0.8856676, -0.4643198, 0.0, 6.7117196], [0.0, 0.0, -1.0, -7.0], [0.4643198, 0.8856676, 0.0, 72.5375875], [0.0, 0.0, 0.0, 1.0]], [[0.8817345, -0.4717461, 0.0, 6.4953953], [0.0, 0.0, -1.0, -7.0], [0.4717461, 0.8817345, 0.0, 72.946033], [0.0, 0.0, 0.0, 1.0]], [[0.877739, -0.479139, 0.0, 6.2756464], [0.0, 0.0, -1.0, -7.0], [0.479139, 0.877739, 0.0, 73.3526463], [0.0, 0.0, 0.0, 1.0]], [[0.8736816, -0.4864982, 0.0, 6.0524883], [0.0, 0.0, -1.0, -7.0], [0.4864982, 0.8736816, 0.0, 73.7573985], [0.0, 0.0, 0.0, 1.0]], [[0.8695625, -0.4938229, 0.0, 5.8259367], [0.0, 0.0, -1.0, -7.0], [0.4938229, 0.8695625, 0.0, 74.1602611], [0.0, 0.0, 0.0, 1.0]], [[0.865382, -0.5011128, 0.0, 5.5960076], [0.0, 0.0, -1.0, -7.0], [0.5011128, 0.865382, 0.0, 74.5612057], [0.0, 0.0, 0.0, 1.0]], [[0.8611403, -0.5083673, 0.0, 5.3627174], [0.0, 0.0, -1.0, -7.0], [0.5083673, 0.8611403, 0.0, 74.9602039], [0.0, 0.0, 0.0, 1.0]], [[0.8568379, -0.515586, 0.0, 5.1260824], [0.0, 0.0, -1.0, -7.0], [0.515586, 0.8568379, 0.0, 75.3572276], [0.0, 0.0, 0.0, 1.0]], [[0.8524749, -0.5227682, 0.0, 4.8861194], [0.0, 0.0, -1.0, -7.0], [0.5227682, 0.8524749, 0.0, 75.7522487], [0.0, 0.0, 0.0, 1.0]], [[0.8480517, -0.5299134, 0.0, 4.6428454], [0.0, 0.0, -1.0, -7.0], [0.5299134, 0.8480517, 0.0, 76.1452393], [0.0, 0.0, 0.0, 1.0]], [[0.8435687, -0.5370213, 0.0, 4.3962774], [0.0, 0.0, -1.0, -7.0], [0.5370213, 0.8435687, 0.0, 76.5361718], [0.0, 0.0, 0.0, 1.0]], [[0.8390261, -0.5440912, 0.0, 4.146433], [0.0, 0.0, -1.0, -7.0], [0.5440912, 0.8390261, 0.0, 76.9250184], [0.0, 0.0, 0.0, 1.0]], [[0.8344242, -0.5511228, 0.0, 3.8933297], [0.0, 0.0, -1.0, -7.0], [0.5511228, 0.8344242, 0.0, 77.3117517], [0.0, 0.0, 0.0, 1.0]], [[0.8297634, -0.5581154, 0.0, 3.6369855], [0.0, 0.0, -1.0, -7.0], [0.5581154, 0.8297634, 0.0, 77.6963444], [0.0, 0.0, 0.0, 1.0]], [[0.825044, -0.5650685, 0.0, 3.3774184], [0.0, 0.0, -1.0, -7.0], [0.5650685, 0.825044, 0.0, 78.0787693], [0.0, 0.0, 0.0, 1.0]], [[0.8202663, -0.5719818, 0.0, 3.1146467], [0.0, 0.0, -1.0, -7.0], [0.5719818, 0.8202663, 0.0, 78.4589995], [0.0, 0.0, 0.0, 1.0]], [[0.8154307, -0.5788547, 0.0, 2.8486891], [0.0, 0.0, -1.0, -7.0], [0.5788547, 0.8154307, 0.0, 78.8370081], [0.0, 0.0, 0.0, 1.0]], [[0.8105375, -0.5856867, 0.0, 2.5795643], [0.0, 0.0, -1.0, -7.0], [0.5856867, 0.8105375, 0.0, 79.2127683], [0.0, 0.0, 0.0, 1.0]], [[0.8055871, -0.5924773, 0.0, 2.3072914], [0.0, 0.0, -1.0, -7.0], [0.5924773, 0.8055871, 0.0, 79.5862537], [0.0, 0.0, 0.0, 1.0]], [[0.8005798, -0.5992261, 0.0, 2.0318894], [0.0, 0.0, -1.0, -7.0], [0.5992261, 0.8005798, 0.0, 79.9574379], [0.0, 0.0, 0.0, 1.0]], [[0.795516, -0.6059326, 0.0, 1.753378], [0.0, 0.0, -1.0, -7.0], [0.6059326, 0.795516, 0.0, 80.3262946], [0.0, 0.0, 0.0, 1.0]], [[0.7903959, -0.6125963, 0.0, 1.4717767], [0.0, 0.0, -1.0, -7.0], [0.6125963, 0.7903959, 0.0, 80.6927979], [0.0, 0.0, 0.0, 1.0]], [[0.7852201, -0.6192168, 0.0, 1.1871055], [0.0, 0.0, -1.0, -7.0], [0.6192168, 0.7852201, 0.0, 81.0569218], [0.0, 0.0, 0.0, 1.0]], [[0.7799888, -0.6257935, 0.0, 0.8993844], [0.0, 0.0, -1.0, -7.0], [0.6257935, 0.7799888, 0.0, 81.4186406], [0.0, 0.0, 0.0, 1.0]], [[0.7747024, -0.632326, 0.0, 0.6086338], [0.0, 0.0, -1.0, -7.0], [0.632326, 0.7747024, 0.0, 81.7779287], [0.0, 0.0, 0.0, 1.0]], [[0.7693613, -0.6388138, 0.0, 0.3148742], [0.0, 0.0, -1.0, -7.0], [0.6388138, 0.7693613, 0.0, 82.1347609], [0.0, 0.0, 0.0, 1.0]], [[0.7639659, -0.6452566, 0.0, 0.0181263], [0.0, 0.0, -1.0, -7.0], [0.6452566, 0.7639659, 0.0, 82.4891119], [0.0, 0.0, 0.0, 1.0]], [[0.7585166, -0.6516538, 0.0, -0.2815889], [0.0, 0.0, -1.0, -7.0], [0.6516538, 0.7585166, 0.0, 82.8409567], [0.0, 0.0, 0.0, 1.0]], [[0.7530136, -0.6580049, 0.0, -0.5842502], [0.0, 0.0, -1.0, -7.0], [0.6580049, 0.7530136, 0.0, 83.1902704], [0.0, 0.0, 0.0, 1.0]], [[0.7474575, -0.6643096, 0.0, -0.8898363], [0.0, 0.0, -1.0, -7.0], [0.6643096, 0.7474575, 0.0, 83.5370283], [0.0, 0.0, 0.0, 1.0]], [[0.7418486, -0.6705674, 0.0, -1.1983255], [0.0, 0.0, -1.0, -7.0], [0.6705674, 0.7418486, 0.0, 83.881206], [0.0, 0.0, 0.0, 1.0]], [[0.7361873, -0.6767778, 0.0, -1.5096961], [0.0, 0.0, -1.0, -7.0], [0.6767778, 0.7361873, 0.0, 84.2227792], [0.0, 0.0, 0.0, 1.0]], [[0.7304741, -0.6829404, 0.0, -1.8239262], [0.0, 0.0, -1.0, -7.0], [0.6829404, 0.7304741, 0.0, 84.5617238], [0.0, 0.0, 0.0, 1.0]], [[0.7247092, -0.6890548, 0.0, -2.1409934], [0.0, 0.0, -1.0, -7.0], [0.6890548, 0.7247092, 0.0, 84.8980157], [0.0, 0.0, 0.0, 1.0]], [[0.7188932, -0.6951206, 0.0, -2.4608755], [0.0, 0.0, -1.0, -7.0], [0.6951206, 0.7188932, 0.0, 85.2316313], [0.0, 0.0, 0.0, 1.0]], [[0.7130264, -0.7011372, 0.0, -2.7835498], [0.0, 0.0, -1.0, -7.0], [0.7011372, 0.7130264, 0.0, 85.562547], [0.0, 0.0, 0.0, 1.0]], [[0.7071092, -0.7071044, 0.0, -3.1089935], [0.0, 0.0, -1.0, -7.0], [0.7071044, 0.7071092, 0.0, 85.8907395], [0.0, 0.0, 0.0, 1.0]], [[0.7011421, -0.7130216, 0.0, -3.4371838], [0.0, 0.0, -1.0, -7.0], [0.7130216, 0.7011421, 0.0, 86.2161855], [0.0, 0.0, 0.0, 1.0]], [[0.6951255, -0.7188884, 0.0, -3.7680973], [0.0, 0.0, -1.0, -7.0], [0.7188884, 0.6951255, 0.0, 86.5388621], [0.0, 0.0, 0.0, 1.0]], [[0.6890598, -0.7247045, 0.0, -4.1017107], [0.0, 0.0, -1.0, -7.0], [0.7247045, 0.6890598, 0.0, 86.8587464], [0.0, 0.0, 0.0, 1.0]], [[0.6829454, -0.7304694, 0.0, -4.4380004], [0.0, 0.0, -1.0, -7.0], [0.7304694, 0.6829454, 0.0, 87.175816], [0.0, 0.0, 0.0, 1.0]], [[0.6767829, -0.7361827, 0.0, -4.7769428], [0.0, 0.0, -1.0, -7.0], [0.7361827, 0.6767829, 0.0, 87.4900483], [0.0, 0.0, 0.0, 1.0]], [[0.6705725, -0.741844, 0.0, -5.1185139], [0.0, 0.0, -1.0, -7.0], [0.741844, 0.6705725, 0.0, 87.8014213], [0.0, 0.0, 0.0, 1.0]], [[0.6643147, -0.747453, 0.0, -5.4626895], [0.0, 0.0, -1.0, -7.0], [0.747453, 0.6643147, 0.0, 88.1099129], [0.0, 0.0, 0.0, 1.0]], [[0.6580101, -0.7530091, 0.0, -5.8094453], [0.0, 0.0, -1.0, -7.0], [0.7530091, 0.6580101, 0.0, 88.4155014], [0.0, 0.0, 0.0, 1.0]], [[0.651659, -0.7585121, 0.0, -6.158757], [0.0, 0.0, -1.0, -7.0], [0.7585121, 0.651659, 0.0, 88.7181651], [0.0, 0.0, 0.0, 1.0]], [[0.6452618, -0.7639615, 0.0, -6.5105997], [0.0, 0.0, -1.0, -7.0], [0.7639615, 0.6452618, 0.0, 89.0178827], [0.0, 0.0, 0.0, 1.0]], [[0.6388191, -0.769357, 0.0, -6.8649486], [0.0, 0.0, -1.0, -7.0], [0.769357, 0.6388191, 0.0, 89.314633], [0.0, 0.0, 0.0, 1.0]], [[0.6323313, -0.7746981, 0.0, -7.2217788], [0.0, 0.0, -1.0, -7.0], [0.7746981, 0.6323313, 0.0, 89.608395], [0.0, 0.0, 0.0, 1.0]], [[0.6257988, -0.7799845, 0.0, -7.5810649], [0.0, 0.0, -1.0, -7.0], [0.7799845, 0.6257988, 0.0, 89.8991481], [0.0, 0.0, 0.0, 1.0]], [[0.6192221, -0.7852158, 0.0, -7.9427818], [0.0, 0.0, -1.0, -7.0], [0.7852158, 0.6192221, 0.0, 90.1868717], [0.0, 0.0, 0.0, 1.0]], [[0.6126018, -0.7903917, 0.0, -8.3069037], [0.0, 0.0, -1.0, -7.0], [0.7903917, 0.6126018, 0.0, 90.4715454], [0.0, 0.0, 0.0, 1.0]], [[0.6059381, -0.7955118, 0.0, -8.673405], [0.0, 0.0, -1.0, -7.0], [0.7955118, 0.6059381, 0.0, 90.7531492], [0.0, 0.0, 0.0, 1.0]], [[0.5992316, -0.8005757, 0.0, -9.0422598], [0.0, 0.0, -1.0, -7.0], [0.8005757, 0.5992316, 0.0, 91.0316632], [0.0, 0.0, 0.0, 1.0]], [[0.5924829, -0.805583, 0.0, -9.4134421], [0.0, 0.0, -1.0, -7.0], [0.805583, 0.5924829, 0.0, 91.3070677], [0.0, 0.0, 0.0, 1.0]], [[0.5856923, -0.8105335, 0.0, -9.7869257], [0.0, 0.0, -1.0, -7.0], [0.8105335, 0.5856923, 0.0, 91.5793432], [0.0, 0.0, 0.0, 1.0]], [[0.5788603, -0.8154267, 0.0, -10.1626841], [0.0, 0.0, -1.0, -7.0], [0.8154267, 0.5788603, 0.0, 91.8484706], [0.0, 0.0, 0.0, 1.0]], [[0.5719874, -0.8202624, 0.0, -10.5406908], [0.0, 0.0, -1.0, -7.0], [0.8202624, 0.5719874, 0.0, 92.1144308], [0.0, 0.0, 0.0, 1.0]], [[0.5650742, -0.8250401, 0.0, -10.9209192], [0.0, 0.0, -1.0, -7.0], [0.8250401, 0.5650742, 0.0, 92.377205], [0.0, 0.0, 0.0, 1.0]], [[0.558121, -0.8297595, 0.0, -11.3033423], [0.0, 0.0, -1.0, -7.0], [0.8297595, 0.558121, 0.0, 92.6367747], [0.0, 0.0, 0.0, 1.0]], [[0.5511285, -0.8344204, 0.0, -11.6879333], [0.0, 0.0, -1.0, -7.0], [0.8344204, 0.5511285, 0.0, 92.8931216], [0.0, 0.0, 0.0, 1.0]], [[0.544097, -0.8390223, 0.0, -12.0746649], [0.0, 0.0, -1.0, -7.0], [0.8390223, 0.544097, 0.0, 93.1462275], [0.0, 0.0, 0.0, 1.0]], [[0.5370271, -0.843565, 0.0, -12.4635097], [0.0, 0.0, -1.0, -7.0], [0.843565, 0.5370271, 0.0, 93.3960746], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -12.8544405], [0.0, 0.0, -1.0, -7.0], [0.8480481, 0.5299193, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, -56, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -20.0735658], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.0848496], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.3159366], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.3597881], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.5632614], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.6332941], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.8155446], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.9052468], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.0727868], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.1755235], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.3349846], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.444], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.6021304], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.7105509], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.8742128], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.9750492], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.1512157], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.2373672], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.4331192], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.497376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.7198985], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.7549462], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.0115247], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.0099479], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.3079644], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.2622506], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.6091794], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.511724], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.9151271], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.7582375], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.2257604], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.0016609], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.5410272], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.2418646], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.8608712], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.4787194], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.1852309], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.7120969], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5140407], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9418702], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.8472301], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.1679131], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.1847239], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.3901013], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.5264426], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.608312], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.8723019], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8224243], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.2222132], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0323194], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.5760835], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.2378809], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.9338154], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4389947], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.2953074], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6355495], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6604538], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8274371], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.0291447], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.014552], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4012667], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.1967922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.7767023], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.3740591], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.1553303], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.5462577], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.5370264], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.713297], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9216625], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8750896], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3091077], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.0315523], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.6992278], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.1826064], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0918859], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3281773], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.4869426], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4681951], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.8842558], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6025942], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.2836813], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7313142], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6850727], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8542992], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.088282], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9714983], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.4931593], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0828656], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8995534], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1883603], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.307312], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2879467], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7162816], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3815941], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1263081], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4692772], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5372367], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5509758], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.9489126], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6266749], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3611805], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6963648], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7738854], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.760041], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1868727], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8177039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5999884], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8693596], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.0130789], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9150186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4259921], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9546971], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8385766], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9884158], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2506828], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0162005], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6621623], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0380817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3366581], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.8187539], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5610258], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9741554], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.7874039], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.1278206], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0158077], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2797363], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.2462532], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4298887], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4787573], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.5782633], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.7133376], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.7248448], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9500123], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8696174], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.1888009], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0125645], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.4297235], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1536686], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6728011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.2929115], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.9180557], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4302742], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.1655105], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.5657368], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.4151894], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6992786], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6671176], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8308778], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.9213214], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9605117], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.1778283], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.0881566], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4366669], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2137876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.6978674], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.337379], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.961461], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4589036], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.2274805], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.578333], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4959602], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6956376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.7669361], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8107866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.0404457], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9237473], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3165282], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.034486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5952249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.1429669], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.8765788], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2491531], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.160635], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3530053], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.4474411], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4544827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.7370467], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5535423], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.0295039], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6501392], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.3248675], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.744226], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6231952], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8357529], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.9245474], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9246677], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.2289881], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0109153], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5365842], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0944376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8474066], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1751736], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.1615301], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2530588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.4790334], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3280249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1245182], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4689078], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.4526815], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5346676], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.7845891], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5971937], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1203463], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6563951], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4600653], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.712175], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8038653], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7644304], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1518736], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8130513], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5042262], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8579203], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.8610685], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8989119], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.2225564], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9358913], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.5888575], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.968714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9601517], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9972243], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.3366336], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0212545], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7185129], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0406231], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1060174], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0551337], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.4993941], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0645728], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8989123], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0687079], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3048662], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.067285], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.7175781], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0600255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1374029], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0466231], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.5647321], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0267396], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.0], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4436902], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9659866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8963439], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9242319], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.3585702], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8742101], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.45469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.0735658], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.0848496], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.2347189], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.2684338], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.3974091], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.4506572], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.5616248], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.631507], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.7273544], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.8109705], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.8945864], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.9890349], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.0633088], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.1656877], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.2335097], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.3409164], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.4051771], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.5147087], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.578299], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.6870522], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.752863], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.8579348], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.9288568], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.0273444], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.1062681], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.1952691], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.2850843], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.361697], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.4652927], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.5266163], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.6468806], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.6900154], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.8298353], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.8518828], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.0141437], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.0122071], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.1997929], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.1709768], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.3867698], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.3281808], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.5750611], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.4838081], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.7646536], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.6378475], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.9555338], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.7902883], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.1476884], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.9411196], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.3411036], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.0903308], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.5357659], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.2379115], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.7316616], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.383851], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.9287767], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.5281392], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.1270974], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.6707659], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3266096], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.8117209], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5272993], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9509944], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.7291523], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.0885765], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.9321544], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2244574], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.1362911], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.3586276], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.3415481], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4910777], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.547911], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.6217982], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.755365], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.7507799], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9638956], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8780137], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.173488], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0034906], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.3841275], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1272018], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.5957992], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.2491386], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.8084881], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.3692922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.0221791], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4876543], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.2368573], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6042165], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.4525074], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.7189705], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6691143], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8319083], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.8866625], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9430218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.1051368], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.0523032], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.3245218], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.1597449], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.5448018], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2653391], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.7659615], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.3690785], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.9879851], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4709558], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.210857], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.5709636], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4345615], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6690951], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.6590827], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.7653431], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.8844047], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8597011], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.1105118], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9521622], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3373879], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.0427199], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5650169], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.131368], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.7933829], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2181], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0224696], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3029099], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.252261], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3857916], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.4827407], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4667394], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.7138926], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5457476], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.9457002], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6228104], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.1781472], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6979226], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.4112173], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7710787], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6448938], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8422736], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.8791604], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9115024], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.1140005], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.97876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3493975], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0440418], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5853348], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1073432], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8217957], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1686596], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0587635], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2279867], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2962215], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2853205], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5341529], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3406567], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7725409], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3939915], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0113688], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4453212], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.2506195], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.494642], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.4902762], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5419506], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.7303221], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5872436], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.9707401], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6305177], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.2115132], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.67177], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4526245], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7109975], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.6940569], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7481974], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.9357935], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7833672], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.177817], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8165042], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4201105], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8476063], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.6626567], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8766712], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.9054387], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9036968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.1484392], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9286813], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.391641], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9516228], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6350271], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9725198], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8785801], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9913707], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.122283], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0081743], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.3661185], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0229294], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6100694], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0356349], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.8541184], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0462899], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.0982484], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0548936], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.342442], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0614456], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5866821], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0659452], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8309513], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0683922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.0752325], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0687864], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3195084], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0671277], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.5637617], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0634164], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.8079752], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0576526], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.0521317], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0498368], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2962138], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0399695], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.5402044], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0280514], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.7840863], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0140834], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.0278421], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9980664], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.2714548], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9800016], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.514907], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9598902], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.7581816], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9377337], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.0012615], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9135337], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.2441294], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8872917], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.4867682], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8590098], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.7291608], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8286899], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.97129], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7963341], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.2131388], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7619447], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.45469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, 44, 8]*separation) multmatrix(([[[0.9999925, -0.0038632, 0.0, -20.0735658], [0.0, 0.0, -1.0, 11.5], [0.0038632, 0.9999925, 0.0, 66.0848496], [0.0, 0.0, 0.0, 1.0]], [[0.9998643, -0.0164712, 0.0, -20.3159366], [0.0, 0.0, -1.0, 11.5], [0.0164712, 0.9998643, 0.0, 66.3597881], [0.0, 0.0, 0.0, 1.0]], [[0.999575, -0.0291532, 0.0, -20.5632614], [0.0, 0.0, -1.0, 11.5], [0.0291532, 0.999575, 0.0, 66.6332941], [0.0, 0.0, 0.0, 1.0]], [[0.9991215, -0.0419062, 0.0, -20.8155446], [0.0, 0.0, -1.0, 11.5], [0.0419062, 0.9991215, 0.0, 66.9052468], [0.0, 0.0, 0.0, 1.0]], [[0.9985013, -0.0547272, 0.0, -21.0727868], [0.0, 0.0, -1.0, 11.5], [0.0547272, 0.9985013, 0.0, 67.1755235], [0.0, 0.0, 0.0, 1.0]], [[0.9977116, -0.0676127, 0.0, -21.3349846], [0.0, 0.0, -1.0, 11.5], [0.0676127, 0.9977116, 0.0, 67.444], [0.0, 0.0, 0.0, 1.0]], [[0.9967498, -0.0805593, 0.0, -21.6021304], [0.0, 0.0, -1.0, 11.5], [0.0805593, 0.9967498, 0.0, 67.7105509], [0.0, 0.0, 0.0, 1.0]], [[0.9956133, -0.0935635, 0.0, -21.8742128], [0.0, 0.0, -1.0, 11.5], [0.0935635, 0.9956133, 0.0, 67.9750492], [0.0, 0.0, 0.0, 1.0]], [[0.9942997, -0.1066215, 0.0, -22.1512157], [0.0, 0.0, -1.0, 11.5], [0.1066215, 0.9942997, 0.0, 68.2373672], [0.0, 0.0, 0.0, 1.0]], [[0.9928065, -0.1197296, 0.0, -22.4331192], [0.0, 0.0, -1.0, 11.5], [0.1197296, 0.9928065, 0.0, 68.497376], [0.0, 0.0, 0.0, 1.0]], [[0.9911316, -0.1328839, 0.0, -22.7198985], [0.0, 0.0, -1.0, 11.5], [0.1328839, 0.9911316, 0.0, 68.7549462], [0.0, 0.0, 0.0, 1.0]], [[0.9892727, -0.1460803, 0.0, -23.0115247], [0.0, 0.0, -1.0, 11.5], [0.1460803, 0.9892727, 0.0, 69.0099479], [0.0, 0.0, 0.0, 1.0]], [[0.9872279, -0.1593146, 0.0, -23.3079644], [0.0, 0.0, -1.0, 11.5], [0.1593146, 0.9872279, 0.0, 69.2622506], [0.0, 0.0, 0.0, 1.0]], [[0.984995, -0.1725826, 0.0, -23.6091794], [0.0, 0.0, -1.0, 11.5], [0.1725826, 0.984995, 0.0, 69.511724], [0.0, 0.0, 0.0, 1.0]], [[0.9825724, -0.18588, 0.0, -23.9151271], [0.0, 0.0, -1.0, 11.5], [0.18588, 0.9825724, 0.0, 69.7582375], [0.0, 0.0, 0.0, 1.0]], [[0.9799584, -0.1992024, 0.0, -24.2257604], [0.0, 0.0, -1.0, 11.5], [0.1992024, 0.9799584, 0.0, 70.0016609], [0.0, 0.0, 0.0, 1.0]], [[0.9771513, -0.212545, 0.0, -24.5410272], [0.0, 0.0, -1.0, 11.5], [0.212545, 0.9771513, 0.0, 70.2418646], [0.0, 0.0, 0.0, 1.0]], [[0.9741497, -0.2259034, 0.0, -24.8608712], [0.0, 0.0, -1.0, 11.5], [0.2259034, 0.9741497, 0.0, 70.4787194], [0.0, 0.0, 0.0, 1.0]], [[0.9709524, -0.2392728, 0.0, -25.1852309], [0.0, 0.0, -1.0, 11.5], [0.2392728, 0.9709524, 0.0, 70.7120969], [0.0, 0.0, 0.0, 1.0]], [[0.9675582, -0.2526484, 0.0, -25.5140407], [0.0, 0.0, -1.0, 11.5], [0.2526484, 0.9675582, 0.0, 70.9418702], [0.0, 0.0, 0.0, 1.0]], [[0.963966, -0.2660254, 0.0, -25.8472301], [0.0, 0.0, -1.0, 11.5], [0.2660254, 0.963966, 0.0, 71.1679131], [0.0, 0.0, 0.0, 1.0]], [[0.9601751, -0.2793988, 0.0, -26.1847239], [0.0, 0.0, -1.0, 11.5], [0.2793988, 0.9601751, 0.0, 71.3901013], [0.0, 0.0, 0.0, 1.0]], [[0.9561848, -0.2927636, 0.0, -26.5264426], [0.0, 0.0, -1.0, 11.5], [0.2927636, 0.9561848, 0.0, 71.608312], [0.0, 0.0, 0.0, 1.0]], [[0.9519946, -0.3061149, 0.0, -26.8723019], [0.0, 0.0, -1.0, 11.5], [0.3061149, 0.9519946, 0.0, 71.8224243], [0.0, 0.0, 0.0, 1.0]], [[0.947604, -0.3194474, 0.0, -27.2222132], [0.0, 0.0, -1.0, 11.5], [0.3194474, 0.947604, 0.0, 72.0323194], [0.0, 0.0, 0.0, 1.0]], [[0.9430129, -0.3327562, 0.0, -27.5760835], [0.0, 0.0, -1.0, 11.5], [0.3327562, 0.9430129, 0.0, 72.2378809], [0.0, 0.0, 0.0, 1.0]], [[0.9382213, -0.3460359, 0.0, -27.9338154], [0.0, 0.0, -1.0, 11.5], [0.3460359, 0.9382213, 0.0, 72.4389947], [0.0, 0.0, 0.0, 1.0]], [[0.9332292, -0.3592816, 0.0, -28.2953074], [0.0, 0.0, -1.0, 11.5], [0.3592816, 0.9332292, 0.0, 72.6355495], [0.0, 0.0, 0.0, 1.0]], [[0.9280371, -0.3724879, 0.0, -28.6604538], [0.0, 0.0, -1.0, 11.5], [0.3724879, 0.9280371, 0.0, 72.8274371], [0.0, 0.0, 0.0, 1.0]], [[0.9226453, -0.3856496, 0.0, -29.0291447], [0.0, 0.0, -1.0, 11.5], [0.3856496, 0.9226453, 0.0, 73.014552], [0.0, 0.0, 0.0, 1.0]], [[0.9170547, -0.3987615, 0.0, -29.4012667], [0.0, 0.0, -1.0, 11.5], [0.3987615, 0.9170547, 0.0, 73.1967922], [0.0, 0.0, 0.0, 1.0]], [[0.9112659, -0.4118185, 0.0, -29.7767023], [0.0, 0.0, -1.0, 11.5], [0.4118185, 0.9112659, 0.0, 73.3740591], [0.0, 0.0, 0.0, 1.0]], [[0.90528, -0.4248153, 0.0, -30.1553303], [0.0, 0.0, -1.0, 11.5], [0.4248153, 0.90528, 0.0, 73.5462577], [0.0, 0.0, 0.0, 1.0]], [[0.8990983, -0.4377468, 0.0, -30.5370264], [0.0, 0.0, -1.0, 11.5], [0.4377468, 0.8990983, 0.0, 73.713297], [0.0, 0.0, 0.0, 1.0]], [[0.892722, -0.4506078, 0.0, -30.9216625], [0.0, 0.0, -1.0, 11.5], [0.4506078, 0.892722, 0.0, 73.8750896], [0.0, 0.0, 0.0, 1.0]], [[0.8861528, -0.4633931, 0.0, -31.3091077], [0.0, 0.0, -1.0, 11.5], [0.4633931, 0.8861528, 0.0, 74.0315523], [0.0, 0.0, 0.0, 1.0]], [[0.8793923, -0.4760978, 0.0, -31.6992278], [0.0, 0.0, -1.0, 11.5], [0.4760978, 0.8793923, 0.0, 74.1826064], [0.0, 0.0, 0.0, 1.0]], [[0.8724425, -0.4887168, 0.0, -32.0918859], [0.0, 0.0, -1.0, 11.5], [0.4887168, 0.8724425, 0.0, 74.3281773], [0.0, 0.0, 0.0, 1.0]], [[0.8653053, -0.5012452, 0.0, -32.4869426], [0.0, 0.0, -1.0, 11.5], [0.5012452, 0.8653053, 0.0, 74.4681951], [0.0, 0.0, 0.0, 1.0]], [[0.857983, -0.513678, 0.0, -32.8842558], [0.0, 0.0, -1.0, 11.5], [0.513678, 0.857983, 0.0, 74.6025942], [0.0, 0.0, 0.0, 1.0]], [[0.8504781, -0.5260105, 0.0, -33.2836813], [0.0, 0.0, -1.0, 11.5], [0.5260105, 0.8504781, 0.0, 74.7313142], [0.0, 0.0, 0.0, 1.0]], [[0.842793, -0.5382378, 0.0, -33.6850727], [0.0, 0.0, -1.0, 11.5], [0.5382378, 0.842793, 0.0, 74.8542992], [0.0, 0.0, 0.0, 1.0]], [[0.8349305, -0.5503554, 0.0, -34.088282], [0.0, 0.0, -1.0, 11.5], [0.5503554, 0.8349305, 0.0, 74.9714983], [0.0, 0.0, 0.0, 1.0]], [[0.8268934, -0.5623587, 0.0, -34.4931593], [0.0, 0.0, -1.0, 11.5], [0.5623587, 0.8268934, 0.0, 75.0828656], [0.0, 0.0, 0.0, 1.0]], [[0.8186848, -0.5742431, 0.0, -34.8995534], [0.0, 0.0, -1.0, 11.5], [0.5742431, 0.8186848, 0.0, 75.1883603], [0.0, 0.0, 0.0, 1.0]], [[0.8103078, -0.5860044, 0.0, -35.307312], [0.0, 0.0, -1.0, 11.5], [0.5860044, 0.8103078, 0.0, 75.2879467], [0.0, 0.0, 0.0, 1.0]], [[0.8017658, -0.5976384, 0.0, -35.7162816], [0.0, 0.0, -1.0, 11.5], [0.5976384, 0.8017658, 0.0, 75.3815941], [0.0, 0.0, 0.0, 1.0]], [[0.7930621, -0.6091408, 0.0, -36.1263081], [0.0, 0.0, -1.0, 11.5], [0.6091408, 0.7930621, 0.0, 75.4692772], [0.0, 0.0, 0.0, 1.0]], [[0.7842004, -0.6205077, 0.0, -36.5372367], [0.0, 0.0, -1.0, 11.5], [0.6205077, 0.7842004, 0.0, 75.5509758], [0.0, 0.0, 0.0, 1.0]], [[0.7751843, -0.6317351, 0.0, -36.9489126], [0.0, 0.0, -1.0, 11.5], [0.6317351, 0.7751843, 0.0, 75.6266749], [0.0, 0.0, 0.0, 1.0]], [[0.7660177, -0.6428195, 0.0, -37.3611805], [0.0, 0.0, -1.0, 11.5], [0.6428195, 0.7660177, 0.0, 75.6963648], [0.0, 0.0, 0.0, 1.0]], [[0.7567045, -0.6537571, 0.0, -37.7738854], [0.0, 0.0, -1.0, 11.5], [0.6537571, 0.7567045, 0.0, 75.760041], [0.0, 0.0, 0.0, 1.0]], [[0.7472487, -0.6645445, 0.0, -38.1868727], [0.0, 0.0, -1.0, 11.5], [0.6645445, 0.7472487, 0.0, 75.8177039], [0.0, 0.0, 0.0, 1.0]], [[0.7376545, -0.6751783, 0.0, -38.5999884], [0.0, 0.0, -1.0, 11.5], [0.6751783, 0.7376545, 0.0, 75.8693596], [0.0, 0.0, 0.0, 1.0]], [[0.7279262, -0.6856555, 0.0, -39.0130789], [0.0, 0.0, -1.0, 11.5], [0.6856555, 0.7279262, 0.0, 75.9150186], [0.0, 0.0, 0.0, 1.0]], [[0.718068, -0.695973, 0.0, -39.4259921], [0.0, 0.0, -1.0, 11.5], [0.695973, 0.718068, 0.0, 75.9546971], [0.0, 0.0, 0.0, 1.0]], [[0.7080843, -0.7061279, 0.0, -39.8385766], [0.0, 0.0, -1.0, 11.5], [0.7061279, 0.7080843, 0.0, 75.9884158], [0.0, 0.0, 0.0, 1.0]], [[0.6979796, -0.7161176, 0.0, -40.2506828], [0.0, 0.0, -1.0, 11.5], [0.7161176, 0.6979796, 0.0, 76.0162005], [0.0, 0.0, 0.0, 1.0]], [[0.6877586, -0.7259395, 0.0, -40.6621623], [0.0, 0.0, -1.0, 11.5], [0.7259395, 0.6877586, 0.0, 76.0380817], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, -25.3366581], [0.0, 0.0, -1.0, 11.5], [0.2454545, 0.9694081, 0.0, 70.8187539], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, -25.5610258], [0.0, 0.0, -1.0, 11.5], [0.2545455, 0.9670608, 0.0, 70.9741554], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, -25.7874039], [0.0, 0.0, -1.0, 11.5], [0.2636364, 0.9646221, 0.0, 71.1278206], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, -26.0158077], [0.0, 0.0, -1.0, 11.5], [0.2727273, 0.9620914, 0.0, 71.2797363], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, -26.2462532], [0.0, 0.0, -1.0, 11.5], [0.2818182, 0.9594678, 0.0, 71.4298887], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, -26.4787573], [0.0, 0.0, -1.0, 11.5], [0.2909091, 0.9567507, 0.0, 71.5782633], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, -26.7133376], [0.0, 0.0, -1.0, 11.5], [0.3, 0.9539392, 0.0, 71.7248448], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, -26.9500123], [0.0, 0.0, -1.0, 11.5], [0.3090909, 0.9510325, 0.0, 71.8696174], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, -27.1888009], [0.0, 0.0, -1.0, 11.5], [0.3181818, 0.9480297, 0.0, 72.0125645], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, -27.4297235], [0.0, 0.0, -1.0, 11.5], [0.3272727, 0.9449299, 0.0, 72.1536686], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, -27.6728011], [0.0, 0.0, -1.0, 11.5], [0.3363636, 0.9417322, 0.0, 72.2929115], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, -27.9180557], [0.0, 0.0, -1.0, 11.5], [0.3454545, 0.9384355, 0.0, 72.4302742], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, -28.1655105], [0.0, 0.0, -1.0, 11.5], [0.3545455, 0.9350388, 0.0, 72.5657368], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, -28.4151894], [0.0, 0.0, -1.0, 11.5], [0.3636364, 0.931541, 0.0, 72.6992786], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, -28.6671176], [0.0, 0.0, -1.0, 11.5], [0.3727273, 0.9279409, 0.0, 72.8308778], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, -28.9213214], [0.0, 0.0, -1.0, 11.5], [0.3818182, 0.9242375, 0.0, 72.9605117], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, -29.1778283], [0.0, 0.0, -1.0, 11.5], [0.3909091, 0.9204293, 0.0, 73.0881566], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, -29.4366669], [0.0, 0.0, -1.0, 11.5], [0.4, 0.9165151, 0.0, 73.2137876], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, -29.6978674], [0.0, 0.0, -1.0, 11.5], [0.4090909, 0.9124936, 0.0, 73.337379], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, -29.961461], [0.0, 0.0, -1.0, 11.5], [0.4181818, 0.9083633, 0.0, 73.4589036], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, -30.2274805], [0.0, 0.0, -1.0, 11.5], [0.4272727, 0.9041228, 0.0, 73.578333], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, -30.4959602], [0.0, 0.0, -1.0, 11.5], [0.4363636, 0.8997704, 0.0, 73.6956376], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, -30.7669361], [0.0, 0.0, -1.0, 11.5], [0.4454545, 0.8953046, 0.0, 73.8107866], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, -31.0404457], [0.0, 0.0, -1.0, 11.5], [0.4545455, 0.8907235, 0.0, 73.9237473], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, -31.3165282], [0.0, 0.0, -1.0, 11.5], [0.4636364, 0.8860256, 0.0, 74.034486], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, -31.5952249], [0.0, 0.0, -1.0, 11.5], [0.4727273, 0.8812088, 0.0, 74.1429669], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, -31.8765788], [0.0, 0.0, -1.0, 11.5], [0.4818182, 0.8762712, 0.0, 74.2491531], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, -32.160635], [0.0, 0.0, -1.0, 11.5], [0.4909091, 0.8712108, 0.0, 74.3530053], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, -32.4474411], [0.0, 0.0, -1.0, 11.5], [0.5, 0.8660254, 0.0, 74.4544827], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, -32.7370467], [0.0, 0.0, -1.0, 11.5], [0.5090909, 0.8607128, 0.0, 74.5535423], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, -33.0295039], [0.0, 0.0, -1.0, 11.5], [0.5181818, 0.8552705, 0.0, 74.6501392], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, -33.3248675], [0.0, 0.0, -1.0, 11.5], [0.5272727, 0.8496961, 0.0, 74.744226], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, -33.6231952], [0.0, 0.0, -1.0, 11.5], [0.5363636, 0.843987, 0.0, 74.8357529], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, -33.9245474], [0.0, 0.0, -1.0, 11.5], [0.5454545, 0.8381404, 0.0, 74.9246677], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, -34.2289881], [0.0, 0.0, -1.0, 11.5], [0.5545455, 0.8321534, 0.0, 75.0109153], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, -34.5365842], [0.0, 0.0, -1.0, 11.5], [0.5636364, 0.826023, 0.0, 75.0944376], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, -34.8474066], [0.0, 0.0, -1.0, 11.5], [0.5727273, 0.819746, 0.0, 75.1751736], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, -35.1615301], [0.0, 0.0, -1.0, 11.5], [0.5818182, 0.8133189, 0.0, 75.2530588], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, -35.4790334], [0.0, 0.0, -1.0, 11.5], [0.5909091, 0.8067382, 0.0, 75.3280249], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, -35.8], [0.0, 0.0, -1.0, 11.5], [0.6, 0.8, 0.0, 75.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, -36.1245182], [0.0, 0.0, -1.0, 11.5], [0.6090909, 0.7931004, 0.0, 75.4689078], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, -36.4526815], [0.0, 0.0, -1.0, 11.5], [0.6181818, 0.7860351, 0.0, 75.5346676], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, -36.7845891], [0.0, 0.0, -1.0, 11.5], [0.6272727, 0.7787997, 0.0, 75.5971937], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, -37.1203463], [0.0, 0.0, -1.0, 11.5], [0.6363636, 0.7713892, 0.0, 75.6563951], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, -37.4600653], [0.0, 0.0, -1.0, 11.5], [0.6454545, 0.7637987, 0.0, 75.712175], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -37.8038653], [0.0, 0.0, -1.0, 11.5], [0.6545455, 0.7560227, 0.0, 75.7644304], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -38.1518736], [0.0, 0.0, -1.0, 11.5], [0.6636364, 0.7480553, 0.0, 75.8130513], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -38.5042262], [0.0, 0.0, -1.0, 11.5], [0.6727273, 0.7398905, 0.0, 75.8579203], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -38.8610685], [0.0, 0.0, -1.0, 11.5], [0.6818182, 0.7315217, 0.0, 75.8989119], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -39.2225564], [0.0, 0.0, -1.0, 11.5], [0.6909091, 0.7229416, 0.0, 75.9358913], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -39.5888575], [0.0, 0.0, -1.0, 11.5], [0.7, 0.7141428, 0.0, 75.968714], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -39.9601517], [0.0, 0.0, -1.0, 11.5], [0.7090909, 0.7051171, 0.0, 75.9972243], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -40.3366336], [0.0, 0.0, -1.0, 11.5], [0.7181818, 0.6958555, 0.0, 76.0212545], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -40.7185129], [0.0, 0.0, -1.0, 11.5], [0.7272727, 0.6863486, 0.0, 76.0406231], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -41.1060174], [0.0, 0.0, -1.0, 11.5], [0.7363636, 0.676586, 0.0, 76.0551337], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -41.4993941], [0.0, 0.0, -1.0, 11.5], [0.7454545, 0.6665565, 0.0, 76.0645728], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -41.8989123], [0.0, 0.0, -1.0, 11.5], [0.7545455, 0.6562478, 0.0, 76.0687079], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -42.3048662], [0.0, 0.0, -1.0, 11.5], [0.7636364, 0.6456466, 0.0, 76.067285], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -42.7175781], [0.0, 0.0, -1.0, 11.5], [0.7727273, 0.6347382, 0.0, 76.0600255], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -43.1374029], [0.0, 0.0, -1.0, 11.5], [0.7818182, 0.6235065, 0.0, 76.0466231], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -43.5647321], [0.0, 0.0, -1.0, 11.5], [0.7909091, 0.6119337, 0.0, 76.0267396], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -44.0], [0.0, 0.0, -1.0, 11.5], [0.8, 0.6, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -44.4436902], [0.0, 0.0, -1.0, 11.5], [0.8090909, 0.5876835, 0.0, 75.9659866], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -44.8963439], [0.0, 0.0, -1.0, 11.5], [0.8181818, 0.5749596, 0.0, 75.9242319], [0.0, 0.0, 0.0, 1.0]], [[0.5618005, -0.8272727, 0.0, -45.3585702], [0.0, 0.0, -1.0, 11.5], [0.8272727, 0.5618005, 0.0, 75.8742101], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -46.45469], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]], [[0.9999925, -0.0038632, 0.0, -20.0735658], [0.0, 0.0, -1.0, 11.5], [0.0038632, 0.9999925, 0.0, 66.0848496], [0.0, 0.0, 0.0, 1.0]], [[0.9999248, -0.0122665, 0.0, -20.2347189], [0.0, 0.0, -1.0, 11.5], [0.0122665, 0.9999248, 0.0, 66.2684338], [0.0, 0.0, 0.0, 1.0]], [[0.9997864, -0.0206689, 0.0, -20.3974091], [0.0, 0.0, -1.0, 11.5], [0.0206689, 0.9997864, 0.0, 66.4506572], [0.0, 0.0, 0.0, 1.0]], [[0.9995774, -0.0290699, 0.0, -20.5616248], [0.0, 0.0, -1.0, 11.5], [0.0290699, 0.9995774, 0.0, 66.631507], [0.0, 0.0, 0.0, 1.0]], [[0.9992978, -0.0374687, 0.0, -20.7273544], [0.0, 0.0, -1.0, 11.5], [0.0374687, 0.9992978, 0.0, 66.8109705], [0.0, 0.0, 0.0, 1.0]], [[0.9989476, -0.045865, 0.0, -20.8945864], [0.0, 0.0, -1.0, 11.5], [0.045865, 0.9989476, 0.0, 66.9890349], [0.0, 0.0, 0.0, 1.0]], [[0.998527, -0.054258, 0.0, -21.0633088], [0.0, 0.0, -1.0, 11.5], [0.054258, 0.998527, 0.0, 67.1656877], [0.0, 0.0, 0.0, 1.0]], [[0.9980357, -0.0626472, 0.0, -21.2335097], [0.0, 0.0, -1.0, 11.5], [0.0626472, 0.9980357, 0.0, 67.3409164], [0.0, 0.0, 0.0, 1.0]], [[0.997474, -0.0710319, 0.0, -21.4051771], [0.0, 0.0, -1.0, 11.5], [0.0710319, 0.997474, 0.0, 67.5147087], [0.0, 0.0, 0.0, 1.0]], [[0.9968419, -0.0794116, 0.0, -21.578299], [0.0, 0.0, -1.0, 11.5], [0.0794116, 0.9968419, 0.0, 67.6870522], [0.0, 0.0, 0.0, 1.0]], [[0.9961394, -0.0877858, 0.0, -21.752863], [0.0, 0.0, -1.0, 11.5], [0.0877858, 0.9961394, 0.0, 67.8579348], [0.0, 0.0, 0.0, 1.0]], [[0.9953665, -0.0961537, 0.0, -21.9288568], [0.0, 0.0, -1.0, 11.5], [0.0961537, 0.9953665, 0.0, 68.0273444], [0.0, 0.0, 0.0, 1.0]], [[0.9945233, -0.1045148, 0.0, -22.1062681], [0.0, 0.0, -1.0, 11.5], [0.1045148, 0.9945233, 0.0, 68.1952691], [0.0, 0.0, 0.0, 1.0]], [[0.9936099, -0.1128686, 0.0, -22.2850843], [0.0, 0.0, -1.0, 11.5], [0.1128686, 0.9936099, 0.0, 68.361697], [0.0, 0.0, 0.0, 1.0]], [[0.9926264, -0.1212143, 0.0, -22.4652927], [0.0, 0.0, -1.0, 11.5], [0.1212143, 0.9926264, 0.0, 68.5266163], [0.0, 0.0, 0.0, 1.0]], [[0.9915727, -0.1295516, 0.0, -22.6468806], [0.0, 0.0, -1.0, 11.5], [0.1295516, 0.9915727, 0.0, 68.6900154], [0.0, 0.0, 0.0, 1.0]], [[0.990449, -0.1378796, 0.0, -22.8298353], [0.0, 0.0, -1.0, 11.5], [0.1378796, 0.990449, 0.0, 68.8518828], [0.0, 0.0, 0.0, 1.0]], [[0.9892554, -0.146198, 0.0, -23.0141437], [0.0, 0.0, -1.0, 11.5], [0.146198, 0.9892554, 0.0, 69.0122071], [0.0, 0.0, 0.0, 1.0]], [[0.9879919, -0.154506, 0.0, -23.1997929], [0.0, 0.0, -1.0, 11.5], [0.154506, 0.9879919, 0.0, 69.1709768], [0.0, 0.0, 0.0, 1.0]], [[0.9866586, -0.1628031, 0.0, -23.3867698], [0.0, 0.0, -1.0, 11.5], [0.1628031, 0.9866586, 0.0, 69.3281808], [0.0, 0.0, 0.0, 1.0]], [[0.9852556, -0.1710887, 0.0, -23.5750611], [0.0, 0.0, -1.0, 11.5], [0.1710887, 0.9852556, 0.0, 69.4838081], [0.0, 0.0, 0.0, 1.0]], [[0.9837831, -0.1793622, 0.0, -23.7646536], [0.0, 0.0, -1.0, 11.5], [0.1793622, 0.9837831, 0.0, 69.6378475], [0.0, 0.0, 0.0, 1.0]], [[0.9822411, -0.1876231, 0.0, -23.9555338], [0.0, 0.0, -1.0, 11.5], [0.1876231, 0.9822411, 0.0, 69.7902883], [0.0, 0.0, 0.0, 1.0]], [[0.9806297, -0.1958707, 0.0, -24.1476884], [0.0, 0.0, -1.0, 11.5], [0.1958707, 0.9806297, 0.0, 69.9411196], [0.0, 0.0, 0.0, 1.0]], [[0.9789491, -0.2041044, 0.0, -24.3411036], [0.0, 0.0, -1.0, 11.5], [0.2041044, 0.9789491, 0.0, 70.0903308], [0.0, 0.0, 0.0, 1.0]], [[0.9771994, -0.2123238, 0.0, -24.5357659], [0.0, 0.0, -1.0, 11.5], [0.2123238, 0.9771994, 0.0, 70.2379115], [0.0, 0.0, 0.0, 1.0]], [[0.9753806, -0.2205282, 0.0, -24.7316616], [0.0, 0.0, -1.0, 11.5], [0.2205282, 0.9753806, 0.0, 70.383851], [0.0, 0.0, 0.0, 1.0]], [[0.973493, -0.2287169, 0.0, -24.9287767], [0.0, 0.0, -1.0, 11.5], [0.2287169, 0.973493, 0.0, 70.5281392], [0.0, 0.0, 0.0, 1.0]], [[0.9715366, -0.2368896, 0.0, -25.1270974], [0.0, 0.0, -1.0, 11.5], [0.2368896, 0.9715366, 0.0, 70.6707659], [0.0, 0.0, 0.0, 1.0]], [[0.9695116, -0.2450455, 0.0, -25.3266096], [0.0, 0.0, -1.0, 11.5], [0.2450455, 0.9695116, 0.0, 70.8117209], [0.0, 0.0, 0.0, 1.0]], [[0.9674181, -0.2531841, 0.0, -25.5272993], [0.0, 0.0, -1.0, 11.5], [0.2531841, 0.9674181, 0.0, 70.9509944], [0.0, 0.0, 0.0, 1.0]], [[0.9652563, -0.2613048, 0.0, -25.7291523], [0.0, 0.0, -1.0, 11.5], [0.2613048, 0.9652563, 0.0, 71.0885765], [0.0, 0.0, 0.0, 1.0]], [[0.9630264, -0.2694071, 0.0, -25.9321544], [0.0, 0.0, -1.0, 11.5], [0.2694071, 0.9630264, 0.0, 71.2244574], [0.0, 0.0, 0.0, 1.0]], [[0.9607284, -0.2774903, 0.0, -26.1362911], [0.0, 0.0, -1.0, 11.5], [0.2774903, 0.9607284, 0.0, 71.3586276], [0.0, 0.0, 0.0, 1.0]], [[0.9583626, -0.285554, 0.0, -26.3415481], [0.0, 0.0, -1.0, 11.5], [0.285554, 0.9583626, 0.0, 71.4910777], [0.0, 0.0, 0.0, 1.0]], [[0.9559291, -0.2935975, 0.0, -26.547911], [0.0, 0.0, -1.0, 11.5], [0.2935975, 0.9559291, 0.0, 71.6217982], [0.0, 0.0, 0.0, 1.0]], [[0.9534282, -0.3016202, 0.0, -26.755365], [0.0, 0.0, -1.0, 11.5], [0.3016202, 0.9534282, 0.0, 71.7507799], [0.0, 0.0, 0.0, 1.0]], [[0.9508598, -0.3096217, 0.0, -26.9638956], [0.0, 0.0, -1.0, 11.5], [0.3096217, 0.9508598, 0.0, 71.8780137], [0.0, 0.0, 0.0, 1.0]], [[0.9482244, -0.3176013, 0.0, -27.173488], [0.0, 0.0, -1.0, 11.5], [0.3176013, 0.9482244, 0.0, 72.0034906], [0.0, 0.0, 0.0, 1.0]], [[0.9455219, -0.3255584, 0.0, -27.3841275], [0.0, 0.0, -1.0, 11.5], [0.3255584, 0.9455219, 0.0, 72.1272018], [0.0, 0.0, 0.0, 1.0]], [[0.9427527, -0.3334926, 0.0, -27.5957992], [0.0, 0.0, -1.0, 11.5], [0.3334926, 0.9427527, 0.0, 72.2491386], [0.0, 0.0, 0.0, 1.0]], [[0.9399169, -0.3414032, 0.0, -27.8084881], [0.0, 0.0, -1.0, 11.5], [0.3414032, 0.9399169, 0.0, 72.3692922], [0.0, 0.0, 0.0, 1.0]], [[0.9370148, -0.3492897, 0.0, -28.0221791], [0.0, 0.0, -1.0, 11.5], [0.3492897, 0.9370148, 0.0, 72.4876543], [0.0, 0.0, 0.0, 1.0]], [[0.9340465, -0.3571515, 0.0, -28.2368573], [0.0, 0.0, -1.0, 11.5], [0.3571515, 0.9340465, 0.0, 72.6042165], [0.0, 0.0, 0.0, 1.0]], [[0.9310122, -0.3649882, 0.0, -28.4525074], [0.0, 0.0, -1.0, 11.5], [0.3649882, 0.9310122, 0.0, 72.7189705], [0.0, 0.0, 0.0, 1.0]], [[0.9279121, -0.372799, 0.0, -28.6691143], [0.0, 0.0, -1.0, 11.5], [0.372799, 0.9279121, 0.0, 72.8319083], [0.0, 0.0, 0.0, 1.0]], [[0.9247466, -0.3805835, 0.0, -28.8866625], [0.0, 0.0, -1.0, 11.5], [0.3805835, 0.9247466, 0.0, 72.9430218], [0.0, 0.0, 0.0, 1.0]], [[0.9215157, -0.3883411, 0.0, -29.1051368], [0.0, 0.0, -1.0, 11.5], [0.3883411, 0.9215157, 0.0, 73.0523032], [0.0, 0.0, 0.0, 1.0]], [[0.9182197, -0.3960714, 0.0, -29.3245218], [0.0, 0.0, -1.0, 11.5], [0.3960714, 0.9182197, 0.0, 73.1597449], [0.0, 0.0, 0.0, 1.0]], [[0.9148589, -0.4037736, 0.0, -29.5448018], [0.0, 0.0, -1.0, 11.5], [0.4037736, 0.9148589, 0.0, 73.2653391], [0.0, 0.0, 0.0, 1.0]], [[0.9114335, -0.4114473, 0.0, -29.7659615], [0.0, 0.0, -1.0, 11.5], [0.4114473, 0.9114335, 0.0, 73.3690785], [0.0, 0.0, 0.0, 1.0]], [[0.9079438, -0.419092, 0.0, -29.9879851], [0.0, 0.0, -1.0, 11.5], [0.419092, 0.9079438, 0.0, 73.4709558], [0.0, 0.0, 0.0, 1.0]], [[0.9043899, -0.4267071, 0.0, -30.210857], [0.0, 0.0, -1.0, 11.5], [0.4267071, 0.9043899, 0.0, 73.5709636], [0.0, 0.0, 0.0, 1.0]], [[0.9007721, -0.434292, 0.0, -30.4345615], [0.0, 0.0, -1.0, 11.5], [0.434292, 0.9007721, 0.0, 73.6690951], [0.0, 0.0, 0.0, 1.0]], [[0.8970908, -0.4418463, 0.0, -30.6590827], [0.0, 0.0, -1.0, 11.5], [0.4418463, 0.8970908, 0.0, 73.7653431], [0.0, 0.0, 0.0, 1.0]], [[0.8933461, -0.4493694, 0.0, -30.8844047], [0.0, 0.0, -1.0, 11.5], [0.4493694, 0.8933461, 0.0, 73.8597011], [0.0, 0.0, 0.0, 1.0]], [[0.8895383, -0.4568607, 0.0, -31.1105118], [0.0, 0.0, -1.0, 11.5], [0.4568607, 0.8895383, 0.0, 73.9521622], [0.0, 0.0, 0.0, 1.0]], [[0.8856676, -0.4643198, 0.0, -31.3373879], [0.0, 0.0, -1.0, 11.5], [0.4643198, 0.8856676, 0.0, 74.0427199], [0.0, 0.0, 0.0, 1.0]], [[0.8817345, -0.4717461, 0.0, -31.5650169], [0.0, 0.0, -1.0, 11.5], [0.4717461, 0.8817345, 0.0, 74.131368], [0.0, 0.0, 0.0, 1.0]], [[0.877739, -0.479139, 0.0, -31.7933829], [0.0, 0.0, -1.0, 11.5], [0.479139, 0.877739, 0.0, 74.2181], [0.0, 0.0, 0.0, 1.0]], [[0.8736816, -0.4864982, 0.0, -32.0224696], [0.0, 0.0, -1.0, 11.5], [0.4864982, 0.8736816, 0.0, 74.3029099], [0.0, 0.0, 0.0, 1.0]], [[0.8695625, -0.4938229, 0.0, -32.252261], [0.0, 0.0, -1.0, 11.5], [0.4938229, 0.8695625, 0.0, 74.3857916], [0.0, 0.0, 0.0, 1.0]], [[0.865382, -0.5011128, 0.0, -32.4827407], [0.0, 0.0, -1.0, 11.5], [0.5011128, 0.865382, 0.0, 74.4667394], [0.0, 0.0, 0.0, 1.0]], [[0.8611403, -0.5083673, 0.0, -32.7138926], [0.0, 0.0, -1.0, 11.5], [0.5083673, 0.8611403, 0.0, 74.5457476], [0.0, 0.0, 0.0, 1.0]], [[0.8568379, -0.515586, 0.0, -32.9457002], [0.0, 0.0, -1.0, 11.5], [0.515586, 0.8568379, 0.0, 74.6228104], [0.0, 0.0, 0.0, 1.0]], [[0.8524749, -0.5227682, 0.0, -33.1781472], [0.0, 0.0, -1.0, 11.5], [0.5227682, 0.8524749, 0.0, 74.6979226], [0.0, 0.0, 0.0, 1.0]], [[0.8480517, -0.5299134, 0.0, -33.4112173], [0.0, 0.0, -1.0, 11.5], [0.5299134, 0.8480517, 0.0, 74.7710787], [0.0, 0.0, 0.0, 1.0]], [[0.8435687, -0.5370213, 0.0, -33.6448938], [0.0, 0.0, -1.0, 11.5], [0.5370213, 0.8435687, 0.0, 74.8422736], [0.0, 0.0, 0.0, 1.0]], [[0.8390261, -0.5440912, 0.0, -33.8791604], [0.0, 0.0, -1.0, 11.5], [0.5440912, 0.8390261, 0.0, 74.9115024], [0.0, 0.0, 0.0, 1.0]], [[0.8344242, -0.5511228, 0.0, -34.1140005], [0.0, 0.0, -1.0, 11.5], [0.5511228, 0.8344242, 0.0, 74.97876], [0.0, 0.0, 0.0, 1.0]], [[0.8297634, -0.5581154, 0.0, -34.3493975], [0.0, 0.0, -1.0, 11.5], [0.5581154, 0.8297634, 0.0, 75.0440418], [0.0, 0.0, 0.0, 1.0]], [[0.825044, -0.5650685, 0.0, -34.5853348], [0.0, 0.0, -1.0, 11.5], [0.5650685, 0.825044, 0.0, 75.1073432], [0.0, 0.0, 0.0, 1.0]], [[0.8202663, -0.5719818, 0.0, -34.8217957], [0.0, 0.0, -1.0, 11.5], [0.5719818, 0.8202663, 0.0, 75.1686596], [0.0, 0.0, 0.0, 1.0]], [[0.8154307, -0.5788547, 0.0, -35.0587635], [0.0, 0.0, -1.0, 11.5], [0.5788547, 0.8154307, 0.0, 75.2279867], [0.0, 0.0, 0.0, 1.0]], [[0.8105375, -0.5856867, 0.0, -35.2962215], [0.0, 0.0, -1.0, 11.5], [0.5856867, 0.8105375, 0.0, 75.2853205], [0.0, 0.0, 0.0, 1.0]], [[0.8055871, -0.5924773, 0.0, -35.5341529], [0.0, 0.0, -1.0, 11.5], [0.5924773, 0.8055871, 0.0, 75.3406567], [0.0, 0.0, 0.0, 1.0]], [[0.8005798, -0.5992261, 0.0, -35.7725409], [0.0, 0.0, -1.0, 11.5], [0.5992261, 0.8005798, 0.0, 75.3939915], [0.0, 0.0, 0.0, 1.0]], [[0.795516, -0.6059326, 0.0, -36.0113688], [0.0, 0.0, -1.0, 11.5], [0.6059326, 0.795516, 0.0, 75.4453212], [0.0, 0.0, 0.0, 1.0]], [[0.7903959, -0.6125963, 0.0, -36.2506195], [0.0, 0.0, -1.0, 11.5], [0.6125963, 0.7903959, 0.0, 75.494642], [0.0, 0.0, 0.0, 1.0]], [[0.7852201, -0.6192168, 0.0, -36.4902762], [0.0, 0.0, -1.0, 11.5], [0.6192168, 0.7852201, 0.0, 75.5419506], [0.0, 0.0, 0.0, 1.0]], [[0.7799888, -0.6257935, 0.0, -36.7303221], [0.0, 0.0, -1.0, 11.5], [0.6257935, 0.7799888, 0.0, 75.5872436], [0.0, 0.0, 0.0, 1.0]], [[0.7747024, -0.632326, 0.0, -36.9707401], [0.0, 0.0, -1.0, 11.5], [0.632326, 0.7747024, 0.0, 75.6305177], [0.0, 0.0, 0.0, 1.0]], [[0.7693613, -0.6388138, 0.0, -37.2115132], [0.0, 0.0, -1.0, 11.5], [0.6388138, 0.7693613, 0.0, 75.67177], [0.0, 0.0, 0.0, 1.0]], [[0.7639659, -0.6452566, 0.0, -37.4526245], [0.0, 0.0, -1.0, 11.5], [0.6452566, 0.7639659, 0.0, 75.7109975], [0.0, 0.0, 0.0, 1.0]], [[0.7585166, -0.6516538, 0.0, -37.6940569], [0.0, 0.0, -1.0, 11.5], [0.6516538, 0.7585166, 0.0, 75.7481974], [0.0, 0.0, 0.0, 1.0]], [[0.7530136, -0.6580049, 0.0, -37.9357935], [0.0, 0.0, -1.0, 11.5], [0.6580049, 0.7530136, 0.0, 75.7833672], [0.0, 0.0, 0.0, 1.0]], [[0.7474575, -0.6643096, 0.0, -38.177817], [0.0, 0.0, -1.0, 11.5], [0.6643096, 0.7474575, 0.0, 75.8165042], [0.0, 0.0, 0.0, 1.0]], [[0.7418486, -0.6705674, 0.0, -38.4201105], [0.0, 0.0, -1.0, 11.5], [0.6705674, 0.7418486, 0.0, 75.8476063], [0.0, 0.0, 0.0, 1.0]], [[0.7361873, -0.6767778, 0.0, -38.6626567], [0.0, 0.0, -1.0, 11.5], [0.6767778, 0.7361873, 0.0, 75.8766712], [0.0, 0.0, 0.0, 1.0]], [[0.7304741, -0.6829404, 0.0, -38.9054387], [0.0, 0.0, -1.0, 11.5], [0.6829404, 0.7304741, 0.0, 75.9036968], [0.0, 0.0, 0.0, 1.0]], [[0.7247092, -0.6890548, 0.0, -39.1484392], [0.0, 0.0, -1.0, 11.5], [0.6890548, 0.7247092, 0.0, 75.9286813], [0.0, 0.0, 0.0, 1.0]], [[0.7188932, -0.6951206, 0.0, -39.391641], [0.0, 0.0, -1.0, 11.5], [0.6951206, 0.7188932, 0.0, 75.9516228], [0.0, 0.0, 0.0, 1.0]], [[0.7130264, -0.7011372, 0.0, -39.6350271], [0.0, 0.0, -1.0, 11.5], [0.7011372, 0.7130264, 0.0, 75.9725198], [0.0, 0.0, 0.0, 1.0]], [[0.7071092, -0.7071044, 0.0, -39.8785801], [0.0, 0.0, -1.0, 11.5], [0.7071044, 0.7071092, 0.0, 75.9913707], [0.0, 0.0, 0.0, 1.0]], [[0.7011421, -0.7130216, 0.0, -40.122283], [0.0, 0.0, -1.0, 11.5], [0.7130216, 0.7011421, 0.0, 76.0081743], [0.0, 0.0, 0.0, 1.0]], [[0.6951255, -0.7188884, 0.0, -40.3661185], [0.0, 0.0, -1.0, 11.5], [0.7188884, 0.6951255, 0.0, 76.0229294], [0.0, 0.0, 0.0, 1.0]], [[0.6890598, -0.7247045, 0.0, -40.6100694], [0.0, 0.0, -1.0, 11.5], [0.7247045, 0.6890598, 0.0, 76.0356349], [0.0, 0.0, 0.0, 1.0]], [[0.6829454, -0.7304694, 0.0, -40.8541184], [0.0, 0.0, -1.0, 11.5], [0.7304694, 0.6829454, 0.0, 76.0462899], [0.0, 0.0, 0.0, 1.0]], [[0.6767829, -0.7361827, 0.0, -41.0982484], [0.0, 0.0, -1.0, 11.5], [0.7361827, 0.6767829, 0.0, 76.0548936], [0.0, 0.0, 0.0, 1.0]], [[0.6705725, -0.741844, 0.0, -41.342442], [0.0, 0.0, -1.0, 11.5], [0.741844, 0.6705725, 0.0, 76.0614456], [0.0, 0.0, 0.0, 1.0]], [[0.6643147, -0.747453, 0.0, -41.5866821], [0.0, 0.0, -1.0, 11.5], [0.747453, 0.6643147, 0.0, 76.0659452], [0.0, 0.0, 0.0, 1.0]], [[0.6580101, -0.7530091, 0.0, -41.8309513], [0.0, 0.0, -1.0, 11.5], [0.7530091, 0.6580101, 0.0, 76.0683922], [0.0, 0.0, 0.0, 1.0]], [[0.651659, -0.7585121, 0.0, -42.0752325], [0.0, 0.0, -1.0, 11.5], [0.7585121, 0.651659, 0.0, 76.0687864], [0.0, 0.0, 0.0, 1.0]], [[0.6452618, -0.7639615, 0.0, -42.3195084], [0.0, 0.0, -1.0, 11.5], [0.7639615, 0.6452618, 0.0, 76.0671277], [0.0, 0.0, 0.0, 1.0]], [[0.6388191, -0.769357, 0.0, -42.5637617], [0.0, 0.0, -1.0, 11.5], [0.769357, 0.6388191, 0.0, 76.0634164], [0.0, 0.0, 0.0, 1.0]], [[0.6323313, -0.7746981, 0.0, -42.8079752], [0.0, 0.0, -1.0, 11.5], [0.7746981, 0.6323313, 0.0, 76.0576526], [0.0, 0.0, 0.0, 1.0]], [[0.6257988, -0.7799845, 0.0, -43.0521317], [0.0, 0.0, -1.0, 11.5], [0.7799845, 0.6257988, 0.0, 76.0498368], [0.0, 0.0, 0.0, 1.0]], [[0.6192221, -0.7852158, 0.0, -43.2962138], [0.0, 0.0, -1.0, 11.5], [0.7852158, 0.6192221, 0.0, 76.0399695], [0.0, 0.0, 0.0, 1.0]], [[0.6126018, -0.7903917, 0.0, -43.5402044], [0.0, 0.0, -1.0, 11.5], [0.7903917, 0.6126018, 0.0, 76.0280514], [0.0, 0.0, 0.0, 1.0]], [[0.6059381, -0.7955118, 0.0, -43.7840863], [0.0, 0.0, -1.0, 11.5], [0.7955118, 0.6059381, 0.0, 76.0140834], [0.0, 0.0, 0.0, 1.0]], [[0.5992316, -0.8005757, 0.0, -44.0278421], [0.0, 0.0, -1.0, 11.5], [0.8005757, 0.5992316, 0.0, 75.9980664], [0.0, 0.0, 0.0, 1.0]], [[0.5924829, -0.805583, 0.0, -44.2714548], [0.0, 0.0, -1.0, 11.5], [0.805583, 0.5924829, 0.0, 75.9800016], [0.0, 0.0, 0.0, 1.0]], [[0.5856923, -0.8105335, 0.0, -44.514907], [0.0, 0.0, -1.0, 11.5], [0.8105335, 0.5856923, 0.0, 75.9598902], [0.0, 0.0, 0.0, 1.0]], [[0.5788603, -0.8154267, 0.0, -44.7581816], [0.0, 0.0, -1.0, 11.5], [0.8154267, 0.5788603, 0.0, 75.9377337], [0.0, 0.0, 0.0, 1.0]], [[0.5719874, -0.8202624, 0.0, -45.0012615], [0.0, 0.0, -1.0, 11.5], [0.8202624, 0.5719874, 0.0, 75.9135337], [0.0, 0.0, 0.0, 1.0]], [[0.5650742, -0.8250401, 0.0, -45.2441294], [0.0, 0.0, -1.0, 11.5], [0.8250401, 0.5650742, 0.0, 75.8872917], [0.0, 0.0, 0.0, 1.0]], [[0.558121, -0.8297595, 0.0, -45.4867682], [0.0, 0.0, -1.0, 11.5], [0.8297595, 0.558121, 0.0, 75.8590098], [0.0, 0.0, 0.0, 1.0]], [[0.5511285, -0.8344204, 0.0, -45.7291608], [0.0, 0.0, -1.0, 11.5], [0.8344204, 0.5511285, 0.0, 75.8286899], [0.0, 0.0, 0.0, 1.0]], [[0.544097, -0.8390223, 0.0, -45.97129], [0.0, 0.0, -1.0, 11.5], [0.8390223, 0.544097, 0.0, 75.7963341], [0.0, 0.0, 0.0, 1.0]], [[0.5370271, -0.843565, 0.0, -46.2131388], [0.0, 0.0, -1.0, 11.5], [0.843565, 0.5370271, 0.0, 75.7619447], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -46.45469], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, -56, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -5.0736778], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.1427983], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3179715], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.6068556], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.5696371], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.0705919], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.8287214], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.5338405], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.0952666], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.9964312], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.3693099], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.4581901], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.6508832], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.9189402], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.940013], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.3785011], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.2367205], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.8366898], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5410211], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.2933204], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.8529243], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.7482046], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.1724336], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2011519], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.4995464], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.6519696], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.8342538], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1004637], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.1765405], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.5464382], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.5263847], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9896962], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.8837581], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4300399], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.2486256], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8672704], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.6209452], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.301189], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0006685], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7315965], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3877398], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1582941], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.7820967], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5810833], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.1836699], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9997666], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.5923831], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.4141475], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.0081532], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.8240309], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.43089], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.2292235], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.8604966], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.6295339], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.2968693], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.0247732], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.7398977], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.4147549], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.1894648], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.7992956], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.6454469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.1782151], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.107714], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.5513368], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.5761298], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.9184876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.0505519], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.2794988], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.5308319], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.634206], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.0168155], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.9824493], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.508343], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.3240739], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.005249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.65893], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.5073633], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.9868732], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.0145103], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.3077646], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.52651], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.6214714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.0431777], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.9278666], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.5643246], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.2268295], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.0897579], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5182456], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.6192812], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.8020072], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.1526944], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.0780133], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.6897947], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.3461696], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.2303763], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6063887], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.7742309], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.8585905], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3211479], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.1027019], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.8709149], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3386569], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.423318], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.566397], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9781418], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.7858708], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.5351703], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.9970345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.0941863], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.1998514], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6549728], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.3942921], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.2173125], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.5803348], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.7809883], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7579647], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.3457839], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.9271743], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.7955366], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5005721], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0551136], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7923372], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3180718], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0823661], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.5844369], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3706454], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.8542358], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6571615], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.1274968], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9418997], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4042495], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.2248448], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.6845249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.5059811], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.9683553], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.7852918], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.2557746], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.0627595], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.5468183], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.338366], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.8415235], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.6120924], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.1399288], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.8839186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.4420747], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.1538241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.7480036], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.4217869], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.0577596], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.6877844], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.3713889], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.9517929], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.6889399], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.2137876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.0104629], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.4737426], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.3360108], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.7316308], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.6656386], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.9874239], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.9994042], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.2410922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.3373678], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.4926047], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.6795926], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.7419291], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.0261446], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.9890314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.3770931], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.233876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.7325106], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.4764258], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.092473], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.7166416], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.4570601], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.9544827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.8263553], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.189906], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.2004466], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.4228665], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.5794259], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.6533169], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.9633902], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.8812075], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.3524414], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.1064859], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.7466866], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.3290971], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.1462387], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5489831], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.5512169], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.7660827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.9617468], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.9803315], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.3779611], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.1916613], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.8], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.4], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.228012], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6052715], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.6621544], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.8073949], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.102594], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.0062846], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5495081], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.2018496], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0030851], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3939932], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4635256], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.5826122], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9310437], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.7675967], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.4058681], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.9488294], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.8882433], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.1261846], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.3784317], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.2995277], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.8767148], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.468714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.3833957], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.633588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8988011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7939818], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4232842], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.949714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9572276], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.1005883], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5010472], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.246391], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0551955], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.3868898], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.6201675], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.5218304], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.1965054], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.6509346], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7848057], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.7738958], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3857271], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.890376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.6284376], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1023502], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.2719503], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1969592], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.9315622], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.283301], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5059011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.0736778], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.1427983], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.2358475], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.4524314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.4006134], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 66.7606908], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.567964], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.0675548], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.7378874], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.3730015], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9103716], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.6770096], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.0854045], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.9795574], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.2629736], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.2806237], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4430665], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.5801872], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.6256703], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.8782266], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8107723], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.1747211], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.9983593], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.4696495], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.1884181], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.7629912], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.3809353], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.0547254], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5758973], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.3448314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7732903], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.6332889], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.9731004], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9200774], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.1753134], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2051766], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3799151], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4885665], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.586891], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.7702271], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.7962266], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0501383], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.007907], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.3282806], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.2219172], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6046342], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.4382423], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8791796], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6568668], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.1518974], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.8777754], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4227684], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.1009525], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6917734], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3263822], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9588934], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.5540487], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2241097], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.7839359], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4874034], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0160276], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7487559], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.2503073], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0081488], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.4867586], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2655639], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.7253647], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5209828], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.9661088], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7743876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.2089738], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0257603], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4539427], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.2750833], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.7009981], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.5223388], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.9501226], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.7675096], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.2012986], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.0105781], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.4545083], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.2515273], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.7097339], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.4903402], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.9669574], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.7269999], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.2261605], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.9614896], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.487325], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.1937929], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.7504324], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.4238932], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.0154642], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.6517745], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.2824016], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.8774205], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.5512258], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.1008153], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.8219178], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.3219432], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.0944584], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.5407885], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.3688285], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.7573358], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.6450087], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.9715698], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.9229794], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.1834754], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.2027211], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.3930376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.4842139], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.6002416], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.767438], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.8050727], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.0523734], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.0075165], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.339], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.2075588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.6272975], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.4051853], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.9172456], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.6003822], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.2088237], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.7931356], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.5020114], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.9834319], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.7967878], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.1712577], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.0931323], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.3565998], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.3910238], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.5394449], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.6904413], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.7197803], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.9913636], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.8975932], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.2937696], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.072871], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.5976379], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.2456014], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.9029469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.4157721], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.2096752], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5833712], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.5178011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.7483867], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.8273028], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.9108071], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.1381585], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.0706209], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.4503462], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.2278168], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.7638438], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.3823837], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.0786293], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.5343106], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.3946804], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6835869], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.7119747], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.830202], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.03049], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.9741455], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3502036], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.1154074], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.671093], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.2539775], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.9931355], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3898462], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.3163085], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.5230038], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.640589], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.6534409], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9659542], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.7811483], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.2923811], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.9061171], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6198466], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.0283383], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.9483276], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.1478033], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.277801], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.2645037], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6082434], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.3784314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.9396316], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.4895781], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.271942], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.5979361], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.6051513], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7034977], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.939236], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.8062554], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.2741723], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.9062021], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.6099367], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.0033306], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9465055], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.0976341], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.2838549], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.1891059], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.621961], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.2777396], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.9608001], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.3635289], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.3003481], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.4464677], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.640581], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.5265503], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.981475], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.6037708], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.3230058], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.678124], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6651494], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.7496045], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.0078816], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.8182073], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3511782], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.8839275], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.6950149], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.9467605], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0393675], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0067018], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.3842117], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0637473], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7295231], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1178929], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0752773], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1691348], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.4214499], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.2174693], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.7680165], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.2628931], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1149525], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3054029], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4622335], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3449958], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.809835], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3816689], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1577323], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.4154196], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5059011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, 44, 8]*separation) multmatrix(([[[0.9999925, -0.0038632, 0.0, -5.0736778], [0.0, 0.0, -1.0, 11.5], [0.0038632, 0.9999925, 0.0, 66.1427983], [0.0, 0.0, 0.0, 1.0]], [[0.9998643, -0.0164712, 0.0, -5.3179715], [0.0, 0.0, -1.0, 11.5], [0.0164712, 0.9998643, 0.0, 66.6068556], [0.0, 0.0, 0.0, 1.0]], [[0.999575, -0.0291532, 0.0, -5.5696371], [0.0, 0.0, -1.0, 11.5], [0.0291532, 0.999575, 0.0, 67.0705919], [0.0, 0.0, 0.0, 1.0]], [[0.9991215, -0.0419062, 0.0, -5.8287214], [0.0, 0.0, -1.0, 11.5], [0.0419062, 0.9991215, 0.0, 67.5338405], [0.0, 0.0, 0.0, 1.0]], [[0.9985013, -0.0547272, 0.0, -6.0952666], [0.0, 0.0, -1.0, 11.5], [0.0547272, 0.9985013, 0.0, 67.9964312], [0.0, 0.0, 0.0, 1.0]], [[0.9977116, -0.0676127, 0.0, -6.3693099], [0.0, 0.0, -1.0, 11.5], [0.0676127, 0.9977116, 0.0, 68.4581901], [0.0, 0.0, 0.0, 1.0]], [[0.9967498, -0.0805593, 0.0, -6.6508832], [0.0, 0.0, -1.0, 11.5], [0.0805593, 0.9967498, 0.0, 68.9189402], [0.0, 0.0, 0.0, 1.0]], [[0.9956133, -0.0935635, 0.0, -6.940013], [0.0, 0.0, -1.0, 11.5], [0.0935635, 0.9956133, 0.0, 69.3785011], [0.0, 0.0, 0.0, 1.0]], [[0.9942997, -0.1066215, 0.0, -7.2367205], [0.0, 0.0, -1.0, 11.5], [0.1066215, 0.9942997, 0.0, 69.8366898], [0.0, 0.0, 0.0, 1.0]], [[0.9928065, -0.1197296, 0.0, -7.5410211], [0.0, 0.0, -1.0, 11.5], [0.1197296, 0.9928065, 0.0, 70.2933204], [0.0, 0.0, 0.0, 1.0]], [[0.9911316, -0.1328839, 0.0, -7.8529243], [0.0, 0.0, -1.0, 11.5], [0.1328839, 0.9911316, 0.0, 70.7482046], [0.0, 0.0, 0.0, 1.0]], [[0.9892727, -0.1460803, 0.0, -8.1724336], [0.0, 0.0, -1.0, 11.5], [0.1460803, 0.9892727, 0.0, 71.2011519], [0.0, 0.0, 0.0, 1.0]], [[0.9872279, -0.1593146, 0.0, -8.4995464], [0.0, 0.0, -1.0, 11.5], [0.1593146, 0.9872279, 0.0, 71.6519696], [0.0, 0.0, 0.0, 1.0]], [[0.984995, -0.1725826, 0.0, -8.8342538], [0.0, 0.0, -1.0, 11.5], [0.1725826, 0.984995, 0.0, 72.1004637], [0.0, 0.0, 0.0, 1.0]], [[0.9825724, -0.18588, 0.0, -9.1765405], [0.0, 0.0, -1.0, 11.5], [0.18588, 0.9825724, 0.0, 72.5464382], [0.0, 0.0, 0.0, 1.0]], [[0.9799584, -0.1992024, 0.0, -9.5263847], [0.0, 0.0, -1.0, 11.5], [0.1992024, 0.9799584, 0.0, 72.9896962], [0.0, 0.0, 0.0, 1.0]], [[0.9771513, -0.212545, 0.0, -9.8837581], [0.0, 0.0, -1.0, 11.5], [0.212545, 0.9771513, 0.0, 73.4300399], [0.0, 0.0, 0.0, 1.0]], [[0.9741497, -0.2259034, 0.0, -10.2486256], [0.0, 0.0, -1.0, 11.5], [0.2259034, 0.9741497, 0.0, 73.8672704], [0.0, 0.0, 0.0, 1.0]], [[0.9709524, -0.2392728, 0.0, -10.6209452], [0.0, 0.0, -1.0, 11.5], [0.2392728, 0.9709524, 0.0, 74.301189], [0.0, 0.0, 0.0, 1.0]], [[0.9675582, -0.2526484, 0.0, -11.0006685], [0.0, 0.0, -1.0, 11.5], [0.2526484, 0.9675582, 0.0, 74.7315965], [0.0, 0.0, 0.0, 1.0]], [[0.963966, -0.2660254, 0.0, -11.3877398], [0.0, 0.0, -1.0, 11.5], [0.2660254, 0.963966, 0.0, 75.1582941], [0.0, 0.0, 0.0, 1.0]], [[0.9601751, -0.2793988, 0.0, -11.7820967], [0.0, 0.0, -1.0, 11.5], [0.2793988, 0.9601751, 0.0, 75.5810833], [0.0, 0.0, 0.0, 1.0]], [[0.9561848, -0.2927636, 0.0, -12.1836699], [0.0, 0.0, -1.0, 11.5], [0.2927636, 0.9561848, 0.0, 75.9997666], [0.0, 0.0, 0.0, 1.0]], [[0.9519946, -0.3061149, 0.0, -12.5923831], [0.0, 0.0, -1.0, 11.5], [0.3061149, 0.9519946, 0.0, 76.4141475], [0.0, 0.0, 0.0, 1.0]], [[0.947604, -0.3194474, 0.0, -13.0081532], [0.0, 0.0, -1.0, 11.5], [0.3194474, 0.947604, 0.0, 76.8240309], [0.0, 0.0, 0.0, 1.0]], [[0.9430129, -0.3327562, 0.0, -13.43089], [0.0, 0.0, -1.0, 11.5], [0.3327562, 0.9430129, 0.0, 77.2292235], [0.0, 0.0, 0.0, 1.0]], [[0.9382213, -0.3460359, 0.0, -13.8604966], [0.0, 0.0, -1.0, 11.5], [0.3460359, 0.9382213, 0.0, 77.6295339], [0.0, 0.0, 0.0, 1.0]], [[0.9332292, -0.3592816, 0.0, -14.2968693], [0.0, 0.0, -1.0, 11.5], [0.3592816, 0.9332292, 0.0, 78.0247732], [0.0, 0.0, 0.0, 1.0]], [[0.9280371, -0.3724879, 0.0, -14.7398977], [0.0, 0.0, -1.0, 11.5], [0.3724879, 0.9280371, 0.0, 78.4147549], [0.0, 0.0, 0.0, 1.0]], [[0.9226453, -0.3856496, 0.0, -15.1894648], [0.0, 0.0, -1.0, 11.5], [0.3856496, 0.9226453, 0.0, 78.7992956], [0.0, 0.0, 0.0, 1.0]], [[0.9170547, -0.3987615, 0.0, -15.6454469], [0.0, 0.0, -1.0, 11.5], [0.3987615, 0.9170547, 0.0, 79.1782151], [0.0, 0.0, 0.0, 1.0]], [[0.9112659, -0.4118185, 0.0, -16.107714], [0.0, 0.0, -1.0, 11.5], [0.4118185, 0.9112659, 0.0, 79.5513368], [0.0, 0.0, 0.0, 1.0]], [[0.90528, -0.4248153, 0.0, -16.5761298], [0.0, 0.0, -1.0, 11.5], [0.4248153, 0.90528, 0.0, 79.9184876], [0.0, 0.0, 0.0, 1.0]], [[0.8990983, -0.4377468, 0.0, -17.0505519], [0.0, 0.0, -1.0, 11.5], [0.4377468, 0.8990983, 0.0, 80.2794988], [0.0, 0.0, 0.0, 1.0]], [[0.892722, -0.4506078, 0.0, -17.5308319], [0.0, 0.0, -1.0, 11.5], [0.4506078, 0.892722, 0.0, 80.634206], [0.0, 0.0, 0.0, 1.0]], [[0.8861528, -0.4633931, 0.0, -18.0168155], [0.0, 0.0, -1.0, 11.5], [0.4633931, 0.8861528, 0.0, 80.9824493], [0.0, 0.0, 0.0, 1.0]], [[0.8793923, -0.4760978, 0.0, -18.508343], [0.0, 0.0, -1.0, 11.5], [0.4760978, 0.8793923, 0.0, 81.3240739], [0.0, 0.0, 0.0, 1.0]], [[0.8724425, -0.4887168, 0.0, -19.005249], [0.0, 0.0, -1.0, 11.5], [0.4887168, 0.8724425, 0.0, 81.65893], [0.0, 0.0, 0.0, 1.0]], [[0.8653053, -0.5012452, 0.0, -19.5073633], [0.0, 0.0, -1.0, 11.5], [0.5012452, 0.8653053, 0.0, 81.9868732], [0.0, 0.0, 0.0, 1.0]], [[0.857983, -0.513678, 0.0, -20.0145103], [0.0, 0.0, -1.0, 11.5], [0.513678, 0.857983, 0.0, 82.3077646], [0.0, 0.0, 0.0, 1.0]], [[0.8504781, -0.5260105, 0.0, -20.52651], [0.0, 0.0, -1.0, 11.5], [0.5260105, 0.8504781, 0.0, 82.6214714], [0.0, 0.0, 0.0, 1.0]], [[0.842793, -0.5382378, 0.0, -21.0431777], [0.0, 0.0, -1.0, 11.5], [0.5382378, 0.842793, 0.0, 82.9278666], [0.0, 0.0, 0.0, 1.0]], [[0.8349305, -0.5503554, 0.0, -21.5643246], [0.0, 0.0, -1.0, 11.5], [0.5503554, 0.8349305, 0.0, 83.2268295], [0.0, 0.0, 0.0, 1.0]], [[0.8268934, -0.5623587, 0.0, -22.0897579], [0.0, 0.0, -1.0, 11.5], [0.5623587, 0.8268934, 0.0, 83.5182456], [0.0, 0.0, 0.0, 1.0]], [[0.8186848, -0.5742431, 0.0, -22.6192812], [0.0, 0.0, -1.0, 11.5], [0.5742431, 0.8186848, 0.0, 83.8020072], [0.0, 0.0, 0.0, 1.0]], [[0.8103078, -0.5860044, 0.0, -23.1526944], [0.0, 0.0, -1.0, 11.5], [0.5860044, 0.8103078, 0.0, 84.0780133], [0.0, 0.0, 0.0, 1.0]], [[0.8017658, -0.5976384, 0.0, -23.6897947], [0.0, 0.0, -1.0, 11.5], [0.5976384, 0.8017658, 0.0, 84.3461696], [0.0, 0.0, 0.0, 1.0]], [[0.7930621, -0.6091408, 0.0, -24.2303763], [0.0, 0.0, -1.0, 11.5], [0.6091408, 0.7930621, 0.0, 84.6063887], [0.0, 0.0, 0.0, 1.0]], [[0.7842004, -0.6205077, 0.0, -24.7742309], [0.0, 0.0, -1.0, 11.5], [0.6205077, 0.7842004, 0.0, 84.8585905], [0.0, 0.0, 0.0, 1.0]], [[0.7751843, -0.6317351, 0.0, -25.3211479], [0.0, 0.0, -1.0, 11.5], [0.6317351, 0.7751843, 0.0, 85.1027019], [0.0, 0.0, 0.0, 1.0]], [[0.7660177, -0.6428195, 0.0, -25.8709149], [0.0, 0.0, -1.0, 11.5], [0.6428195, 0.7660177, 0.0, 85.3386569], [0.0, 0.0, 0.0, 1.0]], [[0.7567045, -0.6537571, 0.0, -26.423318], [0.0, 0.0, -1.0, 11.5], [0.6537571, 0.7567045, 0.0, 85.566397], [0.0, 0.0, 0.0, 1.0]], [[0.7472487, -0.6645445, 0.0, -26.9781418], [0.0, 0.0, -1.0, 11.5], [0.6645445, 0.7472487, 0.0, 85.7858708], [0.0, 0.0, 0.0, 1.0]], [[0.7376545, -0.6751783, 0.0, -27.5351703], [0.0, 0.0, -1.0, 11.5], [0.6751783, 0.7376545, 0.0, 85.9970345], [0.0, 0.0, 0.0, 1.0]], [[0.7279262, -0.6856555, 0.0, -28.0941863], [0.0, 0.0, -1.0, 11.5], [0.6856555, 0.7279262, 0.0, 86.1998514], [0.0, 0.0, 0.0, 1.0]], [[0.718068, -0.695973, 0.0, -28.6549728], [0.0, 0.0, -1.0, 11.5], [0.695973, 0.718068, 0.0, 86.3942921], [0.0, 0.0, 0.0, 1.0]], [[0.7080843, -0.7061279, 0.0, -29.2173125], [0.0, 0.0, -1.0, 11.5], [0.7061279, 0.7080843, 0.0, 86.5803348], [0.0, 0.0, 0.0, 1.0]], [[0.6979796, -0.7161176, 0.0, -29.7809883], [0.0, 0.0, -1.0, 11.5], [0.7161176, 0.6979796, 0.0, 86.7579647], [0.0, 0.0, 0.0, 1.0]], [[0.6877586, -0.7259395, 0.0, -30.3457839], [0.0, 0.0, -1.0, 11.5], [0.7259395, 0.6877586, 0.0, 86.9271743], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, -10.7955366], [0.0, 0.0, -1.0, 11.5], [0.2454545, 0.9694081, 0.0, 74.5005721], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, -11.0551136], [0.0, 0.0, -1.0, 11.5], [0.2545455, 0.9670608, 0.0, 74.7923372], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, -11.3180718], [0.0, 0.0, -1.0, 11.5], [0.2636364, 0.9646221, 0.0, 75.0823661], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, -11.5844369], [0.0, 0.0, -1.0, 11.5], [0.2727273, 0.9620914, 0.0, 75.3706454], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, -11.8542358], [0.0, 0.0, -1.0, 11.5], [0.2818182, 0.9594678, 0.0, 75.6571615], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, -12.1274968], [0.0, 0.0, -1.0, 11.5], [0.2909091, 0.9567507, 0.0, 75.9418997], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, -12.4042495], [0.0, 0.0, -1.0, 11.5], [0.3, 0.9539392, 0.0, 76.2248448], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, -12.6845249], [0.0, 0.0, -1.0, 11.5], [0.3090909, 0.9510325, 0.0, 76.5059811], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, -12.9683553], [0.0, 0.0, -1.0, 11.5], [0.3181818, 0.9480297, 0.0, 76.7852918], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, -13.2557746], [0.0, 0.0, -1.0, 11.5], [0.3272727, 0.9449299, 0.0, 77.0627595], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, -13.5468183], [0.0, 0.0, -1.0, 11.5], [0.3363636, 0.9417322, 0.0, 77.338366], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, -13.8415235], [0.0, 0.0, -1.0, 11.5], [0.3454545, 0.9384355, 0.0, 77.6120924], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, -14.1399288], [0.0, 0.0, -1.0, 11.5], [0.3545455, 0.9350388, 0.0, 77.8839186], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, -14.4420747], [0.0, 0.0, -1.0, 11.5], [0.3636364, 0.931541, 0.0, 78.1538241], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, -14.7480036], [0.0, 0.0, -1.0, 11.5], [0.3727273, 0.9279409, 0.0, 78.4217869], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, -15.0577596], [0.0, 0.0, -1.0, 11.5], [0.3818182, 0.9242375, 0.0, 78.6877844], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, -15.3713889], [0.0, 0.0, -1.0, 11.5], [0.3909091, 0.9204293, 0.0, 78.9517929], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, -15.6889399], [0.0, 0.0, -1.0, 11.5], [0.4, 0.9165151, 0.0, 79.2137876], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, -16.0104629], [0.0, 0.0, -1.0, 11.5], [0.4090909, 0.9124936, 0.0, 79.4737426], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, -16.3360108], [0.0, 0.0, -1.0, 11.5], [0.4181818, 0.9083633, 0.0, 79.7316308], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, -16.6656386], [0.0, 0.0, -1.0, 11.5], [0.4272727, 0.9041228, 0.0, 79.9874239], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, -16.9994042], [0.0, 0.0, -1.0, 11.5], [0.4363636, 0.8997704, 0.0, 80.2410922], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, -17.3373678], [0.0, 0.0, -1.0, 11.5], [0.4454545, 0.8953046, 0.0, 80.4926047], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, -17.6795926], [0.0, 0.0, -1.0, 11.5], [0.4545455, 0.8907235, 0.0, 80.7419291], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, -18.0261446], [0.0, 0.0, -1.0, 11.5], [0.4636364, 0.8860256, 0.0, 80.9890314], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, -18.3770931], [0.0, 0.0, -1.0, 11.5], [0.4727273, 0.8812088, 0.0, 81.233876], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, -18.7325106], [0.0, 0.0, -1.0, 11.5], [0.4818182, 0.8762712, 0.0, 81.4764258], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, -19.092473], [0.0, 0.0, -1.0, 11.5], [0.4909091, 0.8712108, 0.0, 81.7166416], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, -19.4570601], [0.0, 0.0, -1.0, 11.5], [0.5, 0.8660254, 0.0, 81.9544827], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, -19.8263553], [0.0, 0.0, -1.0, 11.5], [0.5090909, 0.8607128, 0.0, 82.189906], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, -20.2004466], [0.0, 0.0, -1.0, 11.5], [0.5181818, 0.8552705, 0.0, 82.4228665], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, -20.5794259], [0.0, 0.0, -1.0, 11.5], [0.5272727, 0.8496961, 0.0, 82.6533169], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, -20.9633902], [0.0, 0.0, -1.0, 11.5], [0.5363636, 0.843987, 0.0, 82.8812075], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, -21.3524414], [0.0, 0.0, -1.0, 11.5], [0.5454545, 0.8381404, 0.0, 83.1064859], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, -21.7466866], [0.0, 0.0, -1.0, 11.5], [0.5545455, 0.8321534, 0.0, 83.3290971], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, -22.1462387], [0.0, 0.0, -1.0, 11.5], [0.5636364, 0.826023, 0.0, 83.5489831], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, -22.5512169], [0.0, 0.0, -1.0, 11.5], [0.5727273, 0.819746, 0.0, 83.7660827], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, -22.9617468], [0.0, 0.0, -1.0, 11.5], [0.5818182, 0.8133189, 0.0, 83.9803315], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, -23.3779611], [0.0, 0.0, -1.0, 11.5], [0.5909091, 0.8067382, 0.0, 84.1916613], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, -23.8], [0.0, 0.0, -1.0, 11.5], [0.6, 0.8, 0.0, 84.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, -24.228012], [0.0, 0.0, -1.0, 11.5], [0.6090909, 0.7931004, 0.0, 84.6052715], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, -24.6621544], [0.0, 0.0, -1.0, 11.5], [0.6181818, 0.7860351, 0.0, 84.8073949], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, -25.102594], [0.0, 0.0, -1.0, 11.5], [0.6272727, 0.7787997, 0.0, 85.0062846], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, -25.5495081], [0.0, 0.0, -1.0, 11.5], [0.6363636, 0.7713892, 0.0, 85.2018496], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, -26.0030851], [0.0, 0.0, -1.0, 11.5], [0.6454545, 0.7637987, 0.0, 85.3939932], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -26.4635256], [0.0, 0.0, -1.0, 11.5], [0.6545455, 0.7560227, 0.0, 85.5826122], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -26.9310437], [0.0, 0.0, -1.0, 11.5], [0.6636364, 0.7480553, 0.0, 85.7675967], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -27.4058681], [0.0, 0.0, -1.0, 11.5], [0.6727273, 0.7398905, 0.0, 85.9488294], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -27.8882433], [0.0, 0.0, -1.0, 11.5], [0.6818182, 0.7315217, 0.0, 86.1261846], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -28.3784317], [0.0, 0.0, -1.0, 11.5], [0.6909091, 0.7229416, 0.0, 86.2995277], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -28.8767148], [0.0, 0.0, -1.0, 11.5], [0.7, 0.7141428, 0.0, 86.468714], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -29.3833957], [0.0, 0.0, -1.0, 11.5], [0.7090909, 0.7051171, 0.0, 86.633588], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -29.8988011], [0.0, 0.0, -1.0, 11.5], [0.7181818, 0.6958555, 0.0, 86.7939818], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -30.4232842], [0.0, 0.0, -1.0, 11.5], [0.7272727, 0.6863486, 0.0, 86.949714], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -30.9572276], [0.0, 0.0, -1.0, 11.5], [0.7363636, 0.676586, 0.0, 87.1005883], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -31.5010472], [0.0, 0.0, -1.0, 11.5], [0.7454545, 0.6665565, 0.0, 87.246391], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -32.0551955], [0.0, 0.0, -1.0, 11.5], [0.7545455, 0.6562478, 0.0, 87.3868898], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -32.6201675], [0.0, 0.0, -1.0, 11.5], [0.7636364, 0.6456466, 0.0, 87.5218304], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -33.1965054], [0.0, 0.0, -1.0, 11.5], [0.7727273, 0.6347382, 0.0, 87.6509346], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -33.7848057], [0.0, 0.0, -1.0, 11.5], [0.7818182, 0.6235065, 0.0, 87.7738958], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -34.3857271], [0.0, 0.0, -1.0, 11.5], [0.7909091, 0.6119337, 0.0, 87.890376], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -35.0], [0.0, 0.0, -1.0, 11.5], [0.8, 0.6, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -35.6284376], [0.0, 0.0, -1.0, 11.5], [0.8090909, 0.5876835, 0.0, 88.1023502], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -36.2719503], [0.0, 0.0, -1.0, 11.5], [0.8181818, 0.5749596, 0.0, 88.1969592], [0.0, 0.0, 0.0, 1.0]], [[0.5618005, -0.8272727, 0.0, -36.9315622], [0.0, 0.0, -1.0, 11.5], [0.8272727, 0.5618005, 0.0, 88.283301], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -38.5059011], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]], [[0.9999925, -0.0038632, 0.0, -5.0736778], [0.0, 0.0, -1.0, 11.5], [0.0038632, 0.9999925, 0.0, 66.1427983], [0.0, 0.0, 0.0, 1.0]], [[0.9999248, -0.0122665, 0.0, -5.2358475], [0.0, 0.0, -1.0, 11.5], [0.0122665, 0.9999248, 0.0, 66.4524314], [0.0, 0.0, 0.0, 1.0]], [[0.9997864, -0.0206689, 0.0, -5.4006134], [0.0, 0.0, -1.0, 11.5], [0.0206689, 0.9997864, 0.0, 66.7606908], [0.0, 0.0, 0.0, 1.0]], [[0.9995774, -0.0290699, 0.0, -5.567964], [0.0, 0.0, -1.0, 11.5], [0.0290699, 0.9995774, 0.0, 67.0675548], [0.0, 0.0, 0.0, 1.0]], [[0.9992978, -0.0374687, 0.0, -5.7378874], [0.0, 0.0, -1.0, 11.5], [0.0374687, 0.9992978, 0.0, 67.3730015], [0.0, 0.0, 0.0, 1.0]], [[0.9989476, -0.045865, 0.0, -5.9103716], [0.0, 0.0, -1.0, 11.5], [0.045865, 0.9989476, 0.0, 67.6770096], [0.0, 0.0, 0.0, 1.0]], [[0.998527, -0.054258, 0.0, -6.0854045], [0.0, 0.0, -1.0, 11.5], [0.054258, 0.998527, 0.0, 67.9795574], [0.0, 0.0, 0.0, 1.0]], [[0.9980357, -0.0626472, 0.0, -6.2629736], [0.0, 0.0, -1.0, 11.5], [0.0626472, 0.9980357, 0.0, 68.2806237], [0.0, 0.0, 0.0, 1.0]], [[0.997474, -0.0710319, 0.0, -6.4430665], [0.0, 0.0, -1.0, 11.5], [0.0710319, 0.997474, 0.0, 68.5801872], [0.0, 0.0, 0.0, 1.0]], [[0.9968419, -0.0794116, 0.0, -6.6256703], [0.0, 0.0, -1.0, 11.5], [0.0794116, 0.9968419, 0.0, 68.8782266], [0.0, 0.0, 0.0, 1.0]], [[0.9961394, -0.0877858, 0.0, -6.8107723], [0.0, 0.0, -1.0, 11.5], [0.0877858, 0.9961394, 0.0, 69.1747211], [0.0, 0.0, 0.0, 1.0]], [[0.9953665, -0.0961537, 0.0, -6.9983593], [0.0, 0.0, -1.0, 11.5], [0.0961537, 0.9953665, 0.0, 69.4696495], [0.0, 0.0, 0.0, 1.0]], [[0.9945233, -0.1045148, 0.0, -7.1884181], [0.0, 0.0, -1.0, 11.5], [0.1045148, 0.9945233, 0.0, 69.7629912], [0.0, 0.0, 0.0, 1.0]], [[0.9936099, -0.1128686, 0.0, -7.3809353], [0.0, 0.0, -1.0, 11.5], [0.1128686, 0.9936099, 0.0, 70.0547254], [0.0, 0.0, 0.0, 1.0]], [[0.9926264, -0.1212143, 0.0, -7.5758973], [0.0, 0.0, -1.0, 11.5], [0.1212143, 0.9926264, 0.0, 70.3448314], [0.0, 0.0, 0.0, 1.0]], [[0.9915727, -0.1295516, 0.0, -7.7732903], [0.0, 0.0, -1.0, 11.5], [0.1295516, 0.9915727, 0.0, 70.6332889], [0.0, 0.0, 0.0, 1.0]], [[0.990449, -0.1378796, 0.0, -7.9731004], [0.0, 0.0, -1.0, 11.5], [0.1378796, 0.990449, 0.0, 70.9200774], [0.0, 0.0, 0.0, 1.0]], [[0.9892554, -0.146198, 0.0, -8.1753134], [0.0, 0.0, -1.0, 11.5], [0.146198, 0.9892554, 0.0, 71.2051766], [0.0, 0.0, 0.0, 1.0]], [[0.9879919, -0.154506, 0.0, -8.3799151], [0.0, 0.0, -1.0, 11.5], [0.154506, 0.9879919, 0.0, 71.4885665], [0.0, 0.0, 0.0, 1.0]], [[0.9866586, -0.1628031, 0.0, -8.586891], [0.0, 0.0, -1.0, 11.5], [0.1628031, 0.9866586, 0.0, 71.7702271], [0.0, 0.0, 0.0, 1.0]], [[0.9852556, -0.1710887, 0.0, -8.7962266], [0.0, 0.0, -1.0, 11.5], [0.1710887, 0.9852556, 0.0, 72.0501383], [0.0, 0.0, 0.0, 1.0]], [[0.9837831, -0.1793622, 0.0, -9.007907], [0.0, 0.0, -1.0, 11.5], [0.1793622, 0.9837831, 0.0, 72.3282806], [0.0, 0.0, 0.0, 1.0]], [[0.9822411, -0.1876231, 0.0, -9.2219172], [0.0, 0.0, -1.0, 11.5], [0.1876231, 0.9822411, 0.0, 72.6046342], [0.0, 0.0, 0.0, 1.0]], [[0.9806297, -0.1958707, 0.0, -9.4382423], [0.0, 0.0, -1.0, 11.5], [0.1958707, 0.9806297, 0.0, 72.8791796], [0.0, 0.0, 0.0, 1.0]], [[0.9789491, -0.2041044, 0.0, -9.6568668], [0.0, 0.0, -1.0, 11.5], [0.2041044, 0.9789491, 0.0, 73.1518974], [0.0, 0.0, 0.0, 1.0]], [[0.9771994, -0.2123238, 0.0, -9.8777754], [0.0, 0.0, -1.0, 11.5], [0.2123238, 0.9771994, 0.0, 73.4227684], [0.0, 0.0, 0.0, 1.0]], [[0.9753806, -0.2205282, 0.0, -10.1009525], [0.0, 0.0, -1.0, 11.5], [0.2205282, 0.9753806, 0.0, 73.6917734], [0.0, 0.0, 0.0, 1.0]], [[0.973493, -0.2287169, 0.0, -10.3263822], [0.0, 0.0, -1.0, 11.5], [0.2287169, 0.973493, 0.0, 73.9588934], [0.0, 0.0, 0.0, 1.0]], [[0.9715366, -0.2368896, 0.0, -10.5540487], [0.0, 0.0, -1.0, 11.5], [0.2368896, 0.9715366, 0.0, 74.2241097], [0.0, 0.0, 0.0, 1.0]], [[0.9695116, -0.2450455, 0.0, -10.7839359], [0.0, 0.0, -1.0, 11.5], [0.2450455, 0.9695116, 0.0, 74.4874034], [0.0, 0.0, 0.0, 1.0]], [[0.9674181, -0.2531841, 0.0, -11.0160276], [0.0, 0.0, -1.0, 11.5], [0.2531841, 0.9674181, 0.0, 74.7487559], [0.0, 0.0, 0.0, 1.0]], [[0.9652563, -0.2613048, 0.0, -11.2503073], [0.0, 0.0, -1.0, 11.5], [0.2613048, 0.9652563, 0.0, 75.0081488], [0.0, 0.0, 0.0, 1.0]], [[0.9630264, -0.2694071, 0.0, -11.4867586], [0.0, 0.0, -1.0, 11.5], [0.2694071, 0.9630264, 0.0, 75.2655639], [0.0, 0.0, 0.0, 1.0]], [[0.9607284, -0.2774903, 0.0, -11.7253647], [0.0, 0.0, -1.0, 11.5], [0.2774903, 0.9607284, 0.0, 75.5209828], [0.0, 0.0, 0.0, 1.0]], [[0.9583626, -0.285554, 0.0, -11.9661088], [0.0, 0.0, -1.0, 11.5], [0.285554, 0.9583626, 0.0, 75.7743876], [0.0, 0.0, 0.0, 1.0]], [[0.9559291, -0.2935975, 0.0, -12.2089738], [0.0, 0.0, -1.0, 11.5], [0.2935975, 0.9559291, 0.0, 76.0257603], [0.0, 0.0, 0.0, 1.0]], [[0.9534282, -0.3016202, 0.0, -12.4539427], [0.0, 0.0, -1.0, 11.5], [0.3016202, 0.9534282, 0.0, 76.2750833], [0.0, 0.0, 0.0, 1.0]], [[0.9508598, -0.3096217, 0.0, -12.7009981], [0.0, 0.0, -1.0, 11.5], [0.3096217, 0.9508598, 0.0, 76.5223388], [0.0, 0.0, 0.0, 1.0]], [[0.9482244, -0.3176013, 0.0, -12.9501226], [0.0, 0.0, -1.0, 11.5], [0.3176013, 0.9482244, 0.0, 76.7675096], [0.0, 0.0, 0.0, 1.0]], [[0.9455219, -0.3255584, 0.0, -13.2012986], [0.0, 0.0, -1.0, 11.5], [0.3255584, 0.9455219, 0.0, 77.0105781], [0.0, 0.0, 0.0, 1.0]], [[0.9427527, -0.3334926, 0.0, -13.4545083], [0.0, 0.0, -1.0, 11.5], [0.3334926, 0.9427527, 0.0, 77.2515273], [0.0, 0.0, 0.0, 1.0]], [[0.9399169, -0.3414032, 0.0, -13.7097339], [0.0, 0.0, -1.0, 11.5], [0.3414032, 0.9399169, 0.0, 77.4903402], [0.0, 0.0, 0.0, 1.0]], [[0.9370148, -0.3492897, 0.0, -13.9669574], [0.0, 0.0, -1.0, 11.5], [0.3492897, 0.9370148, 0.0, 77.7269999], [0.0, 0.0, 0.0, 1.0]], [[0.9340465, -0.3571515, 0.0, -14.2261605], [0.0, 0.0, -1.0, 11.5], [0.3571515, 0.9340465, 0.0, 77.9614896], [0.0, 0.0, 0.0, 1.0]], [[0.9310122, -0.3649882, 0.0, -14.487325], [0.0, 0.0, -1.0, 11.5], [0.3649882, 0.9310122, 0.0, 78.1937929], [0.0, 0.0, 0.0, 1.0]], [[0.9279121, -0.372799, 0.0, -14.7504324], [0.0, 0.0, -1.0, 11.5], [0.372799, 0.9279121, 0.0, 78.4238932], [0.0, 0.0, 0.0, 1.0]], [[0.9247466, -0.3805835, 0.0, -15.0154642], [0.0, 0.0, -1.0, 11.5], [0.3805835, 0.9247466, 0.0, 78.6517745], [0.0, 0.0, 0.0, 1.0]], [[0.9215157, -0.3883411, 0.0, -15.2824016], [0.0, 0.0, -1.0, 11.5], [0.3883411, 0.9215157, 0.0, 78.8774205], [0.0, 0.0, 0.0, 1.0]], [[0.9182197, -0.3960714, 0.0, -15.5512258], [0.0, 0.0, -1.0, 11.5], [0.3960714, 0.9182197, 0.0, 79.1008153], [0.0, 0.0, 0.0, 1.0]], [[0.9148589, -0.4037736, 0.0, -15.8219178], [0.0, 0.0, -1.0, 11.5], [0.4037736, 0.9148589, 0.0, 79.3219432], [0.0, 0.0, 0.0, 1.0]], [[0.9114335, -0.4114473, 0.0, -16.0944584], [0.0, 0.0, -1.0, 11.5], [0.4114473, 0.9114335, 0.0, 79.5407885], [0.0, 0.0, 0.0, 1.0]], [[0.9079438, -0.419092, 0.0, -16.3688285], [0.0, 0.0, -1.0, 11.5], [0.419092, 0.9079438, 0.0, 79.7573358], [0.0, 0.0, 0.0, 1.0]], [[0.9043899, -0.4267071, 0.0, -16.6450087], [0.0, 0.0, -1.0, 11.5], [0.4267071, 0.9043899, 0.0, 79.9715698], [0.0, 0.0, 0.0, 1.0]], [[0.9007721, -0.434292, 0.0, -16.9229794], [0.0, 0.0, -1.0, 11.5], [0.434292, 0.9007721, 0.0, 80.1834754], [0.0, 0.0, 0.0, 1.0]], [[0.8970908, -0.4418463, 0.0, -17.2027211], [0.0, 0.0, -1.0, 11.5], [0.4418463, 0.8970908, 0.0, 80.3930376], [0.0, 0.0, 0.0, 1.0]], [[0.8933461, -0.4493694, 0.0, -17.4842139], [0.0, 0.0, -1.0, 11.5], [0.4493694, 0.8933461, 0.0, 80.6002416], [0.0, 0.0, 0.0, 1.0]], [[0.8895383, -0.4568607, 0.0, -17.767438], [0.0, 0.0, -1.0, 11.5], [0.4568607, 0.8895383, 0.0, 80.8050727], [0.0, 0.0, 0.0, 1.0]], [[0.8856676, -0.4643198, 0.0, -18.0523734], [0.0, 0.0, -1.0, 11.5], [0.4643198, 0.8856676, 0.0, 81.0075165], [0.0, 0.0, 0.0, 1.0]], [[0.8817345, -0.4717461, 0.0, -18.339], [0.0, 0.0, -1.0, 11.5], [0.4717461, 0.8817345, 0.0, 81.2075588], [0.0, 0.0, 0.0, 1.0]], [[0.877739, -0.479139, 0.0, -18.6272975], [0.0, 0.0, -1.0, 11.5], [0.479139, 0.877739, 0.0, 81.4051853], [0.0, 0.0, 0.0, 1.0]], [[0.8736816, -0.4864982, 0.0, -18.9172456], [0.0, 0.0, -1.0, 11.5], [0.4864982, 0.8736816, 0.0, 81.6003822], [0.0, 0.0, 0.0, 1.0]], [[0.8695625, -0.4938229, 0.0, -19.2088237], [0.0, 0.0, -1.0, 11.5], [0.4938229, 0.8695625, 0.0, 81.7931356], [0.0, 0.0, 0.0, 1.0]], [[0.865382, -0.5011128, 0.0, -19.5020114], [0.0, 0.0, -1.0, 11.5], [0.5011128, 0.865382, 0.0, 81.9834319], [0.0, 0.0, 0.0, 1.0]], [[0.8611403, -0.5083673, 0.0, -19.7967878], [0.0, 0.0, -1.0, 11.5], [0.5083673, 0.8611403, 0.0, 82.1712577], [0.0, 0.0, 0.0, 1.0]], [[0.8568379, -0.515586, 0.0, -20.0931323], [0.0, 0.0, -1.0, 11.5], [0.515586, 0.8568379, 0.0, 82.3565998], [0.0, 0.0, 0.0, 1.0]], [[0.8524749, -0.5227682, 0.0, -20.3910238], [0.0, 0.0, -1.0, 11.5], [0.5227682, 0.8524749, 0.0, 82.5394449], [0.0, 0.0, 0.0, 1.0]], [[0.8480517, -0.5299134, 0.0, -20.6904413], [0.0, 0.0, -1.0, 11.5], [0.5299134, 0.8480517, 0.0, 82.7197803], [0.0, 0.0, 0.0, 1.0]], [[0.8435687, -0.5370213, 0.0, -20.9913636], [0.0, 0.0, -1.0, 11.5], [0.5370213, 0.8435687, 0.0, 82.8975932], [0.0, 0.0, 0.0, 1.0]], [[0.8390261, -0.5440912, 0.0, -21.2937696], [0.0, 0.0, -1.0, 11.5], [0.5440912, 0.8390261, 0.0, 83.072871], [0.0, 0.0, 0.0, 1.0]], [[0.8344242, -0.5511228, 0.0, -21.5976379], [0.0, 0.0, -1.0, 11.5], [0.5511228, 0.8344242, 0.0, 83.2456014], [0.0, 0.0, 0.0, 1.0]], [[0.8297634, -0.5581154, 0.0, -21.9029469], [0.0, 0.0, -1.0, 11.5], [0.5581154, 0.8297634, 0.0, 83.4157721], [0.0, 0.0, 0.0, 1.0]], [[0.825044, -0.5650685, 0.0, -22.2096752], [0.0, 0.0, -1.0, 11.5], [0.5650685, 0.825044, 0.0, 83.5833712], [0.0, 0.0, 0.0, 1.0]], [[0.8202663, -0.5719818, 0.0, -22.5178011], [0.0, 0.0, -1.0, 11.5], [0.5719818, 0.8202663, 0.0, 83.7483867], [0.0, 0.0, 0.0, 1.0]], [[0.8154307, -0.5788547, 0.0, -22.8273028], [0.0, 0.0, -1.0, 11.5], [0.5788547, 0.8154307, 0.0, 83.9108071], [0.0, 0.0, 0.0, 1.0]], [[0.8105375, -0.5856867, 0.0, -23.1381585], [0.0, 0.0, -1.0, 11.5], [0.5856867, 0.8105375, 0.0, 84.0706209], [0.0, 0.0, 0.0, 1.0]], [[0.8055871, -0.5924773, 0.0, -23.4503462], [0.0, 0.0, -1.0, 11.5], [0.5924773, 0.8055871, 0.0, 84.2278168], [0.0, 0.0, 0.0, 1.0]], [[0.8005798, -0.5992261, 0.0, -23.7638438], [0.0, 0.0, -1.0, 11.5], [0.5992261, 0.8005798, 0.0, 84.3823837], [0.0, 0.0, 0.0, 1.0]], [[0.795516, -0.6059326, 0.0, -24.0786293], [0.0, 0.0, -1.0, 11.5], [0.6059326, 0.795516, 0.0, 84.5343106], [0.0, 0.0, 0.0, 1.0]], [[0.7903959, -0.6125963, 0.0, -24.3946804], [0.0, 0.0, -1.0, 11.5], [0.6125963, 0.7903959, 0.0, 84.6835869], [0.0, 0.0, 0.0, 1.0]], [[0.7852201, -0.6192168, 0.0, -24.7119747], [0.0, 0.0, -1.0, 11.5], [0.6192168, 0.7852201, 0.0, 84.830202], [0.0, 0.0, 0.0, 1.0]], [[0.7799888, -0.6257935, 0.0, -25.03049], [0.0, 0.0, -1.0, 11.5], [0.6257935, 0.7799888, 0.0, 84.9741455], [0.0, 0.0, 0.0, 1.0]], [[0.7747024, -0.632326, 0.0, -25.3502036], [0.0, 0.0, -1.0, 11.5], [0.632326, 0.7747024, 0.0, 85.1154074], [0.0, 0.0, 0.0, 1.0]], [[0.7693613, -0.6388138, 0.0, -25.671093], [0.0, 0.0, -1.0, 11.5], [0.6388138, 0.7693613, 0.0, 85.2539775], [0.0, 0.0, 0.0, 1.0]], [[0.7639659, -0.6452566, 0.0, -25.9931355], [0.0, 0.0, -1.0, 11.5], [0.6452566, 0.7639659, 0.0, 85.3898462], [0.0, 0.0, 0.0, 1.0]], [[0.7585166, -0.6516538, 0.0, -26.3163085], [0.0, 0.0, -1.0, 11.5], [0.6516538, 0.7585166, 0.0, 85.5230038], [0.0, 0.0, 0.0, 1.0]], [[0.7530136, -0.6580049, 0.0, -26.640589], [0.0, 0.0, -1.0, 11.5], [0.6580049, 0.7530136, 0.0, 85.6534409], [0.0, 0.0, 0.0, 1.0]], [[0.7474575, -0.6643096, 0.0, -26.9659542], [0.0, 0.0, -1.0, 11.5], [0.6643096, 0.7474575, 0.0, 85.7811483], [0.0, 0.0, 0.0, 1.0]], [[0.7418486, -0.6705674, 0.0, -27.2923811], [0.0, 0.0, -1.0, 11.5], [0.6705674, 0.7418486, 0.0, 85.9061171], [0.0, 0.0, 0.0, 1.0]], [[0.7361873, -0.6767778, 0.0, -27.6198466], [0.0, 0.0, -1.0, 11.5], [0.6767778, 0.7361873, 0.0, 86.0283383], [0.0, 0.0, 0.0, 1.0]], [[0.7304741, -0.6829404, 0.0, -27.9483276], [0.0, 0.0, -1.0, 11.5], [0.6829404, 0.7304741, 0.0, 86.1478033], [0.0, 0.0, 0.0, 1.0]], [[0.7247092, -0.6890548, 0.0, -28.277801], [0.0, 0.0, -1.0, 11.5], [0.6890548, 0.7247092, 0.0, 86.2645037], [0.0, 0.0, 0.0, 1.0]], [[0.7188932, -0.6951206, 0.0, -28.6082434], [0.0, 0.0, -1.0, 11.5], [0.6951206, 0.7188932, 0.0, 86.3784314], [0.0, 0.0, 0.0, 1.0]], [[0.7130264, -0.7011372, 0.0, -28.9396316], [0.0, 0.0, -1.0, 11.5], [0.7011372, 0.7130264, 0.0, 86.4895781], [0.0, 0.0, 0.0, 1.0]], [[0.7071092, -0.7071044, 0.0, -29.271942], [0.0, 0.0, -1.0, 11.5], [0.7071044, 0.7071092, 0.0, 86.5979361], [0.0, 0.0, 0.0, 1.0]], [[0.7011421, -0.7130216, 0.0, -29.6051513], [0.0, 0.0, -1.0, 11.5], [0.7130216, 0.7011421, 0.0, 86.7034977], [0.0, 0.0, 0.0, 1.0]], [[0.6951255, -0.7188884, 0.0, -29.939236], [0.0, 0.0, -1.0, 11.5], [0.7188884, 0.6951255, 0.0, 86.8062554], [0.0, 0.0, 0.0, 1.0]], [[0.6890598, -0.7247045, 0.0, -30.2741723], [0.0, 0.0, -1.0, 11.5], [0.7247045, 0.6890598, 0.0, 86.9062021], [0.0, 0.0, 0.0, 1.0]], [[0.6829454, -0.7304694, 0.0, -30.6099367], [0.0, 0.0, -1.0, 11.5], [0.7304694, 0.6829454, 0.0, 87.0033306], [0.0, 0.0, 0.0, 1.0]], [[0.6767829, -0.7361827, 0.0, -30.9465055], [0.0, 0.0, -1.0, 11.5], [0.7361827, 0.6767829, 0.0, 87.0976341], [0.0, 0.0, 0.0, 1.0]], [[0.6705725, -0.741844, 0.0, -31.2838549], [0.0, 0.0, -1.0, 11.5], [0.741844, 0.6705725, 0.0, 87.1891059], [0.0, 0.0, 0.0, 1.0]], [[0.6643147, -0.747453, 0.0, -31.621961], [0.0, 0.0, -1.0, 11.5], [0.747453, 0.6643147, 0.0, 87.2777396], [0.0, 0.0, 0.0, 1.0]], [[0.6580101, -0.7530091, 0.0, -31.9608001], [0.0, 0.0, -1.0, 11.5], [0.7530091, 0.6580101, 0.0, 87.3635289], [0.0, 0.0, 0.0, 1.0]], [[0.651659, -0.7585121, 0.0, -32.3003481], [0.0, 0.0, -1.0, 11.5], [0.7585121, 0.651659, 0.0, 87.4464677], [0.0, 0.0, 0.0, 1.0]], [[0.6452618, -0.7639615, 0.0, -32.640581], [0.0, 0.0, -1.0, 11.5], [0.7639615, 0.6452618, 0.0, 87.5265503], [0.0, 0.0, 0.0, 1.0]], [[0.6388191, -0.769357, 0.0, -32.981475], [0.0, 0.0, -1.0, 11.5], [0.769357, 0.6388191, 0.0, 87.6037708], [0.0, 0.0, 0.0, 1.0]], [[0.6323313, -0.7746981, 0.0, -33.3230058], [0.0, 0.0, -1.0, 11.5], [0.7746981, 0.6323313, 0.0, 87.678124], [0.0, 0.0, 0.0, 1.0]], [[0.6257988, -0.7799845, 0.0, -33.6651494], [0.0, 0.0, -1.0, 11.5], [0.7799845, 0.6257988, 0.0, 87.7496045], [0.0, 0.0, 0.0, 1.0]], [[0.6192221, -0.7852158, 0.0, -34.0078816], [0.0, 0.0, -1.0, 11.5], [0.7852158, 0.6192221, 0.0, 87.8182073], [0.0, 0.0, 0.0, 1.0]], [[0.6126018, -0.7903917, 0.0, -34.3511782], [0.0, 0.0, -1.0, 11.5], [0.7903917, 0.6126018, 0.0, 87.8839275], [0.0, 0.0, 0.0, 1.0]], [[0.6059381, -0.7955118, 0.0, -34.6950149], [0.0, 0.0, -1.0, 11.5], [0.7955118, 0.6059381, 0.0, 87.9467605], [0.0, 0.0, 0.0, 1.0]], [[0.5992316, -0.8005757, 0.0, -35.0393675], [0.0, 0.0, -1.0, 11.5], [0.8005757, 0.5992316, 0.0, 88.0067018], [0.0, 0.0, 0.0, 1.0]], [[0.5924829, -0.805583, 0.0, -35.3842117], [0.0, 0.0, -1.0, 11.5], [0.805583, 0.5924829, 0.0, 88.0637473], [0.0, 0.0, 0.0, 1.0]], [[0.5856923, -0.8105335, 0.0, -35.7295231], [0.0, 0.0, -1.0, 11.5], [0.8105335, 0.5856923, 0.0, 88.1178929], [0.0, 0.0, 0.0, 1.0]], [[0.5788603, -0.8154267, 0.0, -36.0752773], [0.0, 0.0, -1.0, 11.5], [0.8154267, 0.5788603, 0.0, 88.1691348], [0.0, 0.0, 0.0, 1.0]], [[0.5719874, -0.8202624, 0.0, -36.4214499], [0.0, 0.0, -1.0, 11.5], [0.8202624, 0.5719874, 0.0, 88.2174693], [0.0, 0.0, 0.0, 1.0]], [[0.5650742, -0.8250401, 0.0, -36.7680165], [0.0, 0.0, -1.0, 11.5], [0.8250401, 0.5650742, 0.0, 88.2628931], [0.0, 0.0, 0.0, 1.0]], [[0.558121, -0.8297595, 0.0, -37.1149525], [0.0, 0.0, -1.0, 11.5], [0.8297595, 0.558121, 0.0, 88.3054029], [0.0, 0.0, 0.0, 1.0]], [[0.5511285, -0.8344204, 0.0, -37.4622335], [0.0, 0.0, -1.0, 11.5], [0.8344204, 0.5511285, 0.0, 88.3449958], [0.0, 0.0, 0.0, 1.0]], [[0.544097, -0.8390223, 0.0, -37.809835], [0.0, 0.0, -1.0, 11.5], [0.8390223, 0.544097, 0.0, 88.3816689], [0.0, 0.0, 0.0, 1.0]], [[0.5370271, -0.843565, 0.0, -38.1577323], [0.0, 0.0, -1.0, 11.5], [0.843565, 0.5370271, 0.0, 88.4154196], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -38.5059011], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
}
if(inspect) {
    %assembly_group();
    names=["frame","arms","barrel","drive"];
    for(i=[0:2], j=[i+1:3]) color("red") intersection(){
        assembly_group(names[i]);
        assembly_group(names[j]);
    }
} else assembly_group();
