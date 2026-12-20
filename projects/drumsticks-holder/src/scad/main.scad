PARTS = ["drumsticks_holder_bottom"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 100;

module render_part(selected_part) {
    include <drumsticks_holder_bottom.scad>
}

include <../../../../dev/scad/render.scad>