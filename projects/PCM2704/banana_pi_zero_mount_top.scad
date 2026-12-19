include <box_common.scad>

// banana_pi_zero_mount_top v0.5

//basic parameters
wall_thickness = 1;
board_dim = [32.5+wall_thickness*2, 67+wall_thickness*2];

//studs parameters (studs for the pi)
stud_height = 32.85;
stud_outer_diam = 6;
stud_inner_diam = 2;
stud_hole_spacing = [25, 57];
stud_y_shift = 0;

height=6;

//timebox parameters
sevenseg_display_offset_x = 0;
sevenseg_display_offset_y = 0;
sevenseg_display_width = 41.4;
sevenseg_display_height = 14;

//studs paremters (7-segment studs)
sevenseg_stud_height = 6.8;
sevenseg_stud_hole_spacing = [19.5, 31];
sevenseg_stud_y_shift = 0;


//button_r = 11.76/2;
//button_offset_y = -15;

//button_playstop_offset_x = -14;
//button_playstop_offset_y = button_offset_y;

//button_next_offset_x = 14;
//button_next_offset_y = button_offset_y;

//rotary_encoder_r = 8.68/2;
//rotary_encoder_offset_x = 0;
//rotary_encoder_offset_y = button_offset_y+1;


module Cylinder(r, offset_x, offset_y)
{
    color("gray")
    rotate([0,90,90])
    translate([-r-1 - offset_y, offset_x, 0])
    cylinder(h=2, r=r, center=true, $fn=20);    
}

module CylinderBottom(r, offset_x, offset_y)
{
    rotate([90,0,90])
    translate([0, 0, 0])
    Cylinder(r=r, offset_x=offset_x, offset_y=offset_y);
}


module Box(width, height, offset_x, offset_y)
{
    color("gray")
    translate([offset_x, 0, height/2 + offset_y])
    cube(size=[width, 2, height], center=true);    
}

module BoxBottom(width, height, offset_x, offset_y)
{
    //translate([board_dim.x/2-0.20, 0, 0])
    rotate([90,0,90])
    Box(
        width=width, 
        height=height, 
        offset_x=offset_x, 
        offset_y=offset_y);    
}

module BottomHoles()
{
    //(this is actually for the top holes because it's upside down)
    
    //7-segment display hole
    translate([-sevenseg_display_height/2,0,0])
    BoxBottom(
        width=sevenseg_display_width, 
        height=sevenseg_display_height, 
        offset_x=sevenseg_display_offset_x,
        offset_y=sevenseg_display_offset_y);
    
    //play/stop button
    //CylinderBottom(
    //    r=button_r, 
    //    offset_x=button_playstop_offset_x, 
    //    offset_y=button_playstop_offset_y);
    
    //next button
    //CylinderBottom(
    //    r=button_r, 
    //    offset_x=button_next_offset_x, 
    //    offset_y=button_next_offset_y);
        
    //rotary encoder
    //CylinderBottom(
    //    r=rotary_encoder_r, 
    //    offset_x=rotary_encoder_offset_x, 
    //    offset_y=rotary_encoder_offset_y);
        
}

module BottomAdditives()
{
    color("red")
    //7-segment display mounting bar (top)
    //rotate([90,0,90])
    translate([sevenseg_display_height/2,0,1])
    BoxBottom(
        width=sevenseg_display_width, 
        height=sevenseg_display_height/2, 
        offset_x=sevenseg_display_offset_x,
        offset_y=sevenseg_display_offset_y);
    
    //7-segment display mounting bar (bottom)
    //rotate([90,0,90])
    color("red")
    translate([-sevenseg_display_height,0,1])
    BoxBottom(
        width=sevenseg_display_width, 
        height=sevenseg_display_height/2, 
        offset_x=sevenseg_display_offset_x,
        offset_y=sevenseg_display_offset_y);
    
    FourStuds(sevenseg_stud_height, stud_outer_diam, stud_inner_diam, sevenseg_stud_hole_spacing, sevenseg_stud_y_shift);
}

difference()
{
    union()
    {
        Bottom(board_dim.x, board_dim.y, height, wall_thickness);
        BottomAdditives();
    }
    BottomHoles();
}
LeftSide(board_dim.x, board_dim.y, height, wall_thickness);
RightSide(board_dim.x, board_dim.y, height, wall_thickness);
Front(board_dim.x, board_dim.y, height, wall_thickness);
Back(board_dim.x, board_dim.y, height, wall_thickness);

FourStuds(stud_height, stud_outer_diam, stud_inner_diam, stud_hole_spacing, stud_y_shift);
