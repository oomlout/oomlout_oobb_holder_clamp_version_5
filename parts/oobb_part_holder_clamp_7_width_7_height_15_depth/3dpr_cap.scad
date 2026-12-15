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
