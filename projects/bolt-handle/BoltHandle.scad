// BoltHandle library
// Reusable geometry: use <BoltHandle.scad> from another OpenSCAD model.

module rounded_profile(width, depth, radius) {
    offset(r = radius)
        square([width - 2 * radius, depth - 2 * radius], center = true);
}

module rounded_prism(width, depth, height, radius) {
    linear_extrude(height = height)
        rounded_profile(width, depth, radius);
}

module rounded_prism_nut(inner_width,
                         inner_depth,
                         inner_height,
                         corner_radius,
                         bolt_diameter,
                         bolt_pitch,
                         thread_clearance,
                         epsilon) {
    minor_diameter = bolt_diameter - 1.08253 * bolt_pitch + thread_clearance;

    difference() {
        rounded_prism(inner_width, inner_depth, inner_height, corner_radius);
        intersection() {
            translate([0, 0, -epsilon])
                cylinder(d = bolt_diameter + thread_clearance + 2,
                         h = inner_height + 2 * epsilon);
            union() {
                translate([0, 0, -epsilon])
                    cylinder(d = minor_diameter, h = inner_height + 2 * epsilon);
                bolt_handle_thread_ridge(bolt_diameter, bolt_pitch, inner_height, thread_clearance);
                translate([0, 0, -epsilon])
                    cylinder(d1 = bolt_diameter + thread_clearance + 1,
                             d2 = minor_diameter, h = bolt_pitch);
            }
        }
    }
}

module bolt_handle_thread_ridge(diameter, pitch, length, clearance) {
    segments_per_turn = 32;
    turns = ceil(length / pitch) + 2;
    steps = turns * segments_per_turn;
    major_radius = (diameter + clearance) / 2;
    minor_radius = (diameter - 1.08253 * pitch + clearance) / 2;
    root_radius = minor_radius - 0.15;
    root_half_width = (major_radius - root_radius) / sqrt(3) + pitch / 16;
    crest_half_width = pitch / 16;

    points = [for (step = [0:steps], point = [0:3])
        let(angle = step * 360 / segments_per_turn,
            height = -pitch + step * pitch / segments_per_turn,
            radius = point == 0 || point == 3 ? root_radius : major_radius,
            axial_offset = point == 0 ? -root_half_width :
                           point == 1 ? -crest_half_width :
                           point == 2 ? crest_half_width : root_half_width)
        [radius * cos(angle), radius * sin(angle), height + axial_offset]];

    faces = concat(
        [[3, 2, 1, 0]],
        [for (step = [0:steps - 1], side = [0:3], triangle = [0:1])
            let(a = step * 4 + side,
                b = step * 4 + (side + 1) % 4,
                c = (step + 1) * 4 + (side + 1) % 4,
                d = (step + 1) * 4 + side)
            triangle == 0 ? [a, b, c] : [a, c, d]],
        [[steps * 4, steps * 4 + 1, steps * 4 + 2, steps * 4 + 3]]
    );

    polyhedron(points = points, faces = faces, convexity = 10);
}

module bolt_handle_bolt(bolt_diameter = 12,
                        bolt_pitch = 1.75,
                        bolt_length = 150,
                        bolt_head_across_flats = 18,
                        bolt_head_height = 7.5) {
    minor_diameter = bolt_diameter - 1.08253 * bolt_pitch;

    color("gray")
        union() {
            translate([0, 0, -bolt_head_height])
                cylinder(d = bolt_head_across_flats / cos(30),
                         h = bolt_head_height, $fn = 6);
            intersection() {
                cylinder(d = bolt_diameter + 0.1, h = bolt_length, $fn = 48);
                union() {
                    cylinder(d = minor_diameter, h = bolt_length, $fn = 48);
                    bolt_handle_thread_ridge(bolt_diameter,
                                             bolt_pitch,
                                             bolt_length,
                                             0);
                }
            }
        }
}

