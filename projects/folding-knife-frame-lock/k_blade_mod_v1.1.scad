
HOLE_R = 3;
NEW_HOLE_R = 2.43;
HOLE_OFFSET_X = 14;
HOLE_OFFSET_Y = 0;
HOLE_OFFSET_Z = -6;
NEW_HOLE_OFFSET_X = HOLE_OFFSET_X + 0;
NEW_HOLE_OFFSET_Y = HOLE_OFFSET_Y + -1;
NEW_HOLE_OFFSET_Z = HOLE_OFFSET_Z + 0;
BLADE_THICKNESS = 1.6;

difference() {
union() {
    import("k_blade.stl");
    //fill the hole
    translate([HOLE_OFFSET_X,HOLE_OFFSET_Y,HOLE_OFFSET_Z])
    cylinder(h=BLADE_THICKNESS, r=HOLE_R, $fn=100);
}
//make new hole
color("red")
translate([NEW_HOLE_OFFSET_X,NEW_HOLE_OFFSET_Y,NEW_HOLE_OFFSET_Z-0.05])
cylinder(h=BLADE_THICKNESS+0.1, r=NEW_HOLE_R, $fn=100);
}