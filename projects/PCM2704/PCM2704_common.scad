// PCM2704_common v1.3

module Stud(pos, height, outer_diam, inner_diam) 
{
    translate([pos.x, pos.y, stud_height/2])
    difference() 
    {
        cylinder(h=height, d=outer_diam, center=true);
        translate([0,0,height/3]) 
        cylinder(h=height, d=inner_diam, center=true, $fn=20);
    };    
}

module FourStuds(hole_spacing, stud_y_shift)
{
    stud_x_values = [-hole_spacing.x/2, hole_spacing.x/2];
    stud_y_values = [hole_spacing.y/2 + stud_y_shift, -hole_spacing.y/2 + stud_y_shift];

    for (x = stud_x_values, y = stud_y_values) 
        Stud([x, y], stud_height, stud_outer_diam, stud_inner_diam);
}

module Bottom(dim_x, dim_y, dim_z, thickness)
{
    cube(size=[dim_x,dim_y,thickness], center=true);
}

module LeftSide(dim_x, dim_y, dim_z, thickness)
{
    rotate([90,0,90])
    translate([0,dim_z/2-(thickness/2),-dim_x/2])
    cube(size=[dim_y, dim_z, thickness], center=true);
}

module RightSide(dim_x, dim_y, dim_z, thickness)
{
    rotate([90,0,90])
    translate([0,dim_z/2-(thickness/2),dim_x/2])
    cube(size=[dim_y, dim_z, thickness], center=true);
}

module Front(dim_x, dim_y, dim_z, thickness)
{
    rotate([90,0,0])
    translate([0,dim_z/2-(thickness/2),dim_y/2-(thickness/2)])
    cube(size=[dim_x, dim_z, thickness], center=true);
}

module Back(dim_x, dim_y, dim_z, thickness)
{
    rotate([90,0,0])
    translate([0,height/2-(thickness/2),-board_dim.y/2+(thickness/2)])
    cube(size=[dim_x, dim_z, thickness], center=true);
}