module bolt_handle_screw_holes(screw_count,
                               outer_width,
                               inner_height,
                               screw_offset,
                               screw_diameter,
                               screw_head_diameter,
                               head_recess_depth,
                               nut_across_flats,
                               fastener_clearance,
                               nut_recess_depth) {
    epsilon = 0.02;

    for (index = [0:screw_count - 1]) {
        height = inner_height * (index + 1) / (screw_count + 1);
        offset_y = index % 2 == 0 ? screw_offset : -screw_offset;

        translate([-outer_width / 2 - epsilon, offset_y, height])
            rotate([0, 90, 0]) {
                cylinder(d = screw_diameter + fastener_clearance,
                         h = outer_width + 2 * epsilon);
                cylinder(d = screw_head_diameter + fastener_clearance,
                         h = head_recess_depth + epsilon);
            }

        translate([outer_width / 2 + epsilon, offset_y, height])
            rotate([0, -90, 0])
                cylinder(d = (nut_across_flats + fastener_clearance) / cos(30),
                         h = nut_recess_depth + epsilon, $fn = 6);
    }
}

module bolt_handle_inner(bolt_diameter = 12,
                          bolt_pitch = 1.75,
                          handle_coverage = 50,
                          thread_clearance = 0.25,
                          bolt_head_height = 7.5,
                          bolt_head_clearance = 0.4,
                          inner_width = 22,
                          screw_count = 2,
                          sliding_clearance = 0.3,
                          screw_diameter = 5,
                          screw_head_diameter = 9.5,
                          nut_across_flats = 8,
                          fastener_clearance = 0.3,
                          screw_offset = 10.5,
                          include_screw_holes = true) {
    epsilon = 0.02;
    screw_head_height = 2.5;
    nut_height = 4;
    outer_width = inner_width + 11.5;
    inner_depth = inner_width + 9.5;
    corner_radius = 2.5;
    bolt_head_recess_depth = bolt_head_height + bolt_head_clearance;
    inner_height = handle_coverage - bolt_head_recess_depth;
    head_recess_depth = screw_head_height + 0.7;
    nut_recess_depth = nut_height + 0.5;

    difference() {
        rounded_prism_nut(inner_width,
                          inner_depth,
                          inner_height,
                          corner_radius,
                          bolt_diameter,
                          bolt_pitch,
                          thread_clearance,
                          epsilon);
        if (include_screw_holes)
            bolt_handle_screw_holes(screw_count, outer_width, inner_height, screw_offset,
                                    screw_diameter, screw_head_diameter,
                                    head_recess_depth, nut_across_flats,
                                    fastener_clearance, nut_recess_depth);
    }
}

