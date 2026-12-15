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
        arc(inner+r, lip+reach-r, r-d, 90, 90),
        arc(inner-inside, lip+inside, inside+d, 0, -90, reach==inside+r ? 1 : 0),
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
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [74, 44, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, -44.5, 0]) {
			rotate(a = [0, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 1.5, size = [74, 29, 18]);
					}
					union();
				}
			}
		}
		translate(v = [0, -85.0, -11.5]) {
			rotate(a = [-90, 0, 0]) {
				difference() {
					union() {
						oobb_rounded_rectangle_edges(radius = 7, radius_bottom = 1.5, radius_top = 0, size = [74, 29, 18]);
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
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = 1, span = 74, stop = 15, tall = 16.5);
		}
		translate(v = [0, -59.0, 16.5]) {
			clamp_lip(edge = 1.5, inside = 7, lip = 15, r = 7, reach = 14, side = -1, span = 74, stop = 15, tall = 16.5);
		}
		translate(v = [-20.0, -109.0, 0.0]) {
			cylinder(h = 13, r = 16);
		}
	}
	union() {
		translate(v = [0, -19.0, 9]) {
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
		translate(v = [-22.5, -56.0, 9]) {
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
		translate(v = [22.5, -56.0, 9]) {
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
		translate(v = [-31, -40.5, 9]) {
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
						translate(v = [0, -2.9981799479017264, 0]) {
							cube(size = [7, 5.996359895803453, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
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
		translate(v = [31, -40.5, 9]) {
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
						translate(v = [0, -2.9981799479017264, 0]) {
							cube(size = [7, 5.996359895803453, 3]);
						}
						linear_extrude(height = 3) {
							polygon(points = [[3.4619999999999997, 0.0], [1.7310000000000003, 2.9981799479017264], [-1.7309999999999992, 2.9981799479017264], [-3.4619999999999997, 4.2397272186481365e-16], [-1.7310000000000014, -2.998179947901726], [1.7309999999999977, -2.9981799479017277]]);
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
		translate(v = [-30.0, -52.0, 22.5]) {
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
		translate(v = [-15.0, -52.0, 22.5]) {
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
		translate(v = [0.0, -52.0, 22.5]) {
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
		translate(v = [15.0, -52.0, 22.5]) {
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
		translate(v = [30.0, -52.0, 22.5]) {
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
		translate(v = [-31, -76.0, 3]) {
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
		translate(v = [31, -76.0, 3]) {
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
		translate(v = [-20.0, -109.0, 8.6]) {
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
		translate(v = [-30.5, -109.0, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [-9.5, -109.0, 0]) {
			rotate(a = [0, 0, 90]) {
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
		translate(v = [9.5, -109.0, 3]) {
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
		translate(v = [30.5, -109.0, 3]) {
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
		translate(v = [-22.5, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [0, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [22.5, -22.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 44, r = 3.25);
			}
		}
		translate(v = [-5.2, -19.0, 0]) {
			cube(size = [10.4, 5.5, 9]);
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
		translate(v = [-30.0, -7.5, 0]) {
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
		translate(v = [-15.0, -7.5, 0]) {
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
		translate(v = [0.0, -7.5, 0]) {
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
		translate(v = [15.0, -7.5, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [22.5, -15.0, 0]) {
			cylinder(h = 18, r = 1.8);
		}
		translate(v = [-38.5, -60.0, -1]) {
			cube(size = [77, 4, 19]);
		}
		translate(v = [-22.5, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [0, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [22.5, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 29, r = 3.25);
			}
		}
		translate(v = [0, -56.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 11.2, r = 6.25);
			}
		}
		translate(v = [-31, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.8);
			}
		}
		translate(v = [-38.2, -43.55, 5.95]) {
			cube(size = [7.4, 3.1, 6.1]);
		}
		translate(v = [31, -59.0, 9]) {
			rotate(a = [-90, 0, 0]) {
				cylinder(h = 21.5, r = 1.8);
			}
		}
		translate(v = [30.8, -43.55, 5.95]) {
			cube(size = [7.4, 3.1, 6.1]);
		}
		translate(v = [-30.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-35.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-15.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-20.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [0.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [-5.2, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [15.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [9.8, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [30.0, -52.0, 16.5]) {
			cylinder(h = 17.5, r = 3.25);
		}
		translate(v = [24.8, -60.2, 22.45]) {
			cube(size = [10.4, 8.4, 5.6]);
		}
		translate(v = [-37.5, -85.5, -29]) {
			cube(size = [75, 19, 29]);
		}
		translate(v = [0, -76.0, 0]) {
			cylinder(h = 3, r = 3.25);
		}
		translate(v = [-4.049322660269953, -107.74465446835448, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-4.442081273637175, -105.26487417830552, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-5.217927479819412, -102.87706508215857, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-6.357757370334523, -100.64002296454481, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-7.833504550399505, -98.60883122671706, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-9.60883122671706, -96.83350455039951, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-11.640022964544817, -95.35775737033453, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-13.877065082158563, -94.21792747981941, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-16.26487417830551, -93.44208127363717, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-18.74465446835448, -93.04932266026995, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-21.255345531645517, -93.04932266026995, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-23.735125821694485, -93.44208127363717, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-26.122934917841434, -94.21792747981941, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-28.35997703545518, -95.35775737033453, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-30.391168773282935, -96.83350455039951, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-32.1664954496005, -98.60883122671706, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-33.642242629665475, -100.64002296454481, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-34.78207252018059, -102.87706508215857, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-35.55791872636283, -105.26487417830552, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-35.95067733973005, -107.74465446835448, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-35.95067733973005, -110.2553455316455, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-35.55791872636283, -112.73512582169448, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-34.78207252018059, -115.12293491784143, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-33.642242629665475, -117.35997703545519, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-32.166495449600504, -119.39116877328293, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-30.391168773282946, -121.16649544960049, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-28.359977035455177, -122.64224262966547, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-26.122934917841434, -123.78207252018059, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-23.735125821694496, -124.55791872636283, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-21.255345531645528, -124.95067733973005, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-18.744654468354476, -124.95067733973005, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-16.264874178305508, -124.55791872636283, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-13.877065082158573, -123.78207252018059, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-11.640022964544826, -122.64224262966547, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-9.608831226717058, -121.16649544960049, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-7.833504550399503, -119.39116877328294, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-6.3577573703345305, -117.35997703545519, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-5.217927479819416, -115.12293491784145, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-4.442081273637173, -112.73512582169448, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-4.049322660269953, -110.25534553164552, 0]) {
			cylinder(h = 13, r = 0.9);
		}
		translate(v = [-20.0, -109.0, 0]) {
			cylinder(h = 13, r = 3.25);
		}
		translate(v = [-30.5, -109.0, 0]) {
			cylinder(h = 13, r = 1.8);
		}
		translate(v = [-9.5, -109.0, 0]) {
			cylinder(h = 13, r = 1.8);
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
