
$fn=100;
rod_d=8;
render_margin=1;
jig_h=14.5; //vice grips h
jig_w_pad=2;
jig_w=rod_d/2+jig_w_pad;
rod_l=50;
rod_pad=50; //fill remainder of vice
jig_l=rod_l+rod_pad;
difference() {
translate([jig_w/2,0,0])
cube([jig_w, jig_l, jig_h], true);
color("red")
rotate([90,0,0])
translate([0,0,-(jig_l-rod_l)/2+rod_pad+render_margin/2])
cylinder(rod_l+render_margin, rod_d/2, rod_d/2, true);
}