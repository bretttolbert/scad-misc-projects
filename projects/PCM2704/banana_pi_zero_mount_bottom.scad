include <box_common.scad>

// banana_pi_zero_mount_bottom v0.7

//basic parameters
wall_thickness = 1;
board_dim = [32.5, 67];
stud_hole_spacing = [23.5, 58.5];
stud_height = 6;
stud_outer_diam = 6;
stud_inner_diam = 2;
stud_y_shift = 0;
height = 56;

//Right-side parameters
right_side_ports_offset_y = 6;

//Mini display port
mini_display_port_height = 3.4;
mini_display_port_width = 11.4;
mini_display_port_offset_y = right_side_ports_offset_y - 4.5;
mini_display_port_offset_x = -20.1;

//Micro USB data port
micro_usb_data_height = 3;
micro_usb_data_width = 8;
micro_usb_data_offset_y = right_side_ports_offset_y - 4.5;
micro_usb_data_offset_x = 9;

//Micro USB power port
micro_usb_pwr_height = 3;
micro_usb_pwr_width = 8;
micro_usb_pwr_offset_y = right_side_ports_offset_y - 4.5;
micro_usb_pwr_offset_x = 21.7;


//MicroSD card slot
microsd_slot_height = 3;
microsd_slot_width = 12;
microsd_slot_offset_y = right_side_ports_offset_y + 0.5;
microsd_slot_offset_x = -1.4;


//timebox parameters (left-side)
button_r = 11.76/2;
button_offset_y = 16;
button_offset_x = 20;

button_playstop_offset_x = -button_offset_x;
button_playstop_offset_y = button_offset_y;

button_next_offset_x = button_offset_x;
button_next_offset_y = button_offset_y;

rotary_encoder_r = 8.68/2;
rotary_encoder_offset_x = 0;
rotary_encoder_offset_y = button_offset_y+1;


module SquareHole(width, height, offset_x, offset_y)
{
    color("gray")
    translate([offset_x, 0, height/2 + offset_y])
    cube(size=[width, 2, height], center=true);    
}

module RoundHole(r, offset_x, offset_y)
{
    color("gray")
    rotate([0,90,90])
    translate([-r-1 - offset_y, offset_x, 0])
    cylinder(h=2, r=r, center=true, $fn=20);    
}

module RoundHoleLeftSide(r, offset_x, offset_y)
{
    rotate([0,0,90])
    translate([0, board_dim.x/2, 0])
    RoundHole(r=r, offset_x=offset_x, offset_y=offset_y);
}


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
    translate([0,0,right_side_ports_offset_y])
    SquareHoleRightSide(
        width=mini_display_port_width, 
        height=mini_display_port_height, 
        offset_x=mini_display_port_offset_x,
        offset_y=mini_display_port_offset_y);
    
    //micro USB data
    translate([0,0,right_side_ports_offset_y])
    SquareHoleRightSide(
        width=micro_usb_data_width, 
        height=micro_usb_data_height, 
        offset_x=micro_usb_data_offset_x,
        offset_y=micro_usb_data_offset_y);

    //micro USB power
    translate([0,0,right_side_ports_offset_y])
    SquareHoleRightSide(
        width=micro_usb_pwr_width, 
        height=micro_usb_pwr_height, 
        offset_x=micro_usb_pwr_offset_x,
        offset_y=micro_usb_pwr_offset_y);
}

module LeftSideHoles()
{
    //timebox buttons and rotary encoder
    
    //play/stop button
    RoundHoleLeftSide(
        r=button_r, 
        offset_x=button_playstop_offset_x, 
        offset_y=button_playstop_offset_y);
    
    //next button
    RoundHoleLeftSide(
        r=button_r, 
        offset_x=button_next_offset_x, 
        offset_y=button_next_offset_y);
        
    //rotary encoder
    RoundHoleLeftSide(
        r=rotary_encoder_r, 
        offset_x=rotary_encoder_offset_x, 
        offset_y=rotary_encoder_offset_y);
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
FourStuds(stud_height, stud_outer_diam, stud_inner_diam, stud_hole_spacing, stud_y_shift);
