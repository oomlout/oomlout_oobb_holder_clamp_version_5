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
