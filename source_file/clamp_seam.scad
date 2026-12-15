// Extrude a cut in the YZ plane along the width of the jaw.
module clamp_seam_cut(span, profile) {
    rotate([90, 0, 90])
        linear_extrude(height=span+2, center=true) polygon(profile);
}
