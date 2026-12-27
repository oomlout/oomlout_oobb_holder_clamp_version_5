// Non-printable assembly. Use 3dpr.scad for the bed.
mode = "tube"; // [tube,desk,open]
diameter = 50; // [25:0.5:54]
thickness = 50; // [18:0.5:50]
separation = 0; // [0:0.05:1]
show_stock = false;
show_steel = true;
/* [Hidden] */
$fn=64;
moving = !is_undef(animate_jaw) && animate_jaw;
inspect = !is_undef(check_interference) && check_interference;
n=moving?125+round(120*(1-cos(360*$t))/2):mode=="tube"?round(2*(diameter-25)):mode=="desk"?59+round(2*(thickness-18)):124;
travel=[0.0, 0.262388, 0.523203, 0.782515, 1.040391, 1.296898, 1.552102, 1.806069, 2.058862, 2.310545, 2.56118, 2.81083, 3.059555, 3.307418, 3.554477, 3.800793, 4.046427, 4.291436, 4.535881, 4.77982, 5.023312, 5.266416, 5.50919, 5.751692, 5.993983, 6.23612, 6.478162, 6.720169, 6.9622, 7.204313, 7.446571, 7.689031, 7.931756, 8.174807, 8.418244, 8.66213, 8.906529, 9.151503, 9.397117, 9.643434, 9.890522, 10.138447, 10.387275, 10.637076, 10.887918, 11.139872, 11.393009, 11.647403, 11.903126, 12.160255, 12.418106, 12.676055, 12.934238, 13.192786, 13.451826, 13.71148, 13.97187, 14.233112, 14.495323, 3.392152, 3.562917, 3.733243, 3.903178, 4.072768, 4.242063, 4.411111, 4.579959, 4.748656, 4.917251, 5.085792, 5.254329, 5.422911, 5.59159, 5.760416, 5.929441, 6.098719, 6.268301, 6.438245, 6.608604, 6.779437, 6.950802, 7.122759, 7.295371, 7.4687, 7.642812, 7.817776, 7.99366, 8.170539, 8.348486, 8.527582, 8.707906, 8.889545, 9.072586, 9.257124, 9.443255, 9.631083, 9.820713, 10.012261, 10.205845, 10.401592, 10.599637, 10.80012, 11.003194, 11.20902, 11.417768, 11.629624, 11.844784, 12.063459, 12.285879, 12.512287, 12.742952, 12.97816, 13.218227, 13.463494, 13.714336, 13.971163, 14.234429, 14.504634, 14.782331, 15.06814, 15.36275, 15.666939, 15.981584, 16.30768, 17.475004, 0.0, 0.1639, 0.326602, 0.488139, 0.648545, 0.807849, 0.966085, 1.123281, 1.279467, 1.434673, 1.588927, 1.742257, 1.89469, 2.046252, 2.196971, 2.346871, 2.495978, 2.644317, 2.791911, 2.938786, 3.084964, 3.230468, 3.375321, 3.519546, 3.663164, 3.806198, 3.948667, 4.090595, 4.232, 4.372904, 4.513327, 4.653288, 4.792808, 4.931906, 5.070601, 5.208912, 5.346857, 5.484457, 5.621728, 5.758689, 5.895358, 6.031754, 6.167894, 6.303795, 6.439476, 6.574953, 6.710245, 6.845368, 6.980339, 7.115176, 7.249896, 7.384515, 7.519051, 7.65352, 7.787939, 7.922325, 8.056695, 8.191066, 8.325454, 8.459877, 8.59435, 8.728891, 8.863517, 8.998245, 9.133091, 9.268073, 9.403208, 9.538513, 9.674004, 9.809701, 9.945619, 10.081777, 10.218192, 10.354883, 10.491866, 10.629161, 10.766785, 10.904757, 11.043095, 11.181819, 11.320947, 11.460499, 11.600494, 11.740951, 11.881892, 12.023335, 12.165301, 12.307812, 12.450887, 12.594549, 12.73882, 12.88372, 13.029273, 13.175502, 13.322428, 13.470077, 13.618471, 13.767636, 13.917595, 14.068375, 14.220001, 14.372499, 14.525895, 14.680218, 14.835496, 14.991756, 15.149027, 15.30734, 15.466725, 15.627212, 15.788834, 15.951624, 16.115613, 16.280837, 16.447329, 16.615127, 16.784266, 16.954785, 17.126721, 17.300114, 17.475004];
module spin() {
    translate([0,0,30]) rotate([-360*travel[n],0,0]) translate([0,0,-30]) children();
}
lip=17.5;
rise=diameter/2<=lip*sqrt(2)?diameter/sqrt(2):lip+sqrt(pow(diameter/2,2)-lip*lip);
if(!moving && show_stock && mode=="tube") color("#859095") translate([0,0,15+rise]) rotate([90,0,0]) difference(){
    cylinder(r=diameter/2,h=120,center=true); cylinder(r=diameter/2-2,h=122,center=true);
}
if(!moving && show_stock && mode=="desk") color("#D7A26A") translate([-20.5,-55,32.5]) cube([86,110,thickness]);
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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

translate([0,0,cheek]) rotate([180,0,0]) translate([50.25,-29.75,0]) frame_side(true);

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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

translate([0,0,cheek]) rotate([180,0,0]) mirror([1,0,0]) translate([50.25,-29.75,0]) frame_side(false);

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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

translate([32.25,23.5,0]) rotate([90,0,0]) fixed_saddle();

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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

mirror([1,0,0]) translate([-16,5.5,0]) jaw(true);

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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

translate([-16,5.5,0]) jaw(false);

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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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
barrel_span = 57.6;
barrel_track_clearance = 0.5;
base_z = 7.5;
beam_round = 7;
beam_width = 46;
beam_x = 14.5;
beam_z = 19;
bore_r = 3.3;
boss_depth = 3;
boss_diameter = 14;
bridge_layer = 0.3;
cheek = 13.5;
cheek_bores = [-67.5, -22.5];
cheek_end = -3.5;
cheek_mid = 38;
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
down_v_x = 0;
down_web_x = -45;
drive_length = 80;
drive_radius = 7.7;
drive_seat = 15;
edge = 1.5;
fork_clearance = 0.65;
free_bores = [-75, -60, -30, -15, 15];
half_v = 17.5;
height = 5;
insert_nut_z = 15.8;
insert_recess = 0.8;
insert_tip_gap = 0.5;
insert_width = 36;
insert_x = 8.5;
insert_y = -7.5;
jam_nut_thickness = 5;
jaw_stop = 58;
land_rear = 22.5;
load_case_n = 50;
m3_r = 1.7;
nose = 22.5;
nut_depth = 5.55;
nut_flats = 10.5;
pin_clearance = 3.3;
pitch = 15;
pivot_nut_depth = 5.6;
pivot_x = -42;
pivot_z = 47;
plate = 5;
rear = -87;
row_mounts = [-52.5, -37.5];
screen_modulus_mpa = 2000;
screen_poisson = 0.35;
shoe_counter = 5.6;
shoe_drop = 9.5;
shoe_half = 9;
shoe_lug_back = 11;
shoe_lug_front = 13;
shoe_radius = 6.6;
shoe_relief_radius = 13.6;
shoe_width = 20.8;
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
table_depth = 20.5;
tail_radius = 11.7;
tie_nut_seat = 14;
tie_sink = 10.5;
tip_angle = 55;
tip_flat = 7.6;
tip_r = 8.3;
tower_end = -63;
tower_height = 42.5;
upright_top = 52.5;
upright_x = -75;
v_edge = 0.4;
web = 14.1;
wheel_depth = 13;
wheel_head = 4.4;
wheel_nut_seat = 7.5;
wheel_radius = 16;
wheel_screw_length = 12;
wheel_screw_x = 10.5;
wheel_standoff = 4.3;
width = 7;
// Local XY is the load plane. The flat arm faces lie on the bed.
$fn=64;
eps=0.04;
core=depth-2*cheek;
mid=core/2;
seat=apex+half_v;
module bore(p,r,h) { translate([p.x,p.y,-1]) cylinder(h=h+2,r=r); }
module along_x(x,y,z,r,h) { translate([x,y,z]) rotate([0,90,0]) cylinder(r=r,h=h); }
module along_y(x,y,z,r,h) { translate([x,y,z]) rotate([-90,0,0]) cylinder(r=r,h=h); }
module hex_pocket(flat,h,overhang=true){
    cylinder(h=h,r=flat/sqrt(3),$fn=6);
    // Same two crossing bridge layers at both ends as OOBB's oobb_overhang.
    if(overhang){
        width=flat>8?5.75:3.5;
        length=flat>8?10:6.5;
        for(s=[-1,1]) translate([0,0,s>0?h:0]) scale([1,1,s]){
            translate([-width/2,-length/2,-eps]) cube([width,length,bridge_layer+eps]);
            translate([-width/2,-width/2,bridge_layer-eps]) cube([width,width,bridge_layer+eps]);
        }
    }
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
    for(z=[base_z+pitch:pitch:upright_top]) bore([upright_x,z],bore_r,h);
    for(z=[base_z+pitch/2:pitch:upright_top])
        if(z!=axis) bore([upright_x,z],m3_r,h);
}
// The barrel slides parallel to the drive. A circular journal sweeps a capsule in each wall.
module journal_path(extra) {
    hull() for(a=[0,jaw_stop]){
        u=pivot_x+(pivot_z-axis)*tan(a-slot_angle);
        translate([u,axis]) circle(r=barrel_pin+extra);
    }
}
module frame_side(front=true) {
    difference(){
        slab(cheek,1.1) union(){
            fillet(1.5) polygon([[keeper_front,0],[cheek_end,0],[cheek_end,cheek_step],
                [-land_rear,cheek_step],[-land_rear,cheek_mid],[cheek_shoulder,cheek_mid],
                [cheek_shoulder,cheek_top],[upright_x,cheek_top],
                [keeper_front,tower_height+4]]);
            upright();
            journal_path(2.5);
        }
        // Both rails are open at the underside and stop just above the keeper.
        translate([rear-cover_thickness-slot_slack,-1,-1])
            cube([cover_thickness+2*slot_slack,axis+cover_height/2+slot_slack+1,cover_width/2-mid+slot_slack+1]);
        upright_through(cheek);
        translate([0,0,-eps]) linear_extrude(barrel_span/2-mid+barrel_track_clearance+eps)
            journal_path(barrel_track_clearance);
        bore([upright_x,axis],m3_r,cheek);
        translate([upright_x,axis,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        for(u=row_mounts){
            bore([u,base_z],m3_r,cheek);
            translate([u,base_z,-eps]) hex_pocket(small_flats,small_nut_depth+eps,overhang=true);
        }
        bore([-pitch/2,base_z],m3_r,cheek);
        for (u=cheek_bores) countersink(u,base_z,cheek);
        for (u=free_bores) if (u<cheek_end) bore([u,base_z],bore_r,cheek);
        bore([pivot_x,pivot_z],bore_r,cheek);
        if(front) translate([pivot_x,pivot_z,-eps])
            rotate([0,0,30]) hex_pocket(nut_flats,pivot_nut_depth+eps,overhang=true);
    }
}
// The side face is accessible before fitting the cheek. Keep the two
// half-pitch mounts and the sideways keeper nut separate from the screw.
module upright_seats(){
    for(s=[-1,1]) translate([upright_x,axis+s*pitch/2,-eps]){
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
module down_mount(u,y,top){
    // Drop in from above. The V seats end below the lowest point of both slopes.
    along_y(u,-1,mid-y,bore_r,top+1);
    translate([u,top-nut_depth,mid-y]) rotate([-90,0,0])
        hex_pocket(nut_flats,seat-top+nut_depth+eps,overhang=true);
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
            down_mount(down_web_x,y,web);
            down_mount(down_v_x,y,apex);
        }
        for(s=[-1,1]) bore([s*pitch/2,base_z],m3_r,core);
        upright_through(core);
        upright_seats();
        translate([0,0,core]) mirror([0,0,1]) upright_seats();
        fork_relief(0);
        fork_relief(jaw_stop);
        translate([pivot_x+(pivot_z-axis)*tan(jaw_stop-slot_angle),axis,-eps])
            cylinder(h=core+2*eps,r=barrel_radius+fork_clearance);
        for(u=cheek_bores) {
            cheek_mount(u);
            translate([0,0,core]) mirror([0,0,1]) cheek_mount(u);
        }
        along_x(rear-1,axis,mid,drive_radius,drive_seat+1);
        along_x(rear-1,axis,mid,bore_r,tower_end-rear+2);
        // Enter from the nose along the lane between two rows of downward bolts.
        along_y(insert_x,insert_nut_z-5,mid-insert_y,m3_r,seat);
        translate([insert_x,insert_nut_z,mid-insert_y]){
            rotate([-90,0,0]) hex_pocket(small_flats,small_nut_depth,overhang=true);
            translate([0,0,-small_flats/2]) cube([nose-insert_x+eps,small_nut_depth,small_flats]);
        }
    }
}
module square_profile(){
    polygon([[rear,0],[nose,0],[nose,seat],[half_v,seat],[0,apex],[-half_v,seat],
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
module jaw_web() {
    // A single continuous centre face carries the load between the two pivots.
    linear_extrude(beam_width/2) union(){
        beam_profile();
        rotate(-slot_angle) hull() for(t=[0,slot_end]) translate([0,-t]) circle(r=tail_radius);
        hull(){circle(r=tail_radius); translate([beam_x,beam_z]) circle(r=beam_round);}
        hull(){
            translate([beam_x+2*pitch,beam_z]) circle(r=beam_round);
            translate([arm_length,0]) tip_profile();
        }
    }
}
module drive_sweep() {
    // Leave room for the stationary M6 shaft as the full-width arm rotates past it.
    count=ceil(jaw_stop/5);
    for(i=[0:count-1]) hull() for(j=[i,i+1])
        rotate(-j*jaw_stop/count)
            along_x(rear-pivot_x,axis-pivot_z,track,bore_r+fork_clearance/2,-rear-land_rear);
}
module jaw(front=true) {
    lug=front?shoe_lug_front:shoe_lug_back;
    assert(beam_width==2*track && track>=max(lug,arm_thickness));
    assert(beam_width-shoe_lug_front-shoe_lug_back>shoe_width);
    assert(shoe_lug_front>shoe_counter);
    difference(){
        jaw_web();
        // Open just the two swept regions on the inside of each half.
        rotate(-slot_angle) hull() for(t=[pivot_z-axis,slot_end])
            translate([0,-t,arm_thickness]) cylinder(r=tail_radius+fork_clearance,h=track-arm_thickness+eps);
        drive_sweep();
        translate([arm_length,0,lug]) cylinder(r=shoe_relief_radius,h=track-lug+eps);
        bore([0,0],bore_r,track);
        rotate(-slot_angle) hull() for(t=[slot_start,slot_end]) bore([0,-t],slot_radius,track);
        for(i=[0:2]) bore([beam_x+i*pitch,beam_z],bore_r,track);
        for(x=[beam_x+.5*pitch,beam_x+1.5*pitch]){
            if(front) recessed_screw(x,beam_z,tie_sink);
            else {
                bore([x,beam_z],m3_r,track);
                translate([x,beam_z,-eps]) hex_pocket(small_flats,tie_nut_seat+eps,overhang=true);
            }
        }
        bore([arm_length,0],pin_clearance,lug);
        if(front) translate([arm_length,0,lug-shoe_counter])
            hex_pocket(nut_flats,shoe_counter+eps,overhang=true);
    }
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
            circle(r=shoe_radius);
            for(s=[-1,1]) translate([s*(shoe_half-1.2),1.2-shoe_drop])circle(r=1.2);
        }
        bore([0,0],pin_clearance,shoe_width);
    }
}
module table_insert(){
    difference(){
        linear_extrude(insert_width) intersection(){
            polygon([[-half_v,seat],[0,apex],[half_v,seat]]);
            translate([-half_v,apex+insert_tip_gap]) square([2*half_v,half_v-insert_tip_gap]);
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

translate([0,-23.75,0]) table_insert();

}
module assembly_group(select="all") {
if(select=="all" || select=="frame") color("#00B1B7") translate([0, 0, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -32.25], [0.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 0.0], [0.0, 0.0, 0.0, 1.0]]) use_saddle();
if(select=="all" || select=="frame") color("#121212") translate([0, 0, -48]*separation) multmatrix([[0.0, 0.0, -1.0, -87.0], [1.0, 0.0, 0.0, 0.0], [0.0, -1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_gate();
if(select=="all" || select=="drive") spin() color("#121212") translate([-52, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -110.3], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_wheel();
if(select=="all" || select=="drive") spin() color("#121212") translate([-68, 0, 0]*separation) multmatrix([[0.0, 0.0, -1.0, -110.3], [1.0, 0.0, 0.0, 0.0], [0.0, -1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) use_cap();
if(select=="all" || select=="arms") color("#121212") translate([6, 0, 24]*separation) multmatrix(([[[0.8104408, 0.5858206, 0.0, 12.8880532], [0.0, 0.0, -1.0, 11.4], [-0.5858206, 0.8104408, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[0.8167152, 0.577041, 0.0, 12.8391616], [0.0, 0.0, -1.0, 11.4], [-0.577041, 0.8167152, 0.0, 51.2031361], [0.0, 0.0, 0.0, 1.0]], [[0.8229948, 0.5680489, 0.0, 12.7810992], [0.0, 0.0, -1.0, 11.4], [-0.5680489, 0.8229948, 0.0, 51.9021601], [0.0, 0.0, 0.0, 1.0]], [[0.829272, 0.5588453, 0.0, 12.7137295], [0.0, 0.0, -1.0, 11.4], [-0.5588453, 0.829272, 0.0, 52.6042668], [0.0, 0.0, 0.0, 1.0]], [[0.8355389, 0.5494313, 0.0, 12.6369199], [0.0, 0.0, -1.0, 11.4], [-0.5494313, 0.8355389, 0.0, 53.3092777], [0.0, 0.0, 0.0, 1.0]], [[0.841788, 0.5398082, 0.0, 12.5505417], [0.0, 0.0, -1.0, 11.4], [-0.5398082, 0.841788, 0.0, 54.0170078], [0.0, 0.0, 0.0, 1.0]], [[0.8480117, 0.5299775, 0.0, 12.4544706], [0.0, 0.0, -1.0, 11.4], [-0.5299775, 0.8480117, 0.0, 54.7272653], [0.0, 0.0, 0.0, 1.0]], [[0.8542025, 0.5199405, 0.0, 12.3485869], [0.0, 0.0, -1.0, 11.4], [-0.5199405, 0.8542025, 0.0, 55.4398522], [0.0, 0.0, 0.0, 1.0]], [[0.8603528, 0.509699, 0.0, 12.2327757], [0.0, 0.0, -1.0, 11.4], [-0.509699, 0.8603528, 0.0, 56.1545639], [0.0, 0.0, 0.0, 1.0]], [[0.8664552, 0.4992547, 0.0, 12.1069276], [0.0, 0.0, -1.0, 11.4], [-0.4992547, 0.8664552, 0.0, 56.8711898], [0.0, 0.0, 0.0, 1.0]], [[0.8725025, 0.4886097, 0.0, 11.9709385], [0.0, 0.0, -1.0, 11.4], [-0.4886097, 0.8725025, 0.0, 57.5895135], [0.0, 0.0, 0.0, 1.0]], [[0.8784871, 0.4777661, 0.0, 11.8247104], [0.0, 0.0, -1.0, 11.4], [-0.4777661, 0.8784871, 0.0, 58.3093124], [0.0, 0.0, 0.0, 1.0]], [[0.8844019, 0.4667261, 0.0, 11.6681514], [0.0, 0.0, -1.0, 11.4], [-0.4667261, 0.8844019, 0.0, 59.0303587], [0.0, 0.0, 0.0, 1.0]], [[0.8902398, 0.4554921, 0.0, 11.5011758], [0.0, 0.0, -1.0, 11.4], [-0.4554921, 0.8902398, 0.0, 59.7524191], [0.0, 0.0, 0.0, 1.0]], [[0.8959937, 0.4440669, 0.0, 11.3237048], [0.0, 0.0, -1.0, 11.4], [-0.4440669, 0.8959937, 0.0, 60.4752552], [0.0, 0.0, 0.0, 1.0]], [[0.9016564, 0.4324531, 0.0, 11.1356668], [0.0, 0.0, -1.0, 11.4], [-0.4324531, 0.9016564, 0.0, 61.1986237], [0.0, 0.0, 0.0, 1.0]], [[0.9072213, 0.4206537, 0.0, 10.936997], [0.0, 0.0, -1.0, 11.4], [-0.4206537, 0.9072213, 0.0, 61.9222769], [0.0, 0.0, 0.0, 1.0]], [[0.9126813, 0.4086719, 0.0, 10.7276384], [0.0, 0.0, -1.0, 11.4], [-0.4086719, 0.9126813, 0.0, 62.6459626], [0.0, 0.0, 0.0, 1.0]], [[0.91803, 0.396511, 0.0, 10.5075417], [0.0, 0.0, -1.0, 11.4], [-0.396511, 0.91803, 0.0, 63.3694247], [0.0, 0.0, 0.0, 1.0]], [[0.9232605, 0.3841744, 0.0, 10.2766654], [0.0, 0.0, -1.0, 11.4], [-0.3841744, 0.9232605, 0.0, 64.0924034], [0.0, 0.0, 0.0, 1.0]], [[0.9283666, 0.3716658, 0.0, 10.0349763], [0.0, 0.0, -1.0, 11.4], [-0.3716658, 0.9283666, 0.0, 64.8146355], [0.0, 0.0, 0.0, 1.0]], [[0.9333418, 0.358989, 0.0, 9.7824496], [0.0, 0.0, -1.0, 11.4], [-0.358989, 0.9333418, 0.0, 65.5358548], [0.0, 0.0, 0.0, 1.0]], [[0.9381799, 0.346148, 0.0, 9.5190689], [0.0, 0.0, -1.0, 11.4], [-0.346148, 0.9381799, 0.0, 66.2557923], [0.0, 0.0, 0.0, 1.0]], [[0.9428749, 0.3331469, 0.0, 9.2448266], [0.0, 0.0, -1.0, 11.4], [-0.3331469, 0.9428749, 0.0, 66.9741769], [0.0, 0.0, 0.0, 1.0]], [[0.9474209, 0.3199901, 0.0, 8.959724], [0.0, 0.0, -1.0, 11.4], [-0.3199901, 0.9474209, 0.0, 67.6907353], [0.0, 0.0, 0.0, 1.0]], [[0.951812, 0.3066822, 0.0, 8.6637713], [0.0, 0.0, -1.0, 11.4], [-0.3066822, 0.951812, 0.0, 68.4051927], [0.0, 0.0, 0.0, 1.0]], [[0.9560427, 0.2932276, 0.0, 8.3569879], [0.0, 0.0, -1.0, 11.4], [-0.2932276, 0.9560427, 0.0, 69.1172732], [0.0, 0.0, 0.0, 1.0]], [[0.9601074, 0.2796314, 0.0, 8.0394022], [0.0, 0.0, -1.0, 11.4], [-0.2796314, 0.9601074, 0.0, 69.8266999], [0.0, 0.0, 0.0, 1.0]], [[0.9640011, 0.2658984, 0.0, 7.7110522], [0.0, 0.0, -1.0, 11.4], [-0.2658984, 0.9640011, 0.0, 70.5331956], [0.0, 0.0, 0.0, 1.0]], [[0.9677185, 0.2520337, 0.0, 7.3719849], [0.0, 0.0, -1.0, 11.4], [-0.2520337, 0.9677185, 0.0, 71.236483], [0.0, 0.0, 0.0, 1.0]], [[0.9712547, 0.2380426, 0.0, 7.022257], [0.0, 0.0, -1.0, 11.4], [-0.2380426, 0.9712547, 0.0, 71.9362853], [0.0, 0.0, 0.0, 1.0]], [[0.9746051, 0.2239306, 0.0, 6.6619342], [0.0, 0.0, -1.0, 11.4], [-0.2239306, 0.9746051, 0.0, 72.6323264], [0.0, 0.0, 0.0, 1.0]], [[0.9777651, 0.2097031, 0.0, 6.291092], [0.0, 0.0, -1.0, 11.4], [-0.2097031, 0.9777651, 0.0, 73.3243315], [0.0, 0.0, 0.0, 1.0]], [[0.9807304, 0.1953658, 0.0, 5.909815], [0.0, 0.0, -1.0, 11.4], [-0.1953658, 0.9807304, 0.0, 74.0120274], [0.0, 0.0, 0.0, 1.0]], [[0.983497, 0.1809245, 0.0, 5.5181971], [0.0, 0.0, -1.0, 11.4], [-0.1809245, 0.983497, 0.0, 74.695143], [0.0, 0.0, 0.0, 1.0]], [[0.9860609, 0.1663851, 0.0, 5.1163416], [0.0, 0.0, -1.0, 11.4], [-0.1663851, 0.9860609, 0.0, 75.3734094], [0.0, 0.0, 0.0, 1.0]], [[0.9884184, 0.1517536, 0.0, 4.7043607], [0.0, 0.0, -1.0, 11.4], [-0.1517536, 0.9884184, 0.0, 76.0465607], [0.0, 0.0, 0.0, 1.0]], [[0.9905661, 0.137036, 0.0, 4.282376], [0.0, 0.0, -1.0, 11.4], [-0.137036, 0.9905661, 0.0, 76.7143345], [0.0, 0.0, 0.0, 1.0]], [[0.9925007, 0.1222387, 0.0, 3.8505177], [0.0, 0.0, -1.0, 11.4], [-0.1222387, 0.9925007, 0.0, 77.3764715], [0.0, 0.0, 0.0, 1.0]], [[0.9942194, 0.1073677, 0.0, 3.408925], [0.0, 0.0, -1.0, 11.4], [-0.1073677, 0.9942194, 0.0, 78.032717], [0.0, 0.0, 0.0, 1.0]], [[0.9957192, 0.0924296, 0.0, 2.9577456], [0.0, 0.0, -1.0, 11.4], [-0.0924296, 0.9957192, 0.0, 78.6828204], [0.0, 0.0, 0.0, 1.0]], [[0.9969977, 0.0774306, 0.0, 2.4971356], [0.0, 0.0, -1.0, 11.4], [-0.0774306, 0.9969977, 0.0, 79.3265359], [0.0, 0.0, 0.0, 1.0]], [[0.9980526, 0.0623772, 0.0, 2.0272593], [0.0, 0.0, -1.0, 11.4], [-0.0623772, 0.9980526, 0.0, 79.9636229], [0.0, 0.0, 0.0, 1.0]], [[0.9988819, 0.047276, 0.0, 1.5482891], [0.0, 0.0, -1.0, 11.4], [-0.047276, 0.9988819, 0.0, 80.5938464], [0.0, 0.0, 0.0, 1.0]], [[0.9994836, 0.0321335, 0.0, 1.060405], [0.0, 0.0, -1.0, 11.4], [-0.0321335, 0.9994836, 0.0, 81.2169771], [0.0, 0.0, 0.0, 1.0]], [[0.9998562, 0.0169562, 0.0, 0.5637946], [0.0, 0.0, -1.0, 11.4], [-0.0169562, 0.9998562, 0.0, 81.8327918], [0.0, 0.0, 0.0, 1.0]], [[0.9999985, 0.0017508, 0.0, 0.0586527], [0.0, 0.0, -1.0, 11.4], [-0.0017508, 0.9999985, 0.0, 82.4410742], [0.0, 0.0, 0.0, 1.0]], [[0.9999092, -0.0134761, 0.0, -0.4548192], [0.0, 0.0, -1.0, 11.4], [0.0134761, 0.9999092, 0.0, 83.0416141], [0.0, 0.0, 0.0, 1.0]], [[0.9995876, -0.028718, 0.0, -0.9764126], [0.0, 0.0, -1.0, 11.4], [0.028718, 0.9995876, 0.0, 83.6342091], [0.0, 0.0, 0.0, 1.0]], [[0.9990329, -0.0439683, 0.0, -1.5059129], [0.0, 0.0, -1.0, 11.4], [0.0439683, 0.9990329, 0.0, 84.2186634], [0.0, 0.0, 0.0, 1.0]], [[0.9982477, -0.0591744, 0.0, -2.0415162], [0.0, 0.0, -1.0, 11.4], [0.0591744, 0.9982477, 0.0, 84.7931154], [0.0, 0.0, 0.0, 1.0]], [[0.9972369, -0.0742873, 0.0, -2.581485], [0.0, 0.0, -1.0, 11.4], [0.0742873, 0.9972369, 0.0, 85.3559732], [0.0, 0.0, 0.0, 1.0]], [[0.9960044, -0.0893043, 0.0, -3.1256516], [0.0, 0.0, -1.0, 11.4], [0.0893043, 0.9960044, 0.0, 85.9073905], [0.0, 0.0, 0.0, 1.0]], [[0.994554, -0.1042226, 0.0, -3.6738471], [0.0, 0.0, -1.0, 11.4], [0.1042226, 0.994554, 0.0, 86.4475095], [0.0, 0.0, 0.0, 1.0]], [[0.9928895, -0.1190395, 0.0, -4.2259024], [0.0, 0.0, -1.0, 11.4], [0.1190395, 0.9928895, 0.0, 86.9764624], [0.0, 0.0, 0.0, 1.0]], [[0.9910148, -0.1337524, 0.0, -4.7816479], [0.0, 0.0, -1.0, 11.4], [0.1337524, 0.9910148, 0.0, 87.4943733], [0.0, 0.0, 0.0, 1.0]], [[0.9889336, -0.1483587, 0.0, -5.3409141], [0.0, 0.0, -1.0, 11.4], [0.1483587, 0.9889336, 0.0, 88.0013588], [0.0, 0.0, 0.0, 1.0]], [[0.9866498, -0.162856, 0.0, -5.9035317], [0.0, 0.0, -1.0, 11.4], [0.162856, 0.9866498, 0.0, 88.4975297], [0.0, 0.0, 0.0, 1.0]], [[0.9841673, -0.177242, 0.0, -6.4693316], [0.0, 0.0, -1.0, 11.4], [0.177242, 0.9841673, 0.0, 88.9829919], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4415569], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 60.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3174456], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.1883446], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0542176], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9150262], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7707305], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6212885], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4666561], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3067873], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.141634], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9711458], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.7952701], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6139516], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.4271329], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2347538], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0367515], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8330601], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6236111], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4083326], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1871497], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.959984], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7267534], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4873721], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.2417506], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9897949], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7314067], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4664833], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.1949167], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.9165942], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6313972], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3392015], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0398767], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7332858], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.4192848], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.0977223], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.7684389], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.4312668], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.0860289], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.7325385], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3705984], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.6205227], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2319326], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8339818], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4264069], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0089276], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.4187542], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8569568], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.3060201], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.7663077], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.2382093], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7221436], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.2185611], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7279475], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.2508278], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7877708], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3393944], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9063718], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4894382], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.0893999], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7071436], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3436484], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6774073], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3772234], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8880532], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8586168], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 50.9410861], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8257533], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 51.3745598], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7894647], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 51.8077602], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7497532], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 52.2406603], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7066214], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 52.6732329], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.660072], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 53.1054511], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6101077], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 53.5372879], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5567319], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 53.9687163], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4999477], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 54.3997094], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4397588], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 54.8302402], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.3761689], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 55.2602817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.309182], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 55.6898073], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.2388022], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 56.11879], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1650341], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 56.547203], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.0878821], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 56.9750195], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.007351], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 57.4022129], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.923446], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 57.8287565], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8361723], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 58.2546235], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.7455353], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 58.6797875], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.6515407], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 59.1042218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5541943], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 59.5278999], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4535022], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 59.9507953], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3494708], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 60.3728817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.2421065], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 60.7941326], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.131416], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 61.2145218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0174063], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 61.634023], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9000845], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 62.0526099], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7794578], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 62.4702565], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6555339], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 62.8869366], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5283204], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 63.3026242], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3978254], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 63.7172933], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.2640569], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 64.1309181], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.1270234], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 64.5434726], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9867334], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 64.9549312], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.8431956], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 65.3652681], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.696419], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 65.7744576], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.5464129], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 66.1824743], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.3931865], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 66.5892926], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2367494], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 66.9948871], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0771115], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 67.3992324], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.9142826], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 67.8023034], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.748273], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 68.2040748], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.579093], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 68.6045215], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4067532], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 69.0036186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.2312644], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 69.401341], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.0526375], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 69.7976639], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.8708837], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 70.1925626], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.6860143], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 70.5860125], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4980409], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 70.9779888], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.3069752], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 71.3684672], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.1128293], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 71.7574232], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9156151], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 72.1448325], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.715345], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 72.530671], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.5120315], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 72.9149146], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.3056874], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 73.2975391], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.0963255], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 73.6785208], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.8839589], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 74.0578358], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6686009], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 74.4354604], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.4502649], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 74.8113711], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.2289645], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 75.1855443], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0047137], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 75.5579567], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7775263], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 75.928585], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.5474166], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 76.2974061], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.314399], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 76.6643969], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.078488], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 77.0295345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.8396984], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 77.392796], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.598045], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 77.7541589], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.3535431], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 78.1136004], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.1062077], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 78.4710982], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.8560545], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 78.82663], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.603099], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 79.1801734], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.347357], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 79.5317065], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0888446], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 79.8812072], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.8275778], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 80.2286537], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.5635729], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 80.5740244], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2968466], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 80.9172976], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.0274154], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 81.2584519], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.7552961], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 81.597466], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4805058], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 81.9343187], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.2030617], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 82.268989], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.077019], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 82.6014559], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.3597187], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 82.9316987], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.6450198], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 83.2596968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.9329044], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 83.5854296], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.2233546], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 83.9088769], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.5163523], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 84.2300184], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.811879], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 84.548834], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.1099164], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 84.8653038], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.4104458], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 85.1794081], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7134485], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 85.4911272], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.0189056], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 85.8004417], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.3267978], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 86.1073322], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.6371061], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 86.4117796], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.949811], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 86.7137649], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.264893], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.0132691], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.5823325], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.3102736], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.9021094], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.6047598], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.224204], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 87.8967093], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.5485961], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 88.1861039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.8752654], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 88.4729255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.2041915], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 88.7571562], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.5353538], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.0387782], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8687317], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.3177739], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.2043043], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.5941259], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5420508], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 89.867817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.8819499], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.13883], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.2239804], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.407148], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.568121], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.6727543], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.9143502], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 90.9356322], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.2626463], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.1957653], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6129876], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.4531375], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.9653523], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.7077325], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3197182], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 91.9595345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.6760632], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 92.2085278], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0343651], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 92.4546968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3946016], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 92.6980261], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.75675], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 92.9385005], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.1207878], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 93.1761051], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4866923], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 93.4108249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, -1.0, 11.4], [0.0, 1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) use_shoe();
if(select=="all" || select=="barrel") color("#121212") translate([0, 0, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -50.0517504], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.7893621], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.5285469], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.2692354], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.0113596], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.7548524], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.499648], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.2456814], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.9928884], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.7412055], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.4905703], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.2409206], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.9921951], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.7443329], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.4972735], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.250957], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.0053237], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.7603142], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.5158694], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.2719304], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.0284385], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.7853348], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.5425608], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.3000579], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.0577673], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.8156304], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.573588], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.3315813], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.0895508], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.8474369], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.6051798], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3627191], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.1199942], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8769439], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.6335065], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.38962], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1452214], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9002474], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6546338], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.4083159], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.161228], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9133035], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6644752], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4146746], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.1638326], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.9118786], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.6587413], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4043478], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1486243], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8914957], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.6336444], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3756951], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.117512], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8589641], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5999246], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.3402702], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0798807], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8186385], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5564278], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.6595987], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.4888331], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.3185072], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.1485728], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.978982], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.8096869], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.6406393], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.4717912], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.3030941], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.1344996], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.9659585], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.7974217], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.6288391], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4601603], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.2913343], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.122309], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.9530318], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.783449], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.6135058], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.4431463], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2723133], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1009482], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.9289909], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.7563795], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.5830504], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.4089381], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.2339746], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.05809], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8812115], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.7032639], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5241687], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.3438444], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1622058], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9791642], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7946264], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6084951], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.4206679], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2310371], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.0394895], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8459052], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6501579], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4521136], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.25163], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.048556], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.8427307], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.633982], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4221263], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.2069665], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.9882909], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7658717], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.5394629], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3087986], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.0735901], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8335235], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5882566], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.3374148], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.0805872], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8173212], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5471167], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2694191], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.9836105], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.6890001], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3848113], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.0701668], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7440706], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.5767461], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -50.0517504], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.8878505], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.7251485], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.5636111], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.4032058], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.243901], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -49.0856657], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.9284696], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.772283], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.617077], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.462823], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.3094932], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.1570605], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -48.005498], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.8547795], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.7048794], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.5557724], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.4074337], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.2598391], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -47.1129646], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.9667868], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.8212826], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.6764292], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.5322044], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.3885861], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.2455528], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.103083], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.9611558], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.8197504], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.6788463], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.5384235], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.398462], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.2589421], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.1198443], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.9811495], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8428387], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.704893], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.5672938], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4300228], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.2930616], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.1563921], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.0199964], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.8838566], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.7479552], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.6122744], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.476797], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.3415054], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2063825], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.0714112], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.9365742], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.8018546], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.6672354], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.5326997], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3982306], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.2638114], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.1294251], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.9950549], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8606842], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.726296], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5918737], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.4574003], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.322859], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.188233], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.0535054], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9186591], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7836771], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.6485424], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.5132378], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.3777459], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2420495], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.1061311], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9699732], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8335579], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.6968676], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.5598842], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4225896], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.2849656], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.1469936], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.0086552], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.8699314], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.7308032], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5912515], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4512566], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.3107991], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1698588], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.0284157], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8864493], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7439387], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.6008631], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4572009], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3129306], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1680301], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.022477], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8762487], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.729322], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5816735], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.4332791], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.2841146], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1341551], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.9833754], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8317497], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.6792519], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.525855], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.3715319], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2162546], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0599947], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.9027232], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.7444102], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5850255], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.424538], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.2629159], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.1001269], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.9361375], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7709139], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.604421], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.4366233], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.267484], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.0969657], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.9250298], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.7516368], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.5767461], [0.0, 0.0, -1.0, 28.8], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]])[n]) use_carrier();
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) color("#00B1B7") translate([22, 0, 14]*separation) multmatrix([[1.0, 0.0, 0.0, 0.0], [0.0, 0.0, -1.0, 18.0], [0.0, 1.0, 0.0, 23.75], [0.0, 0.0, 0.0, 1.0]]) use_wedge();
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) if(show_steel) color("#ADB5BD") translate([40, 0, 0]*separation) multmatrix([[1.0, 0.0, 0.0, 8.5], [0.0, 1.0, 0.0, -7.5], [0.0, 0.0, 1.0, 15.8], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(!moving && (mode=="desk" || separation>0)) if(show_steel) color("#ADB5BD") translate([22, 0, 32]*separation) multmatrix([[1.0, 0.0, 0.0, 8.5], [0.0, -1.0, 0.0, -7.5], [0.0, 0.0, -1.0, 31.7], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=20,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") color("#00B1B7") translate([0, -45, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -50.25], [0.0, 0.0, 1.0, -37.0], [0.0, -1.0, 0.0, 29.75], [0.0, 0.0, 0.0, 1.0]]) use_near();
if(select=="all" || select=="arms") color("#00B1B7") translate([0, -24, 8]*separation) multmatrix(([[[-0.9979646, -0.0637703, 0.0, -25.6818297], [0.0, 0.0, 1.0, -23.0], [-0.0637703, 0.9979646, 0.0, 42.5315194], [0.0, 0.0, 0.0, 1.0]], [[-0.9970757, -0.0764207, 0.0, -25.6264757], [0.0, 0.0, 1.0, -23.0], [-0.0764207, 0.9970757, 0.0, 42.7388143], [0.0, 0.0, 0.0, 1.0]], [[-0.99602, -0.0891302, 0.0, -25.5734642], [0.0, 0.0, 1.0, -23.0], [-0.0891302, 0.99602, 0.0, 42.947973], [0.0, 0.0, 0.0, 1.0]], [[-0.9947951, -0.1018958, 0.0, -25.522852], [0.0, 0.0, 1.0, -23.0], [-0.1018958, 0.9947951, 0.0, 43.1589592], [0.0, 0.0, 0.0, 1.0]], [[-0.9933985, -0.1147141, 0.0, -25.4746955], [0.0, 0.0, 1.0, -23.0], [-0.1147141, 0.9933985, 0.0, 43.3717343], [0.0, 0.0, 0.0, 1.0]], [[-0.991828, -0.127582, 0.0, -25.4290507], [0.0, 0.0, 1.0, -23.0], [-0.127582, 0.991828, 0.0, 43.5862572], [0.0, 0.0, 0.0, 1.0]], [[-0.9900813, -0.1404957, 0.0, -25.3859729], [0.0, 0.0, 1.0, -23.0], [-0.1404957, 0.9900813, 0.0, 43.8024847], [0.0, 0.0, 0.0, 1.0]], [[-0.9881561, -0.1534519, 0.0, -25.3455168], [0.0, 0.0, 1.0, -23.0], [-0.1534519, 0.9881561, 0.0, 44.020371], [0.0, 0.0, 0.0, 1.0]], [[-0.9860505, -0.1664466, 0.0, -25.3077361], [0.0, 0.0, 1.0, -23.0], [-0.1664466, 0.9860505, 0.0, 44.2398683], [0.0, 0.0, 0.0, 1.0]], [[-0.9837623, -0.1794762, 0.0, -25.2726839], [0.0, 0.0, 1.0, -23.0], [-0.1794762, 0.9837623, 0.0, 44.4609261], [0.0, 0.0, 0.0, 1.0]], [[-0.9812898, -0.1925366, 0.0, -25.240412], [0.0, 0.0, 1.0, -23.0], [-0.1925366, 0.9812898, 0.0, 44.6834919], [0.0, 0.0, 0.0, 1.0]], [[-0.9786311, -0.2056239, 0.0, -25.2109712], [0.0, 0.0, 1.0, -23.0], [-0.2056239, 0.9786311, 0.0, 44.9075107], [0.0, 0.0, 0.0, 1.0]], [[-0.9757846, -0.2187338, 0.0, -25.184411], [0.0, 0.0, 1.0, -23.0], [-0.2187338, 0.9757846, 0.0, 45.1329256], [0.0, 0.0, 0.0, 1.0]], [[-0.9727487, -0.2318622, 0.0, -25.1607797], [0.0, 0.0, 1.0, -23.0], [-0.2318622, 0.9727487, 0.0, 45.3596771], [0.0, 0.0, 0.0, 1.0]], [[-0.9695219, -0.2450046, 0.0, -25.140124], [0.0, 0.0, 1.0, -23.0], [-0.2450046, 0.9695219, 0.0, 45.5877037], [0.0, 0.0, 0.0, 1.0]], [[-0.966103, -0.2581568, 0.0, -25.1224891], [0.0, 0.0, 1.0, -23.0], [-0.2581568, 0.966103, 0.0, 45.816942], [0.0, 0.0, 0.0, 1.0]], [[-0.9624909, -0.2713141, 0.0, -25.1079186], [0.0, 0.0, 1.0, -23.0], [-0.2713141, 0.9624909, 0.0, 46.0473263], [0.0, 0.0, 0.0, 1.0]], [[-0.9586843, -0.284472, 0.0, -25.0964544], [0.0, 0.0, 1.0, -23.0], [-0.284472, 0.9586843, 0.0, 46.2787889], [0.0, 0.0, 0.0, 1.0]], [[-0.9546826, -0.2976259, 0.0, -25.0881363], [0.0, 0.0, 1.0, -23.0], [-0.2976259, 0.9546826, 0.0, 46.5112603], [0.0, 0.0, 0.0, 1.0]], [[-0.9504848, -0.310771, 0.0, -25.0830025], [0.0, 0.0, 1.0, -23.0], [-0.310771, 0.9504848, 0.0, 46.744669], [0.0, 0.0, 0.0, 1.0]], [[-0.9460905, -0.3239025, 0.0, -25.0810888], [0.0, 0.0, 1.0, -23.0], [-0.3239025, 0.9460905, 0.0, 46.9789418], [0.0, 0.0, 0.0, 1.0]], [[-0.9414991, -0.3370155, 0.0, -25.0824292], [0.0, 0.0, 1.0, -23.0], [-0.3370155, 0.9414991, 0.0, 47.2140037], [0.0, 0.0, 0.0, 1.0]], [[-0.9367103, -0.3501053, 0.0, -25.0870553], [0.0, 0.0, 1.0, -23.0], [-0.3501053, 0.9367103, 0.0, 47.4497781], [0.0, 0.0, 0.0, 1.0]], [[-0.9317241, -0.3631669, 0.0, -25.0949964], [0.0, 0.0, 1.0, -23.0], [-0.3631669, 0.9317241, 0.0, 47.686187], [0.0, 0.0, 0.0, 1.0]], [[-0.9265404, -0.3761952, 0.0, -25.1062795], [0.0, 0.0, 1.0, -23.0], [-0.3761952, 0.9265404, 0.0, 47.9231506], [0.0, 0.0, 0.0, 1.0]], [[-0.9211595, -0.3891853, 0.0, -25.1209291], [0.0, 0.0, 1.0, -23.0], [-0.3891853, 0.9211595, 0.0, 48.160588], [0.0, 0.0, 0.0, 1.0]], [[-0.9155816, -0.4021322, 0.0, -25.1389671], [0.0, 0.0, 1.0, -23.0], [-0.4021322, 0.9155816, 0.0, 48.3984171], [0.0, 0.0, 0.0, 1.0]], [[-0.9098073, -0.4150309, 0.0, -25.160413], [0.0, 0.0, 1.0, -23.0], [-0.4150309, 0.9098073, 0.0, 48.6365543], [0.0, 0.0, 0.0, 1.0]], [[-0.9038373, -0.4278763, 0.0, -25.1852835], [0.0, 0.0, 1.0, -23.0], [-0.4278763, 0.9038373, 0.0, 48.8749153], [0.0, 0.0, 0.0, 1.0]], [[-0.8976725, -0.4406633, 0.0, -25.2135925], [0.0, 0.0, 1.0, -23.0], [-0.4406633, 0.8976725, 0.0, 49.1134147], [0.0, 0.0, 0.0, 1.0]], [[-0.8913138, -0.453387, 0.0, -25.2453513], [0.0, 0.0, 1.0, -23.0], [-0.453387, 0.8913138, 0.0, 49.3519664], [0.0, 0.0, 0.0, 1.0]], [[-0.8847624, -0.4660423, 0.0, -25.2805683], [0.0, 0.0, 1.0, -23.0], [-0.4660423, 0.8847624, 0.0, 49.5904833], [0.0, 0.0, 0.0, 1.0]], [[-0.8780199, -0.4786242, 0.0, -25.3192492], [0.0, 0.0, 1.0, -23.0], [-0.4786242, 0.8780199, 0.0, 49.8288782], [0.0, 0.0, 0.0, 1.0]], [[-0.8710875, -0.4911278, 0.0, -25.3613965], [0.0, 0.0, 1.0, -23.0], [-0.4911278, 0.8710875, 0.0, 50.0670628], [0.0, 0.0, 0.0, 1.0]], [[-0.8639672, -0.5035481, 0.0, -25.4070102], [0.0, 0.0, 1.0, -23.0], [-0.5035481, 0.8639672, 0.0, 50.3049492], [0.0, 0.0, 0.0, 1.0]], [[-0.8566608, -0.5158802, 0.0, -25.456087], [0.0, 0.0, 1.0, -23.0], [-0.5158802, 0.8566608, 0.0, 50.5424486], [0.0, 0.0, 0.0, 1.0]], [[-0.8491702, -0.5281193, 0.0, -25.5086208], [0.0, 0.0, 1.0, -23.0], [-0.5281193, 0.8491702, 0.0, 50.7794725], [0.0, 0.0, 0.0, 1.0]], [[-0.8414977, -0.5402606, 0.0, -25.5646026], [0.0, 0.0, 1.0, -23.0], [-0.5402606, 0.8414977, 0.0, 51.0159324], [0.0, 0.0, 0.0, 1.0]], [[-0.8336458, -0.5522995, 0.0, -25.6240204], [0.0, 0.0, 1.0, -23.0], [-0.5522995, 0.8336458, 0.0, 51.2517399], [0.0, 0.0, 0.0, 1.0]], [[-0.8256168, -0.5642312, 0.0, -25.6868592], [0.0, 0.0, 1.0, -23.0], [-0.5642312, 0.8256168, 0.0, 51.486807], [0.0, 0.0, 0.0, 1.0]], [[-0.8174136, -0.5760513, 0.0, -25.7531011], [0.0, 0.0, 1.0, -23.0], [-0.5760513, 0.8174136, 0.0, 51.7210459], [0.0, 0.0, 0.0, 1.0]], [[-0.8090388, -0.5877552, 0.0, -25.8227251], [0.0, 0.0, 1.0, -23.0], [-0.5877552, 0.8090388, 0.0, 51.9543696], [0.0, 0.0, 0.0, 1.0]], [[-0.8004956, -0.5993386, 0.0, -25.8957077], [0.0, 0.0, 1.0, -23.0], [-0.5993386, 0.8004956, 0.0, 52.1866916], [0.0, 0.0, 0.0, 1.0]], [[-0.7917871, -0.6107972, 0.0, -25.9720222], [0.0, 0.0, 1.0, -23.0], [-0.6107972, 0.7917871, 0.0, 52.4179264], [0.0, 0.0, 0.0, 1.0]], [[-0.7829165, -0.6221269, 0.0, -26.051639], [0.0, 0.0, 1.0, -23.0], [-0.6221269, 0.7829165, 0.0, 52.6479892], [0.0, 0.0, 0.0, 1.0]], [[-0.7738872, -0.6333235, 0.0, -26.134526], [0.0, 0.0, 1.0, -23.0], [-0.6333235, 0.7738872, 0.0, 52.8767963], [0.0, 0.0, 0.0, 1.0]], [[-0.7647028, -0.6443832, 0.0, -26.2206482], [0.0, 0.0, 1.0, -23.0], [-0.6443832, 0.7647028, 0.0, 53.1042654], [0.0, 0.0, 0.0, 1.0]], [[-0.7553669, -0.6553021, 0.0, -26.3099678], [0.0, 0.0, 1.0, -23.0], [-0.6553021, 0.7553669, 0.0, 53.3303151], [0.0, 0.0, 0.0, 1.0]], [[-0.7458834, -0.6660765, 0.0, -26.4024446], [0.0, 0.0, 1.0, -23.0], [-0.6660765, 0.7458834, 0.0, 53.5548657], [0.0, 0.0, 0.0, 1.0]], [[-0.7362561, -0.676703, 0.0, -26.4980356], [0.0, 0.0, 1.0, -23.0], [-0.676703, 0.7362561, 0.0, 53.7778388], [0.0, 0.0, 0.0, 1.0]], [[-0.7265179, -0.6871476, 0.0, -26.5964023], [0.0, 0.0, 1.0, -23.0], [-0.6871476, 0.7265179, 0.0, 53.9985125], [0.0, 0.0, 0.0, 1.0]], [[-0.7167003, -0.6973813, 0.0, -26.6971983], [0.0, 0.0, 1.0, -23.0], [-0.6973813, 0.7167003, 0.0, 54.2162498], [0.0, 0.0, 0.0, 1.0]], [[-0.7068063, -0.7074071, 0.0, -26.8003596], [0.0, 0.0, 1.0, -23.0], [-0.7074071, 0.7068063, 0.0, 54.4310788], [0.0, 0.0, 0.0, 1.0]], [[-0.6968391, -0.7172274, 0.0, -26.9058228], [0.0, 0.0, 1.0, -23.0], [-0.7172274, 0.6968391, 0.0, 54.6430238], [0.0, 0.0, 0.0, 1.0]], [[-0.6868018, -0.7268448, 0.0, -27.0135254], [0.0, 0.0, 1.0, -23.0], [-0.7268448, 0.6868018, 0.0, 54.8521066], [0.0, 0.0, 0.0, 1.0]], [[-0.6766973, -0.7362613, 0.0, -27.1234057], [0.0, 0.0, 1.0, -23.0], [-0.7362613, 0.6766973, 0.0, 55.0583461], [0.0, 0.0, 0.0, 1.0]], [[-0.6665288, -0.7454793, 0.0, -27.2354028], [0.0, 0.0, 1.0, -23.0], [-0.7454793, 0.6665288, 0.0, 55.2617594], [0.0, 0.0, 0.0, 1.0]], [[-0.6562994, -0.7545005, 0.0, -27.3494562], [0.0, 0.0, 1.0, -23.0], [-0.7545005, 0.6562994, 0.0, 55.4623618], [0.0, 0.0, 0.0, 1.0]], [[-0.6460122, -0.7633271, 0.0, -27.4655064], [0.0, 0.0, 1.0, -23.0], [-0.7633271, 0.6460122, 0.0, 55.6601672], [0.0, 0.0, 0.0, 1.0]], [[-0.9716647, -0.2363636, 0.0, -25.1533653], [0.0, 0.0, 1.0, -23.0], [-0.2363636, 0.9716647, 0.0, 45.4376625], [0.0, 0.0, 0.0, 1.0]], [[-0.9694081, -0.2454545, 0.0, -25.1394704], [0.0, 0.0, 1.0, -23.0], [-0.2454545, 0.9694081, 0.0, 45.5955282], [0.0, 0.0, 0.0, 1.0]], [[-0.9670608, -0.2545455, 0.0, -25.127027], [0.0, 0.0, 1.0, -23.0], [-0.2545455, 0.9670608, 0.0, 45.7538928], [0.0, 0.0, 0.0, 1.0]], [[-0.9646221, -0.2636364, 0.0, -25.1160458], [0.0, 0.0, 1.0, -23.0], [-0.2636364, 0.9646221, 0.0, 45.9127601], [0.0, 0.0, 0.0, 1.0]], [[-0.9620914, -0.2727273, 0.0, -25.1065378], [0.0, 0.0, 1.0, -23.0], [-0.2727273, 0.9620914, 0.0, 46.0721337], [0.0, 0.0, 0.0, 1.0]], [[-0.9594678, -0.2818182, 0.0, -25.0985148], [0.0, 0.0, 1.0, -23.0], [-0.2818182, 0.9594678, 0.0, 46.2320179], [0.0, 0.0, 0.0, 1.0]], [[-0.9567507, -0.2909091, 0.0, -25.0919888], [0.0, 0.0, 1.0, -23.0], [-0.2909091, 0.9567507, 0.0, 46.3924166], [0.0, 0.0, 0.0, 1.0]], [[-0.9539392, -0.3, 0.0, -25.0869728], [0.0, 0.0, 1.0, -23.0], [-0.3, 0.9539392, 0.0, 46.5533344], [0.0, 0.0, 0.0, 1.0]], [[-0.9510325, -0.3090909, 0.0, -25.0834801], [0.0, 0.0, 1.0, -23.0], [-0.3090909, 0.9510325, 0.0, 46.7147758], [0.0, 0.0, 0.0, 1.0]], [[-0.9480297, -0.3181818, 0.0, -25.0815246], [0.0, 0.0, 1.0, -23.0], [-0.3181818, 0.9480297, 0.0, 46.8767457], [0.0, 0.0, 0.0, 1.0]], [[-0.9449299, -0.3272727, 0.0, -25.0811212], [0.0, 0.0, 1.0, -23.0], [-0.3272727, 0.9449299, 0.0, 47.0392491], [0.0, 0.0, 0.0, 1.0]], [[-0.9417322, -0.3363636, 0.0, -25.0822851], [0.0, 0.0, 1.0, -23.0], [-0.3363636, 0.9417322, 0.0, 47.2022912], [0.0, 0.0, 0.0, 1.0]], [[-0.9384355, -0.3454545, 0.0, -25.0850323], [0.0, 0.0, 1.0, -23.0], [-0.3454545, 0.9384355, 0.0, 47.3658776], [0.0, 0.0, 0.0, 1.0]], [[-0.9350388, -0.3545455, 0.0, -25.0893795], [0.0, 0.0, 1.0, -23.0], [-0.3545455, 0.9350388, 0.0, 47.530014], [0.0, 0.0, 0.0, 1.0]], [[-0.931541, -0.3636364, 0.0, -25.0953443], [0.0, 0.0, 1.0, -23.0], [-0.3636364, 0.931541, 0.0, 47.6947064], [0.0, 0.0, 0.0, 1.0]], [[-0.9279409, -0.3727273, 0.0, -25.102945], [0.0, 0.0, 1.0, -23.0], [-0.3727273, 0.9279409, 0.0, 47.8599612], [0.0, 0.0, 0.0, 1.0]], [[-0.9242375, -0.3818182, 0.0, -25.1122007], [0.0, 0.0, 1.0, -23.0], [-0.3818182, 0.9242375, 0.0, 48.0257849], [0.0, 0.0, 0.0, 1.0]], [[-0.9204293, -0.3909091, 0.0, -25.1231313], [0.0, 0.0, 1.0, -23.0], [-0.3909091, 0.9204293, 0.0, 48.1921843], [0.0, 0.0, 0.0, 1.0]], [[-0.9165151, -0.4, 0.0, -25.1357578], [0.0, 0.0, 1.0, -23.0], [-0.4, 0.9165151, 0.0, 48.3591667], [0.0, 0.0, 0.0, 1.0]], [[-0.9124936, -0.4090909, 0.0, -25.1501019], [0.0, 0.0, 1.0, -23.0], [-0.4090909, 0.9124936, 0.0, 48.5267396], [0.0, 0.0, 0.0, 1.0]], [[-0.9083633, -0.4181818, 0.0, -25.1661865], [0.0, 0.0, 1.0, -23.0], [-0.4181818, 0.9083633, 0.0, 48.6949107], [0.0, 0.0, 0.0, 1.0]], [[-0.9041228, -0.4272727, 0.0, -25.1840354], [0.0, 0.0, 1.0, -23.0], [-0.4272727, 0.9041228, 0.0, 48.8636883], [0.0, 0.0, 0.0, 1.0]], [[-0.8997704, -0.4363636, 0.0, -25.2036736], [0.0, 0.0, 1.0, -23.0], [-0.4363636, 0.8997704, 0.0, 49.033081], [0.0, 0.0, 0.0, 1.0]], [[-0.8953046, -0.4454545, 0.0, -25.2251271], [0.0, 0.0, 1.0, -23.0], [-0.4454545, 0.8953046, 0.0, 49.2030977], [0.0, 0.0, 0.0, 1.0]], [[-0.8907235, -0.4545455, 0.0, -25.2484233], [0.0, 0.0, 1.0, -23.0], [-0.4545455, 0.8907235, 0.0, 49.3737478], [0.0, 0.0, 0.0, 1.0]], [[-0.8860256, -0.4636364, 0.0, -25.2735908], [0.0, 0.0, 1.0, -23.0], [-0.4636364, 0.8860256, 0.0, 49.5450411], [0.0, 0.0, 0.0, 1.0]], [[-0.8812088, -0.4727273, 0.0, -25.3006594], [0.0, 0.0, 1.0, -23.0], [-0.4727273, 0.8812088, 0.0, 49.716988], [0.0, 0.0, 0.0, 1.0]], [[-0.8762712, -0.4818182, 0.0, -25.3296606], [0.0, 0.0, 1.0, -23.0], [-0.4818182, 0.8762712, 0.0, 49.8895992], [0.0, 0.0, 0.0, 1.0]], [[-0.8712108, -0.4909091, 0.0, -25.3606271], [0.0, 0.0, 1.0, -23.0], [-0.4909091, 0.8712108, 0.0, 50.062886], [0.0, 0.0, 0.0, 1.0]], [[-0.8660254, -0.5, 0.0, -25.3935935], [0.0, 0.0, 1.0, -23.0], [-0.5, 0.8660254, 0.0, 50.2368603], [0.0, 0.0, 0.0, 1.0]], [[-0.8607128, -0.5090909, 0.0, -25.4285959], [0.0, 0.0, 1.0, -23.0], [-0.5090909, 0.8607128, 0.0, 50.4115344], [0.0, 0.0, 0.0, 1.0]], [[-0.8552705, -0.5181818, 0.0, -25.4656722], [0.0, 0.0, 1.0, -23.0], [-0.5181818, 0.8552705, 0.0, 50.5869214], [0.0, 0.0, 0.0, 1.0]], [[-0.8496961, -0.5272727, 0.0, -25.5048623], [0.0, 0.0, 1.0, -23.0], [-0.5272727, 0.8496961, 0.0, 50.7630351], [0.0, 0.0, 0.0, 1.0]], [[-0.843987, -0.5363636, 0.0, -25.5462081], [0.0, 0.0, 1.0, -23.0], [-0.5363636, 0.843987, 0.0, 50.9398897], [0.0, 0.0, 0.0, 1.0]], [[-0.8381404, -0.5454545, 0.0, -25.5897535], [0.0, 0.0, 1.0, -23.0], [-0.5454545, 0.8381404, 0.0, 51.1175005], [0.0, 0.0, 0.0, 1.0]], [[-0.8321534, -0.5545455, 0.0, -25.635545], [0.0, 0.0, 1.0, -23.0], [-0.5545455, 0.8321534, 0.0, 51.2958834], [0.0, 0.0, 0.0, 1.0]], [[-0.826023, -0.5636364, 0.0, -25.6836315], [0.0, 0.0, 1.0, -23.0], [-0.5636364, 0.826023, 0.0, 51.4750551], [0.0, 0.0, 0.0, 1.0]], [[-0.819746, -0.5727273, 0.0, -25.7340643], [0.0, 0.0, 1.0, -23.0], [-0.5727273, 0.819746, 0.0, 51.6550335], [0.0, 0.0, 0.0, 1.0]], [[-0.8133189, -0.5818182, 0.0, -25.7868979], [0.0, 0.0, 1.0, -23.0], [-0.5818182, 0.8133189, 0.0, 51.8358371], [0.0, 0.0, 0.0, 1.0]], [[-0.8067382, -0.5909091, 0.0, -25.8421896], [0.0, 0.0, 1.0, -23.0], [-0.5909091, 0.8067382, 0.0, 52.0174856], [0.0, 0.0, 0.0, 1.0]], [[-0.8, -0.6, 0.0, -25.9], [0.0, 0.0, 1.0, -23.0], [-0.6, 0.8, 0.0, 52.2], [0.0, 0.0, 0.0, 1.0]], [[-0.7931004, -0.6090909, 0.0, -25.9603934], [0.0, 0.0, 1.0, -23.0], [-0.6090909, 0.7931004, 0.0, 52.3834023], [0.0, 0.0, 0.0, 1.0]], [[-0.7860351, -0.6181818, 0.0, -26.0234378], [0.0, 0.0, 1.0, -23.0], [-0.6181818, 0.7860351, 0.0, 52.5677158], [0.0, 0.0, 0.0, 1.0]], [[-0.7787997, -0.6272727, 0.0, -26.0892053], [0.0, 0.0, 1.0, -23.0], [-0.6272727, 0.7787997, 0.0, 52.7529655], [0.0, 0.0, 0.0, 1.0]], [[-0.7713892, -0.6363636, 0.0, -26.1577725], [0.0, 0.0, 1.0, -23.0], [-0.6363636, 0.7713892, 0.0, 52.9391775], [0.0, 0.0, 0.0, 1.0]], [[-0.7637987, -0.6454545, 0.0, -26.2292211], [0.0, 0.0, 1.0, -23.0], [-0.6454545, 0.7637987, 0.0, 53.12638], [0.0, 0.0, 0.0, 1.0]], [[-0.7560227, -0.6545455, 0.0, -26.3036376], [0.0, 0.0, 1.0, -23.0], [-0.6545455, 0.7560227, 0.0, 53.3146027], [0.0, 0.0, 0.0, 1.0]], [[-0.7480553, -0.6636364, 0.0, -26.3811147], [0.0, 0.0, 1.0, -23.0], [-0.6636364, 0.7480553, 0.0, 53.5038775], [0.0, 0.0, 0.0, 1.0]], [[-0.7398905, -0.6727273, 0.0, -26.4617513], [0.0, 0.0, 1.0, -23.0], [-0.6727273, 0.7398905, 0.0, 53.6942384], [0.0, 0.0, 0.0, 1.0]], [[-0.7315217, -0.6818182, 0.0, -26.5456531], [0.0, 0.0, 1.0, -23.0], [-0.6818182, 0.7315217, 0.0, 53.8857217], [0.0, 0.0, 0.0, 1.0]], [[-0.7229416, -0.6909091, 0.0, -26.6329336], [0.0, 0.0, 1.0, -23.0], [-0.6909091, 0.7229416, 0.0, 54.0783664], [0.0, 0.0, 0.0, 1.0]], [[-0.7141428, -0.7, 0.0, -26.7237145], [0.0, 0.0, 1.0, -23.0], [-0.7, 0.7141428, 0.0, 54.2722144], [0.0, 0.0, 0.0, 1.0]], [[-0.7051171, -0.7090909, 0.0, -26.8181269], [0.0, 0.0, 1.0, -23.0], [-0.7090909, 0.7051171, 0.0, 54.4673107], [0.0, 0.0, 0.0, 1.0]], [[-0.6958555, -0.7181818, 0.0, -26.916312], [0.0, 0.0, 1.0, -23.0], [-0.7181818, 0.6958555, 0.0, 54.6637038], [0.0, 0.0, 0.0, 1.0]], [[-0.6863486, -0.7272727, 0.0, -27.0184226], [0.0, 0.0, 1.0, -23.0], [-0.7272727, 0.6863486, 0.0, 54.8614464], [0.0, 0.0, 0.0, 1.0]], [[-0.676586, -0.7363636, 0.0, -27.1246242], [0.0, 0.0, 1.0, -23.0], [-0.7363636, 0.676586, 0.0, 55.0605953], [0.0, 0.0, 0.0, 1.0]], [[-0.6665565, -0.7454545, 0.0, -27.2350966], [0.0, 0.0, 1.0, -23.0], [-0.7454545, 0.6665565, 0.0, 55.2612122], [0.0, 0.0, 0.0, 1.0]], [[-0.6562478, -0.7545455, 0.0, -27.3500354], [0.0, 0.0, 1.0, -23.0], [-0.7545455, 0.6562478, 0.0, 55.4633644], [0.0, 0.0, 0.0, 1.0]], [[-0.6456466, -0.7636364, 0.0, -27.4696547], [0.0, 0.0, 1.0, -23.0], [-0.7636364, 0.6456466, 0.0, 55.6671256], [0.0, 0.0, 0.0, 1.0]], [[-0.6347382, -0.7727273, 0.0, -27.5941891], [0.0, 0.0, 1.0, -23.0], [-0.7727273, 0.6347382, 0.0, 55.8725764], [0.0, 0.0, 0.0, 1.0]], [[-0.6235065, -0.7818182, 0.0, -27.7238963], [0.0, 0.0, 1.0, -23.0], [-0.7818182, 0.6235065, 0.0, 56.0798053], [0.0, 0.0, 0.0, 1.0]], [[-0.6119337, -0.7909091, 0.0, -27.8590614], [0.0, 0.0, 1.0, -23.0], [-0.7909091, 0.6119337, 0.0, 56.2889103], [0.0, 0.0, 0.0, 1.0]], [[-0.6, -0.8, 0.0, -28.0], [0.0, 0.0, 1.0, -23.0], [-0.8, 0.6, 0.0, 56.5], [0.0, 0.0, 0.0, 1.0]], [[-0.5876835, -0.8090909, 0.0, -28.1470639], [0.0, 0.0, 1.0, -23.0], [-0.8090909, 0.5876835, 0.0, 56.7131953], [0.0, 0.0, 0.0, 1.0]], [[-0.5749596, -0.8181818, 0.0, -28.3006468], [0.0, 0.0, 1.0, -23.0], [-0.8181818, 0.5749596, 0.0, 56.9286314], [0.0, 0.0, 0.0, 1.0]], [[-0.5299193, -0.8480481, 0.0, -28.8570272], [0.0, 0.0, 1.0, -23.0], [-0.8480481, 0.5299193, 0.0, 57.6542136], [0.0, 0.0, 0.0, 1.0]], [[-0.9979646, -0.0637703, 0.0, -25.6818297], [0.0, 0.0, 1.0, -23.0], [-0.0637703, 0.9979646, 0.0, 42.5315194], [0.0, 0.0, 0.0, 1.0]], [[-0.9974294, -0.0716561, 0.0, -25.647021], [0.0, 0.0, 1.0, -23.0], [-0.0716561, 0.9974294, 0.0, 42.6606361], [0.0, 0.0, 0.0, 1.0]], [[-0.9968319, -0.0795375, 0.0, -25.613234], [0.0, 0.0, 1.0, -23.0], [-0.0795375, 0.9968319, 0.0, 42.7900239], [0.0, 0.0, 0.0, 1.0]], [[-0.9961721, -0.0874138, 0.0, -25.5804706], [0.0, 0.0, 1.0, -23.0], [-0.0874138, 0.9961721, 0.0, 42.9196747], [0.0, 0.0, 0.0, 1.0]], [[-0.9954501, -0.0952847, 0.0, -25.548733], [0.0, 0.0, 1.0, -23.0], [-0.0952847, 0.9954501, 0.0, 43.0495804], [0.0, 0.0, 0.0, 1.0]], [[-0.9946658, -0.1031497, 0.0, -25.5180232], [0.0, 0.0, 1.0, -23.0], [-0.1031497, 0.9946658, 0.0, 43.1797329], [0.0, 0.0, 0.0, 1.0]], [[-0.9938195, -0.1110082, 0.0, -25.488343], [0.0, 0.0, 1.0, -23.0], [-0.1110082, 0.9938195, 0.0, 43.310124], [0.0, 0.0, 0.0, 1.0]], [[-0.992911, -0.1188598, 0.0, -25.4596944], [0.0, 0.0, 1.0, -23.0], [-0.1188598, 0.992911, 0.0, 43.4407457], [0.0, 0.0, 0.0, 1.0]], [[-0.9919406, -0.1267039, 0.0, -25.4320791], [0.0, 0.0, 1.0, -23.0], [-0.1267039, 0.9919406, 0.0, 43.5715897], [0.0, 0.0, 0.0, 1.0]], [[-0.9909081, -0.1345402, 0.0, -25.4054988], [0.0, 0.0, 1.0, -23.0], [-0.1345402, 0.9909081, 0.0, 43.702648], [0.0, 0.0, 0.0, 1.0]], [[-0.9898138, -0.142368, 0.0, -25.3799552], [0.0, 0.0, 1.0, -23.0], [-0.142368, 0.9898138, 0.0, 43.8339122], [0.0, 0.0, 0.0, 1.0]], [[-0.9886576, -0.1501869, 0.0, -25.35545], [0.0, 0.0, 1.0, -23.0], [-0.1501869, 0.9886576, 0.0, 43.9653742], [0.0, 0.0, 0.0, 1.0]], [[-0.9874397, -0.1579965, 0.0, -25.3319845], [0.0, 0.0, 1.0, -23.0], [-0.1579965, 0.9874397, 0.0, 44.0970257], [0.0, 0.0, 0.0, 1.0]], [[-0.98616, -0.1657962, 0.0, -25.3095603], [0.0, 0.0, 1.0, -23.0], [-0.1657962, 0.98616, 0.0, 44.2288587], [0.0, 0.0, 0.0, 1.0]], [[-0.9848188, -0.1735855, 0.0, -25.2881789], [0.0, 0.0, 1.0, -23.0], [-0.1735855, 0.9848188, 0.0, 44.3608647], [0.0, 0.0, 0.0, 1.0]], [[-0.983416, -0.181364, 0.0, -25.2678414], [0.0, 0.0, 1.0, -23.0], [-0.181364, 0.983416, 0.0, 44.4930357], [0.0, 0.0, 0.0, 1.0]], [[-0.9819518, -0.1891311, 0.0, -25.2485493], [0.0, 0.0, 1.0, -23.0], [-0.1891311, 0.9819518, 0.0, 44.6253632], [0.0, 0.0, 0.0, 1.0]], [[-0.9804263, -0.1968865, 0.0, -25.2303037], [0.0, 0.0, 1.0, -23.0], [-0.1968865, 0.9804263, 0.0, 44.7578391], [0.0, 0.0, 0.0, 1.0]], [[-0.9788395, -0.2046295, 0.0, -25.2131057], [0.0, 0.0, 1.0, -23.0], [-0.2046295, 0.9788395, 0.0, 44.8904551], [0.0, 0.0, 0.0, 1.0]], [[-0.9771916, -0.2123598, 0.0, -25.1969564], [0.0, 0.0, 1.0, -23.0], [-0.2123598, 0.9771916, 0.0, 45.0232028], [0.0, 0.0, 0.0, 1.0]], [[-0.9754826, -0.2200768, 0.0, -25.1818569], [0.0, 0.0, 1.0, -23.0], [-0.2200768, 0.9754826, 0.0, 45.1560741], [0.0, 0.0, 0.0, 1.0]], [[-0.9737126, -0.22778, 0.0, -25.167808], [0.0, 0.0, 1.0, -23.0], [-0.22778, 0.9737126, 0.0, 45.2890605], [0.0, 0.0, 0.0, 1.0]], [[-0.9718819, -0.235469, 0.0, -25.1548107], [0.0, 0.0, 1.0, -23.0], [-0.235469, 0.9718819, 0.0, 45.4221539], [0.0, 0.0, 0.0, 1.0]], [[-0.9699904, -0.2431433, 0.0, -25.1428658], [0.0, 0.0, 1.0, -23.0], [-0.2431433, 0.9699904, 0.0, 45.5553458], [0.0, 0.0, 0.0, 1.0]], [[-0.9680383, -0.2508024, 0.0, -25.1319739], [0.0, 0.0, 1.0, -23.0], [-0.2508024, 0.9680383, 0.0, 45.6886279], [0.0, 0.0, 0.0, 1.0]], [[-0.9660257, -0.2584459, 0.0, -25.1221359], [0.0, 0.0, 1.0, -23.0], [-0.2584459, 0.9660257, 0.0, 45.821992], [0.0, 0.0, 0.0, 1.0]], [[-0.9639528, -0.2660731, 0.0, -25.1133522], [0.0, 0.0, 1.0, -23.0], [-0.2660731, 0.9639528, 0.0, 45.9554297], [0.0, 0.0, 0.0, 1.0]], [[-0.9618197, -0.2736838, 0.0, -25.1056235], [0.0, 0.0, 1.0, -23.0], [-0.2736838, 0.9618197, 0.0, 46.0889326], [0.0, 0.0, 0.0, 1.0]], [[-0.9596265, -0.2812774, 0.0, -25.0989503], [0.0, 0.0, 1.0, -23.0], [-0.2812774, 0.9596265, 0.0, 46.2224925], [0.0, 0.0, 0.0, 1.0]], [[-0.9573733, -0.2888534, 0.0, -25.0933329], [0.0, 0.0, 1.0, -23.0], [-0.2888534, 0.9573733, 0.0, 46.3561009], [0.0, 0.0, 0.0, 1.0]], [[-0.9550604, -0.2964113, 0.0, -25.0887716], [0.0, 0.0, 1.0, -23.0], [-0.2964113, 0.9550604, 0.0, 46.4897495], [0.0, 0.0, 0.0, 1.0]], [[-0.9526877, -0.3039508, 0.0, -25.0852669], [0.0, 0.0, 1.0, -23.0], [-0.3039508, 0.9526877, 0.0, 46.6234301], [0.0, 0.0, 0.0, 1.0]], [[-0.9502556, -0.3114712, 0.0, -25.0828189], [0.0, 0.0, 1.0, -23.0], [-0.3114712, 0.9502556, 0.0, 46.7571341], [0.0, 0.0, 0.0, 1.0]], [[-0.9477641, -0.3189722, 0.0, -25.0814277], [0.0, 0.0, 1.0, -23.0], [-0.3189722, 0.9477641, 0.0, 46.8908533], [0.0, 0.0, 0.0, 1.0]], [[-0.9452133, -0.3264533, 0.0, -25.0810935], [0.0, 0.0, 1.0, -23.0], [-0.3264533, 0.9452133, 0.0, 47.0245794], [0.0, 0.0, 0.0, 1.0]], [[-0.9426036, -0.333914, 0.0, -25.0818163], [0.0, 0.0, 1.0, -23.0], [-0.333914, 0.9426036, 0.0, 47.1583039], [0.0, 0.0, 0.0, 1.0]], [[-0.9399349, -0.3413538, 0.0, -25.083596], [0.0, 0.0, 1.0, -23.0], [-0.3413538, 0.9399349, 0.0, 47.2920185], [0.0, 0.0, 0.0, 1.0]], [[-0.9372075, -0.3487723, 0.0, -25.0864325], [0.0, 0.0, 1.0, -23.0], [-0.3487723, 0.9372075, 0.0, 47.4257149], [0.0, 0.0, 0.0, 1.0]], [[-0.9344216, -0.356169, 0.0, -25.0903256], [0.0, 0.0, 1.0, -23.0], [-0.356169, 0.9344216, 0.0, 47.5593846], [0.0, 0.0, 0.0, 1.0]], [[-0.9315773, -0.3635434, 0.0, -25.0952751], [0.0, 0.0, 1.0, -23.0], [-0.3635434, 0.9315773, 0.0, 47.6930195], [0.0, 0.0, 0.0, 1.0]], [[-0.9286748, -0.3708951, 0.0, -25.1012807], [0.0, 0.0, 1.0, -23.0], [-0.3708951, 0.9286748, 0.0, 47.826611], [0.0, 0.0, 0.0, 1.0]], [[-0.9257142, -0.3782237, 0.0, -25.108342], [0.0, 0.0, 1.0, -23.0], [-0.3782237, 0.9257142, 0.0, 47.9601509], [0.0, 0.0, 0.0, 1.0]], [[-0.9226959, -0.3855286, 0.0, -25.1164586], [0.0, 0.0, 1.0, -23.0], [-0.3855286, 0.9226959, 0.0, 48.0936308], [0.0, 0.0, 0.0, 1.0]], [[-0.9196199, -0.3928095, 0.0, -25.1256299], [0.0, 0.0, 1.0, -23.0], [-0.3928095, 0.9196199, 0.0, 48.2270424], [0.0, 0.0, 0.0, 1.0]], [[-0.9164864, -0.4000658, 0.0, -25.1358554], [0.0, 0.0, 1.0, -23.0], [-0.4000658, 0.9164864, 0.0, 48.3603774], [0.0, 0.0, 0.0, 1.0]], [[-0.9132957, -0.4072971, 0.0, -25.1471344], [0.0, 0.0, 1.0, -23.0], [-0.4072971, 0.9132957, 0.0, 48.4936273], [0.0, 0.0, 0.0, 1.0]], [[-0.910048, -0.414503, 0.0, -25.1594663], [0.0, 0.0, 1.0, -23.0], [-0.414503, 0.910048, 0.0, 48.6267839], [0.0, 0.0, 0.0, 1.0]], [[-0.9067433, -0.421683, 0.0, -25.1728503], [0.0, 0.0, 1.0, -23.0], [-0.421683, 0.9067433, 0.0, 48.7598389], [0.0, 0.0, 0.0, 1.0]], [[-0.9033821, -0.4288366, 0.0, -25.1872855], [0.0, 0.0, 1.0, -23.0], [-0.4288366, 0.9033821, 0.0, 48.892784], [0.0, 0.0, 0.0, 1.0]], [[-0.8999644, -0.4359634, 0.0, -25.202771], [0.0, 0.0, 1.0, -23.0], [-0.4359634, 0.8999644, 0.0, 49.0256108], [0.0, 0.0, 0.0, 1.0]], [[-0.8964905, -0.443063, 0.0, -25.2193059], [0.0, 0.0, 1.0, -23.0], [-0.443063, 0.8964905, 0.0, 49.1583111], [0.0, 0.0, 0.0, 1.0]], [[-0.8929605, -0.450135, 0.0, -25.2368892], [0.0, 0.0, 1.0, -23.0], [-0.450135, 0.8929605, 0.0, 49.2908765], [0.0, 0.0, 0.0, 1.0]], [[-0.8893748, -0.4571788, 0.0, -25.2555196], [0.0, 0.0, 1.0, -23.0], [-0.4571788, 0.8893748, 0.0, 49.4232989], [0.0, 0.0, 0.0, 1.0]], [[-0.8857335, -0.464194, 0.0, -25.2751962], [0.0, 0.0, 1.0, -23.0], [-0.464194, 0.8857335, 0.0, 49.5555698], [0.0, 0.0, 0.0, 1.0]], [[-0.8820369, -0.4711803, 0.0, -25.2959176], [0.0, 0.0, 1.0, -23.0], [-0.4711803, 0.8820369, 0.0, 49.6876811], [0.0, 0.0, 0.0, 1.0]], [[-0.8782852, -0.4781371, 0.0, -25.3176825], [0.0, 0.0, 1.0, -23.0], [-0.4781371, 0.8782852, 0.0, 49.8196245], [0.0, 0.0, 0.0, 1.0]], [[-0.8744786, -0.485064, 0.0, -25.3404896], [0.0, 0.0, 1.0, -23.0], [-0.485064, 0.8744786, 0.0, 49.9513917], [0.0, 0.0, 0.0, 1.0]], [[-0.8706174, -0.4919607, 0.0, -25.3643375], [0.0, 0.0, 1.0, -23.0], [-0.4919607, 0.8706174, 0.0, 50.0829745], [0.0, 0.0, 0.0, 1.0]], [[-0.8667018, -0.4988266, 0.0, -25.3892246], [0.0, 0.0, 1.0, -23.0], [-0.4988266, 0.8667018, 0.0, 50.2143648], [0.0, 0.0, 0.0, 1.0]], [[-0.8627321, -0.5056613, 0.0, -25.4151495], [0.0, 0.0, 1.0, -23.0], [-0.5056613, 0.8627321, 0.0, 50.3455542], [0.0, 0.0, 0.0, 1.0]], [[-0.8587084, -0.5124644, 0.0, -25.4421104], [0.0, 0.0, 1.0, -23.0], [-0.5124644, 0.8587084, 0.0, 50.4765346], [0.0, 0.0, 0.0, 1.0]], [[-0.8546312, -0.5192356, 0.0, -25.4701058], [0.0, 0.0, 1.0, -23.0], [-0.5192356, 0.8546312, 0.0, 50.6072979], [0.0, 0.0, 0.0, 1.0]], [[-0.8505005, -0.5259743, 0.0, -25.4991338], [0.0, 0.0, 1.0, -23.0], [-0.5259743, 0.8505005, 0.0, 50.7378357], [0.0, 0.0, 0.0, 1.0]], [[-0.8463167, -0.5326801, 0.0, -25.5291927], [0.0, 0.0, 1.0, -23.0], [-0.5326801, 0.8463167, 0.0, 50.8681401], [0.0, 0.0, 0.0, 1.0]], [[-0.84208, -0.5393527, 0.0, -25.5602806], [0.0, 0.0, 1.0, -23.0], [-0.5393527, 0.84208, 0.0, 50.9982028], [0.0, 0.0, 0.0, 1.0]], [[-0.8377907, -0.5459915, 0.0, -25.5923955], [0.0, 0.0, 1.0, -23.0], [-0.5459915, 0.8377907, 0.0, 51.1280158], [0.0, 0.0, 0.0, 1.0]], [[-0.8334491, -0.5525963, 0.0, -25.6255354], [0.0, 0.0, 1.0, -23.0], [-0.5525963, 0.8334491, 0.0, 51.2575708], [0.0, 0.0, 0.0, 1.0]], [[-0.8290554, -0.5591665, 0.0, -25.6596983], [0.0, 0.0, 1.0, -23.0], [-0.5591665, 0.8290554, 0.0, 51.3868599], [0.0, 0.0, 0.0, 1.0]], [[-0.8246099, -0.5657018, 0.0, -25.694882], [0.0, 0.0, 1.0, -23.0], [-0.5657018, 0.8246099, 0.0, 51.5158749], [0.0, 0.0, 0.0, 1.0]], [[-0.8201129, -0.5722018, 0.0, -25.7310843], [0.0, 0.0, 1.0, -23.0], [-0.5722018, 0.8201129, 0.0, 51.6446078], [0.0, 0.0, 0.0, 1.0]], [[-0.8155646, -0.578666, 0.0, -25.768303], [0.0, 0.0, 1.0, -23.0], [-0.578666, 0.8155646, 0.0, 51.7730505], [0.0, 0.0, 0.0, 1.0]], [[-0.8109654, -0.5850941, 0.0, -25.8065357], [0.0, 0.0, 1.0, -23.0], [-0.5850941, 0.8109654, 0.0, 51.9011951], [0.0, 0.0, 0.0, 1.0]], [[-0.8063156, -0.5914856, 0.0, -25.84578], [0.0, 0.0, 1.0, -23.0], [-0.5914856, 0.8063156, 0.0, 52.0290334], [0.0, 0.0, 0.0, 1.0]], [[-0.8016154, -0.5978401, 0.0, -25.8860336], [0.0, 0.0, 1.0, -23.0], [-0.5978401, 0.8016154, 0.0, 52.1565576], [0.0, 0.0, 0.0, 1.0]], [[-0.7968651, -0.6041573, 0.0, -25.9272938], [0.0, 0.0, 1.0, -23.0], [-0.6041573, 0.7968651, 0.0, 52.2837597], [0.0, 0.0, 0.0, 1.0]], [[-0.792065, -0.6104368, 0.0, -25.9695582], [0.0, 0.0, 1.0, -23.0], [-0.6104368, 0.792065, 0.0, 52.4106316], [0.0, 0.0, 0.0, 1.0]], [[-0.7872154, -0.6166781, 0.0, -26.012824], [0.0, 0.0, 1.0, -23.0], [-0.6166781, 0.7872154, 0.0, 52.5371656], [0.0, 0.0, 0.0, 1.0]], [[-0.7823166, -0.6228809, 0.0, -26.0570885], [0.0, 0.0, 1.0, -23.0], [-0.6228809, 0.7823166, 0.0, 52.6633536], [0.0, 0.0, 0.0, 1.0]], [[-0.777369, -0.6290448, 0.0, -26.1023491], [0.0, 0.0, 1.0, -23.0], [-0.6290448, 0.777369, 0.0, 52.7891878], [0.0, 0.0, 0.0, 1.0]], [[-0.7723728, -0.6351694, 0.0, -26.1486028], [0.0, 0.0, 1.0, -23.0], [-0.6351694, 0.7723728, 0.0, 52.9146603], [0.0, 0.0, 0.0, 1.0]], [[-0.7673284, -0.6412543, 0.0, -26.1958468], [0.0, 0.0, 1.0, -23.0], [-0.6412543, 0.7673284, 0.0, 53.0397634], [0.0, 0.0, 0.0, 1.0]], [[-0.762236, -0.6472992, 0.0, -26.2440781], [0.0, 0.0, 1.0, -23.0], [-0.6472992, 0.762236, 0.0, 53.1644891], [0.0, 0.0, 0.0, 1.0]], [[-0.757096, -0.6533036, 0.0, -26.2932938], [0.0, 0.0, 1.0, -23.0], [-0.6533036, 0.757096, 0.0, 53.2888297], [0.0, 0.0, 0.0, 1.0]], [[-0.7519087, -0.6592672, 0.0, -26.3434906], [0.0, 0.0, 1.0, -23.0], [-0.6592672, 0.7519087, 0.0, 53.4127774], [0.0, 0.0, 0.0, 1.0]], [[-0.7466745, -0.6651896, 0.0, -26.3946656], [0.0, 0.0, 1.0, -23.0], [-0.6651896, 0.7466745, 0.0, 53.5363245], [0.0, 0.0, 0.0, 1.0]], [[-0.7413936, -0.6710705, 0.0, -26.4468155], [0.0, 0.0, 1.0, -23.0], [-0.6710705, 0.7413936, 0.0, 53.6594633], [0.0, 0.0, 0.0, 1.0]], [[-0.7360663, -0.6769094, 0.0, -26.499937], [0.0, 0.0, 1.0, -23.0], [-0.6769094, 0.7360663, 0.0, 53.782186], [0.0, 0.0, 0.0, 1.0]], [[-0.7306931, -0.6827061, 0.0, -26.5540269], [0.0, 0.0, 1.0, -23.0], [-0.6827061, 0.7306931, 0.0, 53.9044851], [0.0, 0.0, 0.0, 1.0]], [[-0.7252742, -0.6884601, 0.0, -26.6090817], [0.0, 0.0, 1.0, -23.0], [-0.6884601, 0.7252742, 0.0, 54.0263527], [0.0, 0.0, 0.0, 1.0]], [[-0.7198101, -0.6941711, 0.0, -26.665098], [0.0, 0.0, 1.0, -23.0], [-0.6941711, 0.7198101, 0.0, 54.1477815], [0.0, 0.0, 0.0, 1.0]], [[-0.7143009, -0.6998387, 0.0, -26.7220723], [0.0, 0.0, 1.0, -23.0], [-0.6998387, 0.7143009, 0.0, 54.2687637], [0.0, 0.0, 0.0, 1.0]], [[-0.7087472, -0.7054626, 0.0, -26.7800011], [0.0, 0.0, 1.0, -23.0], [-0.7054626, 0.7087472, 0.0, 54.3892918], [0.0, 0.0, 0.0, 1.0]], [[-0.7031491, -0.7110424, 0.0, -26.8388807], [0.0, 0.0, 1.0, -23.0], [-0.7110424, 0.7031491, 0.0, 54.5093583], [0.0, 0.0, 0.0, 1.0]], [[-0.6975072, -0.7165778, 0.0, -26.8987075], [0.0, 0.0, 1.0, -23.0], [-0.7165778, 0.6975072, 0.0, 54.6289556], [0.0, 0.0, 0.0, 1.0]], [[-0.6918216, -0.7220685, 0.0, -26.9594776], [0.0, 0.0, 1.0, -23.0], [-0.7220685, 0.6918216, 0.0, 54.7480763], [0.0, 0.0, 0.0, 1.0]], [[-0.6860929, -0.727514, 0.0, -27.0211874], [0.0, 0.0, 1.0, -23.0], [-0.727514, 0.6860929, 0.0, 54.866713], [0.0, 0.0, 0.0, 1.0]], [[-0.6803212, -0.7329141, 0.0, -27.083833], [0.0, 0.0, 1.0, -23.0], [-0.7329141, 0.6803212, 0.0, 54.9848583], [0.0, 0.0, 0.0, 1.0]], [[-0.6745071, -0.7382684, 0.0, -27.1474104], [0.0, 0.0, 1.0, -23.0], [-0.7382684, 0.6745071, 0.0, 55.1025047], [0.0, 0.0, 0.0, 1.0]], [[-0.6686508, -0.7435765, 0.0, -27.2119157], [0.0, 0.0, 1.0, -23.0], [-0.7435765, 0.6686508, 0.0, 55.2196449], [0.0, 0.0, 0.0, 1.0]], [[-0.6627528, -0.7488383, 0.0, -27.2773448], [0.0, 0.0, 1.0, -23.0], [-0.7488383, 0.6627528, 0.0, 55.3362717], [0.0, 0.0, 0.0, 1.0]], [[-0.6568134, -0.7540532, 0.0, -27.3436937], [0.0, 0.0, 1.0, -23.0], [-0.7540532, 0.6568134, 0.0, 55.4523776], [0.0, 0.0, 0.0, 1.0]], [[-0.6508329, -0.759221, 0.0, -27.4109583], [0.0, 0.0, 1.0, -23.0], [-0.759221, 0.6508329, 0.0, 55.5679555], [0.0, 0.0, 0.0, 1.0]], [[-0.6448117, -0.7643414, 0.0, -27.4791342], [0.0, 0.0, 1.0, -23.0], [-0.7643414, 0.6448117, 0.0, 55.6829981], [0.0, 0.0, 0.0, 1.0]], [[-0.6387503, -0.7694141, 0.0, -27.5482173], [0.0, 0.0, 1.0, -23.0], [-0.7694141, 0.6387503, 0.0, 55.7974983], [0.0, 0.0, 0.0, 1.0]], [[-0.632649, -0.7744387, 0.0, -27.6182032], [0.0, 0.0, 1.0, -23.0], [-0.7744387, 0.632649, 0.0, 55.9114489], [0.0, 0.0, 0.0, 1.0]], [[-0.6265082, -0.7794149, 0.0, -27.6890876], [0.0, 0.0, 1.0, -23.0], [-0.7794149, 0.6265082, 0.0, 56.0248428], [0.0, 0.0, 0.0, 1.0]], [[-0.6203282, -0.7843424, 0.0, -27.760866], [0.0, 0.0, 1.0, -23.0], [-0.7843424, 0.6203282, 0.0, 56.1376728], [0.0, 0.0, 0.0, 1.0]], [[-0.6141094, -0.7892209, 0.0, -27.833534], [0.0, 0.0, 1.0, -23.0], [-0.7892209, 0.6141094, 0.0, 56.249932], [0.0, 0.0, 0.0, 1.0]], [[-0.6078523, -0.7940501, 0.0, -27.907087], [0.0, 0.0, 1.0, -23.0], [-0.7940501, 0.6078523, 0.0, 56.3616133], [0.0, 0.0, 0.0, 1.0]], [[-0.6015573, -0.7988297, 0.0, -27.9815205], [0.0, 0.0, 1.0, -23.0], [-0.7988297, 0.6015573, 0.0, 56.4727098], [0.0, 0.0, 0.0, 1.0]], [[-0.5952246, -0.8035594, 0.0, -28.0568297], [0.0, 0.0, 1.0, -23.0], [-0.8035594, 0.5952246, 0.0, 56.5832146], [0.0, 0.0, 0.0, 1.0]], [[-0.5888548, -0.8082389, 0.0, -28.1330099], [0.0, 0.0, 1.0, -23.0], [-0.8082389, 0.5888548, 0.0, 56.6931206], [0.0, 0.0, 0.0, 1.0]], [[-0.5824481, -0.8128679, 0.0, -28.2100565], [0.0, 0.0, 1.0, -23.0], [-0.8128679, 0.5824481, 0.0, 56.802421], [0.0, 0.0, 0.0, 1.0]], [[-0.5760051, -0.8174461, 0.0, -28.2879646], [0.0, 0.0, 1.0, -23.0], [-0.8174461, 0.5760051, 0.0, 56.9111091], [0.0, 0.0, 0.0, 1.0]], [[-0.5695261, -0.8219732, 0.0, -28.3667292], [0.0, 0.0, 1.0, -23.0], [-0.8219732, 0.5695261, 0.0, 57.019178], [0.0, 0.0, 0.0, 1.0]], [[-0.5630115, -0.826449, 0.0, -28.4463456], [0.0, 0.0, 1.0, -23.0], [-0.826449, 0.5630115, 0.0, 57.126621], [0.0, 0.0, 0.0, 1.0]], [[-0.5564618, -0.8308732, 0.0, -28.5268088], [0.0, 0.0, 1.0, -23.0], [-0.8308732, 0.5564618, 0.0, 57.2334314], [0.0, 0.0, 0.0, 1.0]], [[-0.5498773, -0.8352455, 0.0, -28.6081136], [0.0, 0.0, 1.0, -23.0], [-0.8352455, 0.5498773, 0.0, 57.3396024], [0.0, 0.0, 0.0, 1.0]], [[-0.5432584, -0.8395655, 0.0, -28.690255], [0.0, 0.0, 1.0, -23.0], [-0.8395655, 0.5432584, 0.0, 57.4451275], [0.0, 0.0, 0.0, 1.0]], [[-0.5366056, -0.8438332, 0.0, -28.773228], [0.0, 0.0, 1.0, -23.0], [-0.8438332, 0.5366056, 0.0, 57.5500001], [0.0, 0.0, 0.0, 1.0]], [[-0.5299193, -0.8480481, 0.0, -28.8570272], [0.0, 0.0, 1.0, -23.0], [-0.8480481, 0.5299193, 0.0, 57.6542136], [0.0, 0.0, 0.0, 1.0]]])[n]) use_front();
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-43, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -104.8], [0.0, -1.0, 0.0, -10.5], [1.0, 0.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-83, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -112.85], [1.0, 0.0, 0.0, -10.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=12,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([-48, 0, -48]*separation) multmatrix([[0.0, 0.0, 1.0, -92.55], [1.0, 0.0, 0.0, -19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -71.75], [1.0, 0.0, 0.0, -19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -52.5], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -37.5], [0.0, 0.0, -1.0, -24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -17.9], [0.0, 1.0, 0.0, 22.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, -20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, -1.0, -17.9], [0.0, 1.0, 0.0, 37.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") color("#00B1B7") translate([0, 45, 0]*separation) multmatrix([[-1.0, 0.0, 0.0, -50.25], [0.0, 0.0, -1.0, 37.0], [0.0, -1.0, 0.0, 29.75], [0.0, 0.0, 0.0, 1.0]]) use_far();
if(select=="all" || select=="arms") color("#00B1B7") translate([0, 24, 8]*separation) multmatrix(([[[0.9979646, -0.0637703, 0.0, -25.6818297], [0.0, 0.0, -1.0, 23.0], [0.0637703, 0.9979646, 0.0, 42.5315194], [0.0, 0.0, 0.0, 1.0]], [[0.9970757, -0.0764207, 0.0, -25.6264757], [0.0, 0.0, -1.0, 23.0], [0.0764207, 0.9970757, 0.0, 42.7388143], [0.0, 0.0, 0.0, 1.0]], [[0.99602, -0.0891302, 0.0, -25.5734642], [0.0, 0.0, -1.0, 23.0], [0.0891302, 0.99602, 0.0, 42.947973], [0.0, 0.0, 0.0, 1.0]], [[0.9947951, -0.1018958, 0.0, -25.522852], [0.0, 0.0, -1.0, 23.0], [0.1018958, 0.9947951, 0.0, 43.1589592], [0.0, 0.0, 0.0, 1.0]], [[0.9933985, -0.1147141, 0.0, -25.4746955], [0.0, 0.0, -1.0, 23.0], [0.1147141, 0.9933985, 0.0, 43.3717343], [0.0, 0.0, 0.0, 1.0]], [[0.991828, -0.127582, 0.0, -25.4290507], [0.0, 0.0, -1.0, 23.0], [0.127582, 0.991828, 0.0, 43.5862572], [0.0, 0.0, 0.0, 1.0]], [[0.9900813, -0.1404957, 0.0, -25.3859729], [0.0, 0.0, -1.0, 23.0], [0.1404957, 0.9900813, 0.0, 43.8024847], [0.0, 0.0, 0.0, 1.0]], [[0.9881561, -0.1534519, 0.0, -25.3455168], [0.0, 0.0, -1.0, 23.0], [0.1534519, 0.9881561, 0.0, 44.020371], [0.0, 0.0, 0.0, 1.0]], [[0.9860505, -0.1664466, 0.0, -25.3077361], [0.0, 0.0, -1.0, 23.0], [0.1664466, 0.9860505, 0.0, 44.2398683], [0.0, 0.0, 0.0, 1.0]], [[0.9837623, -0.1794762, 0.0, -25.2726839], [0.0, 0.0, -1.0, 23.0], [0.1794762, 0.9837623, 0.0, 44.4609261], [0.0, 0.0, 0.0, 1.0]], [[0.9812898, -0.1925366, 0.0, -25.240412], [0.0, 0.0, -1.0, 23.0], [0.1925366, 0.9812898, 0.0, 44.6834919], [0.0, 0.0, 0.0, 1.0]], [[0.9786311, -0.2056239, 0.0, -25.2109712], [0.0, 0.0, -1.0, 23.0], [0.2056239, 0.9786311, 0.0, 44.9075107], [0.0, 0.0, 0.0, 1.0]], [[0.9757846, -0.2187338, 0.0, -25.184411], [0.0, 0.0, -1.0, 23.0], [0.2187338, 0.9757846, 0.0, 45.1329256], [0.0, 0.0, 0.0, 1.0]], [[0.9727487, -0.2318622, 0.0, -25.1607797], [0.0, 0.0, -1.0, 23.0], [0.2318622, 0.9727487, 0.0, 45.3596771], [0.0, 0.0, 0.0, 1.0]], [[0.9695219, -0.2450046, 0.0, -25.140124], [0.0, 0.0, -1.0, 23.0], [0.2450046, 0.9695219, 0.0, 45.5877037], [0.0, 0.0, 0.0, 1.0]], [[0.966103, -0.2581568, 0.0, -25.1224891], [0.0, 0.0, -1.0, 23.0], [0.2581568, 0.966103, 0.0, 45.816942], [0.0, 0.0, 0.0, 1.0]], [[0.9624909, -0.2713141, 0.0, -25.1079186], [0.0, 0.0, -1.0, 23.0], [0.2713141, 0.9624909, 0.0, 46.0473263], [0.0, 0.0, 0.0, 1.0]], [[0.9586843, -0.284472, 0.0, -25.0964544], [0.0, 0.0, -1.0, 23.0], [0.284472, 0.9586843, 0.0, 46.2787889], [0.0, 0.0, 0.0, 1.0]], [[0.9546826, -0.2976259, 0.0, -25.0881363], [0.0, 0.0, -1.0, 23.0], [0.2976259, 0.9546826, 0.0, 46.5112603], [0.0, 0.0, 0.0, 1.0]], [[0.9504848, -0.310771, 0.0, -25.0830025], [0.0, 0.0, -1.0, 23.0], [0.310771, 0.9504848, 0.0, 46.744669], [0.0, 0.0, 0.0, 1.0]], [[0.9460905, -0.3239025, 0.0, -25.0810888], [0.0, 0.0, -1.0, 23.0], [0.3239025, 0.9460905, 0.0, 46.9789418], [0.0, 0.0, 0.0, 1.0]], [[0.9414991, -0.3370155, 0.0, -25.0824292], [0.0, 0.0, -1.0, 23.0], [0.3370155, 0.9414991, 0.0, 47.2140037], [0.0, 0.0, 0.0, 1.0]], [[0.9367103, -0.3501053, 0.0, -25.0870553], [0.0, 0.0, -1.0, 23.0], [0.3501053, 0.9367103, 0.0, 47.4497781], [0.0, 0.0, 0.0, 1.0]], [[0.9317241, -0.3631669, 0.0, -25.0949964], [0.0, 0.0, -1.0, 23.0], [0.3631669, 0.9317241, 0.0, 47.686187], [0.0, 0.0, 0.0, 1.0]], [[0.9265404, -0.3761952, 0.0, -25.1062795], [0.0, 0.0, -1.0, 23.0], [0.3761952, 0.9265404, 0.0, 47.9231506], [0.0, 0.0, 0.0, 1.0]], [[0.9211595, -0.3891853, 0.0, -25.1209291], [0.0, 0.0, -1.0, 23.0], [0.3891853, 0.9211595, 0.0, 48.160588], [0.0, 0.0, 0.0, 1.0]], [[0.9155816, -0.4021322, 0.0, -25.1389671], [0.0, 0.0, -1.0, 23.0], [0.4021322, 0.9155816, 0.0, 48.3984171], [0.0, 0.0, 0.0, 1.0]], [[0.9098073, -0.4150309, 0.0, -25.160413], [0.0, 0.0, -1.0, 23.0], [0.4150309, 0.9098073, 0.0, 48.6365543], [0.0, 0.0, 0.0, 1.0]], [[0.9038373, -0.4278763, 0.0, -25.1852835], [0.0, 0.0, -1.0, 23.0], [0.4278763, 0.9038373, 0.0, 48.8749153], [0.0, 0.0, 0.0, 1.0]], [[0.8976725, -0.4406633, 0.0, -25.2135925], [0.0, 0.0, -1.0, 23.0], [0.4406633, 0.8976725, 0.0, 49.1134147], [0.0, 0.0, 0.0, 1.0]], [[0.8913138, -0.453387, 0.0, -25.2453513], [0.0, 0.0, -1.0, 23.0], [0.453387, 0.8913138, 0.0, 49.3519664], [0.0, 0.0, 0.0, 1.0]], [[0.8847624, -0.4660423, 0.0, -25.2805683], [0.0, 0.0, -1.0, 23.0], [0.4660423, 0.8847624, 0.0, 49.5904833], [0.0, 0.0, 0.0, 1.0]], [[0.8780199, -0.4786242, 0.0, -25.3192492], [0.0, 0.0, -1.0, 23.0], [0.4786242, 0.8780199, 0.0, 49.8288782], [0.0, 0.0, 0.0, 1.0]], [[0.8710875, -0.4911278, 0.0, -25.3613965], [0.0, 0.0, -1.0, 23.0], [0.4911278, 0.8710875, 0.0, 50.0670628], [0.0, 0.0, 0.0, 1.0]], [[0.8639672, -0.5035481, 0.0, -25.4070102], [0.0, 0.0, -1.0, 23.0], [0.5035481, 0.8639672, 0.0, 50.3049492], [0.0, 0.0, 0.0, 1.0]], [[0.8566608, -0.5158802, 0.0, -25.456087], [0.0, 0.0, -1.0, 23.0], [0.5158802, 0.8566608, 0.0, 50.5424486], [0.0, 0.0, 0.0, 1.0]], [[0.8491702, -0.5281193, 0.0, -25.5086208], [0.0, 0.0, -1.0, 23.0], [0.5281193, 0.8491702, 0.0, 50.7794725], [0.0, 0.0, 0.0, 1.0]], [[0.8414977, -0.5402606, 0.0, -25.5646026], [0.0, 0.0, -1.0, 23.0], [0.5402606, 0.8414977, 0.0, 51.0159324], [0.0, 0.0, 0.0, 1.0]], [[0.8336458, -0.5522995, 0.0, -25.6240204], [0.0, 0.0, -1.0, 23.0], [0.5522995, 0.8336458, 0.0, 51.2517399], [0.0, 0.0, 0.0, 1.0]], [[0.8256168, -0.5642312, 0.0, -25.6868592], [0.0, 0.0, -1.0, 23.0], [0.5642312, 0.8256168, 0.0, 51.486807], [0.0, 0.0, 0.0, 1.0]], [[0.8174136, -0.5760513, 0.0, -25.7531011], [0.0, 0.0, -1.0, 23.0], [0.5760513, 0.8174136, 0.0, 51.7210459], [0.0, 0.0, 0.0, 1.0]], [[0.8090388, -0.5877552, 0.0, -25.8227251], [0.0, 0.0, -1.0, 23.0], [0.5877552, 0.8090388, 0.0, 51.9543696], [0.0, 0.0, 0.0, 1.0]], [[0.8004956, -0.5993386, 0.0, -25.8957077], [0.0, 0.0, -1.0, 23.0], [0.5993386, 0.8004956, 0.0, 52.1866916], [0.0, 0.0, 0.0, 1.0]], [[0.7917871, -0.6107972, 0.0, -25.9720222], [0.0, 0.0, -1.0, 23.0], [0.6107972, 0.7917871, 0.0, 52.4179264], [0.0, 0.0, 0.0, 1.0]], [[0.7829165, -0.6221269, 0.0, -26.051639], [0.0, 0.0, -1.0, 23.0], [0.6221269, 0.7829165, 0.0, 52.6479892], [0.0, 0.0, 0.0, 1.0]], [[0.7738872, -0.6333235, 0.0, -26.134526], [0.0, 0.0, -1.0, 23.0], [0.6333235, 0.7738872, 0.0, 52.8767963], [0.0, 0.0, 0.0, 1.0]], [[0.7647028, -0.6443832, 0.0, -26.2206482], [0.0, 0.0, -1.0, 23.0], [0.6443832, 0.7647028, 0.0, 53.1042654], [0.0, 0.0, 0.0, 1.0]], [[0.7553669, -0.6553021, 0.0, -26.3099678], [0.0, 0.0, -1.0, 23.0], [0.6553021, 0.7553669, 0.0, 53.3303151], [0.0, 0.0, 0.0, 1.0]], [[0.7458834, -0.6660765, 0.0, -26.4024446], [0.0, 0.0, -1.0, 23.0], [0.6660765, 0.7458834, 0.0, 53.5548657], [0.0, 0.0, 0.0, 1.0]], [[0.7362561, -0.676703, 0.0, -26.4980356], [0.0, 0.0, -1.0, 23.0], [0.676703, 0.7362561, 0.0, 53.7778388], [0.0, 0.0, 0.0, 1.0]], [[0.7265179, -0.6871476, 0.0, -26.5964023], [0.0, 0.0, -1.0, 23.0], [0.6871476, 0.7265179, 0.0, 53.9985125], [0.0, 0.0, 0.0, 1.0]], [[0.7167003, -0.6973813, 0.0, -26.6971983], [0.0, 0.0, -1.0, 23.0], [0.6973813, 0.7167003, 0.0, 54.2162498], [0.0, 0.0, 0.0, 1.0]], [[0.7068063, -0.7074071, 0.0, -26.8003596], [0.0, 0.0, -1.0, 23.0], [0.7074071, 0.7068063, 0.0, 54.4310788], [0.0, 0.0, 0.0, 1.0]], [[0.6968391, -0.7172274, 0.0, -26.9058228], [0.0, 0.0, -1.0, 23.0], [0.7172274, 0.6968391, 0.0, 54.6430238], [0.0, 0.0, 0.0, 1.0]], [[0.6868018, -0.7268448, 0.0, -27.0135254], [0.0, 0.0, -1.0, 23.0], [0.7268448, 0.6868018, 0.0, 54.8521066], [0.0, 0.0, 0.0, 1.0]], [[0.6766973, -0.7362613, 0.0, -27.1234057], [0.0, 0.0, -1.0, 23.0], [0.7362613, 0.6766973, 0.0, 55.0583461], [0.0, 0.0, 0.0, 1.0]], [[0.6665288, -0.7454793, 0.0, -27.2354028], [0.0, 0.0, -1.0, 23.0], [0.7454793, 0.6665288, 0.0, 55.2617594], [0.0, 0.0, 0.0, 1.0]], [[0.6562994, -0.7545005, 0.0, -27.3494562], [0.0, 0.0, -1.0, 23.0], [0.7545005, 0.6562994, 0.0, 55.4623618], [0.0, 0.0, 0.0, 1.0]], [[0.6460122, -0.7633271, 0.0, -27.4655064], [0.0, 0.0, -1.0, 23.0], [0.7633271, 0.6460122, 0.0, 55.6601672], [0.0, 0.0, 0.0, 1.0]], [[0.9716647, -0.2363636, 0.0, -25.1533653], [0.0, 0.0, -1.0, 23.0], [0.2363636, 0.9716647, 0.0, 45.4376625], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, -25.1394704], [0.0, 0.0, -1.0, 23.0], [0.2454545, 0.9694081, 0.0, 45.5955282], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, -25.127027], [0.0, 0.0, -1.0, 23.0], [0.2545455, 0.9670608, 0.0, 45.7538928], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, -25.1160458], [0.0, 0.0, -1.0, 23.0], [0.2636364, 0.9646221, 0.0, 45.9127601], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, -25.1065378], [0.0, 0.0, -1.0, 23.0], [0.2727273, 0.9620914, 0.0, 46.0721337], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, -25.0985148], [0.0, 0.0, -1.0, 23.0], [0.2818182, 0.9594678, 0.0, 46.2320179], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, -25.0919888], [0.0, 0.0, -1.0, 23.0], [0.2909091, 0.9567507, 0.0, 46.3924166], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, -25.0869728], [0.0, 0.0, -1.0, 23.0], [0.3, 0.9539392, 0.0, 46.5533344], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, -25.0834801], [0.0, 0.0, -1.0, 23.0], [0.3090909, 0.9510325, 0.0, 46.7147758], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, -25.0815246], [0.0, 0.0, -1.0, 23.0], [0.3181818, 0.9480297, 0.0, 46.8767457], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, -25.0811212], [0.0, 0.0, -1.0, 23.0], [0.3272727, 0.9449299, 0.0, 47.0392491], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, -25.0822851], [0.0, 0.0, -1.0, 23.0], [0.3363636, 0.9417322, 0.0, 47.2022912], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, -25.0850323], [0.0, 0.0, -1.0, 23.0], [0.3454545, 0.9384355, 0.0, 47.3658776], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, -25.0893795], [0.0, 0.0, -1.0, 23.0], [0.3545455, 0.9350388, 0.0, 47.530014], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, -25.0953443], [0.0, 0.0, -1.0, 23.0], [0.3636364, 0.931541, 0.0, 47.6947064], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, -25.102945], [0.0, 0.0, -1.0, 23.0], [0.3727273, 0.9279409, 0.0, 47.8599612], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, -25.1122007], [0.0, 0.0, -1.0, 23.0], [0.3818182, 0.9242375, 0.0, 48.0257849], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, -25.1231313], [0.0, 0.0, -1.0, 23.0], [0.3909091, 0.9204293, 0.0, 48.1921843], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, -25.1357578], [0.0, 0.0, -1.0, 23.0], [0.4, 0.9165151, 0.0, 48.3591667], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, -25.1501019], [0.0, 0.0, -1.0, 23.0], [0.4090909, 0.9124936, 0.0, 48.5267396], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, -25.1661865], [0.0, 0.0, -1.0, 23.0], [0.4181818, 0.9083633, 0.0, 48.6949107], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, -25.1840354], [0.0, 0.0, -1.0, 23.0], [0.4272727, 0.9041228, 0.0, 48.8636883], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, -25.2036736], [0.0, 0.0, -1.0, 23.0], [0.4363636, 0.8997704, 0.0, 49.033081], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, -25.2251271], [0.0, 0.0, -1.0, 23.0], [0.4454545, 0.8953046, 0.0, 49.2030977], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, -25.2484233], [0.0, 0.0, -1.0, 23.0], [0.4545455, 0.8907235, 0.0, 49.3737478], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, -25.2735908], [0.0, 0.0, -1.0, 23.0], [0.4636364, 0.8860256, 0.0, 49.5450411], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, -25.3006594], [0.0, 0.0, -1.0, 23.0], [0.4727273, 0.8812088, 0.0, 49.716988], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, -25.3296606], [0.0, 0.0, -1.0, 23.0], [0.4818182, 0.8762712, 0.0, 49.8895992], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, -25.3606271], [0.0, 0.0, -1.0, 23.0], [0.4909091, 0.8712108, 0.0, 50.062886], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, -25.3935935], [0.0, 0.0, -1.0, 23.0], [0.5, 0.8660254, 0.0, 50.2368603], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, -25.4285959], [0.0, 0.0, -1.0, 23.0], [0.5090909, 0.8607128, 0.0, 50.4115344], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, -25.4656722], [0.0, 0.0, -1.0, 23.0], [0.5181818, 0.8552705, 0.0, 50.5869214], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, -25.5048623], [0.0, 0.0, -1.0, 23.0], [0.5272727, 0.8496961, 0.0, 50.7630351], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, -25.5462081], [0.0, 0.0, -1.0, 23.0], [0.5363636, 0.843987, 0.0, 50.9398897], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, -25.5897535], [0.0, 0.0, -1.0, 23.0], [0.5454545, 0.8381404, 0.0, 51.1175005], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, -25.635545], [0.0, 0.0, -1.0, 23.0], [0.5545455, 0.8321534, 0.0, 51.2958834], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, -25.6836315], [0.0, 0.0, -1.0, 23.0], [0.5636364, 0.826023, 0.0, 51.4750551], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, -25.7340643], [0.0, 0.0, -1.0, 23.0], [0.5727273, 0.819746, 0.0, 51.6550335], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, -25.7868979], [0.0, 0.0, -1.0, 23.0], [0.5818182, 0.8133189, 0.0, 51.8358371], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, -25.8421896], [0.0, 0.0, -1.0, 23.0], [0.5909091, 0.8067382, 0.0, 52.0174856], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, -25.9], [0.0, 0.0, -1.0, 23.0], [0.6, 0.8, 0.0, 52.2], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, -25.9603934], [0.0, 0.0, -1.0, 23.0], [0.6090909, 0.7931004, 0.0, 52.3834023], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, -26.0234378], [0.0, 0.0, -1.0, 23.0], [0.6181818, 0.7860351, 0.0, 52.5677158], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, -26.0892053], [0.0, 0.0, -1.0, 23.0], [0.6272727, 0.7787997, 0.0, 52.7529655], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, -26.1577725], [0.0, 0.0, -1.0, 23.0], [0.6363636, 0.7713892, 0.0, 52.9391775], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, -26.2292211], [0.0, 0.0, -1.0, 23.0], [0.6454545, 0.7637987, 0.0, 53.12638], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -26.3036376], [0.0, 0.0, -1.0, 23.0], [0.6545455, 0.7560227, 0.0, 53.3146027], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -26.3811147], [0.0, 0.0, -1.0, 23.0], [0.6636364, 0.7480553, 0.0, 53.5038775], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -26.4617513], [0.0, 0.0, -1.0, 23.0], [0.6727273, 0.7398905, 0.0, 53.6942384], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -26.5456531], [0.0, 0.0, -1.0, 23.0], [0.6818182, 0.7315217, 0.0, 53.8857217], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -26.6329336], [0.0, 0.0, -1.0, 23.0], [0.6909091, 0.7229416, 0.0, 54.0783664], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -26.7237145], [0.0, 0.0, -1.0, 23.0], [0.7, 0.7141428, 0.0, 54.2722144], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -26.8181269], [0.0, 0.0, -1.0, 23.0], [0.7090909, 0.7051171, 0.0, 54.4673107], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -26.916312], [0.0, 0.0, -1.0, 23.0], [0.7181818, 0.6958555, 0.0, 54.6637038], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -27.0184226], [0.0, 0.0, -1.0, 23.0], [0.7272727, 0.6863486, 0.0, 54.8614464], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -27.1246242], [0.0, 0.0, -1.0, 23.0], [0.7363636, 0.676586, 0.0, 55.0605953], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -27.2350966], [0.0, 0.0, -1.0, 23.0], [0.7454545, 0.6665565, 0.0, 55.2612122], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -27.3500354], [0.0, 0.0, -1.0, 23.0], [0.7545455, 0.6562478, 0.0, 55.4633644], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -27.4696547], [0.0, 0.0, -1.0, 23.0], [0.7636364, 0.6456466, 0.0, 55.6671256], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -27.5941891], [0.0, 0.0, -1.0, 23.0], [0.7727273, 0.6347382, 0.0, 55.8725764], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -27.7238963], [0.0, 0.0, -1.0, 23.0], [0.7818182, 0.6235065, 0.0, 56.0798053], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -27.8590614], [0.0, 0.0, -1.0, 23.0], [0.7909091, 0.6119337, 0.0, 56.2889103], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -28.0], [0.0, 0.0, -1.0, 23.0], [0.8, 0.6, 0.0, 56.5], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -28.1470639], [0.0, 0.0, -1.0, 23.0], [0.8090909, 0.5876835, 0.0, 56.7131953], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -28.3006468], [0.0, 0.0, -1.0, 23.0], [0.8181818, 0.5749596, 0.0, 56.9286314], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -28.8570272], [0.0, 0.0, -1.0, 23.0], [0.8480481, 0.5299193, 0.0, 57.6542136], [0.0, 0.0, 0.0, 1.0]], [[0.9979646, -0.0637703, 0.0, -25.6818297], [0.0, 0.0, -1.0, 23.0], [0.0637703, 0.9979646, 0.0, 42.5315194], [0.0, 0.0, 0.0, 1.0]], [[0.9974294, -0.0716561, 0.0, -25.647021], [0.0, 0.0, -1.0, 23.0], [0.0716561, 0.9974294, 0.0, 42.6606361], [0.0, 0.0, 0.0, 1.0]], [[0.9968319, -0.0795375, 0.0, -25.613234], [0.0, 0.0, -1.0, 23.0], [0.0795375, 0.9968319, 0.0, 42.7900239], [0.0, 0.0, 0.0, 1.0]], [[0.9961721, -0.0874138, 0.0, -25.5804706], [0.0, 0.0, -1.0, 23.0], [0.0874138, 0.9961721, 0.0, 42.9196747], [0.0, 0.0, 0.0, 1.0]], [[0.9954501, -0.0952847, 0.0, -25.548733], [0.0, 0.0, -1.0, 23.0], [0.0952847, 0.9954501, 0.0, 43.0495804], [0.0, 0.0, 0.0, 1.0]], [[0.9946658, -0.1031497, 0.0, -25.5180232], [0.0, 0.0, -1.0, 23.0], [0.1031497, 0.9946658, 0.0, 43.1797329], [0.0, 0.0, 0.0, 1.0]], [[0.9938195, -0.1110082, 0.0, -25.488343], [0.0, 0.0, -1.0, 23.0], [0.1110082, 0.9938195, 0.0, 43.310124], [0.0, 0.0, 0.0, 1.0]], [[0.992911, -0.1188598, 0.0, -25.4596944], [0.0, 0.0, -1.0, 23.0], [0.1188598, 0.992911, 0.0, 43.4407457], [0.0, 0.0, 0.0, 1.0]], [[0.9919406, -0.1267039, 0.0, -25.4320791], [0.0, 0.0, -1.0, 23.0], [0.1267039, 0.9919406, 0.0, 43.5715897], [0.0, 0.0, 0.0, 1.0]], [[0.9909081, -0.1345402, 0.0, -25.4054988], [0.0, 0.0, -1.0, 23.0], [0.1345402, 0.9909081, 0.0, 43.702648], [0.0, 0.0, 0.0, 1.0]], [[0.9898138, -0.142368, 0.0, -25.3799552], [0.0, 0.0, -1.0, 23.0], [0.142368, 0.9898138, 0.0, 43.8339122], [0.0, 0.0, 0.0, 1.0]], [[0.9886576, -0.1501869, 0.0, -25.35545], [0.0, 0.0, -1.0, 23.0], [0.1501869, 0.9886576, 0.0, 43.9653742], [0.0, 0.0, 0.0, 1.0]], [[0.9874397, -0.1579965, 0.0, -25.3319845], [0.0, 0.0, -1.0, 23.0], [0.1579965, 0.9874397, 0.0, 44.0970257], [0.0, 0.0, 0.0, 1.0]], [[0.98616, -0.1657962, 0.0, -25.3095603], [0.0, 0.0, -1.0, 23.0], [0.1657962, 0.98616, 0.0, 44.2288587], [0.0, 0.0, 0.0, 1.0]], [[0.9848188, -0.1735855, 0.0, -25.2881789], [0.0, 0.0, -1.0, 23.0], [0.1735855, 0.9848188, 0.0, 44.3608647], [0.0, 0.0, 0.0, 1.0]], [[0.983416, -0.181364, 0.0, -25.2678414], [0.0, 0.0, -1.0, 23.0], [0.181364, 0.983416, 0.0, 44.4930357], [0.0, 0.0, 0.0, 1.0]], [[0.9819518, -0.1891311, 0.0, -25.2485493], [0.0, 0.0, -1.0, 23.0], [0.1891311, 0.9819518, 0.0, 44.6253632], [0.0, 0.0, 0.0, 1.0]], [[0.9804263, -0.1968865, 0.0, -25.2303037], [0.0, 0.0, -1.0, 23.0], [0.1968865, 0.9804263, 0.0, 44.7578391], [0.0, 0.0, 0.0, 1.0]], [[0.9788395, -0.2046295, 0.0, -25.2131057], [0.0, 0.0, -1.0, 23.0], [0.2046295, 0.9788395, 0.0, 44.8904551], [0.0, 0.0, 0.0, 1.0]], [[0.9771916, -0.2123598, 0.0, -25.1969564], [0.0, 0.0, -1.0, 23.0], [0.2123598, 0.9771916, 0.0, 45.0232028], [0.0, 0.0, 0.0, 1.0]], [[0.9754826, -0.2200768, 0.0, -25.1818569], [0.0, 0.0, -1.0, 23.0], [0.2200768, 0.9754826, 0.0, 45.1560741], [0.0, 0.0, 0.0, 1.0]], [[0.9737126, -0.22778, 0.0, -25.167808], [0.0, 0.0, -1.0, 23.0], [0.22778, 0.9737126, 0.0, 45.2890605], [0.0, 0.0, 0.0, 1.0]], [[0.9718819, -0.235469, 0.0, -25.1548107], [0.0, 0.0, -1.0, 23.0], [0.235469, 0.9718819, 0.0, 45.4221539], [0.0, 0.0, 0.0, 1.0]], [[0.9699904, -0.2431433, 0.0, -25.1428658], [0.0, 0.0, -1.0, 23.0], [0.2431433, 0.9699904, 0.0, 45.5553458], [0.0, 0.0, 0.0, 1.0]], [[0.9680383, -0.2508024, 0.0, -25.1319739], [0.0, 0.0, -1.0, 23.0], [0.2508024, 0.9680383, 0.0, 45.6886279], [0.0, 0.0, 0.0, 1.0]], [[0.9660257, -0.2584459, 0.0, -25.1221359], [0.0, 0.0, -1.0, 23.0], [0.2584459, 0.9660257, 0.0, 45.821992], [0.0, 0.0, 0.0, 1.0]], [[0.9639528, -0.2660731, 0.0, -25.1133522], [0.0, 0.0, -1.0, 23.0], [0.2660731, 0.9639528, 0.0, 45.9554297], [0.0, 0.0, 0.0, 1.0]], [[0.9618197, -0.2736838, 0.0, -25.1056235], [0.0, 0.0, -1.0, 23.0], [0.2736838, 0.9618197, 0.0, 46.0889326], [0.0, 0.0, 0.0, 1.0]], [[0.9596265, -0.2812774, 0.0, -25.0989503], [0.0, 0.0, -1.0, 23.0], [0.2812774, 0.9596265, 0.0, 46.2224925], [0.0, 0.0, 0.0, 1.0]], [[0.9573733, -0.2888534, 0.0, -25.0933329], [0.0, 0.0, -1.0, 23.0], [0.2888534, 0.9573733, 0.0, 46.3561009], [0.0, 0.0, 0.0, 1.0]], [[0.9550604, -0.2964113, 0.0, -25.0887716], [0.0, 0.0, -1.0, 23.0], [0.2964113, 0.9550604, 0.0, 46.4897495], [0.0, 0.0, 0.0, 1.0]], [[0.9526877, -0.3039508, 0.0, -25.0852669], [0.0, 0.0, -1.0, 23.0], [0.3039508, 0.9526877, 0.0, 46.6234301], [0.0, 0.0, 0.0, 1.0]], [[0.9502556, -0.3114712, 0.0, -25.0828189], [0.0, 0.0, -1.0, 23.0], [0.3114712, 0.9502556, 0.0, 46.7571341], [0.0, 0.0, 0.0, 1.0]], [[0.9477641, -0.3189722, 0.0, -25.0814277], [0.0, 0.0, -1.0, 23.0], [0.3189722, 0.9477641, 0.0, 46.8908533], [0.0, 0.0, 0.0, 1.0]], [[0.9452133, -0.3264533, 0.0, -25.0810935], [0.0, 0.0, -1.0, 23.0], [0.3264533, 0.9452133, 0.0, 47.0245794], [0.0, 0.0, 0.0, 1.0]], [[0.9426036, -0.333914, 0.0, -25.0818163], [0.0, 0.0, -1.0, 23.0], [0.333914, 0.9426036, 0.0, 47.1583039], [0.0, 0.0, 0.0, 1.0]], [[0.9399349, -0.3413538, 0.0, -25.083596], [0.0, 0.0, -1.0, 23.0], [0.3413538, 0.9399349, 0.0, 47.2920185], [0.0, 0.0, 0.0, 1.0]], [[0.9372075, -0.3487723, 0.0, -25.0864325], [0.0, 0.0, -1.0, 23.0], [0.3487723, 0.9372075, 0.0, 47.4257149], [0.0, 0.0, 0.0, 1.0]], [[0.9344216, -0.356169, 0.0, -25.0903256], [0.0, 0.0, -1.0, 23.0], [0.356169, 0.9344216, 0.0, 47.5593846], [0.0, 0.0, 0.0, 1.0]], [[0.9315773, -0.3635434, 0.0, -25.0952751], [0.0, 0.0, -1.0, 23.0], [0.3635434, 0.9315773, 0.0, 47.6930195], [0.0, 0.0, 0.0, 1.0]], [[0.9286748, -0.3708951, 0.0, -25.1012807], [0.0, 0.0, -1.0, 23.0], [0.3708951, 0.9286748, 0.0, 47.826611], [0.0, 0.0, 0.0, 1.0]], [[0.9257142, -0.3782237, 0.0, -25.108342], [0.0, 0.0, -1.0, 23.0], [0.3782237, 0.9257142, 0.0, 47.9601509], [0.0, 0.0, 0.0, 1.0]], [[0.9226959, -0.3855286, 0.0, -25.1164586], [0.0, 0.0, -1.0, 23.0], [0.3855286, 0.9226959, 0.0, 48.0936308], [0.0, 0.0, 0.0, 1.0]], [[0.9196199, -0.3928095, 0.0, -25.1256299], [0.0, 0.0, -1.0, 23.0], [0.3928095, 0.9196199, 0.0, 48.2270424], [0.0, 0.0, 0.0, 1.0]], [[0.9164864, -0.4000658, 0.0, -25.1358554], [0.0, 0.0, -1.0, 23.0], [0.4000658, 0.9164864, 0.0, 48.3603774], [0.0, 0.0, 0.0, 1.0]], [[0.9132957, -0.4072971, 0.0, -25.1471344], [0.0, 0.0, -1.0, 23.0], [0.4072971, 0.9132957, 0.0, 48.4936273], [0.0, 0.0, 0.0, 1.0]], [[0.910048, -0.414503, 0.0, -25.1594663], [0.0, 0.0, -1.0, 23.0], [0.414503, 0.910048, 0.0, 48.6267839], [0.0, 0.0, 0.0, 1.0]], [[0.9067433, -0.421683, 0.0, -25.1728503], [0.0, 0.0, -1.0, 23.0], [0.421683, 0.9067433, 0.0, 48.7598389], [0.0, 0.0, 0.0, 1.0]], [[0.9033821, -0.4288366, 0.0, -25.1872855], [0.0, 0.0, -1.0, 23.0], [0.4288366, 0.9033821, 0.0, 48.892784], [0.0, 0.0, 0.0, 1.0]], [[0.8999644, -0.4359634, 0.0, -25.202771], [0.0, 0.0, -1.0, 23.0], [0.4359634, 0.8999644, 0.0, 49.0256108], [0.0, 0.0, 0.0, 1.0]], [[0.8964905, -0.443063, 0.0, -25.2193059], [0.0, 0.0, -1.0, 23.0], [0.443063, 0.8964905, 0.0, 49.1583111], [0.0, 0.0, 0.0, 1.0]], [[0.8929605, -0.450135, 0.0, -25.2368892], [0.0, 0.0, -1.0, 23.0], [0.450135, 0.8929605, 0.0, 49.2908765], [0.0, 0.0, 0.0, 1.0]], [[0.8893748, -0.4571788, 0.0, -25.2555196], [0.0, 0.0, -1.0, 23.0], [0.4571788, 0.8893748, 0.0, 49.4232989], [0.0, 0.0, 0.0, 1.0]], [[0.8857335, -0.464194, 0.0, -25.2751962], [0.0, 0.0, -1.0, 23.0], [0.464194, 0.8857335, 0.0, 49.5555698], [0.0, 0.0, 0.0, 1.0]], [[0.8820369, -0.4711803, 0.0, -25.2959176], [0.0, 0.0, -1.0, 23.0], [0.4711803, 0.8820369, 0.0, 49.6876811], [0.0, 0.0, 0.0, 1.0]], [[0.8782852, -0.4781371, 0.0, -25.3176825], [0.0, 0.0, -1.0, 23.0], [0.4781371, 0.8782852, 0.0, 49.8196245], [0.0, 0.0, 0.0, 1.0]], [[0.8744786, -0.485064, 0.0, -25.3404896], [0.0, 0.0, -1.0, 23.0], [0.485064, 0.8744786, 0.0, 49.9513917], [0.0, 0.0, 0.0, 1.0]], [[0.8706174, -0.4919607, 0.0, -25.3643375], [0.0, 0.0, -1.0, 23.0], [0.4919607, 0.8706174, 0.0, 50.0829745], [0.0, 0.0, 0.0, 1.0]], [[0.8667018, -0.4988266, 0.0, -25.3892246], [0.0, 0.0, -1.0, 23.0], [0.4988266, 0.8667018, 0.0, 50.2143648], [0.0, 0.0, 0.0, 1.0]], [[0.8627321, -0.5056613, 0.0, -25.4151495], [0.0, 0.0, -1.0, 23.0], [0.5056613, 0.8627321, 0.0, 50.3455542], [0.0, 0.0, 0.0, 1.0]], [[0.8587084, -0.5124644, 0.0, -25.4421104], [0.0, 0.0, -1.0, 23.0], [0.5124644, 0.8587084, 0.0, 50.4765346], [0.0, 0.0, 0.0, 1.0]], [[0.8546312, -0.5192356, 0.0, -25.4701058], [0.0, 0.0, -1.0, 23.0], [0.5192356, 0.8546312, 0.0, 50.6072979], [0.0, 0.0, 0.0, 1.0]], [[0.8505005, -0.5259743, 0.0, -25.4991338], [0.0, 0.0, -1.0, 23.0], [0.5259743, 0.8505005, 0.0, 50.7378357], [0.0, 0.0, 0.0, 1.0]], [[0.8463167, -0.5326801, 0.0, -25.5291927], [0.0, 0.0, -1.0, 23.0], [0.5326801, 0.8463167, 0.0, 50.8681401], [0.0, 0.0, 0.0, 1.0]], [[0.84208, -0.5393527, 0.0, -25.5602806], [0.0, 0.0, -1.0, 23.0], [0.5393527, 0.84208, 0.0, 50.9982028], [0.0, 0.0, 0.0, 1.0]], [[0.8377907, -0.5459915, 0.0, -25.5923955], [0.0, 0.0, -1.0, 23.0], [0.5459915, 0.8377907, 0.0, 51.1280158], [0.0, 0.0, 0.0, 1.0]], [[0.8334491, -0.5525963, 0.0, -25.6255354], [0.0, 0.0, -1.0, 23.0], [0.5525963, 0.8334491, 0.0, 51.2575708], [0.0, 0.0, 0.0, 1.0]], [[0.8290554, -0.5591665, 0.0, -25.6596983], [0.0, 0.0, -1.0, 23.0], [0.5591665, 0.8290554, 0.0, 51.3868599], [0.0, 0.0, 0.0, 1.0]], [[0.8246099, -0.5657018, 0.0, -25.694882], [0.0, 0.0, -1.0, 23.0], [0.5657018, 0.8246099, 0.0, 51.5158749], [0.0, 0.0, 0.0, 1.0]], [[0.8201129, -0.5722018, 0.0, -25.7310843], [0.0, 0.0, -1.0, 23.0], [0.5722018, 0.8201129, 0.0, 51.6446078], [0.0, 0.0, 0.0, 1.0]], [[0.8155646, -0.578666, 0.0, -25.768303], [0.0, 0.0, -1.0, 23.0], [0.578666, 0.8155646, 0.0, 51.7730505], [0.0, 0.0, 0.0, 1.0]], [[0.8109654, -0.5850941, 0.0, -25.8065357], [0.0, 0.0, -1.0, 23.0], [0.5850941, 0.8109654, 0.0, 51.9011951], [0.0, 0.0, 0.0, 1.0]], [[0.8063156, -0.5914856, 0.0, -25.84578], [0.0, 0.0, -1.0, 23.0], [0.5914856, 0.8063156, 0.0, 52.0290334], [0.0, 0.0, 0.0, 1.0]], [[0.8016154, -0.5978401, 0.0, -25.8860336], [0.0, 0.0, -1.0, 23.0], [0.5978401, 0.8016154, 0.0, 52.1565576], [0.0, 0.0, 0.0, 1.0]], [[0.7968651, -0.6041573, 0.0, -25.9272938], [0.0, 0.0, -1.0, 23.0], [0.6041573, 0.7968651, 0.0, 52.2837597], [0.0, 0.0, 0.0, 1.0]], [[0.792065, -0.6104368, 0.0, -25.9695582], [0.0, 0.0, -1.0, 23.0], [0.6104368, 0.792065, 0.0, 52.4106316], [0.0, 0.0, 0.0, 1.0]], [[0.7872154, -0.6166781, 0.0, -26.012824], [0.0, 0.0, -1.0, 23.0], [0.6166781, 0.7872154, 0.0, 52.5371656], [0.0, 0.0, 0.0, 1.0]], [[0.7823166, -0.6228809, 0.0, -26.0570885], [0.0, 0.0, -1.0, 23.0], [0.6228809, 0.7823166, 0.0, 52.6633536], [0.0, 0.0, 0.0, 1.0]], [[0.777369, -0.6290448, 0.0, -26.1023491], [0.0, 0.0, -1.0, 23.0], [0.6290448, 0.777369, 0.0, 52.7891878], [0.0, 0.0, 0.0, 1.0]], [[0.7723728, -0.6351694, 0.0, -26.1486028], [0.0, 0.0, -1.0, 23.0], [0.6351694, 0.7723728, 0.0, 52.9146603], [0.0, 0.0, 0.0, 1.0]], [[0.7673284, -0.6412543, 0.0, -26.1958468], [0.0, 0.0, -1.0, 23.0], [0.6412543, 0.7673284, 0.0, 53.0397634], [0.0, 0.0, 0.0, 1.0]], [[0.762236, -0.6472992, 0.0, -26.2440781], [0.0, 0.0, -1.0, 23.0], [0.6472992, 0.762236, 0.0, 53.1644891], [0.0, 0.0, 0.0, 1.0]], [[0.757096, -0.6533036, 0.0, -26.2932938], [0.0, 0.0, -1.0, 23.0], [0.6533036, 0.757096, 0.0, 53.2888297], [0.0, 0.0, 0.0, 1.0]], [[0.7519087, -0.6592672, 0.0, -26.3434906], [0.0, 0.0, -1.0, 23.0], [0.6592672, 0.7519087, 0.0, 53.4127774], [0.0, 0.0, 0.0, 1.0]], [[0.7466745, -0.6651896, 0.0, -26.3946656], [0.0, 0.0, -1.0, 23.0], [0.6651896, 0.7466745, 0.0, 53.5363245], [0.0, 0.0, 0.0, 1.0]], [[0.7413936, -0.6710705, 0.0, -26.4468155], [0.0, 0.0, -1.0, 23.0], [0.6710705, 0.7413936, 0.0, 53.6594633], [0.0, 0.0, 0.0, 1.0]], [[0.7360663, -0.6769094, 0.0, -26.499937], [0.0, 0.0, -1.0, 23.0], [0.6769094, 0.7360663, 0.0, 53.782186], [0.0, 0.0, 0.0, 1.0]], [[0.7306931, -0.6827061, 0.0, -26.5540269], [0.0, 0.0, -1.0, 23.0], [0.6827061, 0.7306931, 0.0, 53.9044851], [0.0, 0.0, 0.0, 1.0]], [[0.7252742, -0.6884601, 0.0, -26.6090817], [0.0, 0.0, -1.0, 23.0], [0.6884601, 0.7252742, 0.0, 54.0263527], [0.0, 0.0, 0.0, 1.0]], [[0.7198101, -0.6941711, 0.0, -26.665098], [0.0, 0.0, -1.0, 23.0], [0.6941711, 0.7198101, 0.0, 54.1477815], [0.0, 0.0, 0.0, 1.0]], [[0.7143009, -0.6998387, 0.0, -26.7220723], [0.0, 0.0, -1.0, 23.0], [0.6998387, 0.7143009, 0.0, 54.2687637], [0.0, 0.0, 0.0, 1.0]], [[0.7087472, -0.7054626, 0.0, -26.7800011], [0.0, 0.0, -1.0, 23.0], [0.7054626, 0.7087472, 0.0, 54.3892918], [0.0, 0.0, 0.0, 1.0]], [[0.7031491, -0.7110424, 0.0, -26.8388807], [0.0, 0.0, -1.0, 23.0], [0.7110424, 0.7031491, 0.0, 54.5093583], [0.0, 0.0, 0.0, 1.0]], [[0.6975072, -0.7165778, 0.0, -26.8987075], [0.0, 0.0, -1.0, 23.0], [0.7165778, 0.6975072, 0.0, 54.6289556], [0.0, 0.0, 0.0, 1.0]], [[0.6918216, -0.7220685, 0.0, -26.9594776], [0.0, 0.0, -1.0, 23.0], [0.7220685, 0.6918216, 0.0, 54.7480763], [0.0, 0.0, 0.0, 1.0]], [[0.6860929, -0.727514, 0.0, -27.0211874], [0.0, 0.0, -1.0, 23.0], [0.727514, 0.6860929, 0.0, 54.866713], [0.0, 0.0, 0.0, 1.0]], [[0.6803212, -0.7329141, 0.0, -27.083833], [0.0, 0.0, -1.0, 23.0], [0.7329141, 0.6803212, 0.0, 54.9848583], [0.0, 0.0, 0.0, 1.0]], [[0.6745071, -0.7382684, 0.0, -27.1474104], [0.0, 0.0, -1.0, 23.0], [0.7382684, 0.6745071, 0.0, 55.1025047], [0.0, 0.0, 0.0, 1.0]], [[0.6686508, -0.7435765, 0.0, -27.2119157], [0.0, 0.0, -1.0, 23.0], [0.7435765, 0.6686508, 0.0, 55.2196449], [0.0, 0.0, 0.0, 1.0]], [[0.6627528, -0.7488383, 0.0, -27.2773448], [0.0, 0.0, -1.0, 23.0], [0.7488383, 0.6627528, 0.0, 55.3362717], [0.0, 0.0, 0.0, 1.0]], [[0.6568134, -0.7540532, 0.0, -27.3436937], [0.0, 0.0, -1.0, 23.0], [0.7540532, 0.6568134, 0.0, 55.4523776], [0.0, 0.0, 0.0, 1.0]], [[0.6508329, -0.759221, 0.0, -27.4109583], [0.0, 0.0, -1.0, 23.0], [0.759221, 0.6508329, 0.0, 55.5679555], [0.0, 0.0, 0.0, 1.0]], [[0.6448117, -0.7643414, 0.0, -27.4791342], [0.0, 0.0, -1.0, 23.0], [0.7643414, 0.6448117, 0.0, 55.6829981], [0.0, 0.0, 0.0, 1.0]], [[0.6387503, -0.7694141, 0.0, -27.5482173], [0.0, 0.0, -1.0, 23.0], [0.7694141, 0.6387503, 0.0, 55.7974983], [0.0, 0.0, 0.0, 1.0]], [[0.632649, -0.7744387, 0.0, -27.6182032], [0.0, 0.0, -1.0, 23.0], [0.7744387, 0.632649, 0.0, 55.9114489], [0.0, 0.0, 0.0, 1.0]], [[0.6265082, -0.7794149, 0.0, -27.6890876], [0.0, 0.0, -1.0, 23.0], [0.7794149, 0.6265082, 0.0, 56.0248428], [0.0, 0.0, 0.0, 1.0]], [[0.6203282, -0.7843424, 0.0, -27.760866], [0.0, 0.0, -1.0, 23.0], [0.7843424, 0.6203282, 0.0, 56.1376728], [0.0, 0.0, 0.0, 1.0]], [[0.6141094, -0.7892209, 0.0, -27.833534], [0.0, 0.0, -1.0, 23.0], [0.7892209, 0.6141094, 0.0, 56.249932], [0.0, 0.0, 0.0, 1.0]], [[0.6078523, -0.7940501, 0.0, -27.907087], [0.0, 0.0, -1.0, 23.0], [0.7940501, 0.6078523, 0.0, 56.3616133], [0.0, 0.0, 0.0, 1.0]], [[0.6015573, -0.7988297, 0.0, -27.9815205], [0.0, 0.0, -1.0, 23.0], [0.7988297, 0.6015573, 0.0, 56.4727098], [0.0, 0.0, 0.0, 1.0]], [[0.5952246, -0.8035594, 0.0, -28.0568297], [0.0, 0.0, -1.0, 23.0], [0.8035594, 0.5952246, 0.0, 56.5832146], [0.0, 0.0, 0.0, 1.0]], [[0.5888548, -0.8082389, 0.0, -28.1330099], [0.0, 0.0, -1.0, 23.0], [0.8082389, 0.5888548, 0.0, 56.6931206], [0.0, 0.0, 0.0, 1.0]], [[0.5824481, -0.8128679, 0.0, -28.2100565], [0.0, 0.0, -1.0, 23.0], [0.8128679, 0.5824481, 0.0, 56.802421], [0.0, 0.0, 0.0, 1.0]], [[0.5760051, -0.8174461, 0.0, -28.2879646], [0.0, 0.0, -1.0, 23.0], [0.8174461, 0.5760051, 0.0, 56.9111091], [0.0, 0.0, 0.0, 1.0]], [[0.5695261, -0.8219732, 0.0, -28.3667292], [0.0, 0.0, -1.0, 23.0], [0.8219732, 0.5695261, 0.0, 57.019178], [0.0, 0.0, 0.0, 1.0]], [[0.5630115, -0.826449, 0.0, -28.4463456], [0.0, 0.0, -1.0, 23.0], [0.826449, 0.5630115, 0.0, 57.126621], [0.0, 0.0, 0.0, 1.0]], [[0.5564618, -0.8308732, 0.0, -28.5268088], [0.0, 0.0, -1.0, 23.0], [0.8308732, 0.5564618, 0.0, 57.2334314], [0.0, 0.0, 0.0, 1.0]], [[0.5498773, -0.8352455, 0.0, -28.6081136], [0.0, 0.0, -1.0, 23.0], [0.8352455, 0.5498773, 0.0, 57.3396024], [0.0, 0.0, 0.0, 1.0]], [[0.5432584, -0.8395655, 0.0, -28.690255], [0.0, 0.0, -1.0, 23.0], [0.8395655, 0.5432584, 0.0, 57.4451275], [0.0, 0.0, 0.0, 1.0]], [[0.5366056, -0.8438332, 0.0, -28.773228], [0.0, 0.0, -1.0, 23.0], [0.8438332, 0.5366056, 0.0, 57.5500001], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -28.8570272], [0.0, 0.0, -1.0, 23.0], [0.8480481, 0.5299193, 0.0, 57.6542136], [0.0, 0.0, 0.0, 1.0]]])[n]) use_back();
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-43, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -104.8], [0.0, -1.0, 0.0, 10.5], [1.0, 0.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-83, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -112.85], [1.0, 0.0, 0.0, 10.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=12,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([-48, 0, -48]*separation) multmatrix([[0.0, 0.0, 1.0, -92.55], [1.0, 0.0, 0.0, 19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -71.75], [1.0, 0.0, 0.0, 19.5], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -52.5], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 29, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -37.5], [0.0, 0.0, 1.0, 24.0], [0.0, 1.0, 0.0, 7.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 17.9], [0.0, 1.0, 0.0, 22.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 20, 0]*separation) multmatrix([[1.0, 0.0, 0.0, -75.0], [0.0, 0.0, 1.0, 17.9], [0.0, 1.0, 0.0, 37.5], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, -45.0], [0.0, 1.0, 0.0, -15.0], [0.0, 0.0, 1.0, 8.55], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, -45.0], [0.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 8.55], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, -45.0], [0.0, 1.0, 0.0, 15.0], [0.0, 0.0, 1.0, 8.55], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, -15.0], [0.0, 0.0, 1.0, 9.45], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 0.0], [0.0, 0.0, 1.0, 9.45], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="frame") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix([[1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 15.0], [0.0, 0.0, 1.0, 9.45], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="barrel") if(show_steel) color("#ADB5BD") translate([0, 0, 25]*separation) multmatrix(([[[0.0, 0.0, 1.0, -52.5517504], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.2893621], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.0285469], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.7692354], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.5113596], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.2548524], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.999648], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.7456814], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.4928884], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.2412055], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.9905703], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.7409206], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.4921951], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.2443329], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.9972735], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.750957], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.5053237], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.2603142], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.0158694], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.7719304], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.5284385], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.2853348], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.0425608], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.8000579], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.5577673], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.3156304], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.073588], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.8315813], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.5895508], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.3474369], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.1051798], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.8627191], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.6199942], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.3769439], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.1335065], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.88962], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.6452214], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4002474], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1546338], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.9083159], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.661228], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.4133035], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.1644752], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.9146746], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.6638326], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.4118786], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.1587413], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9043478], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.6486243], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.3914957], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.1336444], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.8756951], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.617512], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3589641], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.0999246], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.8402702], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.5798807], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.3186385], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.0564278], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.1595987], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.9888331], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.8185072], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.6485728], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.478982], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.3096869], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.1406393], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.9717912], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.8030941], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.6344996], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.4659585], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.2974217], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.1288391], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.9601603], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.7913343], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.622309], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.4530318], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.283449], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.1135058], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.9431463], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.7723133], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.6009482], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.4289909], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.2563795], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.0830504], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.9089381], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.7339746], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.55809], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.3812115], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.2032639], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.0241687], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.8438444], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.6622058], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4791642], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.2946264], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1084951], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.9206679], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.7310371], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.5394895], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.3459052], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.1501579], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.9521136], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.75163], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.548556], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.3427307], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.133982], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9221263], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.7069665], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.4882909], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.2658717], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.0394629], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.8087986], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.5735901], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3335235], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.0882566], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.8374148], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.5805872], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.3173212], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.0471167], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.7694191], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.4836105], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.1890001], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.8848113], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.5701668], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.2440706], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.0767461], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.5517504], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.3878505], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.2251485], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -52.0636111], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.9032058], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.743901], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.5856657], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.4284696], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.272283], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -51.117077], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.962823], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.8094932], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.6570605], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.505498], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.3547795], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.2048794], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -50.0557724], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.9074337], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.7598391], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.6129646], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.4667868], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.3212826], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.1764292], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -49.0322044], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.8885861], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.7455528], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.603083], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.4611558], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.3197504], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.1788463], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -48.0384235], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.898462], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.7589421], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.6198443], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.4811495], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.3428387], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.204893], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -47.0672938], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.9300228], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.7930616], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.6563921], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.5199964], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.3838566], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.2479552], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -46.1122744], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.976797], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.8415054], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.7063825], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.5714112], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.4365742], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.3018546], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.1672354], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -45.0326997], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.8982306], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.7638114], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.6294251], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.4950549], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.3606842], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.226296], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -44.0918737], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.9574003], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.822859], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.688233], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.5535054], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.4186591], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.2836771], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.1485424], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -43.0132378], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.8777459], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.7420495], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.6061311], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.4699732], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.3335579], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.1968676], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -42.0598842], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.9225896], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.7849656], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.6469936], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.5086552], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.3699314], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.2308032], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -41.0912515], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.9512566], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.8107991], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.6698588], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.5284157], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.3864493], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.2439387], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -40.1008631], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.9572009], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.8129306], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.6680301], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.522477], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.3762487], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.229322], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -39.0816735], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.9332791], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.7841146], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.6341551], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.4833754], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.3317497], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.1792519], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -38.025855], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.8715319], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.7162546], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.5599947], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.4027232], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.2444102], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -37.0850255], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.924538], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.7629159], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.6001269], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.4361375], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.2709139], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -36.104421], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.9366233], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.767484], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.5969657], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.4250298], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.2516368], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]], [[0.0, 0.0, 1.0, -35.0767461], [0.8660254, -0.5, 0.0, 0.0], [0.5, 0.8660254, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-52, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -105.9], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) union(){translate([0,0,-4]) cylinder(h=4,r=10/sqrt(3),$fn=6); cylinder(h=80,r=3);}
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-22, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -84.5], [1.0, 0.0, 0.0, 0.0], [0.0, 1.0, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="drive") if(show_steel) spin() color("#ADB5BD") translate([-16, 0, 0]*separation) multmatrix([[0.0, 0.0, 1.0, -79.5], [0.9396926, -0.3420201, 0.0, 0.0], [0.3420201, 0.9396926, 0.0, 30.0], [0.0, 0.0, 0.0, 1.0]]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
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
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([6, -55, 24]*separation) multmatrix(([[[1.0, 0.0, 0.0, 12.8880532], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8391616], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 51.2031361], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7810992], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 51.9021601], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7137295], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 52.6042668], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6369199], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 53.3092777], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5505417], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 54.0170078], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4544706], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 54.7272653], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.3485869], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 55.4398522], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.2327757], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 56.1545639], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1069276], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 56.8711898], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.9709385], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 57.5895135], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8247104], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 58.3093124], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.6681514], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 59.0303587], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5011758], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 59.7524191], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3237048], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 60.4752552], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.1356668], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.1986237], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.936997], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.9222769], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7276384], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.6459626], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5075417], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 63.3694247], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.2766654], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.0924034], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.0349763], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.8146355], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.7824496], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 65.5358548], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.5190689], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.2557923], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2448266], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.9741769], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.959724], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 67.6907353], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6637713], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 68.4051927], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.3569879], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.1172732], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.0394022], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.8266999], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7110522], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.5331956], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.3719849], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.236483], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.022257], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.9362853], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.6619342], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.6323264], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.291092], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 73.3243315], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.909815], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.0120274], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.5181971], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.695143], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.1163416], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.3734094], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7043607], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.0465607], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.282376], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.7143345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.8505177], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.3764715], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.408925], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.032717], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.9577456], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.6828204], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.4971356], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.3265359], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0272593], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.9636229], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.5482891], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.5938464], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.060405], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.2169771], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.5637946], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.8327918], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0586527], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.4410742], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.4548192], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.0416141], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.9764126], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.6342091], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.5059129], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.2186634], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.0415162], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.7931154], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.581485], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.3559732], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.1256516], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.9073905], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.6738471], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.4475095], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.2259024], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.9764624], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7816479], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.4943733], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3409141], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.0013588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9035317], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.4975297], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4693316], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.9829919], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4415569], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 60.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3174456], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.1883446], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0542176], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9150262], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7707305], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6212885], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.4666561], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3067873], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.141634], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9711458], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.7952701], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.6139516], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.4271329], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2347538], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0367515], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.8330601], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.6236111], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4083326], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.1871497], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.959984], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.7267534], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4873721], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.2417506], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9897949], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.7314067], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.4664833], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.1949167], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.9165942], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6313972], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.3392015], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0398767], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7332858], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.4192848], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.0977223], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.7684389], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.4312668], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.0860289], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.7325385], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.3705984], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.6205227], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2319326], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.8339818], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4264069], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.0089276], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.4187542], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.8569568], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.3060201], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.7663077], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.2382093], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7221436], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.2185611], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.7279475], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.2508278], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.7877708], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.3393944], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.9063718], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4894382], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.0893999], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7071436], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3436484], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6774073], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3772234], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8880532], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8586168], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 50.9410861], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.8257533], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 51.3745598], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7894647], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 51.8077602], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7497532], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 52.2406603], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.7066214], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 52.6732329], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.660072], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 53.1054511], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.6101077], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 53.5372879], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.5567319], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 53.9687163], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4999477], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 54.3997094], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.4397588], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 54.8302402], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.3761689], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 55.2602817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.309182], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 55.6898073], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.2388022], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 56.11879], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.1650341], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 56.547203], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.0878821], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 56.9750195], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 12.007351], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 57.4022129], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.923446], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 57.8287565], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.8361723], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 58.2546235], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.7455353], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 58.6797875], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.6515407], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 59.1042218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.5541943], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 59.5278999], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.4535022], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 59.9507953], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.3494708], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 60.3728817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.2421065], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 60.7941326], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.131416], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.2145218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 11.0174063], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 61.634023], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.9000845], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.0526099], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.7794578], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.4702565], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.6555339], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 62.8869366], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.5283204], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 63.3026242], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.3978254], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 63.7172933], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.2640569], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.1309181], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 10.1270234], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.5434726], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.9867334], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 64.9549312], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.8431956], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 65.3652681], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.696419], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 65.7744576], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.5464129], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.1824743], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.3931865], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.5892926], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.2367494], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 66.9948871], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 9.0771115], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 67.3992324], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.9142826], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 67.8023034], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.748273], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 68.2040748], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.579093], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 68.6045215], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.4067532], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.0036186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.2312644], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.401341], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 8.0526375], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 69.7976639], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.8708837], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.1925626], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.6860143], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.5860125], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.4980409], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 70.9779888], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.3069752], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.3684672], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 7.1128293], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 71.7574232], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.9156151], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.1448325], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.715345], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.530671], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.5120315], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 72.9149146], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.3056874], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 73.2975391], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 6.0963255], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 73.6785208], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.8839589], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.0578358], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.6686009], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.4354604], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.4502649], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 74.8113711], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.2289645], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.1855443], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 5.0047137], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.5579567], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.7775263], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 75.928585], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.5474166], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.2974061], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.314399], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 76.6643969], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 4.078488], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.0295345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.8396984], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.392796], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.598045], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 77.7541589], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.3535431], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.1136004], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 3.1062077], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.4710982], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.8560545], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 78.82663], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.603099], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.1801734], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.347357], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.5317065], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 2.0888446], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 79.8812072], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.8275778], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.2286537], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.5635729], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.5740244], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.2968466], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 80.9172976], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 1.0274154], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.2584519], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.7552961], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.597466], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.4805058], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 81.9343187], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, 0.2030617], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.268989], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.077019], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.6014559], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.3597187], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 82.9316987], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.6450198], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.2596968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -0.9329044], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.5854296], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.2233546], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 83.9088769], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.5163523], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.2300184], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -1.811879], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.548834], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.1099164], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 84.8653038], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.4104458], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.1794081], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -2.7134485], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.4911272], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.0189056], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 85.8004417], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.3267978], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.1073322], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.6371061], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.4117796], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -3.949811], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 86.7137649], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.264893], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.0132691], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.5823325], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.3102736], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -4.9021094], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.6047598], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.224204], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 87.8967093], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.5485961], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.1861039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -5.8752654], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.4729255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.2041915], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 88.7571562], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.5353538], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.0387782], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8687317], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.3177739], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.2043043], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.5941259], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.5420508], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 89.867817], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.8819499], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.13883], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.2239804], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.407148], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.568121], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.6727543], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.9143502], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 90.9356322], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.2626463], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.1957653], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6129876], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.4531375], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.9653523], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.7077325], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3197182], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 91.9595345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.6760632], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 92.2085278], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0343651], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 92.4546968], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3946016], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 92.6980261], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.75675], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 92.9385005], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.1207878], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 93.1761051], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4866923], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 93.4108249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.8544405], [0.0, 0.0, 1.0, -23.0], [0.0, -1.0, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) union(){translate([0,0,-4]) cylinder(h=4,r=10/sqrt(3),$fn=6); cylinder(h=40,r=3);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([6, -15, 24]*separation) multmatrix(([[[0.9979646, -0.0637703, 0.0, 12.8880532], [0.0, 0.0, -1.0, -10.6], [0.0637703, 0.9979646, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[0.9970757, -0.0764207, 0.0, 12.8391616], [0.0, 0.0, -1.0, -10.6], [0.0764207, 0.9970757, 0.0, 51.2031361], [0.0, 0.0, 0.0, 1.0]], [[0.99602, -0.0891302, 0.0, 12.7810992], [0.0, 0.0, -1.0, -10.6], [0.0891302, 0.99602, 0.0, 51.9021601], [0.0, 0.0, 0.0, 1.0]], [[0.9947951, -0.1018958, 0.0, 12.7137295], [0.0, 0.0, -1.0, -10.6], [0.1018958, 0.9947951, 0.0, 52.6042668], [0.0, 0.0, 0.0, 1.0]], [[0.9933985, -0.1147141, 0.0, 12.6369199], [0.0, 0.0, -1.0, -10.6], [0.1147141, 0.9933985, 0.0, 53.3092777], [0.0, 0.0, 0.0, 1.0]], [[0.991828, -0.127582, 0.0, 12.5505417], [0.0, 0.0, -1.0, -10.6], [0.127582, 0.991828, 0.0, 54.0170078], [0.0, 0.0, 0.0, 1.0]], [[0.9900813, -0.1404957, 0.0, 12.4544706], [0.0, 0.0, -1.0, -10.6], [0.1404957, 0.9900813, 0.0, 54.7272653], [0.0, 0.0, 0.0, 1.0]], [[0.9881561, -0.1534519, 0.0, 12.3485869], [0.0, 0.0, -1.0, -10.6], [0.1534519, 0.9881561, 0.0, 55.4398522], [0.0, 0.0, 0.0, 1.0]], [[0.9860505, -0.1664466, 0.0, 12.2327757], [0.0, 0.0, -1.0, -10.6], [0.1664466, 0.9860505, 0.0, 56.1545639], [0.0, 0.0, 0.0, 1.0]], [[0.9837623, -0.1794762, 0.0, 12.1069276], [0.0, 0.0, -1.0, -10.6], [0.1794762, 0.9837623, 0.0, 56.8711898], [0.0, 0.0, 0.0, 1.0]], [[0.9812898, -0.1925366, 0.0, 11.9709385], [0.0, 0.0, -1.0, -10.6], [0.1925366, 0.9812898, 0.0, 57.5895135], [0.0, 0.0, 0.0, 1.0]], [[0.9786311, -0.2056239, 0.0, 11.8247104], [0.0, 0.0, -1.0, -10.6], [0.2056239, 0.9786311, 0.0, 58.3093124], [0.0, 0.0, 0.0, 1.0]], [[0.9757846, -0.2187338, 0.0, 11.6681514], [0.0, 0.0, -1.0, -10.6], [0.2187338, 0.9757846, 0.0, 59.0303587], [0.0, 0.0, 0.0, 1.0]], [[0.9727487, -0.2318622, 0.0, 11.5011758], [0.0, 0.0, -1.0, -10.6], [0.2318622, 0.9727487, 0.0, 59.7524191], [0.0, 0.0, 0.0, 1.0]], [[0.9695219, -0.2450046, 0.0, 11.3237048], [0.0, 0.0, -1.0, -10.6], [0.2450046, 0.9695219, 0.0, 60.4752552], [0.0, 0.0, 0.0, 1.0]], [[0.966103, -0.2581568, 0.0, 11.1356668], [0.0, 0.0, -1.0, -10.6], [0.2581568, 0.966103, 0.0, 61.1986237], [0.0, 0.0, 0.0, 1.0]], [[0.9624909, -0.2713141, 0.0, 10.936997], [0.0, 0.0, -1.0, -10.6], [0.2713141, 0.9624909, 0.0, 61.9222769], [0.0, 0.0, 0.0, 1.0]], [[0.9586843, -0.284472, 0.0, 10.7276384], [0.0, 0.0, -1.0, -10.6], [0.284472, 0.9586843, 0.0, 62.6459626], [0.0, 0.0, 0.0, 1.0]], [[0.9546826, -0.2976259, 0.0, 10.5075417], [0.0, 0.0, -1.0, -10.6], [0.2976259, 0.9546826, 0.0, 63.3694247], [0.0, 0.0, 0.0, 1.0]], [[0.9504848, -0.310771, 0.0, 10.2766654], [0.0, 0.0, -1.0, -10.6], [0.310771, 0.9504848, 0.0, 64.0924034], [0.0, 0.0, 0.0, 1.0]], [[0.9460905, -0.3239025, 0.0, 10.0349763], [0.0, 0.0, -1.0, -10.6], [0.3239025, 0.9460905, 0.0, 64.8146355], [0.0, 0.0, 0.0, 1.0]], [[0.9414991, -0.3370155, 0.0, 9.7824496], [0.0, 0.0, -1.0, -10.6], [0.3370155, 0.9414991, 0.0, 65.5358548], [0.0, 0.0, 0.0, 1.0]], [[0.9367103, -0.3501053, 0.0, 9.5190689], [0.0, 0.0, -1.0, -10.6], [0.3501053, 0.9367103, 0.0, 66.2557923], [0.0, 0.0, 0.0, 1.0]], [[0.9317241, -0.3631669, 0.0, 9.2448266], [0.0, 0.0, -1.0, -10.6], [0.3631669, 0.9317241, 0.0, 66.9741769], [0.0, 0.0, 0.0, 1.0]], [[0.9265404, -0.3761952, 0.0, 8.959724], [0.0, 0.0, -1.0, -10.6], [0.3761952, 0.9265404, 0.0, 67.6907353], [0.0, 0.0, 0.0, 1.0]], [[0.9211595, -0.3891853, 0.0, 8.6637713], [0.0, 0.0, -1.0, -10.6], [0.3891853, 0.9211595, 0.0, 68.4051927], [0.0, 0.0, 0.0, 1.0]], [[0.9155816, -0.4021322, 0.0, 8.3569879], [0.0, 0.0, -1.0, -10.6], [0.4021322, 0.9155816, 0.0, 69.1172732], [0.0, 0.0, 0.0, 1.0]], [[0.9098073, -0.4150309, 0.0, 8.0394022], [0.0, 0.0, -1.0, -10.6], [0.4150309, 0.9098073, 0.0, 69.8266999], [0.0, 0.0, 0.0, 1.0]], [[0.9038373, -0.4278763, 0.0, 7.7110522], [0.0, 0.0, -1.0, -10.6], [0.4278763, 0.9038373, 0.0, 70.5331956], [0.0, 0.0, 0.0, 1.0]], [[0.8976725, -0.4406633, 0.0, 7.3719849], [0.0, 0.0, -1.0, -10.6], [0.4406633, 0.8976725, 0.0, 71.236483], [0.0, 0.0, 0.0, 1.0]], [[0.8913138, -0.453387, 0.0, 7.022257], [0.0, 0.0, -1.0, -10.6], [0.453387, 0.8913138, 0.0, 71.9362853], [0.0, 0.0, 0.0, 1.0]], [[0.8847624, -0.4660423, 0.0, 6.6619342], [0.0, 0.0, -1.0, -10.6], [0.4660423, 0.8847624, 0.0, 72.6323264], [0.0, 0.0, 0.0, 1.0]], [[0.8780199, -0.4786242, 0.0, 6.291092], [0.0, 0.0, -1.0, -10.6], [0.4786242, 0.8780199, 0.0, 73.3243315], [0.0, 0.0, 0.0, 1.0]], [[0.8710875, -0.4911278, 0.0, 5.909815], [0.0, 0.0, -1.0, -10.6], [0.4911278, 0.8710875, 0.0, 74.0120274], [0.0, 0.0, 0.0, 1.0]], [[0.8639672, -0.5035481, 0.0, 5.5181971], [0.0, 0.0, -1.0, -10.6], [0.5035481, 0.8639672, 0.0, 74.695143], [0.0, 0.0, 0.0, 1.0]], [[0.8566608, -0.5158802, 0.0, 5.1163416], [0.0, 0.0, -1.0, -10.6], [0.5158802, 0.8566608, 0.0, 75.3734094], [0.0, 0.0, 0.0, 1.0]], [[0.8491702, -0.5281193, 0.0, 4.7043607], [0.0, 0.0, -1.0, -10.6], [0.5281193, 0.8491702, 0.0, 76.0465607], [0.0, 0.0, 0.0, 1.0]], [[0.8414977, -0.5402606, 0.0, 4.282376], [0.0, 0.0, -1.0, -10.6], [0.5402606, 0.8414977, 0.0, 76.7143345], [0.0, 0.0, 0.0, 1.0]], [[0.8336458, -0.5522995, 0.0, 3.8505177], [0.0, 0.0, -1.0, -10.6], [0.5522995, 0.8336458, 0.0, 77.3764715], [0.0, 0.0, 0.0, 1.0]], [[0.8256168, -0.5642312, 0.0, 3.408925], [0.0, 0.0, -1.0, -10.6], [0.5642312, 0.8256168, 0.0, 78.032717], [0.0, 0.0, 0.0, 1.0]], [[0.8174136, -0.5760513, 0.0, 2.9577456], [0.0, 0.0, -1.0, -10.6], [0.5760513, 0.8174136, 0.0, 78.6828204], [0.0, 0.0, 0.0, 1.0]], [[0.8090388, -0.5877552, 0.0, 2.4971356], [0.0, 0.0, -1.0, -10.6], [0.5877552, 0.8090388, 0.0, 79.3265359], [0.0, 0.0, 0.0, 1.0]], [[0.8004956, -0.5993386, 0.0, 2.0272593], [0.0, 0.0, -1.0, -10.6], [0.5993386, 0.8004956, 0.0, 79.9636229], [0.0, 0.0, 0.0, 1.0]], [[0.7917871, -0.6107972, 0.0, 1.5482891], [0.0, 0.0, -1.0, -10.6], [0.6107972, 0.7917871, 0.0, 80.5938464], [0.0, 0.0, 0.0, 1.0]], [[0.7829165, -0.6221269, 0.0, 1.060405], [0.0, 0.0, -1.0, -10.6], [0.6221269, 0.7829165, 0.0, 81.2169771], [0.0, 0.0, 0.0, 1.0]], [[0.7738872, -0.6333235, 0.0, 0.5637946], [0.0, 0.0, -1.0, -10.6], [0.6333235, 0.7738872, 0.0, 81.8327918], [0.0, 0.0, 0.0, 1.0]], [[0.7647028, -0.6443832, 0.0, 0.0586527], [0.0, 0.0, -1.0, -10.6], [0.6443832, 0.7647028, 0.0, 82.4410742], [0.0, 0.0, 0.0, 1.0]], [[0.7553669, -0.6553021, 0.0, -0.4548192], [0.0, 0.0, -1.0, -10.6], [0.6553021, 0.7553669, 0.0, 83.0416141], [0.0, 0.0, 0.0, 1.0]], [[0.7458834, -0.6660765, 0.0, -0.9764126], [0.0, 0.0, -1.0, -10.6], [0.6660765, 0.7458834, 0.0, 83.6342091], [0.0, 0.0, 0.0, 1.0]], [[0.7362561, -0.676703, 0.0, -1.5059129], [0.0, 0.0, -1.0, -10.6], [0.676703, 0.7362561, 0.0, 84.2186634], [0.0, 0.0, 0.0, 1.0]], [[0.7265179, -0.6871476, 0.0, -2.0415162], [0.0, 0.0, -1.0, -10.6], [0.6871476, 0.7265179, 0.0, 84.7931154], [0.0, 0.0, 0.0, 1.0]], [[0.7167003, -0.6973813, 0.0, -2.581485], [0.0, 0.0, -1.0, -10.6], [0.6973813, 0.7167003, 0.0, 85.3559732], [0.0, 0.0, 0.0, 1.0]], [[0.7068063, -0.7074071, 0.0, -3.1256516], [0.0, 0.0, -1.0, -10.6], [0.7074071, 0.7068063, 0.0, 85.9073905], [0.0, 0.0, 0.0, 1.0]], [[0.6968391, -0.7172274, 0.0, -3.6738471], [0.0, 0.0, -1.0, -10.6], [0.7172274, 0.6968391, 0.0, 86.4475095], [0.0, 0.0, 0.0, 1.0]], [[0.6868018, -0.7268448, 0.0, -4.2259024], [0.0, 0.0, -1.0, -10.6], [0.7268448, 0.6868018, 0.0, 86.9764624], [0.0, 0.0, 0.0, 1.0]], [[0.6766973, -0.7362613, 0.0, -4.7816479], [0.0, 0.0, -1.0, -10.6], [0.7362613, 0.6766973, 0.0, 87.4943733], [0.0, 0.0, 0.0, 1.0]], [[0.6665288, -0.7454793, 0.0, -5.3409141], [0.0, 0.0, -1.0, -10.6], [0.7454793, 0.6665288, 0.0, 88.0013588], [0.0, 0.0, 0.0, 1.0]], [[0.6562994, -0.7545005, 0.0, -5.9035317], [0.0, 0.0, -1.0, -10.6], [0.7545005, 0.6562994, 0.0, 88.4975297], [0.0, 0.0, 0.0, 1.0]], [[0.6460122, -0.7633271, 0.0, -6.4693316], [0.0, 0.0, -1.0, -10.6], [0.7633271, 0.6460122, 0.0, 88.9829919], [0.0, 0.0, 0.0, 1.0]], [[0.9716647, -0.2363636, 0.0, 11.4415569], [0.0, 0.0, -1.0, -10.6], [0.2363636, 0.9716647, 0.0, 60.0], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, 11.3174456], [0.0, 0.0, -1.0, -10.6], [0.2454545, 0.9694081, 0.0, 60.5], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, 11.1883446], [0.0, 0.0, -1.0, -10.6], [0.2545455, 0.9670608, 0.0, 61.0], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, 11.0542176], [0.0, 0.0, -1.0, -10.6], [0.2636364, 0.9646221, 0.0, 61.5], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, 10.9150262], [0.0, 0.0, -1.0, -10.6], [0.2727273, 0.9620914, 0.0, 62.0], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, 10.7707305], [0.0, 0.0, -1.0, -10.6], [0.2818182, 0.9594678, 0.0, 62.5], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, 10.6212885], [0.0, 0.0, -1.0, -10.6], [0.2909091, 0.9567507, 0.0, 63.0], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, 10.4666561], [0.0, 0.0, -1.0, -10.6], [0.3, 0.9539392, 0.0, 63.5], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, 10.3067873], [0.0, 0.0, -1.0, -10.6], [0.3090909, 0.9510325, 0.0, 64.0], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, 10.141634], [0.0, 0.0, -1.0, -10.6], [0.3181818, 0.9480297, 0.0, 64.5], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, 9.9711458], [0.0, 0.0, -1.0, -10.6], [0.3272727, 0.9449299, 0.0, 65.0], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, 9.7952701], [0.0, 0.0, -1.0, -10.6], [0.3363636, 0.9417322, 0.0, 65.5], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, 9.6139516], [0.0, 0.0, -1.0, -10.6], [0.3454545, 0.9384355, 0.0, 66.0], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, 9.4271329], [0.0, 0.0, -1.0, -10.6], [0.3545455, 0.9350388, 0.0, 66.5], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, 9.2347538], [0.0, 0.0, -1.0, -10.6], [0.3636364, 0.931541, 0.0, 67.0], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, 9.0367515], [0.0, 0.0, -1.0, -10.6], [0.3727273, 0.9279409, 0.0, 67.5], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, 8.8330601], [0.0, 0.0, -1.0, -10.6], [0.3818182, 0.9242375, 0.0, 68.0], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, 8.6236111], [0.0, 0.0, -1.0, -10.6], [0.3909091, 0.9204293, 0.0, 68.5], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, 8.4083326], [0.0, 0.0, -1.0, -10.6], [0.4, 0.9165151, 0.0, 69.0], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, 8.1871497], [0.0, 0.0, -1.0, -10.6], [0.4090909, 0.9124936, 0.0, 69.5], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, 7.959984], [0.0, 0.0, -1.0, -10.6], [0.4181818, 0.9083633, 0.0, 70.0], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, 7.7267534], [0.0, 0.0, -1.0, -10.6], [0.4272727, 0.9041228, 0.0, 70.5], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, 7.4873721], [0.0, 0.0, -1.0, -10.6], [0.4363636, 0.8997704, 0.0, 71.0], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, 7.2417506], [0.0, 0.0, -1.0, -10.6], [0.4454545, 0.8953046, 0.0, 71.5], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, 6.9897949], [0.0, 0.0, -1.0, -10.6], [0.4545455, 0.8907235, 0.0, 72.0], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, 6.7314067], [0.0, 0.0, -1.0, -10.6], [0.4636364, 0.8860256, 0.0, 72.5], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, 6.4664833], [0.0, 0.0, -1.0, -10.6], [0.4727273, 0.8812088, 0.0, 73.0], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, 6.1949167], [0.0, 0.0, -1.0, -10.6], [0.4818182, 0.8762712, 0.0, 73.5], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, 5.9165942], [0.0, 0.0, -1.0, -10.6], [0.4909091, 0.8712108, 0.0, 74.0], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, 5.6313972], [0.0, 0.0, -1.0, -10.6], [0.5, 0.8660254, 0.0, 74.5], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, 5.3392015], [0.0, 0.0, -1.0, -10.6], [0.5090909, 0.8607128, 0.0, 75.0], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, 5.0398767], [0.0, 0.0, -1.0, -10.6], [0.5181818, 0.8552705, 0.0, 75.5], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, 4.7332858], [0.0, 0.0, -1.0, -10.6], [0.5272727, 0.8496961, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, 4.4192848], [0.0, 0.0, -1.0, -10.6], [0.5363636, 0.843987, 0.0, 76.5], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, 4.0977223], [0.0, 0.0, -1.0, -10.6], [0.5454545, 0.8381404, 0.0, 77.0], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, 3.7684389], [0.0, 0.0, -1.0, -10.6], [0.5545455, 0.8321534, 0.0, 77.5], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, 3.4312668], [0.0, 0.0, -1.0, -10.6], [0.5636364, 0.826023, 0.0, 78.0], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, 3.0860289], [0.0, 0.0, -1.0, -10.6], [0.5727273, 0.819746, 0.0, 78.5], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, 2.7325385], [0.0, 0.0, -1.0, -10.6], [0.5818182, 0.8133189, 0.0, 79.0], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, 2.3705984], [0.0, 0.0, -1.0, -10.6], [0.5909091, 0.8067382, 0.0, 79.5], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, 2.0], [0.0, 0.0, -1.0, -10.6], [0.6, 0.8, 0.0, 80.0], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, 1.6205227], [0.0, 0.0, -1.0, -10.6], [0.6090909, 0.7931004, 0.0, 80.5], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, 1.2319326], [0.0, 0.0, -1.0, -10.6], [0.6181818, 0.7860351, 0.0, 81.0], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, 0.8339818], [0.0, 0.0, -1.0, -10.6], [0.6272727, 0.7787997, 0.0, 81.5], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, 0.4264069], [0.0, 0.0, -1.0, -10.6], [0.6363636, 0.7713892, 0.0, 82.0], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, 0.0089276], [0.0, 0.0, -1.0, -10.6], [0.6454545, 0.7637987, 0.0, 82.5], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -0.4187542], [0.0, 0.0, -1.0, -10.6], [0.6545455, 0.7560227, 0.0, 83.0], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -0.8569568], [0.0, 0.0, -1.0, -10.6], [0.6636364, 0.7480553, 0.0, 83.5], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -1.3060201], [0.0, 0.0, -1.0, -10.6], [0.6727273, 0.7398905, 0.0, 84.0], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -1.7663077], [0.0, 0.0, -1.0, -10.6], [0.6818182, 0.7315217, 0.0, 84.5], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -2.2382093], [0.0, 0.0, -1.0, -10.6], [0.6909091, 0.7229416, 0.0, 85.0], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -2.7221436], [0.0, 0.0, -1.0, -10.6], [0.7, 0.7141428, 0.0, 85.5], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -3.2185611], [0.0, 0.0, -1.0, -10.6], [0.7090909, 0.7051171, 0.0, 86.0], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -3.7279475], [0.0, 0.0, -1.0, -10.6], [0.7181818, 0.6958555, 0.0, 86.5], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -4.2508278], [0.0, 0.0, -1.0, -10.6], [0.7272727, 0.6863486, 0.0, 87.0], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -4.7877708], [0.0, 0.0, -1.0, -10.6], [0.7363636, 0.676586, 0.0, 87.5], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -5.3393944], [0.0, 0.0, -1.0, -10.6], [0.7454545, 0.6665565, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -5.9063718], [0.0, 0.0, -1.0, -10.6], [0.7545455, 0.6562478, 0.0, 88.5], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -6.4894382], [0.0, 0.0, -1.0, -10.6], [0.7636364, 0.6456466, 0.0, 89.0], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -7.0893999], [0.0, 0.0, -1.0, -10.6], [0.7727273, 0.6347382, 0.0, 89.5], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -7.7071436], [0.0, 0.0, -1.0, -10.6], [0.7818182, 0.6235065, 0.0, 90.0], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -8.3436484], [0.0, 0.0, -1.0, -10.6], [0.7909091, 0.6119337, 0.0, 90.5], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -9.0], [0.0, 0.0, -1.0, -10.6], [0.8, 0.6, 0.0, 91.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -9.6774073], [0.0, 0.0, -1.0, -10.6], [0.8090909, 0.5876835, 0.0, 91.5], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -10.3772234], [0.0, 0.0, -1.0, -10.6], [0.8181818, 0.5749596, 0.0, 92.0], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -12.8544405], [0.0, 0.0, -1.0, -10.6], [0.8480481, 0.5299193, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]], [[0.9979646, -0.0637703, 0.0, 12.8880532], [0.0, 0.0, -1.0, -10.6], [0.0637703, 0.9979646, 0.0, 50.5073663], [0.0, 0.0, 0.0, 1.0]], [[0.9974294, -0.0716561, 0.0, 12.8586168], [0.0, 0.0, -1.0, -10.6], [0.0716561, 0.9974294, 0.0, 50.9410861], [0.0, 0.0, 0.0, 1.0]], [[0.9968319, -0.0795375, 0.0, 12.8257533], [0.0, 0.0, -1.0, -10.6], [0.0795375, 0.9968319, 0.0, 51.3745598], [0.0, 0.0, 0.0, 1.0]], [[0.9961721, -0.0874138, 0.0, 12.7894647], [0.0, 0.0, -1.0, -10.6], [0.0874138, 0.9961721, 0.0, 51.8077602], [0.0, 0.0, 0.0, 1.0]], [[0.9954501, -0.0952847, 0.0, 12.7497532], [0.0, 0.0, -1.0, -10.6], [0.0952847, 0.9954501, 0.0, 52.2406603], [0.0, 0.0, 0.0, 1.0]], [[0.9946658, -0.1031497, 0.0, 12.7066214], [0.0, 0.0, -1.0, -10.6], [0.1031497, 0.9946658, 0.0, 52.6732329], [0.0, 0.0, 0.0, 1.0]], [[0.9938195, -0.1110082, 0.0, 12.660072], [0.0, 0.0, -1.0, -10.6], [0.1110082, 0.9938195, 0.0, 53.1054511], [0.0, 0.0, 0.0, 1.0]], [[0.992911, -0.1188598, 0.0, 12.6101077], [0.0, 0.0, -1.0, -10.6], [0.1188598, 0.992911, 0.0, 53.5372879], [0.0, 0.0, 0.0, 1.0]], [[0.9919406, -0.1267039, 0.0, 12.5567319], [0.0, 0.0, -1.0, -10.6], [0.1267039, 0.9919406, 0.0, 53.9687163], [0.0, 0.0, 0.0, 1.0]], [[0.9909081, -0.1345402, 0.0, 12.4999477], [0.0, 0.0, -1.0, -10.6], [0.1345402, 0.9909081, 0.0, 54.3997094], [0.0, 0.0, 0.0, 1.0]], [[0.9898138, -0.142368, 0.0, 12.4397588], [0.0, 0.0, -1.0, -10.6], [0.142368, 0.9898138, 0.0, 54.8302402], [0.0, 0.0, 0.0, 1.0]], [[0.9886576, -0.1501869, 0.0, 12.3761689], [0.0, 0.0, -1.0, -10.6], [0.1501869, 0.9886576, 0.0, 55.2602817], [0.0, 0.0, 0.0, 1.0]], [[0.9874397, -0.1579965, 0.0, 12.309182], [0.0, 0.0, -1.0, -10.6], [0.1579965, 0.9874397, 0.0, 55.6898073], [0.0, 0.0, 0.0, 1.0]], [[0.98616, -0.1657962, 0.0, 12.2388022], [0.0, 0.0, -1.0, -10.6], [0.1657962, 0.98616, 0.0, 56.11879], [0.0, 0.0, 0.0, 1.0]], [[0.9848188, -0.1735855, 0.0, 12.1650341], [0.0, 0.0, -1.0, -10.6], [0.1735855, 0.9848188, 0.0, 56.547203], [0.0, 0.0, 0.0, 1.0]], [[0.983416, -0.181364, 0.0, 12.0878821], [0.0, 0.0, -1.0, -10.6], [0.181364, 0.983416, 0.0, 56.9750195], [0.0, 0.0, 0.0, 1.0]], [[0.9819518, -0.1891311, 0.0, 12.007351], [0.0, 0.0, -1.0, -10.6], [0.1891311, 0.9819518, 0.0, 57.4022129], [0.0, 0.0, 0.0, 1.0]], [[0.9804263, -0.1968865, 0.0, 11.923446], [0.0, 0.0, -1.0, -10.6], [0.1968865, 0.9804263, 0.0, 57.8287565], [0.0, 0.0, 0.0, 1.0]], [[0.9788395, -0.2046295, 0.0, 11.8361723], [0.0, 0.0, -1.0, -10.6], [0.2046295, 0.9788395, 0.0, 58.2546235], [0.0, 0.0, 0.0, 1.0]], [[0.9771916, -0.2123598, 0.0, 11.7455353], [0.0, 0.0, -1.0, -10.6], [0.2123598, 0.9771916, 0.0, 58.6797875], [0.0, 0.0, 0.0, 1.0]], [[0.9754826, -0.2200768, 0.0, 11.6515407], [0.0, 0.0, -1.0, -10.6], [0.2200768, 0.9754826, 0.0, 59.1042218], [0.0, 0.0, 0.0, 1.0]], [[0.9737126, -0.22778, 0.0, 11.5541943], [0.0, 0.0, -1.0, -10.6], [0.22778, 0.9737126, 0.0, 59.5278999], [0.0, 0.0, 0.0, 1.0]], [[0.9718819, -0.235469, 0.0, 11.4535022], [0.0, 0.0, -1.0, -10.6], [0.235469, 0.9718819, 0.0, 59.9507953], [0.0, 0.0, 0.0, 1.0]], [[0.9699904, -0.2431433, 0.0, 11.3494708], [0.0, 0.0, -1.0, -10.6], [0.2431433, 0.9699904, 0.0, 60.3728817], [0.0, 0.0, 0.0, 1.0]], [[0.9680383, -0.2508024, 0.0, 11.2421065], [0.0, 0.0, -1.0, -10.6], [0.2508024, 0.9680383, 0.0, 60.7941326], [0.0, 0.0, 0.0, 1.0]], [[0.9660257, -0.2584459, 0.0, 11.131416], [0.0, 0.0, -1.0, -10.6], [0.2584459, 0.9660257, 0.0, 61.2145218], [0.0, 0.0, 0.0, 1.0]], [[0.9639528, -0.2660731, 0.0, 11.0174063], [0.0, 0.0, -1.0, -10.6], [0.2660731, 0.9639528, 0.0, 61.634023], [0.0, 0.0, 0.0, 1.0]], [[0.9618197, -0.2736838, 0.0, 10.9000845], [0.0, 0.0, -1.0, -10.6], [0.2736838, 0.9618197, 0.0, 62.0526099], [0.0, 0.0, 0.0, 1.0]], [[0.9596265, -0.2812774, 0.0, 10.7794578], [0.0, 0.0, -1.0, -10.6], [0.2812774, 0.9596265, 0.0, 62.4702565], [0.0, 0.0, 0.0, 1.0]], [[0.9573733, -0.2888534, 0.0, 10.6555339], [0.0, 0.0, -1.0, -10.6], [0.2888534, 0.9573733, 0.0, 62.8869366], [0.0, 0.0, 0.0, 1.0]], [[0.9550604, -0.2964113, 0.0, 10.5283204], [0.0, 0.0, -1.0, -10.6], [0.2964113, 0.9550604, 0.0, 63.3026242], [0.0, 0.0, 0.0, 1.0]], [[0.9526877, -0.3039508, 0.0, 10.3978254], [0.0, 0.0, -1.0, -10.6], [0.3039508, 0.9526877, 0.0, 63.7172933], [0.0, 0.0, 0.0, 1.0]], [[0.9502556, -0.3114712, 0.0, 10.2640569], [0.0, 0.0, -1.0, -10.6], [0.3114712, 0.9502556, 0.0, 64.1309181], [0.0, 0.0, 0.0, 1.0]], [[0.9477641, -0.3189722, 0.0, 10.1270234], [0.0, 0.0, -1.0, -10.6], [0.3189722, 0.9477641, 0.0, 64.5434726], [0.0, 0.0, 0.0, 1.0]], [[0.9452133, -0.3264533, 0.0, 9.9867334], [0.0, 0.0, -1.0, -10.6], [0.3264533, 0.9452133, 0.0, 64.9549312], [0.0, 0.0, 0.0, 1.0]], [[0.9426036, -0.333914, 0.0, 9.8431956], [0.0, 0.0, -1.0, -10.6], [0.333914, 0.9426036, 0.0, 65.3652681], [0.0, 0.0, 0.0, 1.0]], [[0.9399349, -0.3413538, 0.0, 9.696419], [0.0, 0.0, -1.0, -10.6], [0.3413538, 0.9399349, 0.0, 65.7744576], [0.0, 0.0, 0.0, 1.0]], [[0.9372075, -0.3487723, 0.0, 9.5464129], [0.0, 0.0, -1.0, -10.6], [0.3487723, 0.9372075, 0.0, 66.1824743], [0.0, 0.0, 0.0, 1.0]], [[0.9344216, -0.356169, 0.0, 9.3931865], [0.0, 0.0, -1.0, -10.6], [0.356169, 0.9344216, 0.0, 66.5892926], [0.0, 0.0, 0.0, 1.0]], [[0.9315773, -0.3635434, 0.0, 9.2367494], [0.0, 0.0, -1.0, -10.6], [0.3635434, 0.9315773, 0.0, 66.9948871], [0.0, 0.0, 0.0, 1.0]], [[0.9286748, -0.3708951, 0.0, 9.0771115], [0.0, 0.0, -1.0, -10.6], [0.3708951, 0.9286748, 0.0, 67.3992324], [0.0, 0.0, 0.0, 1.0]], [[0.9257142, -0.3782237, 0.0, 8.9142826], [0.0, 0.0, -1.0, -10.6], [0.3782237, 0.9257142, 0.0, 67.8023034], [0.0, 0.0, 0.0, 1.0]], [[0.9226959, -0.3855286, 0.0, 8.748273], [0.0, 0.0, -1.0, -10.6], [0.3855286, 0.9226959, 0.0, 68.2040748], [0.0, 0.0, 0.0, 1.0]], [[0.9196199, -0.3928095, 0.0, 8.579093], [0.0, 0.0, -1.0, -10.6], [0.3928095, 0.9196199, 0.0, 68.6045215], [0.0, 0.0, 0.0, 1.0]], [[0.9164864, -0.4000658, 0.0, 8.4067532], [0.0, 0.0, -1.0, -10.6], [0.4000658, 0.9164864, 0.0, 69.0036186], [0.0, 0.0, 0.0, 1.0]], [[0.9132957, -0.4072971, 0.0, 8.2312644], [0.0, 0.0, -1.0, -10.6], [0.4072971, 0.9132957, 0.0, 69.401341], [0.0, 0.0, 0.0, 1.0]], [[0.910048, -0.414503, 0.0, 8.0526375], [0.0, 0.0, -1.0, -10.6], [0.414503, 0.910048, 0.0, 69.7976639], [0.0, 0.0, 0.0, 1.0]], [[0.9067433, -0.421683, 0.0, 7.8708837], [0.0, 0.0, -1.0, -10.6], [0.421683, 0.9067433, 0.0, 70.1925626], [0.0, 0.0, 0.0, 1.0]], [[0.9033821, -0.4288366, 0.0, 7.6860143], [0.0, 0.0, -1.0, -10.6], [0.4288366, 0.9033821, 0.0, 70.5860125], [0.0, 0.0, 0.0, 1.0]], [[0.8999644, -0.4359634, 0.0, 7.4980409], [0.0, 0.0, -1.0, -10.6], [0.4359634, 0.8999644, 0.0, 70.9779888], [0.0, 0.0, 0.0, 1.0]], [[0.8964905, -0.443063, 0.0, 7.3069752], [0.0, 0.0, -1.0, -10.6], [0.443063, 0.8964905, 0.0, 71.3684672], [0.0, 0.0, 0.0, 1.0]], [[0.8929605, -0.450135, 0.0, 7.1128293], [0.0, 0.0, -1.0, -10.6], [0.450135, 0.8929605, 0.0, 71.7574232], [0.0, 0.0, 0.0, 1.0]], [[0.8893748, -0.4571788, 0.0, 6.9156151], [0.0, 0.0, -1.0, -10.6], [0.4571788, 0.8893748, 0.0, 72.1448325], [0.0, 0.0, 0.0, 1.0]], [[0.8857335, -0.464194, 0.0, 6.715345], [0.0, 0.0, -1.0, -10.6], [0.464194, 0.8857335, 0.0, 72.530671], [0.0, 0.0, 0.0, 1.0]], [[0.8820369, -0.4711803, 0.0, 6.5120315], [0.0, 0.0, -1.0, -10.6], [0.4711803, 0.8820369, 0.0, 72.9149146], [0.0, 0.0, 0.0, 1.0]], [[0.8782852, -0.4781371, 0.0, 6.3056874], [0.0, 0.0, -1.0, -10.6], [0.4781371, 0.8782852, 0.0, 73.2975391], [0.0, 0.0, 0.0, 1.0]], [[0.8744786, -0.485064, 0.0, 6.0963255], [0.0, 0.0, -1.0, -10.6], [0.485064, 0.8744786, 0.0, 73.6785208], [0.0, 0.0, 0.0, 1.0]], [[0.8706174, -0.4919607, 0.0, 5.8839589], [0.0, 0.0, -1.0, -10.6], [0.4919607, 0.8706174, 0.0, 74.0578358], [0.0, 0.0, 0.0, 1.0]], [[0.8667018, -0.4988266, 0.0, 5.6686009], [0.0, 0.0, -1.0, -10.6], [0.4988266, 0.8667018, 0.0, 74.4354604], [0.0, 0.0, 0.0, 1.0]], [[0.8627321, -0.5056613, 0.0, 5.4502649], [0.0, 0.0, -1.0, -10.6], [0.5056613, 0.8627321, 0.0, 74.8113711], [0.0, 0.0, 0.0, 1.0]], [[0.8587084, -0.5124644, 0.0, 5.2289645], [0.0, 0.0, -1.0, -10.6], [0.5124644, 0.8587084, 0.0, 75.1855443], [0.0, 0.0, 0.0, 1.0]], [[0.8546312, -0.5192356, 0.0, 5.0047137], [0.0, 0.0, -1.0, -10.6], [0.5192356, 0.8546312, 0.0, 75.5579567], [0.0, 0.0, 0.0, 1.0]], [[0.8505005, -0.5259743, 0.0, 4.7775263], [0.0, 0.0, -1.0, -10.6], [0.5259743, 0.8505005, 0.0, 75.928585], [0.0, 0.0, 0.0, 1.0]], [[0.8463167, -0.5326801, 0.0, 4.5474166], [0.0, 0.0, -1.0, -10.6], [0.5326801, 0.8463167, 0.0, 76.2974061], [0.0, 0.0, 0.0, 1.0]], [[0.84208, -0.5393527, 0.0, 4.314399], [0.0, 0.0, -1.0, -10.6], [0.5393527, 0.84208, 0.0, 76.6643969], [0.0, 0.0, 0.0, 1.0]], [[0.8377907, -0.5459915, 0.0, 4.078488], [0.0, 0.0, -1.0, -10.6], [0.5459915, 0.8377907, 0.0, 77.0295345], [0.0, 0.0, 0.0, 1.0]], [[0.8334491, -0.5525963, 0.0, 3.8396984], [0.0, 0.0, -1.0, -10.6], [0.5525963, 0.8334491, 0.0, 77.392796], [0.0, 0.0, 0.0, 1.0]], [[0.8290554, -0.5591665, 0.0, 3.598045], [0.0, 0.0, -1.0, -10.6], [0.5591665, 0.8290554, 0.0, 77.7541589], [0.0, 0.0, 0.0, 1.0]], [[0.8246099, -0.5657018, 0.0, 3.3535431], [0.0, 0.0, -1.0, -10.6], [0.5657018, 0.8246099, 0.0, 78.1136004], [0.0, 0.0, 0.0, 1.0]], [[0.8201129, -0.5722018, 0.0, 3.1062077], [0.0, 0.0, -1.0, -10.6], [0.5722018, 0.8201129, 0.0, 78.4710982], [0.0, 0.0, 0.0, 1.0]], [[0.8155646, -0.578666, 0.0, 2.8560545], [0.0, 0.0, -1.0, -10.6], [0.578666, 0.8155646, 0.0, 78.82663], [0.0, 0.0, 0.0, 1.0]], [[0.8109654, -0.5850941, 0.0, 2.603099], [0.0, 0.0, -1.0, -10.6], [0.5850941, 0.8109654, 0.0, 79.1801734], [0.0, 0.0, 0.0, 1.0]], [[0.8063156, -0.5914856, 0.0, 2.347357], [0.0, 0.0, -1.0, -10.6], [0.5914856, 0.8063156, 0.0, 79.5317065], [0.0, 0.0, 0.0, 1.0]], [[0.8016154, -0.5978401, 0.0, 2.0888446], [0.0, 0.0, -1.0, -10.6], [0.5978401, 0.8016154, 0.0, 79.8812072], [0.0, 0.0, 0.0, 1.0]], [[0.7968651, -0.6041573, 0.0, 1.8275778], [0.0, 0.0, -1.0, -10.6], [0.6041573, 0.7968651, 0.0, 80.2286537], [0.0, 0.0, 0.0, 1.0]], [[0.792065, -0.6104368, 0.0, 1.5635729], [0.0, 0.0, -1.0, -10.6], [0.6104368, 0.792065, 0.0, 80.5740244], [0.0, 0.0, 0.0, 1.0]], [[0.7872154, -0.6166781, 0.0, 1.2968466], [0.0, 0.0, -1.0, -10.6], [0.6166781, 0.7872154, 0.0, 80.9172976], [0.0, 0.0, 0.0, 1.0]], [[0.7823166, -0.6228809, 0.0, 1.0274154], [0.0, 0.0, -1.0, -10.6], [0.6228809, 0.7823166, 0.0, 81.2584519], [0.0, 0.0, 0.0, 1.0]], [[0.777369, -0.6290448, 0.0, 0.7552961], [0.0, 0.0, -1.0, -10.6], [0.6290448, 0.777369, 0.0, 81.597466], [0.0, 0.0, 0.0, 1.0]], [[0.7723728, -0.6351694, 0.0, 0.4805058], [0.0, 0.0, -1.0, -10.6], [0.6351694, 0.7723728, 0.0, 81.9343187], [0.0, 0.0, 0.0, 1.0]], [[0.7673284, -0.6412543, 0.0, 0.2030617], [0.0, 0.0, -1.0, -10.6], [0.6412543, 0.7673284, 0.0, 82.268989], [0.0, 0.0, 0.0, 1.0]], [[0.762236, -0.6472992, 0.0, -0.077019], [0.0, 0.0, -1.0, -10.6], [0.6472992, 0.762236, 0.0, 82.6014559], [0.0, 0.0, 0.0, 1.0]], [[0.757096, -0.6533036, 0.0, -0.3597187], [0.0, 0.0, -1.0, -10.6], [0.6533036, 0.757096, 0.0, 82.9316987], [0.0, 0.0, 0.0, 1.0]], [[0.7519087, -0.6592672, 0.0, -0.6450198], [0.0, 0.0, -1.0, -10.6], [0.6592672, 0.7519087, 0.0, 83.2596968], [0.0, 0.0, 0.0, 1.0]], [[0.7466745, -0.6651896, 0.0, -0.9329044], [0.0, 0.0, -1.0, -10.6], [0.6651896, 0.7466745, 0.0, 83.5854296], [0.0, 0.0, 0.0, 1.0]], [[0.7413936, -0.6710705, 0.0, -1.2233546], [0.0, 0.0, -1.0, -10.6], [0.6710705, 0.7413936, 0.0, 83.9088769], [0.0, 0.0, 0.0, 1.0]], [[0.7360663, -0.6769094, 0.0, -1.5163523], [0.0, 0.0, -1.0, -10.6], [0.6769094, 0.7360663, 0.0, 84.2300184], [0.0, 0.0, 0.0, 1.0]], [[0.7306931, -0.6827061, 0.0, -1.811879], [0.0, 0.0, -1.0, -10.6], [0.6827061, 0.7306931, 0.0, 84.548834], [0.0, 0.0, 0.0, 1.0]], [[0.7252742, -0.6884601, 0.0, -2.1099164], [0.0, 0.0, -1.0, -10.6], [0.6884601, 0.7252742, 0.0, 84.8653038], [0.0, 0.0, 0.0, 1.0]], [[0.7198101, -0.6941711, 0.0, -2.4104458], [0.0, 0.0, -1.0, -10.6], [0.6941711, 0.7198101, 0.0, 85.1794081], [0.0, 0.0, 0.0, 1.0]], [[0.7143009, -0.6998387, 0.0, -2.7134485], [0.0, 0.0, -1.0, -10.6], [0.6998387, 0.7143009, 0.0, 85.4911272], [0.0, 0.0, 0.0, 1.0]], [[0.7087472, -0.7054626, 0.0, -3.0189056], [0.0, 0.0, -1.0, -10.6], [0.7054626, 0.7087472, 0.0, 85.8004417], [0.0, 0.0, 0.0, 1.0]], [[0.7031491, -0.7110424, 0.0, -3.3267978], [0.0, 0.0, -1.0, -10.6], [0.7110424, 0.7031491, 0.0, 86.1073322], [0.0, 0.0, 0.0, 1.0]], [[0.6975072, -0.7165778, 0.0, -3.6371061], [0.0, 0.0, -1.0, -10.6], [0.7165778, 0.6975072, 0.0, 86.4117796], [0.0, 0.0, 0.0, 1.0]], [[0.6918216, -0.7220685, 0.0, -3.949811], [0.0, 0.0, -1.0, -10.6], [0.7220685, 0.6918216, 0.0, 86.7137649], [0.0, 0.0, 0.0, 1.0]], [[0.6860929, -0.727514, 0.0, -4.264893], [0.0, 0.0, -1.0, -10.6], [0.727514, 0.6860929, 0.0, 87.0132691], [0.0, 0.0, 0.0, 1.0]], [[0.6803212, -0.7329141, 0.0, -4.5823325], [0.0, 0.0, -1.0, -10.6], [0.7329141, 0.6803212, 0.0, 87.3102736], [0.0, 0.0, 0.0, 1.0]], [[0.6745071, -0.7382684, 0.0, -4.9021094], [0.0, 0.0, -1.0, -10.6], [0.7382684, 0.6745071, 0.0, 87.6047598], [0.0, 0.0, 0.0, 1.0]], [[0.6686508, -0.7435765, 0.0, -5.224204], [0.0, 0.0, -1.0, -10.6], [0.7435765, 0.6686508, 0.0, 87.8967093], [0.0, 0.0, 0.0, 1.0]], [[0.6627528, -0.7488383, 0.0, -5.5485961], [0.0, 0.0, -1.0, -10.6], [0.7488383, 0.6627528, 0.0, 88.1861039], [0.0, 0.0, 0.0, 1.0]], [[0.6568134, -0.7540532, 0.0, -5.8752654], [0.0, 0.0, -1.0, -10.6], [0.7540532, 0.6568134, 0.0, 88.4729255], [0.0, 0.0, 0.0, 1.0]], [[0.6508329, -0.759221, 0.0, -6.2041915], [0.0, 0.0, -1.0, -10.6], [0.759221, 0.6508329, 0.0, 88.7571562], [0.0, 0.0, 0.0, 1.0]], [[0.6448117, -0.7643414, 0.0, -6.5353538], [0.0, 0.0, -1.0, -10.6], [0.7643414, 0.6448117, 0.0, 89.0387782], [0.0, 0.0, 0.0, 1.0]], [[0.6387503, -0.7694141, 0.0, -6.8687317], [0.0, 0.0, -1.0, -10.6], [0.7694141, 0.6387503, 0.0, 89.3177739], [0.0, 0.0, 0.0, 1.0]], [[0.632649, -0.7744387, 0.0, -7.2043043], [0.0, 0.0, -1.0, -10.6], [0.7744387, 0.632649, 0.0, 89.5941259], [0.0, 0.0, 0.0, 1.0]], [[0.6265082, -0.7794149, 0.0, -7.5420508], [0.0, 0.0, -1.0, -10.6], [0.7794149, 0.6265082, 0.0, 89.867817], [0.0, 0.0, 0.0, 1.0]], [[0.6203282, -0.7843424, 0.0, -7.8819499], [0.0, 0.0, -1.0, -10.6], [0.7843424, 0.6203282, 0.0, 90.13883], [0.0, 0.0, 0.0, 1.0]], [[0.6141094, -0.7892209, 0.0, -8.2239804], [0.0, 0.0, -1.0, -10.6], [0.7892209, 0.6141094, 0.0, 90.407148], [0.0, 0.0, 0.0, 1.0]], [[0.6078523, -0.7940501, 0.0, -8.568121], [0.0, 0.0, -1.0, -10.6], [0.7940501, 0.6078523, 0.0, 90.6727543], [0.0, 0.0, 0.0, 1.0]], [[0.6015573, -0.7988297, 0.0, -8.9143502], [0.0, 0.0, -1.0, -10.6], [0.7988297, 0.6015573, 0.0, 90.9356322], [0.0, 0.0, 0.0, 1.0]], [[0.5952246, -0.8035594, 0.0, -9.2626463], [0.0, 0.0, -1.0, -10.6], [0.8035594, 0.5952246, 0.0, 91.1957653], [0.0, 0.0, 0.0, 1.0]], [[0.5888548, -0.8082389, 0.0, -9.6129876], [0.0, 0.0, -1.0, -10.6], [0.8082389, 0.5888548, 0.0, 91.4531375], [0.0, 0.0, 0.0, 1.0]], [[0.5824481, -0.8128679, 0.0, -9.9653523], [0.0, 0.0, -1.0, -10.6], [0.8128679, 0.5824481, 0.0, 91.7077325], [0.0, 0.0, 0.0, 1.0]], [[0.5760051, -0.8174461, 0.0, -10.3197182], [0.0, 0.0, -1.0, -10.6], [0.8174461, 0.5760051, 0.0, 91.9595345], [0.0, 0.0, 0.0, 1.0]], [[0.5695261, -0.8219732, 0.0, -10.6760632], [0.0, 0.0, -1.0, -10.6], [0.8219732, 0.5695261, 0.0, 92.2085278], [0.0, 0.0, 0.0, 1.0]], [[0.5630115, -0.826449, 0.0, -11.0343651], [0.0, 0.0, -1.0, -10.6], [0.826449, 0.5630115, 0.0, 92.4546968], [0.0, 0.0, 0.0, 1.0]], [[0.5564618, -0.8308732, 0.0, -11.3946016], [0.0, 0.0, -1.0, -10.6], [0.8308732, 0.5564618, 0.0, 92.6980261], [0.0, 0.0, 0.0, 1.0]], [[0.5498773, -0.8352455, 0.0, -11.75675], [0.0, 0.0, -1.0, -10.6], [0.8352455, 0.5498773, 0.0, 92.9385005], [0.0, 0.0, 0.0, 1.0]], [[0.5432584, -0.8395655, 0.0, -12.1207878], [0.0, 0.0, -1.0, -10.6], [0.8395655, 0.5432584, 0.0, 93.1761051], [0.0, 0.0, 0.0, 1.0]], [[0.5366056, -0.8438332, 0.0, -12.4866923], [0.0, 0.0, -1.0, -10.6], [0.8438332, 0.5366056, 0.0, 93.4108249], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -12.8544405], [0.0, 0.0, -1.0, -10.6], [0.8480481, 0.5299193, 0.0, 93.6426453], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=5,r=10/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=7,r=3.05); }
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, -56, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -21.2564143], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.364274], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.5163278], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.6256921], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.7810338], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.8852438], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.0505276], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.1428133], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.3248007], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.3982834], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.6038405], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.6515357], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.8876307], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.9024505], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.1761505], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.1509072], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.4693754], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.3967844], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.7672764], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.63996], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.0698202], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.8803114], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.3769692], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.1177158], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.6886816], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.3520503], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.0049108], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.583192], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3256062], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.8110183], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.6507124], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.0354071], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.9801696], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.256237], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.3139135], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4733874], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.6518755], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.6867388], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9939823], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.896173], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.3401563], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1015733], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6903154], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.3028245], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.0443734], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4998135], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.4022395], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6924291], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.763819], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8805624], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.1290126], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.0641072], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4977174], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2429596], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8698264], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4170189], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.2452285], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.5861872], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.6238092], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.7503698], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.0054503], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9094756], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.39003], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.0634169], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.7774232], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2121099], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.1675017], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3554743], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.5601342], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4934344], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.9551866], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6259181], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.3525222], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.752858], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7520015], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8741909], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.1534831], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9898584], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5568231], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0998064], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.9618761], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2039857], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.3684945], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3023521], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7765296], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.394866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1858313], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.481493], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5962482], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5622035], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.0076284], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6369731], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4198191], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7057824], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8326671], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7686172], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.2460191], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8254684], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.6597216], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8763318], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.07241], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.921086], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.4828393], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9596944], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8909955], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9922766], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2968603], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0189475], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7004116], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0398187], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1016245], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0549982], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.5004714], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0645914], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8969229], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.068701], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.290948], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0674276], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.1142863], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.6616287], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3366581], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.8187539], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5610258], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9741554], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.7874039], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.1278206], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0158077], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2797363], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.2462532], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4298887], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4787573], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.5782633], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.7133376], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.7248448], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9500123], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8696174], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.1888009], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0125645], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.4297235], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1536686], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6728011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.2929115], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.9180557], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4302742], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.1655105], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.5657368], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.4151894], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6992786], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.6671176], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8308778], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.9213214], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9605117], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.1778283], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.0881566], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4366669], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2137876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.6978674], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.337379], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.961461], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4589036], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.2274805], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.578333], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4959602], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6956376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.7669361], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8107866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.0404457], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9237473], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3165282], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.034486], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5952249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.1429669], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.8765788], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2491531], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.160635], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3530053], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.4474411], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4544827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.7370467], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5535423], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.0295039], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6501392], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.3248675], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.744226], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.6231952], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8357529], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.9245474], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9246677], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.2289881], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0109153], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5365842], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0944376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8474066], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1751736], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.1615301], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2530588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.4790334], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3280249], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1245182], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4689078], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.4526815], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5346676], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.7845891], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5971937], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1203463], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6563951], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.4600653], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.712175], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8038653], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7644304], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1518736], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8130513], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5042262], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8579203], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.8610685], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8989119], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.2225564], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9358913], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.5888575], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.968714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.9601517], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9972243], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.3366336], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0212545], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7185129], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0406231], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1060174], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0551337], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.4993941], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0645728], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8989123], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0687079], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3048662], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.067285], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.7175781], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0600255], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.1374029], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0466231], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.5647321], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0267396], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.0], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4436902], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9659866], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8963439], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9242319], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.45469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.2564143], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.364274], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.4180194], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.527593], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.5809103], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.6896296], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.7450767], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 67.8503737], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.9105086], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.0098152], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.0771955], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.1679442], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.2451271], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.3247508], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.4142927], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.4802251], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.584682], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.6343575], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.7562842], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.7871384], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.9290885], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.9385582], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.1030843], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.0886074], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.2782606], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.2372767], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.4546065], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.3845568], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.632111], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.5304384], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.810763], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.6749125], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.9905513], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.8179701], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.1714647], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.9596021], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.3534919], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.0997998], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.5366216], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.2385545], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.7208422], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.3758573], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.9061422], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.5116998], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.0925102], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.6460734], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.2799344], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.7789699], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.4684032], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.9103807], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.6579048], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.0402979], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.8484272], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.1687132], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0399587], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.2956186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.2324873], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4210062], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4260009], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.5448681], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.6204875], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.6671967], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.8159348], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.7879843], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.0123307], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.9072233], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.209663], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.0249062], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.4079193], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.1410258], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6070871], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.2555748], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.8071541], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.368546], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.0081078], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.4799323], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.2099356], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.5897269], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.4126249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6979228], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.616163], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.8045133], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.8205372], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9094917], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.0257348], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.0128515], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.231743], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.1145862], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4385488], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2146894], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.6461393], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.313155], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8545016], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.4099767], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.0636227], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.5051485], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.2734895], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.5986645], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4840889], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6905187], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.6954076], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.7807056], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9074327], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.8692194], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.1201507], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9560546], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3335484], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.0412058], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5476124], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.1246676], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.7623295], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2064349], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.9776861], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2865026], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.1936688], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.3648656], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.4102642], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.441519], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.6274586], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5164581], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.8452386], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5896782], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.0635905], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6611747], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.2825007], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7309431], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.5019555], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7989791], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7219411], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.8652784], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.942444], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9298369], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.1634502], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9926506], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.384946], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0537155], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.6069175], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1130278], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.8293508], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1705838], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0522322], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2263799], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2755476], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.2804126], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.4992831], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3326786], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.7234247], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3831746], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.9479584], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4318974], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.1728702], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.478844], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.398146], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.5240115], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.6237718], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.567397], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8497335], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6089978], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.0760169], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6488113], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.3026079], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6868351], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.5294924], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7230667], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.7566561], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7575039], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.984085], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7901446], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.2117647], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8209867], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.4396812], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8500282], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.66782], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8772675], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.896167], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9027027], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.1247079], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9263322], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.3534284], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9481547], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.5823143], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9681687], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -39.8113512], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9863729], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.0405248], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0027664], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.2698209], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0173479], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.499225], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0301167], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.7287229], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0410719], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -40.9583002], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0502128], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.1879426], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0575388], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.4176357], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0630496], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.6473652], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0667447], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -41.8771168], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.068624], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.106876], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0686872], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.3366285], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0669345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.56636], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0633659], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -42.7960562], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0579816], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.0257025], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.050782], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.2552849], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0417675], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.4847888], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0309387], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.7141999], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.0182963], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -43.9435039], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.003841], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.1726866], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9875738], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.4017335], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9694956], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.6306303], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9496077], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -44.8593628], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9279112], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.0879167], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9044075], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.3162777], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.879098], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.5444315], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8519844], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -45.7723638], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.8230684], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.0000605], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7923517], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.2275073], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7598363], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -46.45469], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, 44, 8]*separation) multmatrix(([[[0.9979646, -0.0637703, 0.0, -21.2564143], [0.0, 0.0, -1.0, 11.5], [0.0637703, 0.9979646, 0.0, 67.364274], [0.0, 0.0, 0.0, 1.0]], [[0.9970757, -0.0764207, 0.0, -21.5163278], [0.0, 0.0, -1.0, 11.5], [0.0764207, 0.9970757, 0.0, 67.6256921], [0.0, 0.0, 0.0, 1.0]], [[0.99602, -0.0891302, 0.0, -21.7810338], [0.0, 0.0, -1.0, 11.5], [0.0891302, 0.99602, 0.0, 67.8852438], [0.0, 0.0, 0.0, 1.0]], [[0.9947951, -0.1018958, 0.0, -22.0505276], [0.0, 0.0, -1.0, 11.5], [0.1018958, 0.9947951, 0.0, 68.1428133], [0.0, 0.0, 0.0, 1.0]], [[0.9933985, -0.1147141, 0.0, -22.3248007], [0.0, 0.0, -1.0, 11.5], [0.1147141, 0.9933985, 0.0, 68.3982834], [0.0, 0.0, 0.0, 1.0]], [[0.991828, -0.127582, 0.0, -22.6038405], [0.0, 0.0, -1.0, 11.5], [0.127582, 0.991828, 0.0, 68.6515357], [0.0, 0.0, 0.0, 1.0]], [[0.9900813, -0.1404957, 0.0, -22.8876307], [0.0, 0.0, -1.0, 11.5], [0.1404957, 0.9900813, 0.0, 68.9024505], [0.0, 0.0, 0.0, 1.0]], [[0.9881561, -0.1534519, 0.0, -23.1761505], [0.0, 0.0, -1.0, 11.5], [0.1534519, 0.9881561, 0.0, 69.1509072], [0.0, 0.0, 0.0, 1.0]], [[0.9860505, -0.1664466, 0.0, -23.4693754], [0.0, 0.0, -1.0, 11.5], [0.1664466, 0.9860505, 0.0, 69.3967844], [0.0, 0.0, 0.0, 1.0]], [[0.9837623, -0.1794762, 0.0, -23.7672764], [0.0, 0.0, -1.0, 11.5], [0.1794762, 0.9837623, 0.0, 69.63996], [0.0, 0.0, 0.0, 1.0]], [[0.9812898, -0.1925366, 0.0, -24.0698202], [0.0, 0.0, -1.0, 11.5], [0.1925366, 0.9812898, 0.0, 69.8803114], [0.0, 0.0, 0.0, 1.0]], [[0.9786311, -0.2056239, 0.0, -24.3769692], [0.0, 0.0, -1.0, 11.5], [0.2056239, 0.9786311, 0.0, 70.1177158], [0.0, 0.0, 0.0, 1.0]], [[0.9757846, -0.2187338, 0.0, -24.6886816], [0.0, 0.0, -1.0, 11.5], [0.2187338, 0.9757846, 0.0, 70.3520503], [0.0, 0.0, 0.0, 1.0]], [[0.9727487, -0.2318622, 0.0, -25.0049108], [0.0, 0.0, -1.0, 11.5], [0.2318622, 0.9727487, 0.0, 70.583192], [0.0, 0.0, 0.0, 1.0]], [[0.9695219, -0.2450046, 0.0, -25.3256062], [0.0, 0.0, -1.0, 11.5], [0.2450046, 0.9695219, 0.0, 70.8110183], [0.0, 0.0, 0.0, 1.0]], [[0.966103, -0.2581568, 0.0, -25.6507124], [0.0, 0.0, -1.0, 11.5], [0.2581568, 0.966103, 0.0, 71.0354071], [0.0, 0.0, 0.0, 1.0]], [[0.9624909, -0.2713141, 0.0, -25.9801696], [0.0, 0.0, -1.0, 11.5], [0.2713141, 0.9624909, 0.0, 71.256237], [0.0, 0.0, 0.0, 1.0]], [[0.9586843, -0.284472, 0.0, -26.3139135], [0.0, 0.0, -1.0, 11.5], [0.284472, 0.9586843, 0.0, 71.4733874], [0.0, 0.0, 0.0, 1.0]], [[0.9546826, -0.2976259, 0.0, -26.6518755], [0.0, 0.0, -1.0, 11.5], [0.2976259, 0.9546826, 0.0, 71.6867388], [0.0, 0.0, 0.0, 1.0]], [[0.9504848, -0.310771, 0.0, -26.9939823], [0.0, 0.0, -1.0, 11.5], [0.310771, 0.9504848, 0.0, 71.896173], [0.0, 0.0, 0.0, 1.0]], [[0.9460905, -0.3239025, 0.0, -27.3401563], [0.0, 0.0, -1.0, 11.5], [0.3239025, 0.9460905, 0.0, 72.1015733], [0.0, 0.0, 0.0, 1.0]], [[0.9414991, -0.3370155, 0.0, -27.6903154], [0.0, 0.0, -1.0, 11.5], [0.3370155, 0.9414991, 0.0, 72.3028245], [0.0, 0.0, 0.0, 1.0]], [[0.9367103, -0.3501053, 0.0, -28.0443734], [0.0, 0.0, -1.0, 11.5], [0.3501053, 0.9367103, 0.0, 72.4998135], [0.0, 0.0, 0.0, 1.0]], [[0.9317241, -0.3631669, 0.0, -28.4022395], [0.0, 0.0, -1.0, 11.5], [0.3631669, 0.9317241, 0.0, 72.6924291], [0.0, 0.0, 0.0, 1.0]], [[0.9265404, -0.3761952, 0.0, -28.763819], [0.0, 0.0, -1.0, 11.5], [0.3761952, 0.9265404, 0.0, 72.8805624], [0.0, 0.0, 0.0, 1.0]], [[0.9211595, -0.3891853, 0.0, -29.1290126], [0.0, 0.0, -1.0, 11.5], [0.3891853, 0.9211595, 0.0, 73.0641072], [0.0, 0.0, 0.0, 1.0]], [[0.9155816, -0.4021322, 0.0, -29.4977174], [0.0, 0.0, -1.0, 11.5], [0.4021322, 0.9155816, 0.0, 73.2429596], [0.0, 0.0, 0.0, 1.0]], [[0.9098073, -0.4150309, 0.0, -29.8698264], [0.0, 0.0, -1.0, 11.5], [0.4150309, 0.9098073, 0.0, 73.4170189], [0.0, 0.0, 0.0, 1.0]], [[0.9038373, -0.4278763, 0.0, -30.2452285], [0.0, 0.0, -1.0, 11.5], [0.4278763, 0.9038373, 0.0, 73.5861872], [0.0, 0.0, 0.0, 1.0]], [[0.8976725, -0.4406633, 0.0, -30.6238092], [0.0, 0.0, -1.0, 11.5], [0.4406633, 0.8976725, 0.0, 73.7503698], [0.0, 0.0, 0.0, 1.0]], [[0.8913138, -0.453387, 0.0, -31.0054503], [0.0, 0.0, -1.0, 11.5], [0.453387, 0.8913138, 0.0, 73.9094756], [0.0, 0.0, 0.0, 1.0]], [[0.8847624, -0.4660423, 0.0, -31.39003], [0.0, 0.0, -1.0, 11.5], [0.4660423, 0.8847624, 0.0, 74.0634169], [0.0, 0.0, 0.0, 1.0]], [[0.8780199, -0.4786242, 0.0, -31.7774232], [0.0, 0.0, -1.0, 11.5], [0.4786242, 0.8780199, 0.0, 74.2121099], [0.0, 0.0, 0.0, 1.0]], [[0.8710875, -0.4911278, 0.0, -32.1675017], [0.0, 0.0, -1.0, 11.5], [0.4911278, 0.8710875, 0.0, 74.3554743], [0.0, 0.0, 0.0, 1.0]], [[0.8639672, -0.5035481, 0.0, -32.5601342], [0.0, 0.0, -1.0, 11.5], [0.5035481, 0.8639672, 0.0, 74.4934344], [0.0, 0.0, 0.0, 1.0]], [[0.8566608, -0.5158802, 0.0, -32.9551866], [0.0, 0.0, -1.0, 11.5], [0.5158802, 0.8566608, 0.0, 74.6259181], [0.0, 0.0, 0.0, 1.0]], [[0.8491702, -0.5281193, 0.0, -33.3525222], [0.0, 0.0, -1.0, 11.5], [0.5281193, 0.8491702, 0.0, 74.752858], [0.0, 0.0, 0.0, 1.0]], [[0.8414977, -0.5402606, 0.0, -33.7520015], [0.0, 0.0, -1.0, 11.5], [0.5402606, 0.8414977, 0.0, 74.8741909], [0.0, 0.0, 0.0, 1.0]], [[0.8336458, -0.5522995, 0.0, -34.1534831], [0.0, 0.0, -1.0, 11.5], [0.5522995, 0.8336458, 0.0, 74.9898584], [0.0, 0.0, 0.0, 1.0]], [[0.8256168, -0.5642312, 0.0, -34.5568231], [0.0, 0.0, -1.0, 11.5], [0.5642312, 0.8256168, 0.0, 75.0998064], [0.0, 0.0, 0.0, 1.0]], [[0.8174136, -0.5760513, 0.0, -34.9618761], [0.0, 0.0, -1.0, 11.5], [0.5760513, 0.8174136, 0.0, 75.2039857], [0.0, 0.0, 0.0, 1.0]], [[0.8090388, -0.5877552, 0.0, -35.3684945], [0.0, 0.0, -1.0, 11.5], [0.5877552, 0.8090388, 0.0, 75.3023521], [0.0, 0.0, 0.0, 1.0]], [[0.8004956, -0.5993386, 0.0, -35.7765296], [0.0, 0.0, -1.0, 11.5], [0.5993386, 0.8004956, 0.0, 75.394866], [0.0, 0.0, 0.0, 1.0]], [[0.7917871, -0.6107972, 0.0, -36.1858313], [0.0, 0.0, -1.0, 11.5], [0.6107972, 0.7917871, 0.0, 75.481493], [0.0, 0.0, 0.0, 1.0]], [[0.7829165, -0.6221269, 0.0, -36.5962482], [0.0, 0.0, -1.0, 11.5], [0.6221269, 0.7829165, 0.0, 75.5622035], [0.0, 0.0, 0.0, 1.0]], [[0.7738872, -0.6333235, 0.0, -37.0076284], [0.0, 0.0, -1.0, 11.5], [0.6333235, 0.7738872, 0.0, 75.6369731], [0.0, 0.0, 0.0, 1.0]], [[0.7647028, -0.6443832, 0.0, -37.4198191], [0.0, 0.0, -1.0, 11.5], [0.6443832, 0.7647028, 0.0, 75.7057824], [0.0, 0.0, 0.0, 1.0]], [[0.7553669, -0.6553021, 0.0, -37.8326671], [0.0, 0.0, -1.0, 11.5], [0.6553021, 0.7553669, 0.0, 75.7686172], [0.0, 0.0, 0.0, 1.0]], [[0.7458834, -0.6660765, 0.0, -38.2460191], [0.0, 0.0, -1.0, 11.5], [0.6660765, 0.7458834, 0.0, 75.8254684], [0.0, 0.0, 0.0, 1.0]], [[0.7362561, -0.676703, 0.0, -38.6597216], [0.0, 0.0, -1.0, 11.5], [0.676703, 0.7362561, 0.0, 75.8763318], [0.0, 0.0, 0.0, 1.0]], [[0.7265179, -0.6871476, 0.0, -39.07241], [0.0, 0.0, -1.0, 11.5], [0.6871476, 0.7265179, 0.0, 75.921086], [0.0, 0.0, 0.0, 1.0]], [[0.7167003, -0.6973813, 0.0, -39.4828393], [0.0, 0.0, -1.0, 11.5], [0.6973813, 0.7167003, 0.0, 75.9596944], [0.0, 0.0, 0.0, 1.0]], [[0.7068063, -0.7074071, 0.0, -39.8909955], [0.0, 0.0, -1.0, 11.5], [0.7074071, 0.7068063, 0.0, 75.9922766], [0.0, 0.0, 0.0, 1.0]], [[0.6968391, -0.7172274, 0.0, -40.2968603], [0.0, 0.0, -1.0, 11.5], [0.7172274, 0.6968391, 0.0, 76.0189475], [0.0, 0.0, 0.0, 1.0]], [[0.6868018, -0.7268448, 0.0, -40.7004116], [0.0, 0.0, -1.0, 11.5], [0.7268448, 0.6868018, 0.0, 76.0398187], [0.0, 0.0, 0.0, 1.0]], [[0.6766973, -0.7362613, 0.0, -41.1016245], [0.0, 0.0, -1.0, 11.5], [0.7362613, 0.6766973, 0.0, 76.0549982], [0.0, 0.0, 0.0, 1.0]], [[0.6665288, -0.7454793, 0.0, -41.5004714], [0.0, 0.0, -1.0, 11.5], [0.7454793, 0.6665288, 0.0, 76.0645914], [0.0, 0.0, 0.0, 1.0]], [[0.6562994, -0.7545005, 0.0, -41.8969229], [0.0, 0.0, -1.0, 11.5], [0.7545005, 0.6562994, 0.0, 76.068701], [0.0, 0.0, 0.0, 1.0]], [[0.6460122, -0.7633271, 0.0, -42.290948], [0.0, 0.0, -1.0, 11.5], [0.7633271, 0.6460122, 0.0, 76.0674276], [0.0, 0.0, 0.0, 1.0]], [[0.9716647, -0.2363636, 0.0, -25.1142863], [0.0, 0.0, -1.0, 11.5], [0.2363636, 0.9716647, 0.0, 70.6616287], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, -25.3366581], [0.0, 0.0, -1.0, 11.5], [0.2454545, 0.9694081, 0.0, 70.8187539], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, -25.5610258], [0.0, 0.0, -1.0, 11.5], [0.2545455, 0.9670608, 0.0, 70.9741554], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, -25.7874039], [0.0, 0.0, -1.0, 11.5], [0.2636364, 0.9646221, 0.0, 71.1278206], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, -26.0158077], [0.0, 0.0, -1.0, 11.5], [0.2727273, 0.9620914, 0.0, 71.2797363], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, -26.2462532], [0.0, 0.0, -1.0, 11.5], [0.2818182, 0.9594678, 0.0, 71.4298887], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, -26.4787573], [0.0, 0.0, -1.0, 11.5], [0.2909091, 0.9567507, 0.0, 71.5782633], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, -26.7133376], [0.0, 0.0, -1.0, 11.5], [0.3, 0.9539392, 0.0, 71.7248448], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, -26.9500123], [0.0, 0.0, -1.0, 11.5], [0.3090909, 0.9510325, 0.0, 71.8696174], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, -27.1888009], [0.0, 0.0, -1.0, 11.5], [0.3181818, 0.9480297, 0.0, 72.0125645], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, -27.4297235], [0.0, 0.0, -1.0, 11.5], [0.3272727, 0.9449299, 0.0, 72.1536686], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, -27.6728011], [0.0, 0.0, -1.0, 11.5], [0.3363636, 0.9417322, 0.0, 72.2929115], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, -27.9180557], [0.0, 0.0, -1.0, 11.5], [0.3454545, 0.9384355, 0.0, 72.4302742], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, -28.1655105], [0.0, 0.0, -1.0, 11.5], [0.3545455, 0.9350388, 0.0, 72.5657368], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, -28.4151894], [0.0, 0.0, -1.0, 11.5], [0.3636364, 0.931541, 0.0, 72.6992786], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, -28.6671176], [0.0, 0.0, -1.0, 11.5], [0.3727273, 0.9279409, 0.0, 72.8308778], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, -28.9213214], [0.0, 0.0, -1.0, 11.5], [0.3818182, 0.9242375, 0.0, 72.9605117], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, -29.1778283], [0.0, 0.0, -1.0, 11.5], [0.3909091, 0.9204293, 0.0, 73.0881566], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, -29.4366669], [0.0, 0.0, -1.0, 11.5], [0.4, 0.9165151, 0.0, 73.2137876], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, -29.6978674], [0.0, 0.0, -1.0, 11.5], [0.4090909, 0.9124936, 0.0, 73.337379], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, -29.961461], [0.0, 0.0, -1.0, 11.5], [0.4181818, 0.9083633, 0.0, 73.4589036], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, -30.2274805], [0.0, 0.0, -1.0, 11.5], [0.4272727, 0.9041228, 0.0, 73.578333], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, -30.4959602], [0.0, 0.0, -1.0, 11.5], [0.4363636, 0.8997704, 0.0, 73.6956376], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, -30.7669361], [0.0, 0.0, -1.0, 11.5], [0.4454545, 0.8953046, 0.0, 73.8107866], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, -31.0404457], [0.0, 0.0, -1.0, 11.5], [0.4545455, 0.8907235, 0.0, 73.9237473], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, -31.3165282], [0.0, 0.0, -1.0, 11.5], [0.4636364, 0.8860256, 0.0, 74.034486], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, -31.5952249], [0.0, 0.0, -1.0, 11.5], [0.4727273, 0.8812088, 0.0, 74.1429669], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, -31.8765788], [0.0, 0.0, -1.0, 11.5], [0.4818182, 0.8762712, 0.0, 74.2491531], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, -32.160635], [0.0, 0.0, -1.0, 11.5], [0.4909091, 0.8712108, 0.0, 74.3530053], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, -32.4474411], [0.0, 0.0, -1.0, 11.5], [0.5, 0.8660254, 0.0, 74.4544827], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, -32.7370467], [0.0, 0.0, -1.0, 11.5], [0.5090909, 0.8607128, 0.0, 74.5535423], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, -33.0295039], [0.0, 0.0, -1.0, 11.5], [0.5181818, 0.8552705, 0.0, 74.6501392], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, -33.3248675], [0.0, 0.0, -1.0, 11.5], [0.5272727, 0.8496961, 0.0, 74.744226], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, -33.6231952], [0.0, 0.0, -1.0, 11.5], [0.5363636, 0.843987, 0.0, 74.8357529], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, -33.9245474], [0.0, 0.0, -1.0, 11.5], [0.5454545, 0.8381404, 0.0, 74.9246677], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, -34.2289881], [0.0, 0.0, -1.0, 11.5], [0.5545455, 0.8321534, 0.0, 75.0109153], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, -34.5365842], [0.0, 0.0, -1.0, 11.5], [0.5636364, 0.826023, 0.0, 75.0944376], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, -34.8474066], [0.0, 0.0, -1.0, 11.5], [0.5727273, 0.819746, 0.0, 75.1751736], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, -35.1615301], [0.0, 0.0, -1.0, 11.5], [0.5818182, 0.8133189, 0.0, 75.2530588], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, -35.4790334], [0.0, 0.0, -1.0, 11.5], [0.5909091, 0.8067382, 0.0, 75.3280249], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, -35.8], [0.0, 0.0, -1.0, 11.5], [0.6, 0.8, 0.0, 75.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, -36.1245182], [0.0, 0.0, -1.0, 11.5], [0.6090909, 0.7931004, 0.0, 75.4689078], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, -36.4526815], [0.0, 0.0, -1.0, 11.5], [0.6181818, 0.7860351, 0.0, 75.5346676], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, -36.7845891], [0.0, 0.0, -1.0, 11.5], [0.6272727, 0.7787997, 0.0, 75.5971937], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, -37.1203463], [0.0, 0.0, -1.0, 11.5], [0.6363636, 0.7713892, 0.0, 75.6563951], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, -37.4600653], [0.0, 0.0, -1.0, 11.5], [0.6454545, 0.7637987, 0.0, 75.712175], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -37.8038653], [0.0, 0.0, -1.0, 11.5], [0.6545455, 0.7560227, 0.0, 75.7644304], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -38.1518736], [0.0, 0.0, -1.0, 11.5], [0.6636364, 0.7480553, 0.0, 75.8130513], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -38.5042262], [0.0, 0.0, -1.0, 11.5], [0.6727273, 0.7398905, 0.0, 75.8579203], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -38.8610685], [0.0, 0.0, -1.0, 11.5], [0.6818182, 0.7315217, 0.0, 75.8989119], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -39.2225564], [0.0, 0.0, -1.0, 11.5], [0.6909091, 0.7229416, 0.0, 75.9358913], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -39.5888575], [0.0, 0.0, -1.0, 11.5], [0.7, 0.7141428, 0.0, 75.968714], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -39.9601517], [0.0, 0.0, -1.0, 11.5], [0.7090909, 0.7051171, 0.0, 75.9972243], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -40.3366336], [0.0, 0.0, -1.0, 11.5], [0.7181818, 0.6958555, 0.0, 76.0212545], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -40.7185129], [0.0, 0.0, -1.0, 11.5], [0.7272727, 0.6863486, 0.0, 76.0406231], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -41.1060174], [0.0, 0.0, -1.0, 11.5], [0.7363636, 0.676586, 0.0, 76.0551337], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -41.4993941], [0.0, 0.0, -1.0, 11.5], [0.7454545, 0.6665565, 0.0, 76.0645728], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -41.8989123], [0.0, 0.0, -1.0, 11.5], [0.7545455, 0.6562478, 0.0, 76.0687079], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -42.3048662], [0.0, 0.0, -1.0, 11.5], [0.7636364, 0.6456466, 0.0, 76.067285], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -42.7175781], [0.0, 0.0, -1.0, 11.5], [0.7727273, 0.6347382, 0.0, 76.0600255], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -43.1374029], [0.0, 0.0, -1.0, 11.5], [0.7818182, 0.6235065, 0.0, 76.0466231], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -43.5647321], [0.0, 0.0, -1.0, 11.5], [0.7909091, 0.6119337, 0.0, 76.0267396], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -44.0], [0.0, 0.0, -1.0, 11.5], [0.8, 0.6, 0.0, 76.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -44.4436902], [0.0, 0.0, -1.0, 11.5], [0.8090909, 0.5876835, 0.0, 75.9659866], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -44.8963439], [0.0, 0.0, -1.0, 11.5], [0.8181818, 0.5749596, 0.0, 75.9242319], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -46.45469], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]], [[0.9979646, -0.0637703, 0.0, -21.2564143], [0.0, 0.0, -1.0, 11.5], [0.0637703, 0.9979646, 0.0, 67.364274], [0.0, 0.0, 0.0, 1.0]], [[0.9974294, -0.0716561, 0.0, -21.4180194], [0.0, 0.0, -1.0, 11.5], [0.0716561, 0.9974294, 0.0, 67.527593], [0.0, 0.0, 0.0, 1.0]], [[0.9968319, -0.0795375, 0.0, -21.5809103], [0.0, 0.0, -1.0, 11.5], [0.0795375, 0.9968319, 0.0, 67.6896296], [0.0, 0.0, 0.0, 1.0]], [[0.9961721, -0.0874138, 0.0, -21.7450767], [0.0, 0.0, -1.0, 11.5], [0.0874138, 0.9961721, 0.0, 67.8503737], [0.0, 0.0, 0.0, 1.0]], [[0.9954501, -0.0952847, 0.0, -21.9105086], [0.0, 0.0, -1.0, 11.5], [0.0952847, 0.9954501, 0.0, 68.0098152], [0.0, 0.0, 0.0, 1.0]], [[0.9946658, -0.1031497, 0.0, -22.0771955], [0.0, 0.0, -1.0, 11.5], [0.1031497, 0.9946658, 0.0, 68.1679442], [0.0, 0.0, 0.0, 1.0]], [[0.9938195, -0.1110082, 0.0, -22.2451271], [0.0, 0.0, -1.0, 11.5], [0.1110082, 0.9938195, 0.0, 68.3247508], [0.0, 0.0, 0.0, 1.0]], [[0.992911, -0.1188598, 0.0, -22.4142927], [0.0, 0.0, -1.0, 11.5], [0.1188598, 0.992911, 0.0, 68.4802251], [0.0, 0.0, 0.0, 1.0]], [[0.9919406, -0.1267039, 0.0, -22.584682], [0.0, 0.0, -1.0, 11.5], [0.1267039, 0.9919406, 0.0, 68.6343575], [0.0, 0.0, 0.0, 1.0]], [[0.9909081, -0.1345402, 0.0, -22.7562842], [0.0, 0.0, -1.0, 11.5], [0.1345402, 0.9909081, 0.0, 68.7871384], [0.0, 0.0, 0.0, 1.0]], [[0.9898138, -0.142368, 0.0, -22.9290885], [0.0, 0.0, -1.0, 11.5], [0.142368, 0.9898138, 0.0, 68.9385582], [0.0, 0.0, 0.0, 1.0]], [[0.9886576, -0.1501869, 0.0, -23.1030843], [0.0, 0.0, -1.0, 11.5], [0.1501869, 0.9886576, 0.0, 69.0886074], [0.0, 0.0, 0.0, 1.0]], [[0.9874397, -0.1579965, 0.0, -23.2782606], [0.0, 0.0, -1.0, 11.5], [0.1579965, 0.9874397, 0.0, 69.2372767], [0.0, 0.0, 0.0, 1.0]], [[0.98616, -0.1657962, 0.0, -23.4546065], [0.0, 0.0, -1.0, 11.5], [0.1657962, 0.98616, 0.0, 69.3845568], [0.0, 0.0, 0.0, 1.0]], [[0.9848188, -0.1735855, 0.0, -23.632111], [0.0, 0.0, -1.0, 11.5], [0.1735855, 0.9848188, 0.0, 69.5304384], [0.0, 0.0, 0.0, 1.0]], [[0.983416, -0.181364, 0.0, -23.810763], [0.0, 0.0, -1.0, 11.5], [0.181364, 0.983416, 0.0, 69.6749125], [0.0, 0.0, 0.0, 1.0]], [[0.9819518, -0.1891311, 0.0, -23.9905513], [0.0, 0.0, -1.0, 11.5], [0.1891311, 0.9819518, 0.0, 69.8179701], [0.0, 0.0, 0.0, 1.0]], [[0.9804263, -0.1968865, 0.0, -24.1714647], [0.0, 0.0, -1.0, 11.5], [0.1968865, 0.9804263, 0.0, 69.9596021], [0.0, 0.0, 0.0, 1.0]], [[0.9788395, -0.2046295, 0.0, -24.3534919], [0.0, 0.0, -1.0, 11.5], [0.2046295, 0.9788395, 0.0, 70.0997998], [0.0, 0.0, 0.0, 1.0]], [[0.9771916, -0.2123598, 0.0, -24.5366216], [0.0, 0.0, -1.0, 11.5], [0.2123598, 0.9771916, 0.0, 70.2385545], [0.0, 0.0, 0.0, 1.0]], [[0.9754826, -0.2200768, 0.0, -24.7208422], [0.0, 0.0, -1.0, 11.5], [0.2200768, 0.9754826, 0.0, 70.3758573], [0.0, 0.0, 0.0, 1.0]], [[0.9737126, -0.22778, 0.0, -24.9061422], [0.0, 0.0, -1.0, 11.5], [0.22778, 0.9737126, 0.0, 70.5116998], [0.0, 0.0, 0.0, 1.0]], [[0.9718819, -0.235469, 0.0, -25.0925102], [0.0, 0.0, -1.0, 11.5], [0.235469, 0.9718819, 0.0, 70.6460734], [0.0, 0.0, 0.0, 1.0]], [[0.9699904, -0.2431433, 0.0, -25.2799344], [0.0, 0.0, -1.0, 11.5], [0.2431433, 0.9699904, 0.0, 70.7789699], [0.0, 0.0, 0.0, 1.0]], [[0.9680383, -0.2508024, 0.0, -25.4684032], [0.0, 0.0, -1.0, 11.5], [0.2508024, 0.9680383, 0.0, 70.9103807], [0.0, 0.0, 0.0, 1.0]], [[0.9660257, -0.2584459, 0.0, -25.6579048], [0.0, 0.0, -1.0, 11.5], [0.2584459, 0.9660257, 0.0, 71.0402979], [0.0, 0.0, 0.0, 1.0]], [[0.9639528, -0.2660731, 0.0, -25.8484272], [0.0, 0.0, -1.0, 11.5], [0.2660731, 0.9639528, 0.0, 71.1687132], [0.0, 0.0, 0.0, 1.0]], [[0.9618197, -0.2736838, 0.0, -26.0399587], [0.0, 0.0, -1.0, 11.5], [0.2736838, 0.9618197, 0.0, 71.2956186], [0.0, 0.0, 0.0, 1.0]], [[0.9596265, -0.2812774, 0.0, -26.2324873], [0.0, 0.0, -1.0, 11.5], [0.2812774, 0.9596265, 0.0, 71.4210062], [0.0, 0.0, 0.0, 1.0]], [[0.9573733, -0.2888534, 0.0, -26.4260009], [0.0, 0.0, -1.0, 11.5], [0.2888534, 0.9573733, 0.0, 71.5448681], [0.0, 0.0, 0.0, 1.0]], [[0.9550604, -0.2964113, 0.0, -26.6204875], [0.0, 0.0, -1.0, 11.5], [0.2964113, 0.9550604, 0.0, 71.6671967], [0.0, 0.0, 0.0, 1.0]], [[0.9526877, -0.3039508, 0.0, -26.8159348], [0.0, 0.0, -1.0, 11.5], [0.3039508, 0.9526877, 0.0, 71.7879843], [0.0, 0.0, 0.0, 1.0]], [[0.9502556, -0.3114712, 0.0, -27.0123307], [0.0, 0.0, -1.0, 11.5], [0.3114712, 0.9502556, 0.0, 71.9072233], [0.0, 0.0, 0.0, 1.0]], [[0.9477641, -0.3189722, 0.0, -27.209663], [0.0, 0.0, -1.0, 11.5], [0.3189722, 0.9477641, 0.0, 72.0249062], [0.0, 0.0, 0.0, 1.0]], [[0.9452133, -0.3264533, 0.0, -27.4079193], [0.0, 0.0, -1.0, 11.5], [0.3264533, 0.9452133, 0.0, 72.1410258], [0.0, 0.0, 0.0, 1.0]], [[0.9426036, -0.333914, 0.0, -27.6070871], [0.0, 0.0, -1.0, 11.5], [0.333914, 0.9426036, 0.0, 72.2555748], [0.0, 0.0, 0.0, 1.0]], [[0.9399349, -0.3413538, 0.0, -27.8071541], [0.0, 0.0, -1.0, 11.5], [0.3413538, 0.9399349, 0.0, 72.368546], [0.0, 0.0, 0.0, 1.0]], [[0.9372075, -0.3487723, 0.0, -28.0081078], [0.0, 0.0, -1.0, 11.5], [0.3487723, 0.9372075, 0.0, 72.4799323], [0.0, 0.0, 0.0, 1.0]], [[0.9344216, -0.356169, 0.0, -28.2099356], [0.0, 0.0, -1.0, 11.5], [0.356169, 0.9344216, 0.0, 72.5897269], [0.0, 0.0, 0.0, 1.0]], [[0.9315773, -0.3635434, 0.0, -28.4126249], [0.0, 0.0, -1.0, 11.5], [0.3635434, 0.9315773, 0.0, 72.6979228], [0.0, 0.0, 0.0, 1.0]], [[0.9286748, -0.3708951, 0.0, -28.616163], [0.0, 0.0, -1.0, 11.5], [0.3708951, 0.9286748, 0.0, 72.8045133], [0.0, 0.0, 0.0, 1.0]], [[0.9257142, -0.3782237, 0.0, -28.8205372], [0.0, 0.0, -1.0, 11.5], [0.3782237, 0.9257142, 0.0, 72.9094917], [0.0, 0.0, 0.0, 1.0]], [[0.9226959, -0.3855286, 0.0, -29.0257348], [0.0, 0.0, -1.0, 11.5], [0.3855286, 0.9226959, 0.0, 73.0128515], [0.0, 0.0, 0.0, 1.0]], [[0.9196199, -0.3928095, 0.0, -29.231743], [0.0, 0.0, -1.0, 11.5], [0.3928095, 0.9196199, 0.0, 73.1145862], [0.0, 0.0, 0.0, 1.0]], [[0.9164864, -0.4000658, 0.0, -29.4385488], [0.0, 0.0, -1.0, 11.5], [0.4000658, 0.9164864, 0.0, 73.2146894], [0.0, 0.0, 0.0, 1.0]], [[0.9132957, -0.4072971, 0.0, -29.6461393], [0.0, 0.0, -1.0, 11.5], [0.4072971, 0.9132957, 0.0, 73.313155], [0.0, 0.0, 0.0, 1.0]], [[0.910048, -0.414503, 0.0, -29.8545016], [0.0, 0.0, -1.0, 11.5], [0.414503, 0.910048, 0.0, 73.4099767], [0.0, 0.0, 0.0, 1.0]], [[0.9067433, -0.421683, 0.0, -30.0636227], [0.0, 0.0, -1.0, 11.5], [0.421683, 0.9067433, 0.0, 73.5051485], [0.0, 0.0, 0.0, 1.0]], [[0.9033821, -0.4288366, 0.0, -30.2734895], [0.0, 0.0, -1.0, 11.5], [0.4288366, 0.9033821, 0.0, 73.5986645], [0.0, 0.0, 0.0, 1.0]], [[0.8999644, -0.4359634, 0.0, -30.4840889], [0.0, 0.0, -1.0, 11.5], [0.4359634, 0.8999644, 0.0, 73.6905187], [0.0, 0.0, 0.0, 1.0]], [[0.8964905, -0.443063, 0.0, -30.6954076], [0.0, 0.0, -1.0, 11.5], [0.443063, 0.8964905, 0.0, 73.7807056], [0.0, 0.0, 0.0, 1.0]], [[0.8929605, -0.450135, 0.0, -30.9074327], [0.0, 0.0, -1.0, 11.5], [0.450135, 0.8929605, 0.0, 73.8692194], [0.0, 0.0, 0.0, 1.0]], [[0.8893748, -0.4571788, 0.0, -31.1201507], [0.0, 0.0, -1.0, 11.5], [0.4571788, 0.8893748, 0.0, 73.9560546], [0.0, 0.0, 0.0, 1.0]], [[0.8857335, -0.464194, 0.0, -31.3335484], [0.0, 0.0, -1.0, 11.5], [0.464194, 0.8857335, 0.0, 74.0412058], [0.0, 0.0, 0.0, 1.0]], [[0.8820369, -0.4711803, 0.0, -31.5476124], [0.0, 0.0, -1.0, 11.5], [0.4711803, 0.8820369, 0.0, 74.1246676], [0.0, 0.0, 0.0, 1.0]], [[0.8782852, -0.4781371, 0.0, -31.7623295], [0.0, 0.0, -1.0, 11.5], [0.4781371, 0.8782852, 0.0, 74.2064349], [0.0, 0.0, 0.0, 1.0]], [[0.8744786, -0.485064, 0.0, -31.9776861], [0.0, 0.0, -1.0, 11.5], [0.485064, 0.8744786, 0.0, 74.2865026], [0.0, 0.0, 0.0, 1.0]], [[0.8706174, -0.4919607, 0.0, -32.1936688], [0.0, 0.0, -1.0, 11.5], [0.4919607, 0.8706174, 0.0, 74.3648656], [0.0, 0.0, 0.0, 1.0]], [[0.8667018, -0.4988266, 0.0, -32.4102642], [0.0, 0.0, -1.0, 11.5], [0.4988266, 0.8667018, 0.0, 74.441519], [0.0, 0.0, 0.0, 1.0]], [[0.8627321, -0.5056613, 0.0, -32.6274586], [0.0, 0.0, -1.0, 11.5], [0.5056613, 0.8627321, 0.0, 74.5164581], [0.0, 0.0, 0.0, 1.0]], [[0.8587084, -0.5124644, 0.0, -32.8452386], [0.0, 0.0, -1.0, 11.5], [0.5124644, 0.8587084, 0.0, 74.5896782], [0.0, 0.0, 0.0, 1.0]], [[0.8546312, -0.5192356, 0.0, -33.0635905], [0.0, 0.0, -1.0, 11.5], [0.5192356, 0.8546312, 0.0, 74.6611747], [0.0, 0.0, 0.0, 1.0]], [[0.8505005, -0.5259743, 0.0, -33.2825007], [0.0, 0.0, -1.0, 11.5], [0.5259743, 0.8505005, 0.0, 74.7309431], [0.0, 0.0, 0.0, 1.0]], [[0.8463167, -0.5326801, 0.0, -33.5019555], [0.0, 0.0, -1.0, 11.5], [0.5326801, 0.8463167, 0.0, 74.7989791], [0.0, 0.0, 0.0, 1.0]], [[0.84208, -0.5393527, 0.0, -33.7219411], [0.0, 0.0, -1.0, 11.5], [0.5393527, 0.84208, 0.0, 74.8652784], [0.0, 0.0, 0.0, 1.0]], [[0.8377907, -0.5459915, 0.0, -33.942444], [0.0, 0.0, -1.0, 11.5], [0.5459915, 0.8377907, 0.0, 74.9298369], [0.0, 0.0, 0.0, 1.0]], [[0.8334491, -0.5525963, 0.0, -34.1634502], [0.0, 0.0, -1.0, 11.5], [0.5525963, 0.8334491, 0.0, 74.9926506], [0.0, 0.0, 0.0, 1.0]], [[0.8290554, -0.5591665, 0.0, -34.384946], [0.0, 0.0, -1.0, 11.5], [0.5591665, 0.8290554, 0.0, 75.0537155], [0.0, 0.0, 0.0, 1.0]], [[0.8246099, -0.5657018, 0.0, -34.6069175], [0.0, 0.0, -1.0, 11.5], [0.5657018, 0.8246099, 0.0, 75.1130278], [0.0, 0.0, 0.0, 1.0]], [[0.8201129, -0.5722018, 0.0, -34.8293508], [0.0, 0.0, -1.0, 11.5], [0.5722018, 0.8201129, 0.0, 75.1705838], [0.0, 0.0, 0.0, 1.0]], [[0.8155646, -0.578666, 0.0, -35.0522322], [0.0, 0.0, -1.0, 11.5], [0.578666, 0.8155646, 0.0, 75.2263799], [0.0, 0.0, 0.0, 1.0]], [[0.8109654, -0.5850941, 0.0, -35.2755476], [0.0, 0.0, -1.0, 11.5], [0.5850941, 0.8109654, 0.0, 75.2804126], [0.0, 0.0, 0.0, 1.0]], [[0.8063156, -0.5914856, 0.0, -35.4992831], [0.0, 0.0, -1.0, 11.5], [0.5914856, 0.8063156, 0.0, 75.3326786], [0.0, 0.0, 0.0, 1.0]], [[0.8016154, -0.5978401, 0.0, -35.7234247], [0.0, 0.0, -1.0, 11.5], [0.5978401, 0.8016154, 0.0, 75.3831746], [0.0, 0.0, 0.0, 1.0]], [[0.7968651, -0.6041573, 0.0, -35.9479584], [0.0, 0.0, -1.0, 11.5], [0.6041573, 0.7968651, 0.0, 75.4318974], [0.0, 0.0, 0.0, 1.0]], [[0.792065, -0.6104368, 0.0, -36.1728702], [0.0, 0.0, -1.0, 11.5], [0.6104368, 0.792065, 0.0, 75.478844], [0.0, 0.0, 0.0, 1.0]], [[0.7872154, -0.6166781, 0.0, -36.398146], [0.0, 0.0, -1.0, 11.5], [0.6166781, 0.7872154, 0.0, 75.5240115], [0.0, 0.0, 0.0, 1.0]], [[0.7823166, -0.6228809, 0.0, -36.6237718], [0.0, 0.0, -1.0, 11.5], [0.6228809, 0.7823166, 0.0, 75.567397], [0.0, 0.0, 0.0, 1.0]], [[0.777369, -0.6290448, 0.0, -36.8497335], [0.0, 0.0, -1.0, 11.5], [0.6290448, 0.777369, 0.0, 75.6089978], [0.0, 0.0, 0.0, 1.0]], [[0.7723728, -0.6351694, 0.0, -37.0760169], [0.0, 0.0, -1.0, 11.5], [0.6351694, 0.7723728, 0.0, 75.6488113], [0.0, 0.0, 0.0, 1.0]], [[0.7673284, -0.6412543, 0.0, -37.3026079], [0.0, 0.0, -1.0, 11.5], [0.6412543, 0.7673284, 0.0, 75.6868351], [0.0, 0.0, 0.0, 1.0]], [[0.762236, -0.6472992, 0.0, -37.5294924], [0.0, 0.0, -1.0, 11.5], [0.6472992, 0.762236, 0.0, 75.7230667], [0.0, 0.0, 0.0, 1.0]], [[0.757096, -0.6533036, 0.0, -37.7566561], [0.0, 0.0, -1.0, 11.5], [0.6533036, 0.757096, 0.0, 75.7575039], [0.0, 0.0, 0.0, 1.0]], [[0.7519087, -0.6592672, 0.0, -37.984085], [0.0, 0.0, -1.0, 11.5], [0.6592672, 0.7519087, 0.0, 75.7901446], [0.0, 0.0, 0.0, 1.0]], [[0.7466745, -0.6651896, 0.0, -38.2117647], [0.0, 0.0, -1.0, 11.5], [0.6651896, 0.7466745, 0.0, 75.8209867], [0.0, 0.0, 0.0, 1.0]], [[0.7413936, -0.6710705, 0.0, -38.4396812], [0.0, 0.0, -1.0, 11.5], [0.6710705, 0.7413936, 0.0, 75.8500282], [0.0, 0.0, 0.0, 1.0]], [[0.7360663, -0.6769094, 0.0, -38.66782], [0.0, 0.0, -1.0, 11.5], [0.6769094, 0.7360663, 0.0, 75.8772675], [0.0, 0.0, 0.0, 1.0]], [[0.7306931, -0.6827061, 0.0, -38.896167], [0.0, 0.0, -1.0, 11.5], [0.6827061, 0.7306931, 0.0, 75.9027027], [0.0, 0.0, 0.0, 1.0]], [[0.7252742, -0.6884601, 0.0, -39.1247079], [0.0, 0.0, -1.0, 11.5], [0.6884601, 0.7252742, 0.0, 75.9263322], [0.0, 0.0, 0.0, 1.0]], [[0.7198101, -0.6941711, 0.0, -39.3534284], [0.0, 0.0, -1.0, 11.5], [0.6941711, 0.7198101, 0.0, 75.9481547], [0.0, 0.0, 0.0, 1.0]], [[0.7143009, -0.6998387, 0.0, -39.5823143], [0.0, 0.0, -1.0, 11.5], [0.6998387, 0.7143009, 0.0, 75.9681687], [0.0, 0.0, 0.0, 1.0]], [[0.7087472, -0.7054626, 0.0, -39.8113512], [0.0, 0.0, -1.0, 11.5], [0.7054626, 0.7087472, 0.0, 75.9863729], [0.0, 0.0, 0.0, 1.0]], [[0.7031491, -0.7110424, 0.0, -40.0405248], [0.0, 0.0, -1.0, 11.5], [0.7110424, 0.7031491, 0.0, 76.0027664], [0.0, 0.0, 0.0, 1.0]], [[0.6975072, -0.7165778, 0.0, -40.2698209], [0.0, 0.0, -1.0, 11.5], [0.7165778, 0.6975072, 0.0, 76.0173479], [0.0, 0.0, 0.0, 1.0]], [[0.6918216, -0.7220685, 0.0, -40.499225], [0.0, 0.0, -1.0, 11.5], [0.7220685, 0.6918216, 0.0, 76.0301167], [0.0, 0.0, 0.0, 1.0]], [[0.6860929, -0.727514, 0.0, -40.7287229], [0.0, 0.0, -1.0, 11.5], [0.727514, 0.6860929, 0.0, 76.0410719], [0.0, 0.0, 0.0, 1.0]], [[0.6803212, -0.7329141, 0.0, -40.9583002], [0.0, 0.0, -1.0, 11.5], [0.7329141, 0.6803212, 0.0, 76.0502128], [0.0, 0.0, 0.0, 1.0]], [[0.6745071, -0.7382684, 0.0, -41.1879426], [0.0, 0.0, -1.0, 11.5], [0.7382684, 0.6745071, 0.0, 76.0575388], [0.0, 0.0, 0.0, 1.0]], [[0.6686508, -0.7435765, 0.0, -41.4176357], [0.0, 0.0, -1.0, 11.5], [0.7435765, 0.6686508, 0.0, 76.0630496], [0.0, 0.0, 0.0, 1.0]], [[0.6627528, -0.7488383, 0.0, -41.6473652], [0.0, 0.0, -1.0, 11.5], [0.7488383, 0.6627528, 0.0, 76.0667447], [0.0, 0.0, 0.0, 1.0]], [[0.6568134, -0.7540532, 0.0, -41.8771168], [0.0, 0.0, -1.0, 11.5], [0.7540532, 0.6568134, 0.0, 76.068624], [0.0, 0.0, 0.0, 1.0]], [[0.6508329, -0.759221, 0.0, -42.106876], [0.0, 0.0, -1.0, 11.5], [0.759221, 0.6508329, 0.0, 76.0686872], [0.0, 0.0, 0.0, 1.0]], [[0.6448117, -0.7643414, 0.0, -42.3366285], [0.0, 0.0, -1.0, 11.5], [0.7643414, 0.6448117, 0.0, 76.0669345], [0.0, 0.0, 0.0, 1.0]], [[0.6387503, -0.7694141, 0.0, -42.56636], [0.0, 0.0, -1.0, 11.5], [0.7694141, 0.6387503, 0.0, 76.0633659], [0.0, 0.0, 0.0, 1.0]], [[0.632649, -0.7744387, 0.0, -42.7960562], [0.0, 0.0, -1.0, 11.5], [0.7744387, 0.632649, 0.0, 76.0579816], [0.0, 0.0, 0.0, 1.0]], [[0.6265082, -0.7794149, 0.0, -43.0257025], [0.0, 0.0, -1.0, 11.5], [0.7794149, 0.6265082, 0.0, 76.050782], [0.0, 0.0, 0.0, 1.0]], [[0.6203282, -0.7843424, 0.0, -43.2552849], [0.0, 0.0, -1.0, 11.5], [0.7843424, 0.6203282, 0.0, 76.0417675], [0.0, 0.0, 0.0, 1.0]], [[0.6141094, -0.7892209, 0.0, -43.4847888], [0.0, 0.0, -1.0, 11.5], [0.7892209, 0.6141094, 0.0, 76.0309387], [0.0, 0.0, 0.0, 1.0]], [[0.6078523, -0.7940501, 0.0, -43.7141999], [0.0, 0.0, -1.0, 11.5], [0.7940501, 0.6078523, 0.0, 76.0182963], [0.0, 0.0, 0.0, 1.0]], [[0.6015573, -0.7988297, 0.0, -43.9435039], [0.0, 0.0, -1.0, 11.5], [0.7988297, 0.6015573, 0.0, 76.003841], [0.0, 0.0, 0.0, 1.0]], [[0.5952246, -0.8035594, 0.0, -44.1726866], [0.0, 0.0, -1.0, 11.5], [0.8035594, 0.5952246, 0.0, 75.9875738], [0.0, 0.0, 0.0, 1.0]], [[0.5888548, -0.8082389, 0.0, -44.4017335], [0.0, 0.0, -1.0, 11.5], [0.8082389, 0.5888548, 0.0, 75.9694956], [0.0, 0.0, 0.0, 1.0]], [[0.5824481, -0.8128679, 0.0, -44.6306303], [0.0, 0.0, -1.0, 11.5], [0.8128679, 0.5824481, 0.0, 75.9496077], [0.0, 0.0, 0.0, 1.0]], [[0.5760051, -0.8174461, 0.0, -44.8593628], [0.0, 0.0, -1.0, 11.5], [0.8174461, 0.5760051, 0.0, 75.9279112], [0.0, 0.0, 0.0, 1.0]], [[0.5695261, -0.8219732, 0.0, -45.0879167], [0.0, 0.0, -1.0, 11.5], [0.8219732, 0.5695261, 0.0, 75.9044075], [0.0, 0.0, 0.0, 1.0]], [[0.5630115, -0.826449, 0.0, -45.3162777], [0.0, 0.0, -1.0, 11.5], [0.826449, 0.5630115, 0.0, 75.879098], [0.0, 0.0, 0.0, 1.0]], [[0.5564618, -0.8308732, 0.0, -45.5444315], [0.0, 0.0, -1.0, 11.5], [0.8308732, 0.5564618, 0.0, 75.8519844], [0.0, 0.0, 0.0, 1.0]], [[0.5498773, -0.8352455, 0.0, -45.7723638], [0.0, 0.0, -1.0, 11.5], [0.8352455, 0.5498773, 0.0, 75.8230684], [0.0, 0.0, 0.0, 1.0]], [[0.5432584, -0.8395655, 0.0, -46.0000605], [0.0, 0.0, -1.0, 11.5], [0.8395655, 0.5432584, 0.0, 75.7923517], [0.0, 0.0, 0.0, 1.0]], [[0.5366056, -0.8438332, 0.0, -46.2275073], [0.0, 0.0, -1.0, 11.5], [0.8438332, 0.5366056, 0.0, 75.7598363], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -46.45469], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 75.7255241], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, -56, 8]*separation) multmatrix(([[[1.0, 0.0, 0.0, -6.2869453], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.3208284], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.5601928], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.7720019], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8407341], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.2221965], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.1286014], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.6712497], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.4238226], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.1189955], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7264201], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.5652651], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.0364114], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.0098865], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.3538087], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.4526851], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.6786184], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8934837], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0108416], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.3321027], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.3504733], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.7683606], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6975027], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.2020738], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.051913], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6330572], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.4136811], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.0611245], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.7827776], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4860879], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.1591669], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.907759], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.5428068], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3259489], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.9336485], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.7404681], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.3316368], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.1511274], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.7367099], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.5577376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.1487991], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.9601102], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.5678292], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.3580576], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.9937183], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.7513932], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.4263777], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.1399318], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.8657124], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.5234902], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.3116204], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.901887], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.7639935], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.2749432], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.2227167], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.6424825], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.6876688], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.0043314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.1587225], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.3603197], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.6357439], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.7102807], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.1185934], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.0540514], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.6071253], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.391473], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.1011885], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.7223909], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.6006259], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.0466552], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.1052753], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.3641207], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.6149692], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.6746473], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.1295353], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.9781003], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.6487964], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.2743506], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.1725709], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5632747], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.7006727], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.8447549], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.2329121], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.1186801], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.7690953], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.384945], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.3090252], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6434511], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.8525014], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.8941063], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.3993208], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.1368254], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.9492775], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3715299], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.5021632], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.5981483], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.057768], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.8166163], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6158797], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.0268764], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.1746416], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.2282993], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.7323352], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.4204144], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.2889005], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.6033831], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8442732], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7773592], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.398385], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.9424903], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9511648], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.0989182], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5025389], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.2467801], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0524316], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.3862091], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.6007658], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.5173345], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.5393163], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.2070833], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.7955366], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.5005721], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.0551136], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.7923372], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3180718], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.0823661], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.5844369], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.3706454], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.8542358], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.6571615], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.1274968], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.9418997], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.4042495], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.2248448], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.6845249], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.5059811], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.9683553], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.7852918], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.2557746], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.0627595], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.5468183], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.338366], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.8415235], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.6120924], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.1399288], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.8839186], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.4420747], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.1538241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.7480036], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.4217869], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.0577596], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.6877844], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.3713889], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.9517929], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.6889399], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.2137876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.0104629], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.4737426], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.3360108], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.7316308], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.6656386], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.9874239], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.9994042], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.2410922], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.3373678], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.4926047], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.6795926], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.7419291], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.0261446], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.9890314], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.3770931], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.233876], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.7325106], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.4764258], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.092473], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.7166416], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.4570601], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.9544827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.8263553], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.189906], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.2004466], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.4228665], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.5794259], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.6533169], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.9633902], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.8812075], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.3524414], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.1064859], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.7466866], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.3290971], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.1462387], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5489831], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.5512169], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.7660827], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.9617468], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.9803315], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.3779611], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.1916613], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.8], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.4], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.228012], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6052715], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.6621544], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.8073949], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.102594], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.0062846], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.5495081], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.2018496], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0030851], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3939932], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4635256], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.5826122], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.9310437], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.7675967], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.4058681], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.9488294], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.8882433], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.1261846], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.3784317], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.2995277], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.8767148], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.468714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.3833957], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.633588], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8988011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7939818], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4232842], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.949714], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.9572276], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.1005883], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.5010472], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.246391], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0551955], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.3868898], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.6201675], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.5218304], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.1965054], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.6509346], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.7848057], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.7738958], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.3857271], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.890376], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.0], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.6284376], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1023502], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.2719503], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1969592], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5059011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.2869453], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.3208284], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.4565784], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.6024347], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.6284321], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 68.8826914], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.8024955], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.161581], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -6.9787577], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.4390862], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.1572079], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.7151895], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.3378347], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 69.9898738], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.520627], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.2631218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.7055733], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.5349165], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -7.8926621], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 70.805241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.0818816], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.0740782], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.2732201], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.3414115], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.4666655], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.6072241], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.6622059], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 71.8714995], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -8.859829], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.134221], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.0595225], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.3953724], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.2612738], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.6549372], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.4650704], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 72.9128994], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.6708995], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.1692426], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -9.8787483], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.423951], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.0886038], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.6770087], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.3004529], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 73.9283997], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.5142823], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.1781085], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.7300788], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.4261194], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -10.9478287], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.6724169], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.1675186], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 74.9169857], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.3891346], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.1598104], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.612663], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.4008758], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -11.8380897], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.640167], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.0654008], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 75.877669], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.2945819], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.113367], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.5256188], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.3472461], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.758497], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.5792918], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -12.9932021], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 76.8094897], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.2297192], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.0378252], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.4680338], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.2642843], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.7081307], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.4888526], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -13.9499952], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.7115162], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.193612], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 77.9322612], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.4389659], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.1510738], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.6860417], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.3679403], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -14.9348238], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.5828472], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.1852967], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 78.795781], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.4374449], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.0067284], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.6912524], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.2156763], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -15.9467036], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.4226116], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.2037823], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.6275214], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.4624726], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 79.8303929], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.7227583], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.0312133], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -16.9846232], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.2299702], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.2480508], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.4266512], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.5130247], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.6212439], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -17.7795284], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 80.8137362], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.0475452], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.004116], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.3170584], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.1923716], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.5880511], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.3784911], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -18.8605064], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.5624628], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.1344073], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.7442753], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.4097366], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 81.9239173], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.6864773], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.1013775], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -19.9646119], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.2766448], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.2441231], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.4497083], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.5249935], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.6205572], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -20.8072055], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.7891808], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.0907414], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 82.9555685], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.3755836], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.11971], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.6617143], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.281595], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -21.9491155], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.4412134], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.2377694], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.5985552], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.5276578], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.7536106], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -22.8187628], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 83.9063699], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.111066], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.0568236], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.4045493], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.2049622], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.6991943], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.3507766], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -23.9949826], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.4942575], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.2918957], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.6353961], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.5899151], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.7741836], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -24.8890221], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 84.9106111], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.1891981], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.0446703], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.4904244], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.1763528], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -25.792682], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.3056503], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.0959521], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.4325547], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.4002158], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.5570581], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -26.705454], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.6791528], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.0116478], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.7988311], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.3187779], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 85.9160856], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.6268251], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.0309088], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -27.9357703], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.1432937], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.2455942], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.2532332], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.5562773], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.3607205], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -28.8678002], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.4657488], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.1801436], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.5683116], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.4932879], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.6684024], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -29.8072134], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.7660151], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.1219007], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.8611435], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.4373301], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 86.9537816], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -30.7534818], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.0439237], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.0703361], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.1315642], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.3878732], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.2166976], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -31.7060733], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.2993185], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.0249164], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.3794218], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.3443827], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.4570026], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.6644523], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.5320558], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -32.985105], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.6045769], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.306321], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.6745614], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.62808], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.7420048], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -33.9503621], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.806903], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.273147], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.8692518], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.5964147], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.9290474], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -34.9201449], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 87.9862861], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.2443174], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0409643], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.5689119], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.0930786], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -35.8939082], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1426256], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.219286], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.1896024], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.5450248], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.2340059], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -36.8711045], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.2758335], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.1975046], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3150825], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.5242047], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3517503], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -37.8511845], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.3858349], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.1784234], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.417334], [0.0, 0.0, 0.0, 1.0]], [[1.0, 0.0, 0.0, -38.5059011], [0.0, 0.0, 1.0, -12.0], [0.0, -1.0, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ union(){cylinder(h=1.5,r1=3,r2=1.5);cylinder(h=25,r=1.5);} translate([0,0,-.1]) cylinder(r=2/sqrt(3),h=1.3,$fn=6);}
if(select=="all" || select=="arms") if(show_steel) color("#ADB5BD") translate([0, 44, 8]*separation) multmatrix(([[[0.9979646, -0.0637703, 0.0, -6.2869453], [0.0, 0.0, -1.0, 11.5], [0.0637703, 0.9979646, 0.0, 68.3208284], [0.0, 0.0, 0.0, 1.0]], [[0.9970757, -0.0764207, 0.0, -6.5601928], [0.0, 0.0, -1.0, 11.5], [0.0764207, 0.9970757, 0.0, 68.7720019], [0.0, 0.0, 0.0, 1.0]], [[0.99602, -0.0891302, 0.0, -6.8407341], [0.0, 0.0, -1.0, 11.5], [0.0891302, 0.99602, 0.0, 69.2221965], [0.0, 0.0, 0.0, 1.0]], [[0.9947951, -0.1018958, 0.0, -7.1286014], [0.0, 0.0, -1.0, 11.5], [0.1018958, 0.9947951, 0.0, 69.6712497], [0.0, 0.0, 0.0, 1.0]], [[0.9933985, -0.1147141, 0.0, -7.4238226], [0.0, 0.0, -1.0, 11.5], [0.1147141, 0.9933985, 0.0, 70.1189955], [0.0, 0.0, 0.0, 1.0]], [[0.991828, -0.127582, 0.0, -7.7264201], [0.0, 0.0, -1.0, 11.5], [0.127582, 0.991828, 0.0, 70.5652651], [0.0, 0.0, 0.0, 1.0]], [[0.9900813, -0.1404957, 0.0, -8.0364114], [0.0, 0.0, -1.0, 11.5], [0.1404957, 0.9900813, 0.0, 71.0098865], [0.0, 0.0, 0.0, 1.0]], [[0.9881561, -0.1534519, 0.0, -8.3538087], [0.0, 0.0, -1.0, 11.5], [0.1534519, 0.9881561, 0.0, 71.4526851], [0.0, 0.0, 0.0, 1.0]], [[0.9860505, -0.1664466, 0.0, -8.6786184], [0.0, 0.0, -1.0, 11.5], [0.1664466, 0.9860505, 0.0, 71.8934837], [0.0, 0.0, 0.0, 1.0]], [[0.9837623, -0.1794762, 0.0, -9.0108416], [0.0, 0.0, -1.0, 11.5], [0.1794762, 0.9837623, 0.0, 72.3321027], [0.0, 0.0, 0.0, 1.0]], [[0.9812898, -0.1925366, 0.0, -9.3504733], [0.0, 0.0, -1.0, 11.5], [0.1925366, 0.9812898, 0.0, 72.7683606], [0.0, 0.0, 0.0, 1.0]], [[0.9786311, -0.2056239, 0.0, -9.6975027], [0.0, 0.0, -1.0, 11.5], [0.2056239, 0.9786311, 0.0, 73.2020738], [0.0, 0.0, 0.0, 1.0]], [[0.9757846, -0.2187338, 0.0, -10.051913], [0.0, 0.0, -1.0, 11.5], [0.2187338, 0.9757846, 0.0, 73.6330572], [0.0, 0.0, 0.0, 1.0]], [[0.9727487, -0.2318622, 0.0, -10.4136811], [0.0, 0.0, -1.0, 11.5], [0.2318622, 0.9727487, 0.0, 74.0611245], [0.0, 0.0, 0.0, 1.0]], [[0.9695219, -0.2450046, 0.0, -10.7827776], [0.0, 0.0, -1.0, 11.5], [0.2450046, 0.9695219, 0.0, 74.4860879], [0.0, 0.0, 0.0, 1.0]], [[0.966103, -0.2581568, 0.0, -11.1591669], [0.0, 0.0, -1.0, 11.5], [0.2581568, 0.966103, 0.0, 74.907759], [0.0, 0.0, 0.0, 1.0]], [[0.9624909, -0.2713141, 0.0, -11.5428068], [0.0, 0.0, -1.0, 11.5], [0.2713141, 0.9624909, 0.0, 75.3259489], [0.0, 0.0, 0.0, 1.0]], [[0.9586843, -0.284472, 0.0, -11.9336485], [0.0, 0.0, -1.0, 11.5], [0.284472, 0.9586843, 0.0, 75.7404681], [0.0, 0.0, 0.0, 1.0]], [[0.9546826, -0.2976259, 0.0, -12.3316368], [0.0, 0.0, -1.0, 11.5], [0.2976259, 0.9546826, 0.0, 76.1511274], [0.0, 0.0, 0.0, 1.0]], [[0.9504848, -0.310771, 0.0, -12.7367099], [0.0, 0.0, -1.0, 11.5], [0.310771, 0.9504848, 0.0, 76.5577376], [0.0, 0.0, 0.0, 1.0]], [[0.9460905, -0.3239025, 0.0, -13.1487991], [0.0, 0.0, -1.0, 11.5], [0.3239025, 0.9460905, 0.0, 76.9601102], [0.0, 0.0, 0.0, 1.0]], [[0.9414991, -0.3370155, 0.0, -13.5678292], [0.0, 0.0, -1.0, 11.5], [0.3370155, 0.9414991, 0.0, 77.3580576], [0.0, 0.0, 0.0, 1.0]], [[0.9367103, -0.3501053, 0.0, -13.9937183], [0.0, 0.0, -1.0, 11.5], [0.3501053, 0.9367103, 0.0, 77.7513932], [0.0, 0.0, 0.0, 1.0]], [[0.9317241, -0.3631669, 0.0, -14.4263777], [0.0, 0.0, -1.0, 11.5], [0.3631669, 0.9317241, 0.0, 78.1399318], [0.0, 0.0, 0.0, 1.0]], [[0.9265404, -0.3761952, 0.0, -14.8657124], [0.0, 0.0, -1.0, 11.5], [0.3761952, 0.9265404, 0.0, 78.5234902], [0.0, 0.0, 0.0, 1.0]], [[0.9211595, -0.3891853, 0.0, -15.3116204], [0.0, 0.0, -1.0, 11.5], [0.3891853, 0.9211595, 0.0, 78.901887], [0.0, 0.0, 0.0, 1.0]], [[0.9155816, -0.4021322, 0.0, -15.7639935], [0.0, 0.0, -1.0, 11.5], [0.4021322, 0.9155816, 0.0, 79.2749432], [0.0, 0.0, 0.0, 1.0]], [[0.9098073, -0.4150309, 0.0, -16.2227167], [0.0, 0.0, -1.0, 11.5], [0.4150309, 0.9098073, 0.0, 79.6424825], [0.0, 0.0, 0.0, 1.0]], [[0.9038373, -0.4278763, 0.0, -16.6876688], [0.0, 0.0, -1.0, 11.5], [0.4278763, 0.9038373, 0.0, 80.0043314], [0.0, 0.0, 0.0, 1.0]], [[0.8976725, -0.4406633, 0.0, -17.1587225], [0.0, 0.0, -1.0, 11.5], [0.4406633, 0.8976725, 0.0, 80.3603197], [0.0, 0.0, 0.0, 1.0]], [[0.8913138, -0.453387, 0.0, -17.6357439], [0.0, 0.0, -1.0, 11.5], [0.453387, 0.8913138, 0.0, 80.7102807], [0.0, 0.0, 0.0, 1.0]], [[0.8847624, -0.4660423, 0.0, -18.1185934], [0.0, 0.0, -1.0, 11.5], [0.4660423, 0.8847624, 0.0, 81.0540514], [0.0, 0.0, 0.0, 1.0]], [[0.8780199, -0.4786242, 0.0, -18.6071253], [0.0, 0.0, -1.0, 11.5], [0.4786242, 0.8780199, 0.0, 81.391473], [0.0, 0.0, 0.0, 1.0]], [[0.8710875, -0.4911278, 0.0, -19.1011885], [0.0, 0.0, -1.0, 11.5], [0.4911278, 0.8710875, 0.0, 81.7223909], [0.0, 0.0, 0.0, 1.0]], [[0.8639672, -0.5035481, 0.0, -19.6006259], [0.0, 0.0, -1.0, 11.5], [0.5035481, 0.8639672, 0.0, 82.0466552], [0.0, 0.0, 0.0, 1.0]], [[0.8566608, -0.5158802, 0.0, -20.1052753], [0.0, 0.0, -1.0, 11.5], [0.5158802, 0.8566608, 0.0, 82.3641207], [0.0, 0.0, 0.0, 1.0]], [[0.8491702, -0.5281193, 0.0, -20.6149692], [0.0, 0.0, -1.0, 11.5], [0.5281193, 0.8491702, 0.0, 82.6746473], [0.0, 0.0, 0.0, 1.0]], [[0.8414977, -0.5402606, 0.0, -21.1295353], [0.0, 0.0, -1.0, 11.5], [0.5402606, 0.8414977, 0.0, 82.9781003], [0.0, 0.0, 0.0, 1.0]], [[0.8336458, -0.5522995, 0.0, -21.6487964], [0.0, 0.0, -1.0, 11.5], [0.5522995, 0.8336458, 0.0, 83.2743506], [0.0, 0.0, 0.0, 1.0]], [[0.8256168, -0.5642312, 0.0, -22.1725709], [0.0, 0.0, -1.0, 11.5], [0.5642312, 0.8256168, 0.0, 83.5632747], [0.0, 0.0, 0.0, 1.0]], [[0.8174136, -0.5760513, 0.0, -22.7006727], [0.0, 0.0, -1.0, 11.5], [0.5760513, 0.8174136, 0.0, 83.8447549], [0.0, 0.0, 0.0, 1.0]], [[0.8090388, -0.5877552, 0.0, -23.2329121], [0.0, 0.0, -1.0, 11.5], [0.5877552, 0.8090388, 0.0, 84.1186801], [0.0, 0.0, 0.0, 1.0]], [[0.8004956, -0.5993386, 0.0, -23.7690953], [0.0, 0.0, -1.0, 11.5], [0.5993386, 0.8004956, 0.0, 84.384945], [0.0, 0.0, 0.0, 1.0]], [[0.7917871, -0.6107972, 0.0, -24.3090252], [0.0, 0.0, -1.0, 11.5], [0.6107972, 0.7917871, 0.0, 84.6434511], [0.0, 0.0, 0.0, 1.0]], [[0.7829165, -0.6221269, 0.0, -24.8525014], [0.0, 0.0, -1.0, 11.5], [0.6221269, 0.7829165, 0.0, 84.8941063], [0.0, 0.0, 0.0, 1.0]], [[0.7738872, -0.6333235, 0.0, -25.3993208], [0.0, 0.0, -1.0, 11.5], [0.6333235, 0.7738872, 0.0, 85.1368254], [0.0, 0.0, 0.0, 1.0]], [[0.7647028, -0.6443832, 0.0, -25.9492775], [0.0, 0.0, -1.0, 11.5], [0.6443832, 0.7647028, 0.0, 85.3715299], [0.0, 0.0, 0.0, 1.0]], [[0.7553669, -0.6553021, 0.0, -26.5021632], [0.0, 0.0, -1.0, 11.5], [0.6553021, 0.7553669, 0.0, 85.5981483], [0.0, 0.0, 0.0, 1.0]], [[0.7458834, -0.6660765, 0.0, -27.057768], [0.0, 0.0, -1.0, 11.5], [0.6660765, 0.7458834, 0.0, 85.8166163], [0.0, 0.0, 0.0, 1.0]], [[0.7362561, -0.676703, 0.0, -27.6158797], [0.0, 0.0, -1.0, 11.5], [0.676703, 0.7362561, 0.0, 86.0268764], [0.0, 0.0, 0.0, 1.0]], [[0.7265179, -0.6871476, 0.0, -28.1746416], [0.0, 0.0, -1.0, 11.5], [0.6871476, 0.7265179, 0.0, 86.2282993], [0.0, 0.0, 0.0, 1.0]], [[0.7167003, -0.6973813, 0.0, -28.7323352], [0.0, 0.0, -1.0, 11.5], [0.6973813, 0.7167003, 0.0, 86.4204144], [0.0, 0.0, 0.0, 1.0]], [[0.7068063, -0.7074071, 0.0, -29.2889005], [0.0, 0.0, -1.0, 11.5], [0.7074071, 0.7068063, 0.0, 86.6033831], [0.0, 0.0, 0.0, 1.0]], [[0.6968391, -0.7172274, 0.0, -29.8442732], [0.0, 0.0, -1.0, 11.5], [0.7172274, 0.6968391, 0.0, 86.7773592], [0.0, 0.0, 0.0, 1.0]], [[0.6868018, -0.7268448, 0.0, -30.398385], [0.0, 0.0, -1.0, 11.5], [0.7268448, 0.6868018, 0.0, 86.9424903], [0.0, 0.0, 0.0, 1.0]], [[0.6766973, -0.7362613, 0.0, -30.9511648], [0.0, 0.0, -1.0, 11.5], [0.7362613, 0.6766973, 0.0, 87.0989182], [0.0, 0.0, 0.0, 1.0]], [[0.6665288, -0.7454793, 0.0, -31.5025389], [0.0, 0.0, -1.0, 11.5], [0.7454793, 0.6665288, 0.0, 87.2467801], [0.0, 0.0, 0.0, 1.0]], [[0.6562994, -0.7545005, 0.0, -32.0524316], [0.0, 0.0, -1.0, 11.5], [0.7545005, 0.6562994, 0.0, 87.3862091], [0.0, 0.0, 0.0, 1.0]], [[0.6460122, -0.7633271, 0.0, -32.6007658], [0.0, 0.0, -1.0, 11.5], [0.7633271, 0.6460122, 0.0, 87.5173345], [0.0, 0.0, 0.0, 1.0]], [[0.9716647, -0.2363636, 0.0, -10.5393163], [0.0, 0.0, -1.0, 11.5], [0.2363636, 0.9716647, 0.0, 74.2070833], [0.0, 0.0, 0.0, 1.0]], [[0.9694081, -0.2454545, 0.0, -10.7955366], [0.0, 0.0, -1.0, 11.5], [0.2454545, 0.9694081, 0.0, 74.5005721], [0.0, 0.0, 0.0, 1.0]], [[0.9670608, -0.2545455, 0.0, -11.0551136], [0.0, 0.0, -1.0, 11.5], [0.2545455, 0.9670608, 0.0, 74.7923372], [0.0, 0.0, 0.0, 1.0]], [[0.9646221, -0.2636364, 0.0, -11.3180718], [0.0, 0.0, -1.0, 11.5], [0.2636364, 0.9646221, 0.0, 75.0823661], [0.0, 0.0, 0.0, 1.0]], [[0.9620914, -0.2727273, 0.0, -11.5844369], [0.0, 0.0, -1.0, 11.5], [0.2727273, 0.9620914, 0.0, 75.3706454], [0.0, 0.0, 0.0, 1.0]], [[0.9594678, -0.2818182, 0.0, -11.8542358], [0.0, 0.0, -1.0, 11.5], [0.2818182, 0.9594678, 0.0, 75.6571615], [0.0, 0.0, 0.0, 1.0]], [[0.9567507, -0.2909091, 0.0, -12.1274968], [0.0, 0.0, -1.0, 11.5], [0.2909091, 0.9567507, 0.0, 75.9418997], [0.0, 0.0, 0.0, 1.0]], [[0.9539392, -0.3, 0.0, -12.4042495], [0.0, 0.0, -1.0, 11.5], [0.3, 0.9539392, 0.0, 76.2248448], [0.0, 0.0, 0.0, 1.0]], [[0.9510325, -0.3090909, 0.0, -12.6845249], [0.0, 0.0, -1.0, 11.5], [0.3090909, 0.9510325, 0.0, 76.5059811], [0.0, 0.0, 0.0, 1.0]], [[0.9480297, -0.3181818, 0.0, -12.9683553], [0.0, 0.0, -1.0, 11.5], [0.3181818, 0.9480297, 0.0, 76.7852918], [0.0, 0.0, 0.0, 1.0]], [[0.9449299, -0.3272727, 0.0, -13.2557746], [0.0, 0.0, -1.0, 11.5], [0.3272727, 0.9449299, 0.0, 77.0627595], [0.0, 0.0, 0.0, 1.0]], [[0.9417322, -0.3363636, 0.0, -13.5468183], [0.0, 0.0, -1.0, 11.5], [0.3363636, 0.9417322, 0.0, 77.338366], [0.0, 0.0, 0.0, 1.0]], [[0.9384355, -0.3454545, 0.0, -13.8415235], [0.0, 0.0, -1.0, 11.5], [0.3454545, 0.9384355, 0.0, 77.6120924], [0.0, 0.0, 0.0, 1.0]], [[0.9350388, -0.3545455, 0.0, -14.1399288], [0.0, 0.0, -1.0, 11.5], [0.3545455, 0.9350388, 0.0, 77.8839186], [0.0, 0.0, 0.0, 1.0]], [[0.931541, -0.3636364, 0.0, -14.4420747], [0.0, 0.0, -1.0, 11.5], [0.3636364, 0.931541, 0.0, 78.1538241], [0.0, 0.0, 0.0, 1.0]], [[0.9279409, -0.3727273, 0.0, -14.7480036], [0.0, 0.0, -1.0, 11.5], [0.3727273, 0.9279409, 0.0, 78.4217869], [0.0, 0.0, 0.0, 1.0]], [[0.9242375, -0.3818182, 0.0, -15.0577596], [0.0, 0.0, -1.0, 11.5], [0.3818182, 0.9242375, 0.0, 78.6877844], [0.0, 0.0, 0.0, 1.0]], [[0.9204293, -0.3909091, 0.0, -15.3713889], [0.0, 0.0, -1.0, 11.5], [0.3909091, 0.9204293, 0.0, 78.9517929], [0.0, 0.0, 0.0, 1.0]], [[0.9165151, -0.4, 0.0, -15.6889399], [0.0, 0.0, -1.0, 11.5], [0.4, 0.9165151, 0.0, 79.2137876], [0.0, 0.0, 0.0, 1.0]], [[0.9124936, -0.4090909, 0.0, -16.0104629], [0.0, 0.0, -1.0, 11.5], [0.4090909, 0.9124936, 0.0, 79.4737426], [0.0, 0.0, 0.0, 1.0]], [[0.9083633, -0.4181818, 0.0, -16.3360108], [0.0, 0.0, -1.0, 11.5], [0.4181818, 0.9083633, 0.0, 79.7316308], [0.0, 0.0, 0.0, 1.0]], [[0.9041228, -0.4272727, 0.0, -16.6656386], [0.0, 0.0, -1.0, 11.5], [0.4272727, 0.9041228, 0.0, 79.9874239], [0.0, 0.0, 0.0, 1.0]], [[0.8997704, -0.4363636, 0.0, -16.9994042], [0.0, 0.0, -1.0, 11.5], [0.4363636, 0.8997704, 0.0, 80.2410922], [0.0, 0.0, 0.0, 1.0]], [[0.8953046, -0.4454545, 0.0, -17.3373678], [0.0, 0.0, -1.0, 11.5], [0.4454545, 0.8953046, 0.0, 80.4926047], [0.0, 0.0, 0.0, 1.0]], [[0.8907235, -0.4545455, 0.0, -17.6795926], [0.0, 0.0, -1.0, 11.5], [0.4545455, 0.8907235, 0.0, 80.7419291], [0.0, 0.0, 0.0, 1.0]], [[0.8860256, -0.4636364, 0.0, -18.0261446], [0.0, 0.0, -1.0, 11.5], [0.4636364, 0.8860256, 0.0, 80.9890314], [0.0, 0.0, 0.0, 1.0]], [[0.8812088, -0.4727273, 0.0, -18.3770931], [0.0, 0.0, -1.0, 11.5], [0.4727273, 0.8812088, 0.0, 81.233876], [0.0, 0.0, 0.0, 1.0]], [[0.8762712, -0.4818182, 0.0, -18.7325106], [0.0, 0.0, -1.0, 11.5], [0.4818182, 0.8762712, 0.0, 81.4764258], [0.0, 0.0, 0.0, 1.0]], [[0.8712108, -0.4909091, 0.0, -19.092473], [0.0, 0.0, -1.0, 11.5], [0.4909091, 0.8712108, 0.0, 81.7166416], [0.0, 0.0, 0.0, 1.0]], [[0.8660254, -0.5, 0.0, -19.4570601], [0.0, 0.0, -1.0, 11.5], [0.5, 0.8660254, 0.0, 81.9544827], [0.0, 0.0, 0.0, 1.0]], [[0.8607128, -0.5090909, 0.0, -19.8263553], [0.0, 0.0, -1.0, 11.5], [0.5090909, 0.8607128, 0.0, 82.189906], [0.0, 0.0, 0.0, 1.0]], [[0.8552705, -0.5181818, 0.0, -20.2004466], [0.0, 0.0, -1.0, 11.5], [0.5181818, 0.8552705, 0.0, 82.4228665], [0.0, 0.0, 0.0, 1.0]], [[0.8496961, -0.5272727, 0.0, -20.5794259], [0.0, 0.0, -1.0, 11.5], [0.5272727, 0.8496961, 0.0, 82.6533169], [0.0, 0.0, 0.0, 1.0]], [[0.843987, -0.5363636, 0.0, -20.9633902], [0.0, 0.0, -1.0, 11.5], [0.5363636, 0.843987, 0.0, 82.8812075], [0.0, 0.0, 0.0, 1.0]], [[0.8381404, -0.5454545, 0.0, -21.3524414], [0.0, 0.0, -1.0, 11.5], [0.5454545, 0.8381404, 0.0, 83.1064859], [0.0, 0.0, 0.0, 1.0]], [[0.8321534, -0.5545455, 0.0, -21.7466866], [0.0, 0.0, -1.0, 11.5], [0.5545455, 0.8321534, 0.0, 83.3290971], [0.0, 0.0, 0.0, 1.0]], [[0.826023, -0.5636364, 0.0, -22.1462387], [0.0, 0.0, -1.0, 11.5], [0.5636364, 0.826023, 0.0, 83.5489831], [0.0, 0.0, 0.0, 1.0]], [[0.819746, -0.5727273, 0.0, -22.5512169], [0.0, 0.0, -1.0, 11.5], [0.5727273, 0.819746, 0.0, 83.7660827], [0.0, 0.0, 0.0, 1.0]], [[0.8133189, -0.5818182, 0.0, -22.9617468], [0.0, 0.0, -1.0, 11.5], [0.5818182, 0.8133189, 0.0, 83.9803315], [0.0, 0.0, 0.0, 1.0]], [[0.8067382, -0.5909091, 0.0, -23.3779611], [0.0, 0.0, -1.0, 11.5], [0.5909091, 0.8067382, 0.0, 84.1916613], [0.0, 0.0, 0.0, 1.0]], [[0.8, -0.6, 0.0, -23.8], [0.0, 0.0, -1.0, 11.5], [0.6, 0.8, 0.0, 84.4], [0.0, 0.0, 0.0, 1.0]], [[0.7931004, -0.6090909, 0.0, -24.228012], [0.0, 0.0, -1.0, 11.5], [0.6090909, 0.7931004, 0.0, 84.6052715], [0.0, 0.0, 0.0, 1.0]], [[0.7860351, -0.6181818, 0.0, -24.6621544], [0.0, 0.0, -1.0, 11.5], [0.6181818, 0.7860351, 0.0, 84.8073949], [0.0, 0.0, 0.0, 1.0]], [[0.7787997, -0.6272727, 0.0, -25.102594], [0.0, 0.0, -1.0, 11.5], [0.6272727, 0.7787997, 0.0, 85.0062846], [0.0, 0.0, 0.0, 1.0]], [[0.7713892, -0.6363636, 0.0, -25.5495081], [0.0, 0.0, -1.0, 11.5], [0.6363636, 0.7713892, 0.0, 85.2018496], [0.0, 0.0, 0.0, 1.0]], [[0.7637987, -0.6454545, 0.0, -26.0030851], [0.0, 0.0, -1.0, 11.5], [0.6454545, 0.7637987, 0.0, 85.3939932], [0.0, 0.0, 0.0, 1.0]], [[0.7560227, -0.6545455, 0.0, -26.4635256], [0.0, 0.0, -1.0, 11.5], [0.6545455, 0.7560227, 0.0, 85.5826122], [0.0, 0.0, 0.0, 1.0]], [[0.7480553, -0.6636364, 0.0, -26.9310437], [0.0, 0.0, -1.0, 11.5], [0.6636364, 0.7480553, 0.0, 85.7675967], [0.0, 0.0, 0.0, 1.0]], [[0.7398905, -0.6727273, 0.0, -27.4058681], [0.0, 0.0, -1.0, 11.5], [0.6727273, 0.7398905, 0.0, 85.9488294], [0.0, 0.0, 0.0, 1.0]], [[0.7315217, -0.6818182, 0.0, -27.8882433], [0.0, 0.0, -1.0, 11.5], [0.6818182, 0.7315217, 0.0, 86.1261846], [0.0, 0.0, 0.0, 1.0]], [[0.7229416, -0.6909091, 0.0, -28.3784317], [0.0, 0.0, -1.0, 11.5], [0.6909091, 0.7229416, 0.0, 86.2995277], [0.0, 0.0, 0.0, 1.0]], [[0.7141428, -0.7, 0.0, -28.8767148], [0.0, 0.0, -1.0, 11.5], [0.7, 0.7141428, 0.0, 86.468714], [0.0, 0.0, 0.0, 1.0]], [[0.7051171, -0.7090909, 0.0, -29.3833957], [0.0, 0.0, -1.0, 11.5], [0.7090909, 0.7051171, 0.0, 86.633588], [0.0, 0.0, 0.0, 1.0]], [[0.6958555, -0.7181818, 0.0, -29.8988011], [0.0, 0.0, -1.0, 11.5], [0.7181818, 0.6958555, 0.0, 86.7939818], [0.0, 0.0, 0.0, 1.0]], [[0.6863486, -0.7272727, 0.0, -30.4232842], [0.0, 0.0, -1.0, 11.5], [0.7272727, 0.6863486, 0.0, 86.949714], [0.0, 0.0, 0.0, 1.0]], [[0.676586, -0.7363636, 0.0, -30.9572276], [0.0, 0.0, -1.0, 11.5], [0.7363636, 0.676586, 0.0, 87.1005883], [0.0, 0.0, 0.0, 1.0]], [[0.6665565, -0.7454545, 0.0, -31.5010472], [0.0, 0.0, -1.0, 11.5], [0.7454545, 0.6665565, 0.0, 87.246391], [0.0, 0.0, 0.0, 1.0]], [[0.6562478, -0.7545455, 0.0, -32.0551955], [0.0, 0.0, -1.0, 11.5], [0.7545455, 0.6562478, 0.0, 87.3868898], [0.0, 0.0, 0.0, 1.0]], [[0.6456466, -0.7636364, 0.0, -32.6201675], [0.0, 0.0, -1.0, 11.5], [0.7636364, 0.6456466, 0.0, 87.5218304], [0.0, 0.0, 0.0, 1.0]], [[0.6347382, -0.7727273, 0.0, -33.1965054], [0.0, 0.0, -1.0, 11.5], [0.7727273, 0.6347382, 0.0, 87.6509346], [0.0, 0.0, 0.0, 1.0]], [[0.6235065, -0.7818182, 0.0, -33.7848057], [0.0, 0.0, -1.0, 11.5], [0.7818182, 0.6235065, 0.0, 87.7738958], [0.0, 0.0, 0.0, 1.0]], [[0.6119337, -0.7909091, 0.0, -34.3857271], [0.0, 0.0, -1.0, 11.5], [0.7909091, 0.6119337, 0.0, 87.890376], [0.0, 0.0, 0.0, 1.0]], [[0.6, -0.8, 0.0, -35.0], [0.0, 0.0, -1.0, 11.5], [0.8, 0.6, 0.0, 88.0], [0.0, 0.0, 0.0, 1.0]], [[0.5876835, -0.8090909, 0.0, -35.6284376], [0.0, 0.0, -1.0, 11.5], [0.8090909, 0.5876835, 0.0, 88.1023502], [0.0, 0.0, 0.0, 1.0]], [[0.5749596, -0.8181818, 0.0, -36.2719503], [0.0, 0.0, -1.0, 11.5], [0.8181818, 0.5749596, 0.0, 88.1969592], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -38.5059011], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]], [[0.9979646, -0.0637703, 0.0, -6.2869453], [0.0, 0.0, -1.0, 11.5], [0.0637703, 0.9979646, 0.0, 68.3208284], [0.0, 0.0, 0.0, 1.0]], [[0.9974294, -0.0716561, 0.0, -6.4565784], [0.0, 0.0, -1.0, 11.5], [0.0716561, 0.9974294, 0.0, 68.6024347], [0.0, 0.0, 0.0, 1.0]], [[0.9968319, -0.0795375, 0.0, -6.6284321], [0.0, 0.0, -1.0, 11.5], [0.0795375, 0.9968319, 0.0, 68.8826914], [0.0, 0.0, 0.0, 1.0]], [[0.9961721, -0.0874138, 0.0, -6.8024955], [0.0, 0.0, -1.0, 11.5], [0.0874138, 0.9961721, 0.0, 69.161581], [0.0, 0.0, 0.0, 1.0]], [[0.9954501, -0.0952847, 0.0, -6.9787577], [0.0, 0.0, -1.0, 11.5], [0.0952847, 0.9954501, 0.0, 69.4390862], [0.0, 0.0, 0.0, 1.0]], [[0.9946658, -0.1031497, 0.0, -7.1572079], [0.0, 0.0, -1.0, 11.5], [0.1031497, 0.9946658, 0.0, 69.7151895], [0.0, 0.0, 0.0, 1.0]], [[0.9938195, -0.1110082, 0.0, -7.3378347], [0.0, 0.0, -1.0, 11.5], [0.1110082, 0.9938195, 0.0, 69.9898738], [0.0, 0.0, 0.0, 1.0]], [[0.992911, -0.1188598, 0.0, -7.520627], [0.0, 0.0, -1.0, 11.5], [0.1188598, 0.992911, 0.0, 70.2631218], [0.0, 0.0, 0.0, 1.0]], [[0.9919406, -0.1267039, 0.0, -7.7055733], [0.0, 0.0, -1.0, 11.5], [0.1267039, 0.9919406, 0.0, 70.5349165], [0.0, 0.0, 0.0, 1.0]], [[0.9909081, -0.1345402, 0.0, -7.8926621], [0.0, 0.0, -1.0, 11.5], [0.1345402, 0.9909081, 0.0, 70.805241], [0.0, 0.0, 0.0, 1.0]], [[0.9898138, -0.142368, 0.0, -8.0818816], [0.0, 0.0, -1.0, 11.5], [0.142368, 0.9898138, 0.0, 71.0740782], [0.0, 0.0, 0.0, 1.0]], [[0.9886576, -0.1501869, 0.0, -8.2732201], [0.0, 0.0, -1.0, 11.5], [0.1501869, 0.9886576, 0.0, 71.3414115], [0.0, 0.0, 0.0, 1.0]], [[0.9874397, -0.1579965, 0.0, -8.4666655], [0.0, 0.0, -1.0, 11.5], [0.1579965, 0.9874397, 0.0, 71.6072241], [0.0, 0.0, 0.0, 1.0]], [[0.98616, -0.1657962, 0.0, -8.6622059], [0.0, 0.0, -1.0, 11.5], [0.1657962, 0.98616, 0.0, 71.8714995], [0.0, 0.0, 0.0, 1.0]], [[0.9848188, -0.1735855, 0.0, -8.859829], [0.0, 0.0, -1.0, 11.5], [0.1735855, 0.9848188, 0.0, 72.134221], [0.0, 0.0, 0.0, 1.0]], [[0.983416, -0.181364, 0.0, -9.0595225], [0.0, 0.0, -1.0, 11.5], [0.181364, 0.983416, 0.0, 72.3953724], [0.0, 0.0, 0.0, 1.0]], [[0.9819518, -0.1891311, 0.0, -9.2612738], [0.0, 0.0, -1.0, 11.5], [0.1891311, 0.9819518, 0.0, 72.6549372], [0.0, 0.0, 0.0, 1.0]], [[0.9804263, -0.1968865, 0.0, -9.4650704], [0.0, 0.0, -1.0, 11.5], [0.1968865, 0.9804263, 0.0, 72.9128994], [0.0, 0.0, 0.0, 1.0]], [[0.9788395, -0.2046295, 0.0, -9.6708995], [0.0, 0.0, -1.0, 11.5], [0.2046295, 0.9788395, 0.0, 73.1692426], [0.0, 0.0, 0.0, 1.0]], [[0.9771916, -0.2123598, 0.0, -9.8787483], [0.0, 0.0, -1.0, 11.5], [0.2123598, 0.9771916, 0.0, 73.423951], [0.0, 0.0, 0.0, 1.0]], [[0.9754826, -0.2200768, 0.0, -10.0886038], [0.0, 0.0, -1.0, 11.5], [0.2200768, 0.9754826, 0.0, 73.6770087], [0.0, 0.0, 0.0, 1.0]], [[0.9737126, -0.22778, 0.0, -10.3004529], [0.0, 0.0, -1.0, 11.5], [0.22778, 0.9737126, 0.0, 73.9283997], [0.0, 0.0, 0.0, 1.0]], [[0.9718819, -0.235469, 0.0, -10.5142823], [0.0, 0.0, -1.0, 11.5], [0.235469, 0.9718819, 0.0, 74.1781085], [0.0, 0.0, 0.0, 1.0]], [[0.9699904, -0.2431433, 0.0, -10.7300788], [0.0, 0.0, -1.0, 11.5], [0.2431433, 0.9699904, 0.0, 74.4261194], [0.0, 0.0, 0.0, 1.0]], [[0.9680383, -0.2508024, 0.0, -10.9478287], [0.0, 0.0, -1.0, 11.5], [0.2508024, 0.9680383, 0.0, 74.6724169], [0.0, 0.0, 0.0, 1.0]], [[0.9660257, -0.2584459, 0.0, -11.1675186], [0.0, 0.0, -1.0, 11.5], [0.2584459, 0.9660257, 0.0, 74.9169857], [0.0, 0.0, 0.0, 1.0]], [[0.9639528, -0.2660731, 0.0, -11.3891346], [0.0, 0.0, -1.0, 11.5], [0.2660731, 0.9639528, 0.0, 75.1598104], [0.0, 0.0, 0.0, 1.0]], [[0.9618197, -0.2736838, 0.0, -11.612663], [0.0, 0.0, -1.0, 11.5], [0.2736838, 0.9618197, 0.0, 75.4008758], [0.0, 0.0, 0.0, 1.0]], [[0.9596265, -0.2812774, 0.0, -11.8380897], [0.0, 0.0, -1.0, 11.5], [0.2812774, 0.9596265, 0.0, 75.640167], [0.0, 0.0, 0.0, 1.0]], [[0.9573733, -0.2888534, 0.0, -12.0654008], [0.0, 0.0, -1.0, 11.5], [0.2888534, 0.9573733, 0.0, 75.877669], [0.0, 0.0, 0.0, 1.0]], [[0.9550604, -0.2964113, 0.0, -12.2945819], [0.0, 0.0, -1.0, 11.5], [0.2964113, 0.9550604, 0.0, 76.113367], [0.0, 0.0, 0.0, 1.0]], [[0.9526877, -0.3039508, 0.0, -12.5256188], [0.0, 0.0, -1.0, 11.5], [0.3039508, 0.9526877, 0.0, 76.3472461], [0.0, 0.0, 0.0, 1.0]], [[0.9502556, -0.3114712, 0.0, -12.758497], [0.0, 0.0, -1.0, 11.5], [0.3114712, 0.9502556, 0.0, 76.5792918], [0.0, 0.0, 0.0, 1.0]], [[0.9477641, -0.3189722, 0.0, -12.9932021], [0.0, 0.0, -1.0, 11.5], [0.3189722, 0.9477641, 0.0, 76.8094897], [0.0, 0.0, 0.0, 1.0]], [[0.9452133, -0.3264533, 0.0, -13.2297192], [0.0, 0.0, -1.0, 11.5], [0.3264533, 0.9452133, 0.0, 77.0378252], [0.0, 0.0, 0.0, 1.0]], [[0.9426036, -0.333914, 0.0, -13.4680338], [0.0, 0.0, -1.0, 11.5], [0.333914, 0.9426036, 0.0, 77.2642843], [0.0, 0.0, 0.0, 1.0]], [[0.9399349, -0.3413538, 0.0, -13.7081307], [0.0, 0.0, -1.0, 11.5], [0.3413538, 0.9399349, 0.0, 77.4888526], [0.0, 0.0, 0.0, 1.0]], [[0.9372075, -0.3487723, 0.0, -13.9499952], [0.0, 0.0, -1.0, 11.5], [0.3487723, 0.9372075, 0.0, 77.7115162], [0.0, 0.0, 0.0, 1.0]], [[0.9344216, -0.356169, 0.0, -14.193612], [0.0, 0.0, -1.0, 11.5], [0.356169, 0.9344216, 0.0, 77.9322612], [0.0, 0.0, 0.0, 1.0]], [[0.9315773, -0.3635434, 0.0, -14.4389659], [0.0, 0.0, -1.0, 11.5], [0.3635434, 0.9315773, 0.0, 78.1510738], [0.0, 0.0, 0.0, 1.0]], [[0.9286748, -0.3708951, 0.0, -14.6860417], [0.0, 0.0, -1.0, 11.5], [0.3708951, 0.9286748, 0.0, 78.3679403], [0.0, 0.0, 0.0, 1.0]], [[0.9257142, -0.3782237, 0.0, -14.9348238], [0.0, 0.0, -1.0, 11.5], [0.3782237, 0.9257142, 0.0, 78.5828472], [0.0, 0.0, 0.0, 1.0]], [[0.9226959, -0.3855286, 0.0, -15.1852967], [0.0, 0.0, -1.0, 11.5], [0.3855286, 0.9226959, 0.0, 78.795781], [0.0, 0.0, 0.0, 1.0]], [[0.9196199, -0.3928095, 0.0, -15.4374449], [0.0, 0.0, -1.0, 11.5], [0.3928095, 0.9196199, 0.0, 79.0067284], [0.0, 0.0, 0.0, 1.0]], [[0.9164864, -0.4000658, 0.0, -15.6912524], [0.0, 0.0, -1.0, 11.5], [0.4000658, 0.9164864, 0.0, 79.2156763], [0.0, 0.0, 0.0, 1.0]], [[0.9132957, -0.4072971, 0.0, -15.9467036], [0.0, 0.0, -1.0, 11.5], [0.4072971, 0.9132957, 0.0, 79.4226116], [0.0, 0.0, 0.0, 1.0]], [[0.910048, -0.414503, 0.0, -16.2037823], [0.0, 0.0, -1.0, 11.5], [0.414503, 0.910048, 0.0, 79.6275214], [0.0, 0.0, 0.0, 1.0]], [[0.9067433, -0.421683, 0.0, -16.4624726], [0.0, 0.0, -1.0, 11.5], [0.421683, 0.9067433, 0.0, 79.8303929], [0.0, 0.0, 0.0, 1.0]], [[0.9033821, -0.4288366, 0.0, -16.7227583], [0.0, 0.0, -1.0, 11.5], [0.4288366, 0.9033821, 0.0, 80.0312133], [0.0, 0.0, 0.0, 1.0]], [[0.8999644, -0.4359634, 0.0, -16.9846232], [0.0, 0.0, -1.0, 11.5], [0.4359634, 0.8999644, 0.0, 80.2299702], [0.0, 0.0, 0.0, 1.0]], [[0.8964905, -0.443063, 0.0, -17.2480508], [0.0, 0.0, -1.0, 11.5], [0.443063, 0.8964905, 0.0, 80.4266512], [0.0, 0.0, 0.0, 1.0]], [[0.8929605, -0.450135, 0.0, -17.5130247], [0.0, 0.0, -1.0, 11.5], [0.450135, 0.8929605, 0.0, 80.6212439], [0.0, 0.0, 0.0, 1.0]], [[0.8893748, -0.4571788, 0.0, -17.7795284], [0.0, 0.0, -1.0, 11.5], [0.4571788, 0.8893748, 0.0, 80.8137362], [0.0, 0.0, 0.0, 1.0]], [[0.8857335, -0.464194, 0.0, -18.0475452], [0.0, 0.0, -1.0, 11.5], [0.464194, 0.8857335, 0.0, 81.004116], [0.0, 0.0, 0.0, 1.0]], [[0.8820369, -0.4711803, 0.0, -18.3170584], [0.0, 0.0, -1.0, 11.5], [0.4711803, 0.8820369, 0.0, 81.1923716], [0.0, 0.0, 0.0, 1.0]], [[0.8782852, -0.4781371, 0.0, -18.5880511], [0.0, 0.0, -1.0, 11.5], [0.4781371, 0.8782852, 0.0, 81.3784911], [0.0, 0.0, 0.0, 1.0]], [[0.8744786, -0.485064, 0.0, -18.8605064], [0.0, 0.0, -1.0, 11.5], [0.485064, 0.8744786, 0.0, 81.5624628], [0.0, 0.0, 0.0, 1.0]], [[0.8706174, -0.4919607, 0.0, -19.1344073], [0.0, 0.0, -1.0, 11.5], [0.4919607, 0.8706174, 0.0, 81.7442753], [0.0, 0.0, 0.0, 1.0]], [[0.8667018, -0.4988266, 0.0, -19.4097366], [0.0, 0.0, -1.0, 11.5], [0.4988266, 0.8667018, 0.0, 81.9239173], [0.0, 0.0, 0.0, 1.0]], [[0.8627321, -0.5056613, 0.0, -19.6864773], [0.0, 0.0, -1.0, 11.5], [0.5056613, 0.8627321, 0.0, 82.1013775], [0.0, 0.0, 0.0, 1.0]], [[0.8587084, -0.5124644, 0.0, -19.9646119], [0.0, 0.0, -1.0, 11.5], [0.5124644, 0.8587084, 0.0, 82.2766448], [0.0, 0.0, 0.0, 1.0]], [[0.8546312, -0.5192356, 0.0, -20.2441231], [0.0, 0.0, -1.0, 11.5], [0.5192356, 0.8546312, 0.0, 82.4497083], [0.0, 0.0, 0.0, 1.0]], [[0.8505005, -0.5259743, 0.0, -20.5249935], [0.0, 0.0, -1.0, 11.5], [0.5259743, 0.8505005, 0.0, 82.6205572], [0.0, 0.0, 0.0, 1.0]], [[0.8463167, -0.5326801, 0.0, -20.8072055], [0.0, 0.0, -1.0, 11.5], [0.5326801, 0.8463167, 0.0, 82.7891808], [0.0, 0.0, 0.0, 1.0]], [[0.84208, -0.5393527, 0.0, -21.0907414], [0.0, 0.0, -1.0, 11.5], [0.5393527, 0.84208, 0.0, 82.9555685], [0.0, 0.0, 0.0, 1.0]], [[0.8377907, -0.5459915, 0.0, -21.3755836], [0.0, 0.0, -1.0, 11.5], [0.5459915, 0.8377907, 0.0, 83.11971], [0.0, 0.0, 0.0, 1.0]], [[0.8334491, -0.5525963, 0.0, -21.6617143], [0.0, 0.0, -1.0, 11.5], [0.5525963, 0.8334491, 0.0, 83.281595], [0.0, 0.0, 0.0, 1.0]], [[0.8290554, -0.5591665, 0.0, -21.9491155], [0.0, 0.0, -1.0, 11.5], [0.5591665, 0.8290554, 0.0, 83.4412134], [0.0, 0.0, 0.0, 1.0]], [[0.8246099, -0.5657018, 0.0, -22.2377694], [0.0, 0.0, -1.0, 11.5], [0.5657018, 0.8246099, 0.0, 83.5985552], [0.0, 0.0, 0.0, 1.0]], [[0.8201129, -0.5722018, 0.0, -22.5276578], [0.0, 0.0, -1.0, 11.5], [0.5722018, 0.8201129, 0.0, 83.7536106], [0.0, 0.0, 0.0, 1.0]], [[0.8155646, -0.578666, 0.0, -22.8187628], [0.0, 0.0, -1.0, 11.5], [0.578666, 0.8155646, 0.0, 83.9063699], [0.0, 0.0, 0.0, 1.0]], [[0.8109654, -0.5850941, 0.0, -23.111066], [0.0, 0.0, -1.0, 11.5], [0.5850941, 0.8109654, 0.0, 84.0568236], [0.0, 0.0, 0.0, 1.0]], [[0.8063156, -0.5914856, 0.0, -23.4045493], [0.0, 0.0, -1.0, 11.5], [0.5914856, 0.8063156, 0.0, 84.2049622], [0.0, 0.0, 0.0, 1.0]], [[0.8016154, -0.5978401, 0.0, -23.6991943], [0.0, 0.0, -1.0, 11.5], [0.5978401, 0.8016154, 0.0, 84.3507766], [0.0, 0.0, 0.0, 1.0]], [[0.7968651, -0.6041573, 0.0, -23.9949826], [0.0, 0.0, -1.0, 11.5], [0.6041573, 0.7968651, 0.0, 84.4942575], [0.0, 0.0, 0.0, 1.0]], [[0.792065, -0.6104368, 0.0, -24.2918957], [0.0, 0.0, -1.0, 11.5], [0.6104368, 0.792065, 0.0, 84.6353961], [0.0, 0.0, 0.0, 1.0]], [[0.7872154, -0.6166781, 0.0, -24.5899151], [0.0, 0.0, -1.0, 11.5], [0.6166781, 0.7872154, 0.0, 84.7741836], [0.0, 0.0, 0.0, 1.0]], [[0.7823166, -0.6228809, 0.0, -24.8890221], [0.0, 0.0, -1.0, 11.5], [0.6228809, 0.7823166, 0.0, 84.9106111], [0.0, 0.0, 0.0, 1.0]], [[0.777369, -0.6290448, 0.0, -25.1891981], [0.0, 0.0, -1.0, 11.5], [0.6290448, 0.777369, 0.0, 85.0446703], [0.0, 0.0, 0.0, 1.0]], [[0.7723728, -0.6351694, 0.0, -25.4904244], [0.0, 0.0, -1.0, 11.5], [0.6351694, 0.7723728, 0.0, 85.1763528], [0.0, 0.0, 0.0, 1.0]], [[0.7673284, -0.6412543, 0.0, -25.792682], [0.0, 0.0, -1.0, 11.5], [0.6412543, 0.7673284, 0.0, 85.3056503], [0.0, 0.0, 0.0, 1.0]], [[0.762236, -0.6472992, 0.0, -26.0959521], [0.0, 0.0, -1.0, 11.5], [0.6472992, 0.762236, 0.0, 85.4325547], [0.0, 0.0, 0.0, 1.0]], [[0.757096, -0.6533036, 0.0, -26.4002158], [0.0, 0.0, -1.0, 11.5], [0.6533036, 0.757096, 0.0, 85.5570581], [0.0, 0.0, 0.0, 1.0]], [[0.7519087, -0.6592672, 0.0, -26.705454], [0.0, 0.0, -1.0, 11.5], [0.6592672, 0.7519087, 0.0, 85.6791528], [0.0, 0.0, 0.0, 1.0]], [[0.7466745, -0.6651896, 0.0, -27.0116478], [0.0, 0.0, -1.0, 11.5], [0.6651896, 0.7466745, 0.0, 85.7988311], [0.0, 0.0, 0.0, 1.0]], [[0.7413936, -0.6710705, 0.0, -27.3187779], [0.0, 0.0, -1.0, 11.5], [0.6710705, 0.7413936, 0.0, 85.9160856], [0.0, 0.0, 0.0, 1.0]], [[0.7360663, -0.6769094, 0.0, -27.6268251], [0.0, 0.0, -1.0, 11.5], [0.6769094, 0.7360663, 0.0, 86.0309088], [0.0, 0.0, 0.0, 1.0]], [[0.7306931, -0.6827061, 0.0, -27.9357703], [0.0, 0.0, -1.0, 11.5], [0.6827061, 0.7306931, 0.0, 86.1432937], [0.0, 0.0, 0.0, 1.0]], [[0.7252742, -0.6884601, 0.0, -28.2455942], [0.0, 0.0, -1.0, 11.5], [0.6884601, 0.7252742, 0.0, 86.2532332], [0.0, 0.0, 0.0, 1.0]], [[0.7198101, -0.6941711, 0.0, -28.5562773], [0.0, 0.0, -1.0, 11.5], [0.6941711, 0.7198101, 0.0, 86.3607205], [0.0, 0.0, 0.0, 1.0]], [[0.7143009, -0.6998387, 0.0, -28.8678002], [0.0, 0.0, -1.0, 11.5], [0.6998387, 0.7143009, 0.0, 86.4657488], [0.0, 0.0, 0.0, 1.0]], [[0.7087472, -0.7054626, 0.0, -29.1801436], [0.0, 0.0, -1.0, 11.5], [0.7054626, 0.7087472, 0.0, 86.5683116], [0.0, 0.0, 0.0, 1.0]], [[0.7031491, -0.7110424, 0.0, -29.4932879], [0.0, 0.0, -1.0, 11.5], [0.7110424, 0.7031491, 0.0, 86.6684024], [0.0, 0.0, 0.0, 1.0]], [[0.6975072, -0.7165778, 0.0, -29.8072134], [0.0, 0.0, -1.0, 11.5], [0.7165778, 0.6975072, 0.0, 86.7660151], [0.0, 0.0, 0.0, 1.0]], [[0.6918216, -0.7220685, 0.0, -30.1219007], [0.0, 0.0, -1.0, 11.5], [0.7220685, 0.6918216, 0.0, 86.8611435], [0.0, 0.0, 0.0, 1.0]], [[0.6860929, -0.727514, 0.0, -30.4373301], [0.0, 0.0, -1.0, 11.5], [0.727514, 0.6860929, 0.0, 86.9537816], [0.0, 0.0, 0.0, 1.0]], [[0.6803212, -0.7329141, 0.0, -30.7534818], [0.0, 0.0, -1.0, 11.5], [0.7329141, 0.6803212, 0.0, 87.0439237], [0.0, 0.0, 0.0, 1.0]], [[0.6745071, -0.7382684, 0.0, -31.0703361], [0.0, 0.0, -1.0, 11.5], [0.7382684, 0.6745071, 0.0, 87.1315642], [0.0, 0.0, 0.0, 1.0]], [[0.6686508, -0.7435765, 0.0, -31.3878732], [0.0, 0.0, -1.0, 11.5], [0.7435765, 0.6686508, 0.0, 87.2166976], [0.0, 0.0, 0.0, 1.0]], [[0.6627528, -0.7488383, 0.0, -31.7060733], [0.0, 0.0, -1.0, 11.5], [0.7488383, 0.6627528, 0.0, 87.2993185], [0.0, 0.0, 0.0, 1.0]], [[0.6568134, -0.7540532, 0.0, -32.0249164], [0.0, 0.0, -1.0, 11.5], [0.7540532, 0.6568134, 0.0, 87.3794218], [0.0, 0.0, 0.0, 1.0]], [[0.6508329, -0.759221, 0.0, -32.3443827], [0.0, 0.0, -1.0, 11.5], [0.759221, 0.6508329, 0.0, 87.4570026], [0.0, 0.0, 0.0, 1.0]], [[0.6448117, -0.7643414, 0.0, -32.6644523], [0.0, 0.0, -1.0, 11.5], [0.7643414, 0.6448117, 0.0, 87.5320558], [0.0, 0.0, 0.0, 1.0]], [[0.6387503, -0.7694141, 0.0, -32.985105], [0.0, 0.0, -1.0, 11.5], [0.7694141, 0.6387503, 0.0, 87.6045769], [0.0, 0.0, 0.0, 1.0]], [[0.632649, -0.7744387, 0.0, -33.306321], [0.0, 0.0, -1.0, 11.5], [0.7744387, 0.632649, 0.0, 87.6745614], [0.0, 0.0, 0.0, 1.0]], [[0.6265082, -0.7794149, 0.0, -33.62808], [0.0, 0.0, -1.0, 11.5], [0.7794149, 0.6265082, 0.0, 87.7420048], [0.0, 0.0, 0.0, 1.0]], [[0.6203282, -0.7843424, 0.0, -33.9503621], [0.0, 0.0, -1.0, 11.5], [0.7843424, 0.6203282, 0.0, 87.806903], [0.0, 0.0, 0.0, 1.0]], [[0.6141094, -0.7892209, 0.0, -34.273147], [0.0, 0.0, -1.0, 11.5], [0.7892209, 0.6141094, 0.0, 87.8692518], [0.0, 0.0, 0.0, 1.0]], [[0.6078523, -0.7940501, 0.0, -34.5964147], [0.0, 0.0, -1.0, 11.5], [0.7940501, 0.6078523, 0.0, 87.9290474], [0.0, 0.0, 0.0, 1.0]], [[0.6015573, -0.7988297, 0.0, -34.9201449], [0.0, 0.0, -1.0, 11.5], [0.7988297, 0.6015573, 0.0, 87.9862861], [0.0, 0.0, 0.0, 1.0]], [[0.5952246, -0.8035594, 0.0, -35.2443174], [0.0, 0.0, -1.0, 11.5], [0.8035594, 0.5952246, 0.0, 88.0409643], [0.0, 0.0, 0.0, 1.0]], [[0.5888548, -0.8082389, 0.0, -35.5689119], [0.0, 0.0, -1.0, 11.5], [0.8082389, 0.5888548, 0.0, 88.0930786], [0.0, 0.0, 0.0, 1.0]], [[0.5824481, -0.8128679, 0.0, -35.8939082], [0.0, 0.0, -1.0, 11.5], [0.8128679, 0.5824481, 0.0, 88.1426256], [0.0, 0.0, 0.0, 1.0]], [[0.5760051, -0.8174461, 0.0, -36.219286], [0.0, 0.0, -1.0, 11.5], [0.8174461, 0.5760051, 0.0, 88.1896024], [0.0, 0.0, 0.0, 1.0]], [[0.5695261, -0.8219732, 0.0, -36.5450248], [0.0, 0.0, -1.0, 11.5], [0.8219732, 0.5695261, 0.0, 88.2340059], [0.0, 0.0, 0.0, 1.0]], [[0.5630115, -0.826449, 0.0, -36.8711045], [0.0, 0.0, -1.0, 11.5], [0.826449, 0.5630115, 0.0, 88.2758335], [0.0, 0.0, 0.0, 1.0]], [[0.5564618, -0.8308732, 0.0, -37.1975046], [0.0, 0.0, -1.0, 11.5], [0.8308732, 0.5564618, 0.0, 88.3150825], [0.0, 0.0, 0.0, 1.0]], [[0.5498773, -0.8352455, 0.0, -37.5242047], [0.0, 0.0, -1.0, 11.5], [0.8352455, 0.5498773, 0.0, 88.3517503], [0.0, 0.0, 0.0, 1.0]], [[0.5432584, -0.8395655, 0.0, -37.8511845], [0.0, 0.0, -1.0, 11.5], [0.8395655, 0.5432584, 0.0, 88.3858349], [0.0, 0.0, 0.0, 1.0]], [[0.5366056, -0.8438332, 0.0, -38.1784234], [0.0, 0.0, -1.0, 11.5], [0.8438332, 0.5366056, 0.0, 88.417334], [0.0, 0.0, 0.0, 1.0]], [[0.5299193, -0.8480481, 0.0, -38.5059011], [0.0, 0.0, -1.0, 11.5], [0.8480481, 0.5299193, 0.0, 88.4462456], [0.0, 0.0, 0.0, 1.0]]])[n]) difference(){ cylinder(h=2.5,r=5.5/sqrt(3),$fn=6); translate([0,0,-1]) cylinder(h=4.5,r=1.55); }
}
if(inspect) {
    %assembly_group();
    names=["frame","arms","barrel","drive"];
    for(i=[0:2], j=[i+1:3]) color("red") intersection(){
        assembly_group(names[i]);
        assembly_group(names[j]);
    }
} else assembly_group();
