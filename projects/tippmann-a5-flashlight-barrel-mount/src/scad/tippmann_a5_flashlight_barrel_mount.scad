// tippmann_a5_flashlight_barrel_mount v1.4
// Designed for Tippmann A5 standard barrel and S&W M&P 12 flashlight
// Derived from "Double pipe clamp for 12mm" by clem38 https://www.thingiverse.com/thing:2752933

// Tolerancy for tube Holes
TOLERANCY = 0.4; // [0:2]

// Tube diameter
TUBE_DIAMETER_TOP = 22.3; //barrel
TUBE_DIAMETER_BOTTOM = 25; //flashlight

// Thickness of enclosure
THICKNESS = 5;  // [1:30]

 // Spacing between both holes
TUBE_SPACING = 35; // [1:200]

// Length of tube clamp
HEIGHT = 30;  // [20:200]

TUBE_HOLE_DIAMETER_TOP = TUBE_DIAMETER_TOP + TOLERANCY;
TUBE_HOLE_DIAMETER_BOTTOM = TUBE_DIAMETER_BOTTOM + TOLERANCY;

// #6-32 X 1-1/2in machine screws
SCREW_DIAMETER = 3.37 + TOLERANCY; 
SCREW_HEAD_DIAMETER = 6.54 + TOLERANCY;
SCREW_HEAD_HEIGHT = 2.2 + TOLERANCY;
NUT_DIAMETER = 8.78 + TOLERANCY;
NUT_HEIGHT = 2.68 + TOLERANCY;

MAX_TUBE_DIAMETER = max(TUBE_DIAMETER_TOP, TUBE_DIAMETER_BOTTOM);

// Generated
HOLDER_TOTAL_THICKNESS_TOP = TUBE_DIAMETER_TOP + 2 * THICKNESS;
HOLDER_TOTAL_THICKNESS_BOTTOM = TUBE_DIAMETER_BOTTOM + 2 * THICKNESS;

$fn = 80;
module tube_holder_block() {
linear_extrude(height = HEIGHT)
difference() {
    hull() {
        translate([-TUBE_SPACING/2, 0])
        circle(d = HOLDER_TOTAL_THICKNESS_TOP);
        translate([TUBE_SPACING/2, 0]) 
        circle(d =  HOLDER_TOTAL_THICKNESS_BOTTOM);
    }
    translate([-TUBE_SPACING/2, 0]) 
        circle(d = TUBE_HOLE_DIAMETER_TOP);
    translate([TUBE_SPACING/2, 0]) 
        circle(d = TUBE_HOLE_DIAMETER_BOTTOM);
}
}

module nutHole(diameter, height, tolerance = +0.0001, proj = -1)
{
	//takes a metric screw/nut size and looksup nut dimensions
	radius = diameter/2+tolerance;
	height = height+tolerance;
	if (proj == -1)
	{
		cylinder(r= radius, h=height, $fn = 6, center=[0,0]);
	}
	if (proj == 1)
	{
		circle(r= radius, $fn = 6);
	}
	if (proj == 2)
	{
		translate([-radius/2, 0])
			square([radius*2, height]);
	}
}

module screw_hole(tube_diameter, holder_total_thickness)
{
    cylinder(d = SCREW_HEAD_DIAMETER, h = SCREW_HEAD_HEIGHT); 
    cylinder(d = SCREW_DIAMETER, h = holder_total_thickness);
    translate([0, 0, tube_diameter + 2 * THICKNESS - NUT_HEIGHT]) 
    nutHole(NUT_DIAMETER, NUT_HEIGHT);
}


module split_tube_holder_block() {
    difference() {
        tube_holder_block();
        translate([0, 0, HEIGHT/2]) 
        cube([TUBE_SPACING + MAX_TUBE_DIAMETER * 2 + THICKNESS * 2, 1, HEIGHT], center = true);

        //TOP SCREW HOLE
        translate([0, HOLDER_TOTAL_THICKNESS_BOTTOM/2, HEIGHT/4 * 3]) rotate ([90, 0, 0]) 
        screw_hole(TUBE_DIAMETER_BOTTOM, HOLDER_TOTAL_THICKNESS_BOTTOM);
        
        //BOTTOM SCREW HOLE
        translate([0, HOLDER_TOTAL_THICKNESS_BOTTOM/2, HEIGHT/4]) rotate ([90, 0, 0]) 
        screw_hole(TUBE_DIAMETER_BOTTOM, HOLDER_TOTAL_THICKNESS_BOTTOM);
        
    }
}

if (is_undef($part))
    split_tube_holder_block();
else
    intersection() {
        split_tube_holder_block();
        translate([-500, $part == "front_half" ? 0 : -1000, -500])
            cube([1000, 1000, 1000]);
    }
