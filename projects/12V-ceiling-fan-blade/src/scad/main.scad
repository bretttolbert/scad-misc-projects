PARTS = ["ceiling_fan_blade"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 220;

module render_part(selected_part) {
    include <12V-ceiling_fan_blade.scad>
}

include <../../../../dev/scad/render.scad>