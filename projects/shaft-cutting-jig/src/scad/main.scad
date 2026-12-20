PARTS = ["shaft_cutting_jig"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 120;

module render_part(selected_part) {
    if (selected_part == "shaft_cutting_jig") {
        include <../../shaft_cutting_jig.scad>
    }
}

include <../../../../dev/scad/render.scad>