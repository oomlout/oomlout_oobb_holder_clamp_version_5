// Reconstructed from print revision 3 and its hardware settings.
// Assembly preview only. Print 3dpr.stl or working.3mf.
opening = 74; // [43:0.5:74]
explode = 22; // [0:1:30]
threads = false;
/* [Hidden] */
hardware_only = false;
axis = 9;
screw_z = [0];
wheel_depth = 13;
wheel_standoff = 1.4;
wheel_head = 4.4;
wheel_screw_x = 10.5;
wheel_screw_length = 12;
slot_offset = 4.5;
deck = 18;
lip = 15;
cover = 3;
guide_x = 22.5;
guide_length = 65;
guide_seat = 4.3;
drive_length = 60;
drive_seat = 6.35;
nut_wall = 3;
screw_x = [-32,-10.5,10.5,32];
screw_seat = 7.5;
screw_length = 25;
fixed = 44;
moving = 29;
minimum = 43;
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
    difference(){ cylinder(r=5,h=6); socket(5,3); }
    translate([0,0,6]) {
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
    on_axis(0, seat+drive_seat-6-explode*.45) drive();
    on_axis(0, nut_wall) rotate([0,0,90]) hex_ring(10,5,3.01);
    for (x=screw_x,z=screw_z) translate([0,0,z]) {
        on_axis(x, outer+0.45-explode*2) m3_screw(screw_length);
        on_axis(x, -gap-screw_seat) hex_ring(5.5,2.5,1.51);
    }
}

if (!hardware_only) {
    color("#00B1B7") translate([0,fixed/2,0]) piece(0,0,78,48);
    color("#00B1B7") translate([0,slider_y+1.5,0]) piece(0,-43,78,32);
    color("#121212") translate([0,seat-explode,axis]) rotate([90,0,0]) piece(0,-73,78,21);
}
color("#ADB5BD") hardware();
module piece(x,y,w,h) {
    translate([-x,-y,0]) intersection(){
        plate_history();
        translate([x-w/2,y-h/2,-1]) cube([w,h,80]);
    }
}
module plate_history(){
$fn = 96;
translate([0,0,0]) {


difference() {
	union() {
		hull() {
			translate(v = [-34.5, 19.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [34.5, 19.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [-34.5, -19.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [34.5, -19.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
		}
		translate(v = [0, 14.5, 18]) {
			hull() {
				translate(v = [-34.5, 5.0, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [34.5, 5.0, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [-34.5, -5.0, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [34.5, -5.0, 0]) {
					cylinder(h = 15, r = 2.5);
				}
			}
		}
	}
	union() {
		translate(v = [0, -19.0, 9.0]) {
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
		translate(v = [-22.5, -22.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [0, -22.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [22.5, -22.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [-5.2, -19.0, 0]) {
			cube(size = [10.4, 5.5, 9.0]);
		}
		translate(v = [-30.0, -15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-30.0, 0.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-30.0, 15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-15.0, -15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-15.0, 0.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-15.0, 15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [15.0, -15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [15.0, 0.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [15.0, 15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [30.0, -15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [30.0, 0.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [30.0, 15.0, 0]) {
			cylinder(h = 33, r = 3.25);
		}
		translate(v = [-7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-7.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [7.5, 7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
	}
}

}
translate([0,-43,0]) {


difference() {
	union() {
		hull() {
			translate(v = [-34.5, 10.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [34.5, 10.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [-34.5, -10.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
			translate(v = [34.5, -10.5, 0]) {
				cylinder(h = 18, r = 2.5);
			}
		}
		translate(v = [0, -7.0, 18]) {
			hull() {
				translate(v = [-34.5, 3.5, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [34.5, 3.5, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [-34.5, -3.5, 0]) {
					cylinder(h = 15, r = 2.5);
				}
				translate(v = [34.5, -3.5, 0]) {
					cylinder(h = 15, r = 2.5);
				}
			}
		}
	}
	union() {
		translate(v = [-22.5, -13.0, 9.0]) {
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
		translate(v = [22.5, -13.0, 9.0]) {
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
		translate(v = [-32, 13.0, 9.0]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 7.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-10.5, 13.0, 9.0]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 7.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [10.5, 13.0, 9.0]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 7.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [32, 13.0, 9.0]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						linear_extrude(height = 7.5) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, -0.3]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, -0.6]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
						translate(v = [-1.75, -3.25, 7.5]) {
							cube(size = [3.5, 6.5, 0.3]);
						}
						translate(v = [-1.75, -1.75, 7.8]) {
							cube(size = [3.5, 3.5, 0.3]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-22.5, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 3.25);
			}
		}
		translate(v = [0, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 3.25);
			}
		}
		translate(v = [22.5, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 3.25);
			}
		}
		translate(v = [0, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 6.35, r = 5.35);
			}
		}
		translate(v = [-32, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 1.8);
			}
		}
		translate(v = [-10.5, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 1.8);
			}
		}
		translate(v = [10.5, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 1.8);
			}
		}
		translate(v = [32, -13.0, 9.0]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 26, r = 1.8);
			}
		}
	}
}

}
translate([0,-73,0]) {


difference() {
	union() {
		hull() {
			translate(v = [-34.5, 6.5, 0]) {
				cylinder(h = 3, r = 2.5);
			}
			translate(v = [34.5, 6.5, 0]) {
				cylinder(h = 3, r = 2.5);
			}
			translate(v = [-34.5, -6.5, 0]) {
				cylinder(h = 3, r = 2.5);
			}
			translate(v = [34.5, -6.5, 0]) {
				cylinder(h = 3, r = 2.5);
			}
		}
	}
	union() {
		translate(v = [-32, 0, 3]) {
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
		translate(v = [32, 0, 3]) {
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
		cylinder(h = 3, r = 3.5);
	}
}

}

}
