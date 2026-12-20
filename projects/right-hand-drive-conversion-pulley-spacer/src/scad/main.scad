PARTS = ["pulley_spacer"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 100;

module render_part(selected_part) {
    include <RHDConversionPulleySpacer.scad>
}

include <../../../../dev/scad/render.scad>