module print_near() {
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
color("#00B1B7") translate([-56,85,0]) print_near();
module print_far() {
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
color("#00B1B7") translate([42,85,0]) print_far();
module print_saddle() {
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
color("#00B1B7") translate([-42,23,0]) print_saddle();
module print_wheel() {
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
color("#121212") translate([37,20,0]) print_wheel();
module print_cap() {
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
color("#121212") translate([78,20,0]) print_cap();
module print_front() {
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
color("#00B1B7") translate([-56,-44,0]) print_front();
module print_back() {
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
color("#00B1B7") translate([24,-44,0]) print_back();
module print_gate() {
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
color("#121212") translate([-74,-91,0]) print_gate();
module print_carrier() {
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
color("#121212") translate([-25,-91,0]) print_carrier();
module print_shoe() {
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
color("#121212") translate([7,-91,0]) print_shoe();
module print_wedge() {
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
color("#00B1B7") translate([52,-91,0]) print_wedge();
