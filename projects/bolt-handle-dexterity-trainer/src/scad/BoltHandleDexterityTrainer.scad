include <../../../bolt-handle/src/scad/BoltHandle.scad>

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
view = is_undef($part) ? "layout" : $part == "handle_inner" || $part == "handle_outer" || $part == "bolt_reference" ? $part : "nut"; // [layout, handle_inner, handle_outer, nut, assembled, section, bolt_reference]
screw_count = 2; // [2:1:4]
sliding_clearance = 0.3;

/* [Trainer Sizes] */
length_increase_percent = 52;
width_increase_percent = 20;
trainer_spacing = 10;
nut_length_size = is_undef($nut_length_size) ? 1 : $nut_length_size; // [1:1:3]
nut_width_size = is_undef($nut_width_size) ? 1 : $nut_width_size; // [1:1:3]

/* [Text] */
bolt_mark_text = str("M", bolt_diameter);
brand_text = "DEXPRO";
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

module dexterity_trainer_nut(bolt_diameter = 12,
                               bolt_pitch = 1.75,
                               handle_coverage = 50,
                               thread_clearance = 0.25,
                               bolt_head_height = 7.5,
                               bolt_head_clearance = 0.4,
                               inner_width = 22,
                               length_size = 1,
                               width_size = 1,
                               length_increase_percent = 50,
                               width_increase_percent = 50,
                               brand_text = "DEXPRO",
                               label_text = undef,
                               text_font = "Liberation Sans:style=Bold",
                               text_size = 4,
                               text_depth = 1,
                               text_halign = "center",
                               text_valign = "center") {
    epsilon = 0.02;
    inner_depth = (inner_width + 9.5) * pow(1 + width_increase_percent / 100, width_size - 2);
    inner_height = (handle_coverage - bolt_head_height - bolt_head_clearance) *
                   pow(1 + length_increase_percent / 100, length_size - 1);
    corner_radius = 2.5;
    size_text = is_undef(label_text) ? str("L", round(inner_height), " W", round(inner_depth)) : label_text;

    difference() {
        rounded_prism_nut(inner_width = inner_width,
                          inner_depth = inner_depth,
                          inner_height = inner_height,
                          corner_radius = corner_radius,
                          bolt_diameter = bolt_diameter,
                          bolt_pitch = bolt_pitch,
                          thread_clearance = thread_clearance,
                          epsilon = epsilon);
        translate([0, inner_depth / 2 + epsilon, inner_height / 2])
            rotate([90, 0, 0])
                rotate([0, 0, 90])
                    mirror([1, 0, 0])
                        linear_extrude(height = text_depth + epsilon)
                            text(size_text, size = text_size, font = text_font,
                                 halign = text_halign, valign = text_valign);
        translate([0, -inner_depth / 2 - epsilon, inner_height / 2])
            rotate([-90, 0, 0])
                rotate([0, 0, 90])
                    mirror([1, 0, 0])
                        linear_extrude(height = text_depth + epsilon)
                            text(brand_text, size = text_size, font = text_font,
                                 halign = text_halign, valign = text_valign);
    }
}

bolt_head_width = bolt_head_across_flats / cos(30);
handle_print_pitch = max(inner_width, inner_width + 11.5, bolt_head_width) + 10;

if (view == "bolt_reference")
    translate([0, 0, bolt_head_height])
        bolt_handle_bolt(bolt_diameter, bolt_pitch, bolt_length,
                         bolt_head_across_flats, bolt_head_height);
else if (view == "layout")
    %translate([handle_print_pitch - inner_width / 2 + bolt_head_width / 2, 0, bolt_head_height])
        bolt_handle_bolt(bolt_diameter, bolt_pitch, bolt_length,
                         bolt_head_across_flats, bolt_head_height);
else if (view == "assembled" || view == "section")
    %translate([0, 0, handle_coverage - bolt_head_height - bolt_head_clearance])
        rotate([180, 0, 0])
            bolt_handle_bolt(bolt_diameter, bolt_pitch, bolt_length,
                             bolt_head_across_flats, bolt_head_height);

if (view != "nut" && view != "bolt_reference")
    translate([0, 0, view == "handle_outer" ? handle_coverage + 3 : 0])
        rotate([view == "handle_outer" ? 180 : 0, 0, 0])
bolt_handle(view == "layout" ? "print" :
            view == "handle_inner" ? "bottom" :
            view == "handle_outer" ? "top" : view,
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
            bolt_length = bolt_length,
            include_bolt_reference = false);

row_widths = [for (width_size = [1:3])
    (inner_width + 9.5) * pow(1 + width_increase_percent / 100, width_size - 2)];
row_positions = [0,
                 (row_widths[0] + row_widths[1]) / 2 + trainer_spacing,
                 (row_widths[0] + 2 * row_widths[1] + row_widths[2]) / 2 + 2 * trainer_spacing];

for (length_size = [1:3], width_size = [1:3]) {
    if (view == "layout" || view == "assembled" || view == "section" ||
        (view == "nut" && length_size == nut_length_size && width_size == nut_width_size))
    translate(view == "nut" ? [0, 0, 0] :
              [-handle_print_pitch - inner_width - 25 -
               (length_size - 1) * (inner_width + trainer_spacing), row_positions[width_size - 1], 0])
        dexterity_trainer_nut(bolt_diameter = bolt_diameter,
                              bolt_pitch = bolt_pitch,
                              handle_coverage = handle_coverage,
                              thread_clearance = thread_clearance,
                              bolt_head_height = bolt_head_height,
                              bolt_head_clearance = bolt_head_clearance,
                              inner_width = inner_width,
                              length_size = length_size,
                              width_size = width_size,
                              length_increase_percent = length_increase_percent,
                              width_increase_percent = width_increase_percent,
                              brand_text = brand_text,
                              text_font = text_font,
                              text_size = brand_text_size,
                              text_depth = brand_text_depth,
                              text_halign = text_halign,
                              text_valign = text_valign,
                              $fn = 48);
}