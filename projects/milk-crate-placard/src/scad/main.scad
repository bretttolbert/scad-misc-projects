include <BOSL2/std.scad>
include <BOSL2/threading.scad>

PARTS = ["placard", "retainer"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
test_print = false;

/* [Part Selection] */
// Offset parts in the side-by-side layout
preview_spacing = 90;
part_spacing = preview_spacing;
// Show exploded alignment along Z instead of side-by-side
explode_z = 0;

/* [Placard Dimensions] */
DEFAULT_PLACARD_W = 100.0;        // 10 cm
DEFAULT_PLACARD_H = 61.8;         // 6.18 cm
placard_t = 2.0;
placard_rounding = 2.0;

/* [Crate Diamond Opening] */
crate_wall_t = 10.0;
boss_recess_t = 2.0;
boss_end_clearance = 1.0;
diamond_span_outer = 44.5;
diamond_span_recess = 36.0;
notch_w_outer = 10.5;
notch_w_recess = 7.5;
diamond_clearance = 0.4;  // Total diametral/span play for crate ribs
boss_chamfer = 0.8;       // Helps FDM overhang on the outer flange

/* [M18x2.5 Thread & Retainer] */
thread_d = 18.0;
thread_pitch = 2.5;
retainer_d = 49.0;        // Slightly larger than 44.5 mm diamond span
retainer_t = 2.0;
retainer_grip_notches = 12;

/* [Print Fit & Resolution] */
$slop = 0.15;             // BOSL2 thread clearance allowance
$fn = 72;

// Derived dimensions
boss_outer_span = diamond_span_outer - diamond_clearance;
boss_recess_span = diamond_span_recess - diamond_clearance;
boss_outer_t = max(1.5, crate_wall_t - boss_recess_t - boss_end_clearance);
thread_bore_depth = boss_outer_t + boss_recess_t;
screw_len = thread_bore_depth - 0.5;
test_placard_size = max(boss_outer_span, boss_recess_span, thread_d + 7.0);
placard_w = test_print ? test_placard_size : DEFAULT_PLACARD_W;
placard_h = test_print ? test_placard_size : DEFAULT_PLACARD_H;

// 2D notched diamond profile centered at [0, 0], top vertex at +Y
module notched_diamond_2d(span, notch_w) {
    r = span / 2;
    hw = notch_w / 2;
    // Intersection of top vertex along +Y so notch sits cleanly at the top apex
    top_y = r - hw;
    difference() {
        polygon(points=[
            [0, r],
            [r, 0],
            [0, -r],
            [-r, 0]
        ]);
        polygon(points=[
            [-hw, r + 1],
            [hw, r + 1],
            [hw, top_y],
            [-hw, top_y]
        ]);
    }
}

module placard_part() {
    // Base rectangular placard (Z from 0 to placard_t)
    difference() {
        union() {
            rect_tube_or_plate();

            // Stepped diamond insert extending from placard back (+Z in local print coords)
            // Outer flange at crate face
            translate([0, 0, placard_t])
                linear_extrude(height=boss_outer_t)
                    notched_diamond_2d(boss_outer_span, notch_w_outer);

            // Recessed middle section inside the crate hole
            translate([0, 0, placard_t + boss_outer_t])
                linear_extrude(height=boss_recess_t)
                    notched_diamond_2d(boss_recess_span, notch_w_recess);

            // Reinforcing collar around the bore so wall thickness stays sturdy
            translate([0, 0, placard_t])
                cylinder(d=thread_d + 7.0, h=thread_bore_depth);
        }

        // Female M18x2.5 threaded bore with a solid placard face
        translate([0, 0, placard_t])
            threaded_rod(
                d=thread_d,
                pitch=thread_pitch,
                l=thread_bore_depth + 1.0,
                internal=true,
                bevel=true,
                anchor=BOTTOM
            );
    }
}

module rect_tube_or_plate() {
    linear_extrude(height=placard_t)
        offset(r=placard_rounding)
            offset(delta=-placard_rounding)
                square([placard_w, placard_h], center=true);
}

module retainer_part() {
    // Circular disc (Z from 0 to retainer_t)
    difference() {
        cylinder(d=retainer_d, h=retainer_t);
        // Subtle perimeter scallops for finger torque
        for (i = [0 : retainer_grip_notches - 1]) {
            rotate([0, 0, i * 360 / retainer_grip_notches])
                translate([retainer_d / 2 + 0.6, 0, -0.5])
                    cylinder(d=3.6, h=retainer_t + 1.0);
        }
    }

    // Male M18x2.5 threaded post protruding from the disc
    translate([0, 0, retainer_t - 0.1])
        threaded_rod(
            d=thread_d,
            pitch=thread_pitch,
            l=screw_len,
            internal=false,
            bevel1=false,
            bevel2=true,
            anchor=BOTTOM
        );
}

module render_part(selected_part) {
    if (selected_part == "placard")
        placard_part();
    else if (selected_part == "retainer")
        retainer_part();
}

include <../../../../dev/scad/render.scad>

module render_layout() {
    if (parts != PARTS) {
        render_grid();
    } else if (explode_z > 0) {
        placard_part();
        translate([0, 0, placard_t + boss_outer_t + boss_recess_t + explode_z])
            rotate([180, 0, 0])
                retainer_part();
    } else {
        translate([-preview_spacing / 2, 0, 0])
            placard_part();
        translate([preview_spacing / 2, 0, 0])
            retainer_part();
    }
}