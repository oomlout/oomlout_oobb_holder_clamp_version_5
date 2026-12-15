// The origin is on the fixed base's front edge. Positive Y goes into the base.
// Set "opening" in the Customizer. The installed hardware is for reference only.
$fn = 64;
gap = opening - (fixed + moving - 2 * lip);
outer = -gap - moving;
seat = outer + cover;
wheel_back = outer - wheel_standoff;
wheel_front = wheel_back - wheel_depth;
under_head = wheel_front + wheel_head;
slider_y = -gap - moving/2;
assert(gap >= 0 && gap <= max_gap, "Opening outside design range");

module on_axis(x, y) {
    translate([x, y, axis]) rotate([-90, 0, 0]) children();
}

module hex_ring(flats, h, bore) {
    difference() {
        cylinder(r=flats/sqrt(3), h=h, $fn=6);
        translate([0,0,-0.1]) cylinder(r=bore, h=h+0.2);
    }
}

module socket(flats, depth) {
    translate([0,0,-0.1]) cylinder(r=flats/sqrt(3), h=depth+0.1, $fn=6);
}

module drive() {
    cylinder(r=10/sqrt(3), h=4, $fn=6);
    translate([0,0,4]) {
        if (threads) {
            // M6 pitch illustration. Fit checks use the full major diameter.
            cylinder(r=2.5,h=drive_length);
            linear_extrude(height=drive_length,twist=-360*drive_length,
                           slices=32*drive_length,convexity=16)
                polygon([for (a=[0:6:354]) let(r=2.46+0.54*min(1, (180-abs(180-a))/135))
                        [r*cos(a),r*sin(a)]]);
        } else cylinder(r=3, h=drive_length);
    }
}

module m3_screw(length) {
    difference() {
        cylinder(r1=3,r2=1.5,h=1.5);
        socket(2,1.2);
    }
    translate([0,0,1.5]) cylinder(r=1.5,h=length-1.5);
}

module hardware() {
    for (x=[-guide_x,guide_x]) on_axis(x, seat+guide_seat-4-explode*0.45) {
        cylinder(r=10/sqrt(3), h=4, $fn=6);
        translate([0,0,4]) cylinder(r=3, h=guide_length);
    }
    on_axis(0, under_head-4-explode*2) drive();
    on_axis(0, nut_wall) rotate([0,0,90]) hex_ring(10,5,3.01);
    // The nuts lock against one another and turn inside the slider.
    for (i=[0,1]) on_axis(0, seat+drive_seat/2+(i-1)*jam_nut_thickness-explode*0.6)
        rotate([0,0,20*i]) hex_ring(10,jam_nut_thickness,3.01);
    for (x=screw_x,z=screw_z) translate([0,0,z]) {
        on_axis(x, outer+0.45-explode*2) m3_screw(screw_length);
        on_axis(x, outer+screw_seat) hex_ring(5.5,2.5,1.51);
    }
    for (x=[-wheel_screw_x,wheel_screw_x]) {
        on_axis(x, wheel_front-cover+0.45-explode*3.7) m3_screw(wheel_screw_length);
        on_axis(x, wheel_back-wheel_nut_seat-explode*2) rotate([0,0,90]) hex_ring(5.5,2.5,1.51);
    }
    for (x=[-(width-1)*7.5:15:(width-1)*7.5])
        translate([x, slider_y-7.5-explode*0.55, deck+slot_offset+0.25])
            rotate([0,0,90]) hex_ring(10,5,3.01);
}

if (!hardware_only) {
    color("#00B1B7") translate([0,fixed/2,0]) import("3dpr_base.stl");
    color("#00B1B7") translate([0,slider_y,0]) import("3dpr_slider.stl");
    color("#121212") translate([0,seat-explode,axis]) rotate([90,0,0]) import("3dpr_cover.stl");
    color("#FEC600") translate([0,wheel_front-explode*2,axis]) rotate([-90,0,0]) import("3dpr_wheel.stl");
    color("#FEC600") translate([0,wheel_front-explode*2.9,axis]) rotate([90,0,0]) import("3dpr_cap.stl");
}
color("#ADB5BD") hardware();
