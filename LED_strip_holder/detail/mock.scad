include <../m3d/all.scad>

module profile_mock(l)
{
  wall  = 0.9; // 0.85..0.95
  shelf = 2.9; // 2.8..3.0
  h = 7;
  span_bottom = 28.25;
  span_top = span_bottom - 2*shelf;

  module profile()
  {
    sbe = span_bottom - 2*shelf;
    sbi = sbe - 2*wall;
    difference()
    {
      translate([-span_bottom/2, 0])
        square([span_bottom, wall + h]);
      // inner cut
      translate([-sbi/2, 0])
        square([sbi, wall + h - wall]);
      // shelf right
      translate([sbe/2, wall])
        square([shelf, h]);
      // shelf right
      translate([-sbe/2 - shelf, wall])
        square([shelf, h]);
    }
  }

  linear_extrude(l)
    profile();
}

profile_mock(l=20);
