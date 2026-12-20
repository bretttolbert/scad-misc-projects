PARTS = ["handle_inner", "handle_outer"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 60;

module model() {
    include <BoltHandleExample.scad>
}

module render_part(selected_part) {
    let($part = selected_part)
        translate([0, 0, selected_part == "handle_outer" ? 53 : 0])
            rotate([selected_part == "handle_outer" ? 180 : 0, 0, 0]) model();
}

include <../../../../dev/scad/render.scad>

if (action == "render" && len(parts) > 1)
    %translate([2 * part_spacing, 0, 0])
        let($part = "bolt_reference") model();