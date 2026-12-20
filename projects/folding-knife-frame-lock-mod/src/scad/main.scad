PARTS = ["blade_mod"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 120;

module render_part(selected_part) {
    include <blade_mod.scad>
}

include <../../../../dev/scad/render.scad>