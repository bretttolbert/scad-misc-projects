include <BOSL2/std.scad>
include <BOSL2/screws.scad>

module fan_holder_model() {
sleeve_tot_h = 62;
sleeve_tot_h_test = 10;
sleeve_outer_r = 33; //same as beer can

sleeve_inner_w = 44; //43.75 was too tight
sleeve_inner_d = 26.5; //26.5 seems perfect
sleeve_inner_h = sleeve_tot_h;
sleeve_inner_h_test = sleeve_tot_h_test;
sleeve_bottom_h = 2;

global_test_print = false;
global_render_margin = 1;

fn = global_test_print ? 0 : 100;

module Sleeve(outer_r, tot_h, inner_w, inner_d, inner_h, bottom_h) {

    difference() {
        //outer cylinder
        cylinder(h = tot_h, r = outer_r, center=false, $fn=fn);
        
        //inner rect
        color("blue")
        translate([0,0,inner_h/2]) //undo vertical centering
        translate([0,0,bottom_h]) //raise to create bottom
        cube([inner_w, inner_d, inner_h + global_render_margin], center=true);
    }    
}

//bottom screw threads properties
sleeve_holder_screw_h = 10;

module SleeveHolderCoupler(tot_h, outer_r, inner_r) {
    difference() {
        union() {
            //outer cylinder
            color("pink")
            cylinder(h = tot_h, r = outer_r, center=false, $fn=fn);
                
            sleeve_holder_screw_type = str("M", str(outer_r*2), "x1,", sleeve_holder_screw_h);
            sleeve_holder_screw_info=screw_info(sleeve_holder_screw_type);

            //screw threads (bottom)
            rotate([0,180,0])
            translate([0,0,sleeve_holder_screw_h])
            color("gray")
            screw(sleeve_holder_screw_type, anchor=TOP, thread=true, bevel1=false, bevel2=false);
                
        }
        //inner (negative) cylinder
        color("blue")
        cylinder(h = tot_h, r = inner_r, center=false, $fn=fn);
    }
}


sleeve_holder_spacing = 0.5; //1=too loose
sleeve_holder_thickness = 4;

chair_arm_thickness = 19.5;
chair_arm_width = 120;
chair_max_length = 40;

//sleeve_outer_r=33, sleeve_holder_spacing=0.5, sleeve_holder_thickness=4, tot=37.5*2=75
sleeve_holder_outer_r = sleeve_outer_r + sleeve_holder_spacing + sleeve_holder_thickness;
overhang = 16;
sleeve_holder_base_w = chair_arm_width + overhang;
sleeve_holder_base_h = sleeve_holder_screw_h + 4; //14
sleeve_holder_base_l = sleeve_holder_outer_r*2 + overhang;

wedge_h = 7;
sleeve_holder_corner_clip_h = chair_arm_thickness + wedge_h;
sleeve_holder_corner_clip_w = wedge_h;
sleeve_holder_corner_clip_l = sleeve_holder_corner_clip_w;


corner_screw_h = sleeve_holder_base_w;
corner_screw_type = str("M3x1,", corner_screw_h);
corner_screw_info=screw_info(corner_screw_type);

base_screw_h = 10;
base_screw_type = str("M75x1,", base_screw_h);
base_screw_info=screw_info(base_screw_type);
    

module SleeveHolderBaseScrewHoles(base_w, base_l, base_h) {
    translate([0,0,base_h])
    union() {

        //corner screw holes
        translate([base_w/2-4,base_l/2-4,0])
        screw_hole(corner_screw_type,anchor=TOP,thread=true,bevel1=false);

        translate([-base_w/2+4,base_l/2-4,0])
        screw_hole(corner_screw_type,anchor=TOP,thread=true,bevel1=false);       

        translate([base_w/2-4,-base_l/2+4,0])
        screw_hole(corner_screw_type,anchor=TOP,thread=true,bevel1=false);

        translate([-base_w/2+4,-base_l/2+4,0])
        screw_hole(corner_screw_type,anchor=TOP,thread=true,bevel1=false);     
    }
}

module SleeveHolderBase(base_w, base_l, base_h) {
    
