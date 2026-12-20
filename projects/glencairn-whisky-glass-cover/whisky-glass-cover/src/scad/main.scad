PARTS = ["whisky_glass_cover"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 70;

module render_part(selected_part) {
    include <whisky-glass-cover.scad>
}

include <../../../../../dev/scad/render.scad>