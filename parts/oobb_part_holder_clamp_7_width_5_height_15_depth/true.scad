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
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [104, 44, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, -44.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [104, 29, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, -85.0, -11.5]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 0, size = [104, 29, 21]);
					}
					union();
				}
			}
		}
		translate(v = [20.0, -109.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 16, radius_bottom = 0, radius_top = 1.5, size = [32, 32, 3]);
					}
					union();
				}
			}
		}
		translate(v = [0, 22.0, 16.5]) {
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = 1, span = 104, stop = 15, tall = 16.5);
		}
		translate(v = [0, -59.0, 16.5]) {
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = -1, span = 104, stop = 15, tall = 16.5);
		}
		translate(v = [-20.0, -109.0, 0.0]) {
			cylinder(h = 10, r = 16);
		}
		translate(v = [-20.0, -109.0, 10.0]) {
			cylinder(h = 2.2, r = 7.0);
		}
		translate(v = [-20.0, -109.0, 12.2]) {
			cylinder(h = 0.8, r = 6.0);
		}
	}
	union() {
		translate(v = [0, -19.0, 9]) {
			rotate(a = [0, 90, 90]) {
				difference() {
					union() {
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -56.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 4.3) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [37.5, -56.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 4.3) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, -40.5, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-46.0, -40.5, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union() {
						translate(v = [0, -2.75, 0]) {
							cube(size = [7.5, 5.5, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.1754264805429417, 0.0], [1.5877132402714713, 2.75], [-1.5877132402714702, 2.7500000000000004], [-3.1754264805429417, 3.888775875324659e-16], [-1.5877132402714722, -2.7499999999999996], [1.5877132402714687, -2.7500000000000013]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, -40.5, 9]) {
			rotate(a = [90, 180, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [46.0, -40.5, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [46.0, -40.5, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, -2.75, 0]) {
							cube(size = [7.5, 5.5, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.1754264805429417, 0.0], [1.5877132402714713, 2.75], [-1.5877132402714702, 2.7500000000000004], [-3.1754264805429417, 3.888775875324659e-16], [-1.5877132402714722, -2.7499999999999996], [1.5877132402714687, -2.7500000000000013]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [46.0, -40.5, 9]) {
			rotate(a = [90, 0, 0]) {
				difference() {
					union();
					union();
				}
			}
		}
		translate(v = [-45.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-15.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [0.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [15.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [45.0, -52.0, 22.5]) {
			rotate(a = [0, 0, -90]) {
				difference() {
					union() {
						translate(v = [0, -4.996966579836211, 0]) {
							cube(size = [8, 9.993933159672421, 5.5]);
						}
						linear_extrude(height = 5.5) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-46.0, -76.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [46.0, -76.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-20.0, -109.0, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						linear_extrude(height = 4.4) {
							polygon(points = [[5.77, 0.0], [2.8850000000000002, 4.996966579836211], [-2.8849999999999985, 4.996966579836211], [-5.77, 7.066212031080227e-16], [-2.8850000000000025, -4.99696657983621], [2.884999999999996, -4.996966579836213]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-30.5, -109.0, 5.5]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union() {
						linear_extrude(height = 4.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [-9.5, -109.0, 5.5]) {
			rotate(a = [0, 0, 90]) {
				difference() {
					union() {
						linear_extrude(height = 4.5) {
							polygon(points = [[3.1734999999999998, 0.0], [1.5867500000000003, 2.7483316189099156], [-1.5867499999999992, 2.748331618909916], [-3.1734999999999998, 3.886416617094125e-16], [-1.5867500000000012, -2.748331618909915], [1.5867499999999977, -2.748331618909917]]);
						}
					}
					union();
				}
			}
		}
		translate(v = [9.5, -109.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [30.5, -109.0, 3]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.8);
						}
						translate(v = [0, 0, -1.7]) {
							cylinder(h = 1.7, r1 = 1.5, r2 = 2.9);
						}
						translate(v = [0, 0, -3.0]) {
							cylinder(h = 3, r = 1.5);
						}
					}
					union();
				}
			}
		}
		translate(v = [-37.5, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.0);
			}
		}
		translate(v = [0, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.0);
			}
		}
		translate(v = [37.5, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.0);
			}
		}
		translate(v = [-30.0, -15.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [-37.0, -23.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [30.0, -15.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [23.0, -23.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [-5.2, -19.0, 0]) {
			cube(size = [10.4, 5.5, 9]);
		}
		translate(v = [-45.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-45.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-45.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-30.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-30.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-30.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-15.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-15.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-15.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [0.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [0, 0, -100]) {
			cylinder(h = 200, r = 3.0);
		}
		translate(v = [0.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [15.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [15.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [15.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [30.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [30.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [30.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [45.0, -15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [45.0, 0.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [45.0, 15.0, 0]) {
			translate(v = [0, 0, -100]) {
				cylinder(h = 200, r = 3.0);
			}
		}
		translate(v = [-45.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-37.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-37.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-37.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-30.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-22.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-22.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-22.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-15.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-7.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [-7.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [0.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [7.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [7.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [7.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [15.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [22.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [22.5, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [22.5, 0.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [30.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [37.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.5);
		}
		translate(v = [0, -56.0, 0]) {
			clamp_seam_cut(profile = [[-4, -1], [0, -1], [0, 18], [-4, 22]], span = 104);
		}
		translate(v = [-37.5, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.0);
			}
		}
		translate(v = [0, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.0);
			}
		}
		translate(v = [37.5, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.0);
			}
		}
		translate(v = [-30.0, -37.0, -1]) {
			cylinder(h = 20, r = 3.0);
		}
		translate(v = [-30.0, -37.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [-37.0, -37.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [30.0, -37.0, -1]) {
			cylinder(h = 20, r = 3.0);
		}
		translate(v = [30.0, -37.0, 12.8]) {
			cylinder(h = 6.2, r = 7);
		}
		translate(v = [23.0, -37.0, 12.8]) {
			cube(size = [14, 8, 6.2]);
		}
		translate(v = [0, -56.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 12.6, r = 7);
			}
		}
		translate(v = [-46.0, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.5);
			}
		}
		translate(v = [46.0, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.5);
			}
		}
		translate(v = [-45.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [-50.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-30.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [-35.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-15.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [-20.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [0.0, -52.0, 17.25]) {
			cylinder(h = 16.75, r = 3.0);
		}
		translate(v = [-5.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [15.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [9.8, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [30.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [24.8, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [45.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.0);
		}
		translate(v = [39.8, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [0, -67.0, 0]) {
			clamp_seam_cut(profile = [[-1, -1], [5, -1], [5, 4], [4, 4]], span = 104);
		}
		translate(v = [-52.5, -85.5, -29]) {
			cube(size = [105, 22, 29]);
		}
		translate(v = [0, -76.0, 0]) {
			cylinder(h = 3, r = 3.0);
		}
		translate(v = [-4.049322660269953, -107.74465446835448, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-4.442081273637175, -105.26487417830552, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-5.217927479819412, -102.87706508215857, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-6.357757370334523, -100.64002296454481, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-7.833504550399505, -98.60883122671706, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-9.60883122671706, -96.83350455039951, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-11.640022964544817, -95.35775737033453, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-13.877065082158563, -94.21792747981941, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-16.26487417830551, -93.44208127363717, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-18.74465446835448, -93.04932266026995, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-21.255345531645517, -93.04932266026995, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-23.735125821694485, -93.44208127363717, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-26.122934917841434, -94.21792747981941, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-28.35997703545518, -95.35775737033453, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-30.391168773282935, -96.83350455039951, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-32.1664954496005, -98.60883122671706, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-33.642242629665475, -100.64002296454481, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-34.78207252018059, -102.87706508215857, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-35.55791872636283, -105.26487417830552, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-35.95067733973005, -107.74465446835448, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-35.95067733973005, -110.2553455316455, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-35.55791872636283, -112.73512582169448, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-34.78207252018059, -115.12293491784143, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-33.642242629665475, -117.35997703545519, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-32.166495449600504, -119.39116877328293, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-30.391168773282946, -121.16649544960049, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-28.359977035455177, -122.64224262966547, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-26.122934917841434, -123.78207252018059, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-23.735125821694496, -124.55791872636283, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-21.255345531645528, -124.95067733973005, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-18.744654468354476, -124.95067733973005, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-16.264874178305508, -124.55791872636283, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-13.877065082158573, -123.78207252018059, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-11.640022964544826, -122.64224262966547, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-9.608831226717058, -121.16649544960049, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-7.833504550399503, -119.39116877328294, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-6.3577573703345305, -117.35997703545519, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-5.217927479819416, -115.12293491784145, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-4.442081273637173, -112.73512582169448, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-4.049322660269953, -110.25534553164552, 0]) {
			cylinder(h = 10, r = 0.9);
		}
		translate(v = [-20.0, -109.0, 0]) {
			cylinder(h = 13, r = 3.0);
		}
		translate(v = [-30.5, -109.0, 0]) {
			cylinder(h = 10, r = 1.5);
		}
		translate(v = [-9.5, -109.0, 0]) {
			cylinder(h = 10, r = 1.5);
		}
		translate(v = [35.95067733973005, -107.74465446835448, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [35.55791872636283, -105.26487417830552, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [34.78207252018059, -102.87706508215857, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [33.642242629665475, -100.64002296454481, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [32.1664954496005, -98.60883122671706, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [30.391168773282942, -96.83350455039951, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [28.35997703545518, -95.35775737033453, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [26.122934917841437, -94.21792747981941, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [23.73512582169449, -93.44208127363717, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [21.25534553164552, -93.04932266026995, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [18.744654468354483, -93.04932266026995, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [16.264874178305515, -93.44208127363717, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [13.877065082158564, -94.21792747981941, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [11.64002296454482, -95.35775737033453, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [9.608831226717063, -96.83350455039951, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [7.833504550399505, -98.60883122671706, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [6.357757370334525, -100.64002296454481, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [5.217927479819412, -102.87706508215857, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [4.442081273637175, -105.26487417830552, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [4.049322660269953, -107.74465446835448, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [4.049322660269951, -110.2553455316455, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [4.442081273637173, -112.73512582169448, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [5.21792747981941, -115.12293491784143, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [6.357757370334527, -117.35997703545519, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [7.833504550399498, -119.39116877328293, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [9.608831226717054, -121.16649544960049, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [11.640022964544823, -122.64224262966547, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [13.877065082158568, -123.78207252018059, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [16.264874178305504, -124.55791872636283, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [18.744654468354472, -124.95067733973005, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [21.255345531645524, -124.95067733973005, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [23.735125821694492, -124.55791872636283, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [26.122934917841427, -123.78207252018059, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [28.359977035455174, -122.64224262966547, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [30.391168773282942, -121.16649544960049, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [32.1664954496005, -119.39116877328294, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [33.64224262966547, -117.35997703545519, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [34.782072520180584, -115.12293491784145, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [35.55791872636283, -112.73512582169448, 0]) {
			cylinder(h = 3, r = 0.9);
		}
		translate(v = [35.95067733973005, -110.25534553164552, 0]) {
			cylinder(h = 3, r = 0.9);
		}
	}
}
