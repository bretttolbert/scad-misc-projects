// 12V-ceiling_fan_blade v0.5
bracket_width = 20.75;
blade_mount_coupler_height = 12.3;
blade_mount_coupler_offset = 6;
bracket_height = blade_mount_coupler_height + 4;
bracket_offset = blade_mount_coupler_offset + 2;
bracket_zheight = 2;
hole_diam = 2;
blade_width = 54;
blade_length = 156;
blade_thickness = 2;
bracketmount_zheight = blade_thickness*3;
bracket_mount_zoffset = 2;
angle = 10;
blade_start = blade_length/2;
curve = 3;

//
module Rectangle(width, height) {
    polygon(points = [
        [-width/2, height/2], 
        [width/2, height/2], 
        [width/2, -height/2], 
        [-width/2, -height/2]]);
}

module BladeMount(dim_x, dim_y, dim_z, hole_diam) {
    difference() {
    difference(){
        linear_extrude(dim_z)
        Rectangle(dim_x, dim_y);
        cylinder(h=dim_z*3, r=hole_diam, center=true, $fn=100);
    }
        //carve out the curved end of the blade mount
        translate([-blade_length/(curve-0.25),0,0])
        color("red")
        cylinder(h=dim_z*3, r=blade_length/curve, center=true, $fn=100);
    }
}

module BladeMountCoupler(dim_x, dim_y, dim_z) {
    linear_extrude(dim_z)
    Rectangle(dim_x, dim_y);    
}

module Blade(blade_length, blade_width, blade_thickness) {
    union() {
        linear_extrude(blade_thickness)
        Rectangle(blade_length, blade_width);
        translate([blade_length/2,0,blade_thickness/2])
        cylinder(h=blade_thickness, r=blade_width/2, center=true);
    }
}

union() {
    translate([blade_start,0,0])
    Blade(blade_length, blade_width, blade_thickness);

    translate([blade_mount_coupler_offset,0,0])
    BladeMountCoupler(blade_mount_coupler_height, bracket_width, bracketmount_zheight);
    
    rotate([-angle,0,0])
    translate([-bracket_offset, 0, bracket_mount_zoffset])
    BladeMount(bracket_height, bracket_width, bracket_zheight, hole_diam);
}
