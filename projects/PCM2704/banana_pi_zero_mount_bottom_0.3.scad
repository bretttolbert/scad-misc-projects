include <PCM2704_common_1.3.scad>

wall_thickness = 1;
board_dim = [32.5, 67];
hole_spacing = [24.5, 58.5];
stud_height = 6;
stud_outer_diam = 6;
stud_inner_diam = 2;
stud_y_shift = 0;
height = 26;

module SquareHole(width, height, offset_x, offset_y)
{
    color("gray")
    translate([offset_x, 0, height/2 + offset_y])
    cube(size=[width, 2, height], center=true);    
}

right_side_ports_offset_y = 6;

//Mini display port
mini_display_port_height = 3.4;
mini_display_port_width = 11.4;
mini_display_port_offset_y = right_side_ports_offset_y + 8.5;
mini_display_port_offset_x = -20.1;

//Micro USB data port
micro_usb_data_height = 3;
micro_usb_data_width = 8;
micro_usb_data_offset_y = right_side_ports_offset_y + 8.5;
micro_usb_data_offset_x = 9.5;

//Micro USB power port
micro_usb_pwr_height = 3;
micro_usb_pwr_width = 8;
micro_usb_pwr_offset_y = right_side_ports_offset_y + 8.5;
micro_usb_pwr_offset_x = 22.2;


//MicroSD card slot
microsd_slot_height = 3;
microsd_slot_width = 12;
microsd_slot_offset_y = right_side_ports_offset_y + 0.5;
microsd_slot_offset_x = -1.1;


module SquareHoleRightSide(width, height, offset_x, offset_y)
{
    translate([board_dim.x/2-0.20, 0, 0])
    rotate([0,0,90])
    SquareHole(
        width=width, 
        height=height, 
        offset_x=offset_x, 
        offset_y=offset_y);    
}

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
    //micro-sd card slot
    translate([0,0,0])
    SquareHoleFront(
        width=microsd_slot_width,
        height=microsd_slot_height,
        offset_x=microsd_slot_offset_x,
        offset_y=microsd_slot_offset_y);
}

module BackHoles()
{
    
}

module RightSideHoles()
{
    //mini display port
    translate([0,0,-height/2+right_side_ports_offset_y])
    SquareHoleRightSide(
        width=mini_display_port_width, 
        height=mini_display_port_height, 
        offset_x=mini_display_port_offset_x,
        offset_y=mini_display_port_offset_y);
    
    //micro USB data
    translate([0,0,-height/2+right_side_ports_offset_y])
    SquareHoleRightSide(
        width=micro_usb_data_width, 
        height=micro_usb_data_height, 
        offset_x=micro_usb_data_offset_x,
        offset_y=micro_usb_data_offset_y);

    //micro USB power
    translate([0,0,-height/2+right_side_ports_offset_y])
    SquareHoleRightSide(
        width=micro_usb_pwr_width, 
        height=micro_usb_pwr_height, 
        offset_x=micro_usb_pwr_offset_x,
        offset_y=micro_usb_pwr_offset_y);
}

module LeftSideHoles()
{
    
}

module BottomHoles()
{
    
}

difference()
{
    Bottom(board_dim.x, board_dim.y, height, wall_thickness);
    BottomHoles();
}

difference()
{
    LeftSide(board_dim.x, board_dim.y, height, wall_thickness);
    LeftSideHoles();
}

difference()
{
    RightSide(board_dim.x, board_dim.y, height, wall_thickness);
    RightSideHoles();
}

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

color("red")
FourStuds(hole_spacing, stud_y_shift);
