PARTS = concat(["handle_inner", "handle_outer"],
    [for (length_size = [1:3], width_size = [1:3]) str("nut_", length_size, "_", width_size)]);
LAYOUTS = ["default"];
ACTIONS = ["echovars", "render"];
parts = PARTS;
layout = "default";
action = "render";
echovars = [""];
part_spacing = 70;

module model() {
    include <BoltHandleDexterityTrainer.scad>
}

module render_part(selected_part) {
    let($part = selected_part,
        $nut_length_size = selected_part[4] == "3" ? 3 : selected_part[4] == "2" ? 2 : 1,
        $nut_width_size = selected_part[6] == "3" ? 3 : selected_part[6] == "2" ? 2 : 1)
        model();
}

include <../../../../dev/scad/render.scad>

module render_layout() {
    if (parts == PARTS)
        let($part = undef) model();
    else {
        render_grid();
        %translate([3 * part_spacing, 2 * part_spacing, 0])
            let($part = "bolt_reference") model();
    }
}