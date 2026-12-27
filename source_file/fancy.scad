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
