include <PCM2704_common.scad>

// PCM2704_mount_top v1.4

wall_thickness = 1;
board_dim = [52+wall_thickness*2, 58.5+wall_thickness*2];
hole_spacing = [39.76, 33.12];
stud_height = 20;
stud_outer_diam = 6;
stud_inner_diam = 2;
stud_y_shift = -6.24;
height=6;

Bottom(board_dim.x, board_dim.y, height, wall_thickness);
LeftSide(board_dim.x, board_dim.y, height, wall_thickness);
RightSide(board_dim.x, board_dim.y, height, wall_thickness);
Front(board_dim.x, board_dim.y, height, wall_thickness);
Back(board_dim.x, board_dim.y, height, wall_thickness);

FourStuds(hole_spacing, stud_y_shift);
