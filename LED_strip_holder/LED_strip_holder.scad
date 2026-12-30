use <detail/mock.scad>
include <m3d/all.scad>

module holder()
{
  screw_d1 = 8.9 + 0.3;
  screw_d2 = 4.5 + 0.4;
  screw_dh = 4.0 + 0.2;
  length   = screw_d1 + 2*1;
  groove   = 3*screw_d1;
  screw_thread_extra = 0.6; // some more space, as the bridge may sag a bit

  space_top = 1;
  wall_top  = max(screw_dh + 1, 10);
  wall_side = 1.5;
  cut_h     = 1.1;
  cut_d     = 2.0;
  span      = 28.5;
  h_int     = 7 + 0.9;

  profile_ext = [span + 2*wall_side, h_int + wall_side + space_top + wall_top];
  profile_int = profile_ext - [2*wall_side, wall_top];

  module profile()
  {
    ext = profile_ext;
    int = profile_int;
    // main block
    difference()
    {
      translate([-ext.x/2, -wall_side])
        square(ext);
      translate([-int.x/2, -wall_side])
        square(int);
    }
    // comb
    difference()
    {
      // bars
      union()
      {
        translate([-int.x/2, -wall_side])
          square([int.x, wall_side]);
        translate([-int.x/2, cut_h])
          square([int.x, wall_side]);
      }
      // remove center part
      blk = int.x - 2*cut_d;
      translate([-blk/2, -wall_side])
        square([blk, int.y]);
    }
  }

  module screw_hole()
  {
    rotate([-90, 0, 0])
    {
      // bottom cone-part
      hull()
        for(dir=[-1,+1])
          translate([dir*(groove/2 - screw_d1/2), 0])
          {
            translate([0, 0, -eps])
              cylinder(d=screw_d1, h=eps, $fn=fn(50));
            translate([0, 0, 0])
              cylinder(d1=screw_d1, d2=screw_d2, h=screw_dh, $fn=fn(50));
          }
      // threaded part
      hull()
        for(dir=[-1,+1])
          translate([dir*(groove/2 - screw_d1/2), 0])
            cylinder(d=screw_d2 + screw_thread_extra, h=screw_dh + wall_top + 2*eps, $fn=fn(50));
    }
  }

  difference()
  {
    linear_extrude(length)
      profile();
    translate([0, profile_int.y - wall_side, length/2])
      screw_hole();
  }

  %if($preview)
    profile_mock(length);
}


holder();
