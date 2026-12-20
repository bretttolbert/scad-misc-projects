function contains(values, value) = len([for (item = values) if (item == value) item]) > 0;

module render_grid() {
    for (part_index = [0 : len(parts) - 1])
        translate([(part_index % 4) * part_spacing, floor(part_index / 4) * part_spacing, 0])
            render_part(parts[part_index]);
}

module render_layout() {
    render_grid();
}

assert(contains(ACTIONS, action), str("Unknown action: ", action));
assert(is_list(echovars), "echovars must be a list.");
assert(is_list(parts) && len(parts) > 0, "parts must be a non-empty list.");
for (selected_part = parts)
    assert(contains(PARTS, selected_part), str("Unknown part: ", selected_part));

if (action == "echovars") {
    for (name = echovars) {
        if (name == "ACTIONS") echo(ACTIONS = ACTIONS);
        else if (name == "LAYOUTS") echo(LAYOUTS = LAYOUTS);
        else if (name == "PARTS") echo(PARTS = PARTS);
        else if (name == "action") echo(action = action);
        else if (name == "layout") echo(layout = layout);
        else if (name == "parts") echo(parts = parts);
        else if (name == "echovars") echo(echovars = echovars);
        else if (name != "") echo(str("Unknown variable: ", name));
    }
} else if (len(parts) == 1) {
    render_part(parts[0]);
} else {
    assert(layout == "" || contains(LAYOUTS, layout), str("Unknown layout: ", layout));
    render_layout();
}