module bolt_handle_outer(bolt_diameter = 12,
                       bolt_pitch = 1.75,
                       handle_coverage = 50,
                       thread_clearance = 0.25,
                       bolt_head_across_flats = 18,
                       bolt_head_height = 7.5,
                       bolt_head_clearance = 0.4,
                       inner_width = 22,
                       screw_count = 2,
                       sliding_clearance = 0.3,
                       screw_diameter = 5,
                       screw_head_diameter = 9.5,
                       nut_across_flats = 8,
                       fastener_clearance = 0.3,
                       screw_offset = 10.5,
                       bolt_mark_text = "M12",
                       brand_text = "TOLBERT",
                       text_font = "Liberation Sans:style=Bold",
                       bolt_mark_size = 8,
                       brand_text_size = 4,
                       bolt_mark_depth = 1,
                       brand_text_depth = 1,
                       bolt_mark_rotation = [90, 0, 0],
                       bolt_mark_spin = [0, 0, 90],
                       brand_text_rotation = [-90, 0, 0],
                       brand_text_spin = [0, 0, 90],
                       bolt_mark_mirror = true,
                       brand_text_mirror = true,
                       text_halign = "center",
                       text_valign = "center") {
    epsilon = 0.02;
    screw_head_height = 2.5;
    nut_height = 4;
    cap_thickness = 3;
    inner_depth = inner_width + 9.5;
    outer_width = inner_width + 11.5;
    outer_depth = inner_depth + 6.5;
    corner_radius = 2.5;
    bolt_head_recess_depth = bolt_head_height + bolt_head_clearance;
    inner_height = handle_coverage - bolt_head_recess_depth;
    outer_height = handle_coverage + cap_thickness;
    head_recess_depth = screw_head_height + 0.7;
    nut_recess_depth = nut_height + 0.5;

    difference() {
        rounded_prism(outer_width, outer_depth, outer_height, corner_radius);
        translate([0, 0, -epsilon])
            rounded_prism(inner_width + 2 * sliding_clearance,
                          inner_depth + 2 * sliding_clearance,
                          inner_height + epsilon,
                          corner_radius + sliding_clearance);
        translate([0, 0, inner_height - epsilon])
            cylinder(d = (bolt_head_across_flats + bolt_head_clearance) / cos(30),
                     h = bolt_head_recess_depth + 2 * epsilon, $fn = 6);
        bolt_handle_screw_holes(screw_count, outer_width, inner_height, screw_offset,
                                screw_diameter, screw_head_diameter,
                                head_recess_depth, nut_across_flats,
                                fastener_clearance, nut_recess_depth);
        translate([0, outer_depth / 2 + epsilon, outer_height / 2])
            rotate(bolt_mark_rotation)
                rotate(bolt_mark_spin)
                    if (bolt_mark_mirror) mirror([1, 0, 0])
                        linear_extrude(height = bolt_mark_depth)
                            text(bolt_mark_text, size = bolt_mark_size,
                                 font = text_font,
                                 halign = text_halign, valign = text_valign);
                    else
                        linear_extrude(height = bolt_mark_depth)
                            text(bolt_mark_text, size = bolt_mark_size,
                                 font = text_font,
                                 halign = text_halign, valign = text_valign);
        translate([0, -outer_depth / 2 - epsilon, outer_height / 2])
            rotate(brand_text_rotation)
                rotate(brand_text_spin)
                    if (brand_text_mirror) mirror([1, 0, 0])
                        linear_extrude(height = brand_text_depth)
                            text(brand_text, size = brand_text_size,
                                 font = text_font,
                                 halign = text_halign, valign = text_valign);
                    else
                        linear_extrude(height = brand_text_depth)
                            text(brand_text, size = brand_text_size,
                                 font = text_font,
                                 halign = text_halign, valign = text_valign);
    }
}

module bolt_handle_assembly(bolt_diameter = 12,
                            bolt_pitch = 1.75,
                            handle_coverage = 50,
                            thread_clearance = 0.25,
                            bolt_head_across_flats = 18,
                            bolt_head_height = 7.5,
                            bolt_head_clearance = 0.4,
                            inner_width = 22,
                            screw_count = 2,
                            sliding_clearance = 0.3,
                            screw_diameter = 5,
                            screw_head_diameter = 9.5,
                            nut_across_flats = 8,
                            fastener_clearance = 0.3,
                            screw_offset = 10.5,
                            assembly_lift = 15,
                            bolt_mark_text = "M12",
                            brand_text = "TOLBERT",
                            text_font = "Liberation Sans:style=Bold",
                            bolt_mark_size = 8,
                            brand_text_size = 4,
                            bolt_mark_depth = 1,
                            brand_text_depth = 1,
                            bolt_mark_rotation = [90, 0, 0],
                            bolt_mark_spin = [0, 0, 90],
                            brand_text_rotation = [-90, 0, 0],
                            brand_text_spin = [0, 0, 90],
                            bolt_mark_mirror = true,
                            brand_text_mirror = true,
                            text_halign = "center",
                            text_valign = "center",
                            include_screw_holes = true) {
    color("steelblue")
        translate([0, 0, assembly_lift])
            bolt_handle_inner(bolt_diameter = bolt_diameter,
                               bolt_pitch = bolt_pitch,
                               handle_coverage = handle_coverage,
                               thread_clearance = thread_clearance,
                               bolt_head_height = bolt_head_height,
                               bolt_head_clearance = bolt_head_clearance,
                               inner_width = inner_width,
                               screw_count = screw_count,
                               sliding_clearance = sliding_clearance,
                               screw_diameter = screw_diameter,
                               screw_head_diameter = screw_head_diameter,
                               nut_across_flats = nut_across_flats,
                               fastener_clearance = fastener_clearance,
                               screw_offset = screw_offset,
                               include_screw_holes = include_screw_holes);
    color("lightgray")
        bolt_handle_outer(bolt_diameter = bolt_diameter,
                        bolt_pitch = bolt_pitch,
                        handle_coverage = handle_coverage,
                        thread_clearance = thread_clearance,
                        bolt_head_across_flats = bolt_head_across_flats,
                        bolt_head_height = bolt_head_height,
                        bolt_head_clearance = bolt_head_clearance,
                        inner_width = inner_width,
                        screw_count = screw_count,
                        sliding_clearance = sliding_clearance,
                        screw_diameter = screw_diameter,
                        screw_head_diameter = screw_head_diameter,
                        nut_across_flats = nut_across_flats,
                        fastener_clearance = fastener_clearance,
                        screw_offset = screw_offset,
                        bolt_mark_text = bolt_mark_text,
                        brand_text = brand_text,
                        text_font = text_font,
                        bolt_mark_size = bolt_mark_size,
                        brand_text_size = brand_text_size,
                        bolt_mark_depth = bolt_mark_depth,
                        brand_text_depth = brand_text_depth,
                        bolt_mark_rotation = bolt_mark_rotation,
                        bolt_mark_spin = bolt_mark_spin,
                        brand_text_rotation = brand_text_rotation,
                        brand_text_spin = brand_text_spin,
                        bolt_mark_mirror = bolt_mark_mirror,
                        brand_text_mirror = brand_text_mirror,
                        text_halign = text_halign,
                        text_valign = text_valign);
}

