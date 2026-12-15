// Apple iPhone 6 | millimetres | +X towards the top, +Z towards the screen.
// Dimensional handset reference from the OOMP phone catalogue.
$fn = 64;
body_length = 138.14;
body_width = 66.97;
body_thickness = 6.9;
corner_radius = 10.0;
edge_radius = 3.0;

module handset_body() {
    // Sweep the edge fillet around each plan corner, then join the four corners.
    hull()
        for (x = [-1, 1], y = [-1, 1], z = [edge_radius, body_thickness - edge_radius])
            translate([x * (body_length/2 - corner_radius),
                       y * (body_width/2 - corner_radius), z])
                rotate_extrude()
                    translate([corner_radius - edge_radius, 0]) circle(r=edge_radius);
}

handset_body();

// The camera feature represents the combined camera/flash envelope from the holder profile.
include_camera_envelope = true;
include_side_buttons = true;
module camera_envelope(length, width, bump) {
    radius = min(length, width)/4;
    hull()
        for (x = [-1, 1], y = [-1, 1])
            translate([x*(length/2-radius), y*(width/2-radius), -bump])
                cylinder(h=bump+edge_radius, r=radius);
}
if (include_camera_envelope)
    translate([body_length/2 - 6.88,
               -1*(body_width/2 - 17.9675), 0])
        camera_envelope(9.71, 19.025, 0.77);

module side_button(side, from_top, length, height, protrusion) {
    embed = edge_radius;
    translate([body_length/2 - from_top, side*(body_width/2 + (protrusion-embed)/2), 3.45])
        cube([length, protrusion+embed, height], center=true);
}
if (include_side_buttons) {

    side_button(1, 34.49, 10.2, 2.8, 0.3); // volume_up

    side_button(1, 47.1, 10.2, 2.8, 0.3); // volume_down

    side_button(-1, 34.49, 10.2, 2.8, 0.3); // power

}