    difference() {
        
        //upper/outer base plate
        color("red")
        translate([0,0,base_h/2]) //undo vertical centering
        cube([base_w, base_l, base_h], center = true);
            
        //giant screw hole for sleeve holder
        translate([0,0,base_h])
        screw_hole(base_screw_type,anchor=TOP,thread=true,bevel1=false, $fn=fn);
    }
}


module SleeveHolderCornerClip() {
    base_w = sleeve_holder_base_w;
    base_l = sleeve_holder_base_l;
    base_h = sleeve_holder_base_h;
    
    translate([0,0,-sleeve_holder_corner_clip_h/2])
    union() {
        union() {
            //leg
            cube([sleeve_holder_corner_clip_w,sleeve_holder_corner_clip_l,sleeve_holder_corner_clip_h], center=true);
            //wedge
            color("blue")
            translate([0,sleeve_holder_corner_clip_w/2,-sleeve_holder_corner_clip_h/2+wedge_h])
            rotate([0,90,0])
            linear_extrude(height = sleeve_holder_corner_clip_w, center=true) {
            polygon(points=[[0,0], [sleeve_holder_corner_clip_w,0], [0,sleeve_holder_corner_clip_w]], paths=[[0,1,2]]);
            }
        }
    }
}

module SleeveHolderCornerClips(base_w, base_l) {
    //corner clips
    color("green")
    translate([base_w/2-4,base_l/2-4,0])
    rotate([0,0,180])
    SleeveHolderCornerClip();

    if (global_test_print == true) {

        color("pink")
        translate([-base_w/2+4,base_l/2-4,0])
        rotate([0,0,180])
        SleeveHolderCornerClip();     

        color("orange")
        translate([base_w/2-4,-base_l/2+4,0])
        rotate([0,0,0])
        SleeveHolderCornerClip();

        color("purple")
        translate([-base_w/2+4,-base_l/2+4,0])
        rotate([0,0,0])
        SleeveHolderCornerClip();  
        
    }
}


base_w = sleeve_holder_base_w;
base_l = sleeve_holder_base_l;
base_h = sleeve_holder_base_h;


if (!is_undef($part)) {
    if ($part == "sleeve")
        Sleeve(sleeve_outer_r, sleeve_tot_h, sleeve_inner_w, sleeve_inner_d, sleeve_inner_h, sleeve_bottom_h);
    else if ($part == "coupler")
        translate([0, 0, sleeve_holder_screw_h])
            SleeveHolderCoupler(sleeve_tot_h - global_render_margin, sleeve_holder_outer_r, sleeve_outer_r + sleeve_holder_spacing);
    else if ($part == "base")
        difference() {
            SleeveHolderBase(base_w, base_l, base_h);
            SleeveHolderBaseScrewHoles(base_w, base_l, base_h);
        }
    else if ($part == "corner_clip")
        translate([0, 0, sleeve_holder_corner_clip_h]) SleeveHolderCornerClip();
} else difference() {
    

    union() {
        
        

        //SleeveHolderCornerClips(sleeve_holder_base_w, sleeve_holder_base_l);


        //SleeveHolderBase(sleeve_holder_base_w, sleeve_holder_base_l, sleeve_holder_base_h);

        translate([0,0,sleeve_holder_base_inner_h + global_render_margin])
        SleeveHolderCoupler(sleeve_tot_h - global_render_margin, sleeve_holder_outer_r, sleeve_outer_r + sleeve_holder_spacing);

        //translate([0,0,sleeve_holder_base_inner_h + global_render_margin])
        //Sleeve(sleeve_outer_r, global_test_print ? sleeve_tot_h_test : sleeve_tot_h, sleeve_inner_w, sleeve_inner_d, global_test_print ? sleeve_inner_h_test : sleeve_inner_h, sleeve_bottom_h);
    }

    //translate([0,0,global_render_margin])
    SleeveHolderBaseScrewHoles(base_w, base_l, base_h);
}
}

fan_holder_model();