module bolt_handle(view = "print",
                   bolt_diameter = 12,
                   bolt_pitch = 1.75,
                   handle_coverage = 50,
                   thread_clearance = 0.25,
                   bolt_head_across_flats = 18,
                   bolt_head_height = 7.5,
                   bolt_head_clearance = 0.4,
                   inner_width = 22,
                   screw_count = 2,
                   sliding_clearance = 0.3,
                   screw_diameter = 5,
                   screw_head_diameter = 9.5,
                   nut_across_flats = 8,
                   fastener_clearance = 0.3,
                   screw_offset = 10.5,
                   bolt_mark_text = "M12",
                   brand_text = "TOLBERT",
                   text_font = "Liberation Sans:style=Bold",
                   bolt_mark_size = 8,
                   brand_text_size = 4,
                   bolt_mark_depth = 1,
                   brand_text_depth = 1,
                   bolt_mark_rotation = [90, 0, 0],
                   bolt_mark_spin = [0, 0, 90],
                   brand_text_rotation = [-90, 0, 0],
                   brand_text_spin = [0, 0, 90],
                   bolt_mark_mirror = true,
                   brand_text_mirror = true,
                   text_halign = "center",
                   text_valign = "center",
                   include_screw_holes = true,
                   bolt_length = 150,
                   include_bolt_reference = true) {
    $fn = 48;
    epsilon = 0.02;
    cap_thickness = 3;
    assembly_lift = 15;
    inner_depth = inner_width + 9.5;
    outer_width = inner_width + 11.5;
    outer_depth = inner_depth + 6.5;
    outer_height = handle_coverage + cap_thickness;
    bolt_width = bolt_head_across_flats / cos(30);
    print_pitch = max(inner_width, outer_width, bolt_width) + 10;

    if (view == "bolt") {
        translate([0, 0, bolt_head_height])
            bolt_handle_bolt(bolt_diameter = bolt_diameter,
                             bolt_pitch = bolt_pitch,
                             bolt_length = bolt_length,
                             bolt_head_across_flats = bolt_head_across_flats,
                             bolt_head_height = bolt_head_height);
    } else if (view == "print") {
        translate([-print_pitch, 0, 0])
            bolt_handle_inner(bolt_diameter = bolt_diameter,
                               bolt_pitch = bolt_pitch,
                               handle_coverage = handle_coverage,
                               thread_clearance = thread_clearance,
                               bolt_head_height = bolt_head_height,
                               bolt_head_clearance = bolt_head_clearance,
                               inner_width = inner_width,
                               screw_count = screw_count,
                               sliding_clearance = sliding_clearance,
                               screw_diameter = screw_diameter,
                               screw_head_diameter = screw_head_diameter,
                               nut_across_flats = nut_across_flats,
                               fastener_clearance = fastener_clearance,
                               screw_offset = screw_offset,
                               include_screw_holes = include_screw_holes);
        translate([0, 0, outer_height])
            rotate([180, 0, 0])
                bolt_handle_outer(bolt_diameter = bolt_diameter,
                                bolt_pitch = bolt_pitch,
                                handle_coverage = handle_coverage,
                                thread_clearance = thread_clearance,
                                bolt_head_across_flats = bolt_head_across_flats,
                                bolt_head_height = bolt_head_height,
                                bolt_head_clearance = bolt_head_clearance,
                                inner_width = inner_width,
                                screw_count = screw_count,
                                sliding_clearance = sliding_clearance,
                                screw_diameter = screw_diameter,
                                screw_head_diameter = screw_head_diameter,
                                nut_across_flats = nut_across_flats,
                                fastener_clearance = fastener_clearance,
                                screw_offset = screw_offset,
                                bolt_mark_text = bolt_mark_text,
                                brand_text = brand_text,
                                text_font = text_font,
                                bolt_mark_size = bolt_mark_size,
                                brand_text_size = brand_text_size,
                                bolt_mark_depth = bolt_mark_depth,
                                brand_text_depth = brand_text_depth,
                                bolt_mark_rotation = bolt_mark_rotation,
                                bolt_mark_spin = bolt_mark_spin,
                                brand_text_rotation = brand_text_rotation,
                                brand_text_spin = brand_text_spin,
                                bolt_mark_mirror = bolt_mark_mirror,
                                brand_text_mirror = brand_text_mirror,
                                text_halign = text_halign,
                                text_valign = text_valign);
        if (include_bolt_reference)
            translate([print_pitch, 0, bolt_head_height])
                bolt_handle_bolt(bolt_diameter = bolt_diameter,
                                 bolt_pitch = bolt_pitch,
                                 bolt_length = bolt_length,
                                 bolt_head_across_flats = bolt_head_across_flats,
                                 bolt_head_height = bolt_head_height);
    } else if (view == "bottom") {
        bolt_handle_inner(bolt_diameter = bolt_diameter,
                           bolt_pitch = bolt_pitch,
                           handle_coverage = handle_coverage,
                           thread_clearance = thread_clearance,
                           bolt_head_height = bolt_head_height,
                           bolt_head_clearance = bolt_head_clearance,
                           inner_width = inner_width,
                           screw_count = screw_count,
                           sliding_clearance = sliding_clearance,
                           screw_diameter = screw_diameter,
                           screw_head_diameter = screw_head_diameter,
                           nut_across_flats = nut_across_flats,
                           fastener_clearance = fastener_clearance,
                           screw_offset = screw_offset,
                           include_screw_holes = include_screw_holes);
    } else if (view == "inner") {
        bolt_handle_inner(bolt_diameter = bolt_diameter,
                           bolt_pitch = bolt_pitch,
                           handle_coverage = handle_coverage,
                           thread_clearance = thread_clearance,
                           bolt_head_height = bolt_head_height,
                           bolt_head_clearance = bolt_head_clearance,
                           inner_width = inner_width,
                           screw_count = screw_count,
                           sliding_clearance = sliding_clearance,
                           screw_diameter = screw_diameter,
                           screw_head_diameter = screw_head_diameter,
                           nut_across_flats = nut_across_flats,
                           fastener_clearance = fastener_clearance,
                           screw_offset = screw_offset,
                           include_screw_holes = false);
    } else if (view == "top") {
        bolt_handle_outer(bolt_diameter = bolt_diameter,
                        bolt_pitch = bolt_pitch,
                        handle_coverage = handle_coverage,
                        thread_clearance = thread_clearance,
                        bolt_head_across_flats = bolt_head_across_flats,
                        bolt_head_height = bolt_head_height,
                        bolt_head_clearance = bolt_head_clearance,
                        inner_width = inner_width,
                        screw_count = screw_count,
                        sliding_clearance = sliding_clearance,
                        screw_diameter = screw_diameter,
                        screw_head_diameter = screw_head_diameter,
                        nut_across_flats = nut_across_flats,
                        fastener_clearance = fastener_clearance,
                        screw_offset = screw_offset,
                        bolt_mark_text = bolt_mark_text,
                        brand_text = brand_text,
                        text_font = text_font,
                        bolt_mark_size = bolt_mark_size,
                        brand_text_size = brand_text_size,
                        bolt_mark_depth = bolt_mark_depth,
                        brand_text_depth = brand_text_depth,
                        bolt_mark_rotation = bolt_mark_rotation,
                        bolt_mark_spin = bolt_mark_spin,
                        brand_text_rotation = brand_text_rotation,
                        brand_text_spin = brand_text_spin,
                        bolt_mark_mirror = bolt_mark_mirror,
                        brand_text_mirror = brand_text_mirror,
                        text_halign = text_halign,
                        text_valign = text_valign);
    } else if (view == "section") {
        difference() {
            bolt_handle_assembly(bolt_diameter = bolt_diameter,
                                 bolt_pitch = bolt_pitch,
                                 handle_coverage = handle_coverage,
                                 thread_clearance = thread_clearance,
                                 bolt_head_across_flats = bolt_head_across_flats,
                                 bolt_head_height = bolt_head_height,
                                 bolt_head_clearance = bolt_head_clearance,
                                 inner_width = inner_width,
                                 screw_count = screw_count,
                                 sliding_clearance = sliding_clearance,
                                 screw_diameter = screw_diameter,
                                 screw_head_diameter = screw_head_diameter,
                                 nut_across_flats = nut_across_flats,
                                 fastener_clearance = fastener_clearance,
                                 screw_offset = screw_offset,
                                 assembly_lift = assembly_lift,
                                 bolt_mark_text = bolt_mark_text,
                                 brand_text = brand_text,
                                 text_font = text_font,
                                 bolt_mark_size = bolt_mark_size,
                                 brand_text_size = brand_text_size,
                                 bolt_mark_depth = bolt_mark_depth,
                                 brand_text_depth = brand_text_depth,
                                 bolt_mark_rotation = bolt_mark_rotation,
                                 bolt_mark_spin = bolt_mark_spin,
                                 brand_text_rotation = brand_text_rotation,
                                 brand_text_spin = brand_text_spin,
                                 bolt_mark_mirror = bolt_mark_mirror,
                                 brand_text_mirror = brand_text_mirror,
                                 text_halign = text_halign,
                                 text_valign = text_valign,
                                 include_screw_holes = include_screw_holes);
            translate([0, -outer_depth, -epsilon])
                cube([outer_width, 2 * outer_depth,
                      outer_height + 2 * epsilon]);
        }
    } else {
        bolt_handle_assembly(bolt_diameter = bolt_diameter,
                             bolt_pitch = bolt_pitch,
                             handle_coverage = handle_coverage,
                             thread_clearance = thread_clearance,
                             bolt_head_across_flats = bolt_head_across_flats,
                             bolt_head_height = bolt_head_height,
                             bolt_head_clearance = bolt_head_clearance,
                             inner_width = inner_width,
                             screw_count = screw_count,
                             sliding_clearance = sliding_clearance,
                             screw_diameter = screw_diameter,
                             screw_head_diameter = screw_head_diameter,
                             nut_across_flats = nut_across_flats,
                             fastener_clearance = fastener_clearance,
                             screw_offset = screw_offset,
                             assembly_lift = assembly_lift,
                             bolt_mark_text = bolt_mark_text,
                             brand_text = brand_text,
                             text_font = text_font,
                             bolt_mark_size = bolt_mark_size,
                             brand_text_size = brand_text_size,
                             bolt_mark_depth = bolt_mark_depth,
                             brand_text_depth = brand_text_depth,
                             bolt_mark_rotation = bolt_mark_rotation,
                             bolt_mark_spin = bolt_mark_spin,
                             brand_text_rotation = brand_text_rotation,
                             brand_text_spin = brand_text_spin,
                             bolt_mark_mirror = bolt_mark_mirror,
                             brand_text_mirror = brand_text_mirror,
                             text_halign = text_halign,
                             text_valign = text_valign,
                             include_screw_holes = include_screw_holes);
    }
}
