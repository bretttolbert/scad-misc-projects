include <PCM2704_common.scad>

// PCM2704_mount_bottom v1.3

wall_thickness = 1;
board_dim = [52, 58.5];
hole_spacing = [39.76, 33.12];
stud_height = 6;
stud_outer_diam = 6;
stud_inner_diam = 2;
stud_y_shift = -6.24;
height = 26;

module SquareHole(width, height, offset_x, offset_y)
{
    color("gray")
    translate([offset_x, 0, height/2 + offset_y])
    cube(size=[width, 2, height], center=true);    
}

//USB
usb_height = 10.87;
usb_width = 12.05;
usb_offset_y = 6.5 + 2;

//Optical
optical_height = 8.5;
optical_width = 9.5;
optical_offset_x = 0;
optical_offset_y = 8;

//RCA
rca_r = 4.3;
rca_offset_x = 16;
rca_offset_y = 7.2;

//AUX
aux_r = 2.6;
aux_offset_x = -16.7;
aux_offset_y = 6.2;

module SquareHoleFront(width, height, offset_x, offset_y)
{
    translate([0, -board_dim.y/2+0.5, 0])
    SquareHole(
        width=width, 
        height=height, 
        offset_x=offset_x, 
        offset_y=offset_y);    
}

module SquareHoleBack(width, height, offset_x, offset_y)
{
    translate([0, board_dim.y/2-0.5, 0])
    SquareHole(
        width=width, 
        height=height, 
        offset_x=offset_x, 
        offset_y=offset_y);    
}

module FrontHoles()
{
    //USB
    SquareHoleFront(
        width=usb_width, 
        height=usb_height, 
        offset_x=0,
        offset_y=usb_offset_y);
}

module RoundHole(r, offset_x, offset_y)
{
    color("gray")
    rotate([0,90,90])
    translate([-r-1 - offset_y, offset_x, 0])
    cylinder(h=2, r=r, center=true, $fn=20);    
}

module RoundHoleBack(r, offset_x, offset_y)
{
    translate([0, board_dim.y/2-0.5, 0])
    RoundHole(r=r, offset_x=offset_x, offset_y=offset_y);
}

module BackHoles()
{ 
    //RCA
    RoundHoleBack(
        r=rca_r, 
        offset_x=rca_offset_x, 
        offset_y=rca_offset_y);
    
    //Optical
    SquareHoleBack(
        width=optical_width, 
        height=optical_height, 
        offset_x=optical_offset_x,
        offset_y=optical_offset_y);
    
    //Aux
    RoundHoleBack(r=aux_r, offset_x=aux_offset_x, offset_y=aux_offset_y);
}

Bottom(board_dim.x, board_dim.y, height, wall_thickness);
LeftSide(board_dim.x, board_dim.y, height, wall_thickness);
RightSide(board_dim.x, board_dim.y, height, wall_thickness);

difference()
{
    Front(board_dim.x, board_dim.y, height, wall_thickness);
    FrontHoles();
}

difference()
{
    Back(board_dim.x, board_dim.y, height, wall_thickness);
    BackHoles();
}

FourStuds(hole_spacing, stud_y_shift);
