// whisky-glass-cover v1.1
cover_outer_diam = 50;
glass_outer_diam = 46.25; //1.0 = 46.5
glass_inner_diam = 43.25; //1.0 = 43.0
disc_height = 10;
trench_depth = 8.5;
trench_offset = 1;

module ring(height, outer_diam, inner_diam) {
  difference() {
    cylinder(h=height, r=outer_diam/2, center=true, $fn=100); 
    translate([0,0,0])
    cylinder(h=height+2, r=inner_diam/2, center=true, $fn=100);     
  }
}

difference() {
    cylinder(h=disc_height, r=cover_outer_diam/2, center=true, $fn=100);
    color("red")
    translate([0,0,trench_offset])
    ring(trench_depth, glass_outer_diam, glass_inner_diam);
}
