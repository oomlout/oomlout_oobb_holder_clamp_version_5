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
