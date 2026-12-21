include <m3d/all.scad>

h     = 15;   // 18.5 max
d     = 3.8;  // M3 with plenty space
width = 11;   // 12.0 max
span   = 40;
length = span + 2*width/2;

module mount()
{
  difference()
  {
    translate(-1/2*[width, length, 0])
      side_rounded_cube([width, length, h], 1, $fn=fn(30));
    for(dir=[-1, 0, +1])
      translate([0, dir*span/2, -eps])
        cylinder(d=d, h=h+2*eps, $fn=fn(50));
  }
  //ti_cnck_m3_standard

}

mount();
