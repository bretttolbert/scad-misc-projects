// 1 = preamp
// 2 = switch

w1 = 142.5;
w2 = 95;
l1 = 72;
l2 = 104;

nominal_thickness = 2;
depth = 5;
buffer = 5;

base_h = nominal_thickness + depth;
base_l = buffer + l2 + buffer;
base_w = buffer + w1 + buffer + w2 + buffer;

overhang_h = base_h + buffer;

difference() {
    
// positives:
union() {
    //base
    color("gray")
    cube([base_w,base_l,base_h]);

    //overhang
    color("gray")
    cube([base_w,nominal_thickness,overhang_h]);
}
// negatives:

//devices
translate([0,0,depth])
union() {
    // preamp
    preamp_h = 50;
    color("red")
    translate([base_l-buffer*2, buffer, -preamp_h])
    cube([142.5, 72, preamp_h]);

    // switch
    switch_h = 50;
    color("black")
    translate([buffer, buffer, -preamp_h])
    cube([95, 104, switch_h]);
}

}