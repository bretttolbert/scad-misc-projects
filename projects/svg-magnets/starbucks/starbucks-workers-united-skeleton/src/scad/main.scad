PARTS = ["Starbucks_button"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 60;

module render_part(selected_part) {
    include <Starbucks_button.scad>
}

include <../../../../../../dev/scad/render.scad>