// Parameters based on your measurements and notes
$fn = 240;

PARAMS_V1 = [
    ["outer_dia",   79],   // Outer diameter in mm
    ["inner_dia",   60],   // Inner diameter in mm
    ["thickness",   34],   // Desired thickness in mm
    ["bolt_radius", 35],   // Center-to-center distance 
    ["num_holes",   6],    // Number of mounting holes 
    ["hole_dia",    4.5]   // Mounting hole diameter
];
PARAMS = PARAMS_V1;

function get(dict, key) = dict[search([key], dict)[0]][1];

outer_dia   = get(PARAMS, "outer_dia");
inner_dia   = get(PARAMS, "inner_dia");
thickness   = get(PARAMS, "thickness");
bolt_radius = get(PARAMS, "bolt_radius");
num_holes   = get(PARAMS, "num_holes");
hole_dia    = get(PARAMS, "hole_dia");

SHOW_2D_PROJECTION = false;

module mounting_ring() {
    difference() {
        // Main outer cylinder
        cylinder(d = outer_dia, h = thickness);
        
        // Center bore cutout
        translate([0, 0, -1])
            cylinder(d = inner_dia, h = thickness + 2);
            
        // Bolt holes distributed evenly around the bolt circle radius
        for (i = [0 : num_holes - 1]) {
            angle = i * (360 / num_holes);
            rotate([0, 0, angle])
                translate([bolt_radius, 0, -1])
                    cylinder(d = hole_dia, h = thickness + 2);
        }
    }
}



if (SHOW_2D_PROJECTION) {
    projection(cut = false)
        mounting_ring();
} else {
    mounting_ring();
}

