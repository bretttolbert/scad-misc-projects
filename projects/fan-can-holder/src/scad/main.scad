use <fan_holder.scad>

PARTS = ["sleeve", "coupler", "base", "corner_clip"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 150;

module render_part(selected_part) {
    let($part = selected_part) fan_holder_model();
}

include <../../../../dev/scad/render.scad>