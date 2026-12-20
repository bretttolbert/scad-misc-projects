PARTS = ["phono_preamp_holder"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 300;

module render_part(selected_part) {
    include <phono-preamp-holder.scad>
}

include <../../../../dev/scad/render.scad>