PARTS = ["guitar_stand_protective_cover"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 100;

module render_part(selected_part) {
    include <guitar_stand_protective_cover.scad>
}

include <../../../../dev/scad/render.scad>