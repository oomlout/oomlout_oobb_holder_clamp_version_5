// Assembly preview only. Print 3dpr.stl or working.3mf.
opening = 104; // [74:0.5:104]
explode = 22; // [0:1:30]
threads = false;
/* [Hidden] */
hardware_only = false;
width = 7;
axis = 9;
screw_z = [0];
wheel_depth = 13;
wheel_standoff = 1.4;
wheel_head = 4.4;
wheel_screw_x = 10.5;
wheel_nut_seat = 7.5;
wheel_screw_length = 12;
slot_offset = 4.5;
deck = 18;
lip = 15;
cover = 3;
guide_x = 37.5;
guide_length = 65;
guide_seat = 4.3;
drive_length = 80;
drive_seat = 12.6;
drive_radius = 7;
jam_nut_thickness = 5;
nut_wall = 3;
screw_x = [-46.0, 46.0];
screw_seat = 15.5;
screw_length = 20;
fixed = 74;
moving = 29;
minimum = 73;
max_gap = 31;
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
        translate([x, outer+7-explode*0.55, deck+slot_offset+0.25])
            rotate([0,0,90]) hex_ring(10,5,3.01);
}

if (!hardware_only) {
    color("#00B1B7") translate([0,fixed/2,0]) printed_base();
    color("#00B1B7") translate([0,slider_y,0]) printed_slider();
    color("#121212") translate([0,seat-explode,axis]) rotate([90,0,0]) printed_cover();
    color("#FEC600") translate([0,wheel_front-explode*2,axis]) rotate([-90,0,0]) printed_wheel();
    color("#FEC600") translate([0,wheel_front-explode*2.9,axis]) rotate([90,0,0]) printed_cap();
}
color("#ADB5BD") hardware();

