PARTS = ["front_half", "back_half"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 110;

module model() {
    include <tippmann_a5_flashlight_barrel_mount.scad>
}

module render_part(selected_part) {
    let($part = selected_part) model();
}

include <../../../../dev/scad/render.scad>