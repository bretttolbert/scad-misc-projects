// Starbucks_button v1.0.3
disc_height = 3;
magnet_height = 3.75;
outer_diam = 40;
magnet_diam = 31;
inner_diam = outer_diam * 0.92;
text_radius = outer_diam * 0.36;
font = "Liberation Sans:style=Bold";
font_size = 3.2;
text_height = 1;
svg_height = 9.5;
star_diam_outer = 2;
star_diam_inner = star_diam_outer/2;
star_ring_radius = (outer_diam/2) * 0.80;
top_2_stars_angle = 24;

// points = number of points (minimum 3)
// outer  = radius to outer points
// inner  = radius to inner points
module Star(points, outer, inner) {
    
    // polar to cartesian: radius/angle to x/y
    function x(r, a) = r * cos(a);
    function y(r, a) = r * sin(a);
    
    // angular width of each pie slice of the star
    increment = 360/points;
    
    union() {
        for (p = [0 : points-1]) {
            
            // outer is outer point p
            // inner is inner point following p
            // next is next outer point following p
            assign(	x_outer = x(outer, increment * p),
                    y_outer = y(outer, increment * p),
                    x_inner = x(inner, (increment * p) + (increment/2)),
                    y_inner = y(inner, (increment * p) + (increment/2)),
                    x_next  = x(outer, increment * (p+1)),
                    y_next  = y(outer, increment * (p+1))) {
                polygon(points = [[x_outer, y_outer], [x_inner, y_inner], [x_next, y_next], [0, 0]], paths  = [[0, 1, 2, 3]]);
            }
        }
    }
}

module StarbucksButtonBase() {

    top_2_stars_offset_x = cos(top_2_stars_angle) * star_ring_radius;
    top_2_stars_offset_y = sin(top_2_stars_angle) * star_ring_radius;

    star_offset_y = disc_height + text_height/2;

    translate([top_2_stars_offset_x, top_2_stars_offset_y, star_offset_y])
    rotate(a=15, v=[0,0,1])
    linear_extrude(text_height, center=true)
    Star(5, star_diam_outer, star_diam_inner);

    translate([-top_2_stars_offset_x, top_2_stars_offset_y, star_offset_y])
    rotate(a=15, v=[0,0,1])
    linear_extrude(text_height, center=true)
    Star(5, star_diam_outer, star_diam_inner);

    translate([0, -star_ring_radius, star_offset_y])
    rotate(a=15, v=[0,0,1])
    linear_extrude(text_height, center=true)
    Star(5, star_diam_outer, star_diam_inner);

    module revolve_text_top(radius, chars, step_angle, font, font_size, offset) {
        PI = 3.14159;
        circumference = 2 * PI * radius;
        chars_len = len(chars);
        for(i = [0 : chars_len - 1]) {
            rotate(-i * step_angle + offset * step_angle) 
                translate([0, radius + font_size / 2, 0]) 
                    text(
                        chars[i], 
                        font = font, 
                        size = font_size, 
                        valign = "center", halign = "center"
                    );
        }
    }

    module revolve_text_bottom(radius, chars, step_angle, font, font_size, offset) {
        PI = 3.14159;
        circumference = 2 * PI * radius;
        chars_len = len(chars);
        for(i = [0 : chars_len - 1]) {
            rotate(i * step_angle + offset * step_angle) 
                translate([0, radius + font_size / 2, 0]) 
                    rotate(a=180, v=[0,0,1])
                        text(
                            chars[i], 
                            font = font, 
                            size = font_size, 
                            valign = "center", halign = "center"
                        );
        }
    }

    module disc(outer_diam, inner_diam) {
        color("white")
        translate([0,0,disc_height + text_height/2])
        difference() {
            cylinder(h=text_height, d=outer_diam, center=true, $fn=100);
            cylinder(h=text_height, d=inner_diam, center=true, $fn=100);
        };

        color("black")
        translate([0,0,disc_height/2])
        cylinder(h=disc_height, d=outer_diam, center=true, $fn=100);    
    }

    //subtract hole for magnet
    difference() {
        disc(outer_diam, inner_diam);
        cylinder(h=magnet_height, d=magnet_diam, center=true, $fn=100);
    };

    text_offset_y = disc_height + text_height/2;

    color("white")
    translate([0,0,text_offset_y])
    linear_extrude(text_height, center=true)
    revolve_text_top(text_radius, "STARBUCKS", 12, font, font_size, 33.9);

    translate([0,0,text_offset_y])
    linear_extrude(text_height, center=true)
    revolve_text_bottom(text_radius, "WORKERS", 13, font, font_size, 6.5);

    translate([0,0,text_offset_y])
    linear_extrude(text_height, center=true)
    revolve_text_bottom(text_radius, "UNITED", 13.5, font, font_size, 41.8);


    svg_offset_y = disc_height/2 + disc_height + (text_height*4) + svg_height;

    color("white")
    scale(0.1455)
    translate([0, 0, svg_offset_y])
    linear_extrude(svg_height)
    offset(0.01) import("../resources/StarBucks_White.svg", center=true);

}

StarbucksButtonBase();
