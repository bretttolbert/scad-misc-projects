PARTS = ["Starbucks_button_siren"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 80;

module render_part(selected_part) {
    include <Starbucks_button_siren.scad>
}

include <../../../../../../dev/scad/render.scad>