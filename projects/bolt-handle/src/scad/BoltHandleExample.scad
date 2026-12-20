include <BoltHandle.scad>

/* [Bolt] */
bolt_diameter = 12;
bolt_pitch = 1.75;
bolt_length = 150;
handle_coverage = 50;
thread_clearance = 0.25;
bolt_head_across_flats = 18;
bolt_head_height = 7.5;
bolt_head_clearance = 0.4;
inner_width = 22;

/* [Handle] */
// Print the two parts separately, or inspect them together.
view = is_undef($part) ? "print" : $part == "bolt_reference" ? "bolt" : $part == "handle_inner" ? "bottom" : "top"; // [print, assembled, section, bottom, top, inner, bolt]
screw_count = 2; // [2:1:4]
sliding_clearance = 0.3;
include_screw_holes = true;
include_bolt_reference = true;

/* [Text] */
bolt_mark_text = str("M", bolt_diameter);
brand_text = "TOLBERT";
text_font = "Liberation Sans:style=Bold";
bolt_mark_size = 8;
brand_text_size = 4;
bolt_mark_depth = 1;
brand_text_depth = 1;
bolt_mark_rotation = [90, 0, 0];
bolt_mark_spin = [0, 0, 90];
brand_text_rotation = [-90, 0, 0];
brand_text_spin = [0, 0, 90];
bolt_mark_mirror = true;
brand_text_mirror = true;
text_halign = "center"; // [left, center, right]
text_valign = "center"; // [baseline, bottom, center, top]

/* [Fasteners] */
// M5 ISO 7380 button head, 30 mm under-head length, and standard hex nut.
screw_diameter = 5;
screw_length = 30;
screw_head_diameter = 9.5;
screw_head_height = 2.5;
nut_across_flats = 8;
nut_height = 4;
fastener_clearance = 0.3;

/* [Hidden] */
screw_offset = 10.5;
outer_width = inner_width + 11.5;

if (include_bolt_reference && (view == "assembled" || view == "section"))
    %translate([0, 0, handle_coverage - bolt_head_height - bolt_head_clearance])
        rotate([180, 0, 0])
            bolt_handle_bolt(bolt_diameter = bolt_diameter,
                             bolt_pitch = bolt_pitch,
                             bolt_length = bolt_length,
                             bolt_head_across_flats = bolt_head_across_flats,
                             bolt_head_height = bolt_head_height);

bolt_handle(view,
            bolt_diameter,
            bolt_pitch,
            handle_coverage,
            thread_clearance,
            bolt_head_across_flats,
            bolt_head_height,
            bolt_head_clearance,
            inner_width,
            screw_count,
            sliding_clearance,
            screw_diameter,
            screw_head_diameter,
            nut_across_flats,
            fastener_clearance,
            screw_offset,
            bolt_mark_text,
            brand_text,
            text_font,
            bolt_mark_size,
            brand_text_size,
            bolt_mark_depth,
            brand_text_depth,
            bolt_mark_rotation,
            bolt_mark_spin,
            brand_text_rotation,
            brand_text_spin,
            bolt_mark_mirror,
            brand_text_mirror,
            text_halign,
            text_valign,
            include_screw_holes,
            bolt_length,
            include_bolt_reference);
