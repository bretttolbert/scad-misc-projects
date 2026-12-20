$fn=100;

d_outer=88.9; // std outer diam of sch 40 3" PVC
d_inner=77.37; // measured inner diam of sch 40 3" PVC

// outer (the very bottom)
h_outer=6;
r_outer=d_outer/2;
color("red")
cylinder(h_outer, r_outer, r_outer);


// inner (the upper part)
h_inner=6;
r_inner=d_inner/2;
translate([0,0,h_outer])
cylinder(h_inner, r_inner, r_inner);

