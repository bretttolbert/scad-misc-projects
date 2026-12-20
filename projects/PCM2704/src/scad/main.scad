PARTS = ["banana_pi_zero_mount_bottom", "banana_pi_zero_mount_top", "PCM2704_mount_bottom", "PCM2704_mount_top"];
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 90;

module banana_pi_bottom() {
    include <banana_pi_zero_mount_bottom.scad>
}
module banana_pi_top() {
    include <banana_pi_zero_mount_top.scad>
}
module pcm2704_bottom() {
    include <PCM2704_mount_bottom.scad>
}
module pcm2704_top() {
    include <PCM2704_mount_top.scad>
}

module render_part(selected_part) {
    if (selected_part == "banana_pi_zero_mount_bottom") banana_pi_bottom();
    else if (selected_part == "banana_pi_zero_mount_top") banana_pi_top();
    else if (selected_part == "PCM2704_mount_bottom") pcm2704_bottom();
    else if (selected_part == "PCM2704_mount_top") pcm2704_top();
}

include <../../../../dev/scad/render.scad>