module printed_base() {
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
// Offset the entire L section at each height. The inside arc expands as
// the outside arcs shrink, so the edge round follows the concave corner.
module clamp_lip(span, lip, stop, reach, r, inside, tall, edge, side) {
    n=24;
    half=span/2;
    inner=half-stop;
    function arc(x,y,rad,start,sweep,skip=0) =
        [for(i=[skip:n]) let(a=start+sweep*i/n) [x+rad*cos(a),y+rad*sin(a)]];
    function outline(d) = concat(
        arc(half-r, r, r-d, -90, 90),
        arc(half-r, lip+reach-r, r-d, 0, 90),
        // On short jaws the end face meets the inside arc before its tangent.
        reach<inside+r ? [] : arc(inner+r, lip+reach-r, r-d, 90, 90),
        let(a=reach<inside+r ? -asin((inside+d-reach)/(inside+d)) : 0)
            arc(inner-inside, lip+inside, inside+d, a, -90-a, reach==inside+r ? 1 : 0),
        arc(-half+r, lip-r, r-d, 90, 90),
        arc(-half+r, r, r-d, 180, 90));
    levels=concat([[0,0]], [for(i=[0:12]) let(a=90*i/12)
        [edge*(1-cos(a)), tall-edge+edge*sin(a)]]);
    count=len(outline(0));
    rings=len(levels);
    points=[for(level=levels) for(p=outline(level[0])) [p.x,p.y,level[1]]];
    faces=concat([[for(i=[0:count-1]) i]],
        [for(j=[0:rings-2]) for(i=[0:count-1])
           let(a=j*count+i,b=j*count+(i+1)%count) each [[a,a+count,b+count],[a,b+count,b]]],
        [[for(i=[count-1:-1:0]) (rings-1)*count+i]]);
    scale([1,-side,1]) polyhedron(points=points, faces=faces, convexity=8);
}


difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [104, 74, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, 37.0, 16.5]) {
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = 1, span = 104, stop = 15, tall = 16.5);
		}
	}
	union() {
		translate(v = [0, -34.0, 9]) {
			rotate(a = [0, 90, 90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -37.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 74, r = 3.25);
			}
		}
		translate(v = [0, -37.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 74, r = 3.25);
			}
		}
		translate(v = [37.5, -37.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 74, r = 3.25);
			}
		}
		translate(v = [-30.0, -30.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [-37.0, -38.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [30.0, -30.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [23.0, -38.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [-5.2, -34.0, 0]) {
			cube(size = [10.4, 5.5, 9]);
		}
		translate(v = [-45.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-30.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-30.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-30.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-30.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-30.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-15.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-15.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-15.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-15.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-15.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [0.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [0.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [0, 0, -100]) {
			cylinder(h = 200, r = 3.25);
		}
		translate(v = [0.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [0.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [15.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [15.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [15.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [15.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [15.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [30.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [30.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [30.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [30.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [30.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, -30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [45.0, 30.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.25);
			}
		}
		translate(v = [-45.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-45.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-45.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-37.5, 15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-30.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-30.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-30.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-22.5, 15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-15.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-15.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-15.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, 15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [0.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [0.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [0.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, 15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [15.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [15.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [15.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, 15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [30.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [30.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [30.0, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [37.5, -30.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [37.5, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [37.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [37.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [37.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [45.0, -22.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [45.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
	}
}

}

module printed_slider() {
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
// Offset the entire L section at each height. The inside arc expands as
// the outside arcs shrink, so the edge round follows the concave corner.
module clamp_lip(span, lip, stop, reach, r, inside, tall, edge, side) {
    n=24;
    half=span/2;
    inner=half-stop;
    function arc(x,y,rad,start,sweep,skip=0) =
        [for(i=[skip:n]) let(a=start+sweep*i/n) [x+rad*cos(a),y+rad*sin(a)]];
    function outline(d) = concat(
        arc(half-r, r, r-d, -90, 90),
        arc(half-r, lip+reach-r, r-d, 0, 90),
        // On short jaws the end face meets the inside arc before its tangent.
        reach<inside+r ? [] : arc(inner+r, lip+reach-r, r-d, 90, 90),
        let(a=reach<inside+r ? -asin((inside+d-reach)/(inside+d)) : 0)
            arc(inner-inside, lip+inside, inside+d, a, -90-a, reach==inside+r ? 1 : 0),
        arc(-half+r, lip-r, r-d, 90, 90),
        arc(-half+r, r, r-d, 180, 90));
    levels=concat([[0,0]], [for(i=[0:12]) let(a=90*i/12)
        [edge*(1-cos(a)), tall-edge+edge*sin(a)]]);
    count=len(outline(0));
    rings=len(levels);
    points=[for(level=levels) for(p=outline(level[0])) [p.x,p.y,level[1]]];
    faces=concat([[for(i=[0:count-1]) i]],
        [for(j=[0:rings-2]) for(i=[0:count-1])
           let(a=j*count+i,b=j*count+(i+1)%count) each [[a,a+count,b+count],[a,b+count,b]]],
        [[for(i=[count-1:-1:0]) (rings-1)*count+i]]);
    scale([1,-side,1]) polyhedron(points=points, faces=faces, convexity=8);
}

// Extrude a cut in the YZ plane along the width of the jaw.
module clamp_seam_cut(span, profile) {
    rotate([90, 0, 90])
        linear_extrude(height=span+2, center=true) polygon(profile);
}


difference() {
	union() {
		translate(v = [0, 0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [104, 29, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, -14.5, 16.5]) {
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = -1, span = 104, stop = 15, tall = 16.5);
		}
	}
	union() {
		translate(v = [-37.5, -11.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						linear_extrude(height = 4.3) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -11.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						linear_extrude(height = 4.3) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 4.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 4.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, 4.0, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union() {
						translate(v = [0, -2.875, 0]) {
							cube(size = [7.5, 5.75, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.3197640478403483, 0.0], [1.6598820239201746, 2.875], [-1.6598820239201735, 2.8750000000000004], [-3.3197640478403483, 4.0655384151121435e-16], [-1.6598820239201757, -2.8749999999999996], [1.659882023920172, -2.8750000000000013]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, 4.0, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, 4.0, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [46.0, 4.0, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, -2.875, 0]) {
							cube(size = [7.5, 5.75, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.3197640478403483, 0.0], [1.6598820239201746, 2.875], [-1.6598820239201735, 2.8750000000000004], [-3.3197640478403483, 4.0655384151121435e-16], [-1.6598820239201757, -2.8749999999999996], [1.659882023920172, -2.8750000000000013]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [46.0, 4.0, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [46.0, 4.0, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 3.3]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-45.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [45.0, -7.5, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [0, -5.1218907443321156, 0]) {
							cube(size = [8, 10.243781488664231, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.914249999999999, 0.0], [2.957125, 5.1218907443321156], [-2.9571249999999982, 5.1218907443321156], [-5.914249999999999, 7.242867331857232e-16], [-2.9571250000000022, -5.121890744332115], [2.9571249999999956, -5.121890744332118]]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, -0.3]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, -0.6]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
						translate(v = [-2.875, -5.0, 5.5]) {
							cube(size = [5.75, 10, 0.3]);
						}
						translate(v = [-2.875, -2.875, 5.8]) {
							cube(size = [5.75, 5.75, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0, -11.5, 0]) {
			clamp_seam_cut(profile = [[-4, -1], [0, -1], [0, 18], [-4, 22]], span = 104);
		}
		translate(v = [-37.5, -14.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [0, -14.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [37.5, -14.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [-30.0, 7.5, -1]) {
			cylinder(h = 20, r = 3.25);
		}
		translate(v = [-30.0, 7.5, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [-37.0, 7.5, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [30.0, 7.5, -1]) {
			cylinder(h = 20, r = 3.25);
		}
		translate(v = [30.0, 7.5, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [23.0, 7.5, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [0, -11.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 12.6, r = 7);
			}
		}
		translate(v = [-46.0, -14.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.8);
			}
		}
		translate(v = [46.0, -14.5, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.8);
			}
		}
		translate(v = [-45.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-50.2, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-30.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-35.2, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-15.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-20.2, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [0.0, -7.5, 17.25]) {
			cylinder(h = 16.75, r = 3.25);
		}
		translate(v = [-5.2, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [15.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [9.8, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [30.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [24.8, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [45.0, -7.5, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [39.8, -15.7, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
	}
}

}

module printed_cover() {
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
// Extrude a cut in the YZ plane along the width of the jaw.
module clamp_seam_cut(span, profile) {
    rotate([90, 0, 90])
        linear_extrude(height=span+2, center=true) polygon(profile);
}


difference() {
	union() {
		translate(v = [0, -9.0, -11.5]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 0, size = [104, 29, 21]);
					}
					union();
				}
			}
		}
	}
	union() {
		translate(v = [-46.0, 0, 3]) {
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
		translate(v = [46.0, 0, 3]) {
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
		translate(v = [0, 9.0, 0]) {
			clamp_seam_cut(profile = [[-1, -1], [5, -1], [5, 4], [4, 4]], span = 104);
		}
		translate(v = [-52.5, -9.5, -29]) {
			cube(size = [105, 22, 29]);
		}
		cylinder(h = 3, r = 3.25);
	}
}

}

module printed_wheel() {
$fn = 48;

color("#FEC600") difference() {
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

module printed_cap() {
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

color("#FEC600") difference() {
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
