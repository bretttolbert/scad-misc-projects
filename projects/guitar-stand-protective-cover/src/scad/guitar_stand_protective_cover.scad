// guitar_stand_protective_cover v1.0

inner_width = 71.50;
inner_height = 12.11;
inner_thickness = 3.26;

outer_width = 79;
outer_height = 16;
outer_thickness = 9;

module Rectangle(width, height) {
    polygon(points = [
        [-width/2, height/2], 
        [width/2, height/2], 
        [width/2, -height/2], 
        [-width/2, -height/2]]);
}

difference() {
    linear_extrude(outer_height) Rectangle(outer_width, outer_thickness);
    translate([0,0,-0.1]) linear_extrude(inner_height) Rectangle(inner_width, inner_thickness);
}

