include <m3d/all.scad>

module ff()
{
  h_total = 70;
  h_cone = 15;
  h_base = h_total - h_cone;
  d = 15;
  $fn=fn(50);
  translate([0, 0, h_base])
    cylinder(d1=d, d2=0.5, h=h_cone);
  cylinder(d=d, h=h_base);
}


ff();
