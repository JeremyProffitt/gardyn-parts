/**
 * X right, Y back, Z up. Origin at front left bottom of base bounds.
 * Component index    Origin             Size mm                 Connection
 * body               0,0,0              228.6 x 190.9 x 32.15   table
 * slots              web,4,4            16 x 58.3 x 28.15       cut into body
 */
include <lib/objects.scad>
columns = 10;
rows = 3;
width_mm = 228.6;
slot_width_mm = gardyn_v2_h_mm + 2*object_clearance_mm;
slot_depth_mm = gardyn_v2_dia_mm + 2*object_clearance_mm;
web_mm = (width_mm-columns*slot_width_mm)/(columns+1);
depth_mm = rows*slot_depth_mm+(rows+1)*wall_thickness_mm;
height_mm = wall_thickness_mm+gardyn_v2_dia_mm/2;
enable_edge_rounding = false;
corner_mm = enable_edge_rounding ? wall_thickness_mm : 0;
assert(web_mm >= wall_thickness_mm);

// Full table footprint at origin. Round vertical corners only to keep the base flat.
module body() {
    linear_extrude(height_mm)
        translate([corner_mm,corner_mm]) offset(r=corner_mm,$fn=64)
            square([width_mm-2*corner_mm,depth_mm-2*corner_mm]);
}
// Center each cap envelope between webs. The floor supports its lowest point.
module seats() {
    for (i=[0:columns-1], j=[0:rows-1])
        translate([web_mm+i*(web_mm+slot_width_mm)+object_clearance_mm,
                   wall_thickness_mm+j*(wall_thickness_mm+slot_depth_mm)+object_clearance_mm,
                   wall_thickness_mm]) children();
}
// Stepped V2 negatives run along X. The lowest tangent is at the 4 mm floor.
module slots() {
    seats() gardyn_v2_clearance();
}
// One connected tray with a continuous floor and full-height partitions.
module assembly() {
    difference() { body(); slots(); }
}
// Preview only. Actual V2 lids extend half a diameter above the tray.
module assembly_colored() {
    color("DimGray") assembly();
    color("SteelBlue") seats() gardyn_v2();
}
// Origin reference, three unit-radius axes.
module debug_axes(length=50) {
    color("red") rotate([0,90,0]) cylinder(h=length,r=1);
    color("green") rotate([-90,0,0]) cylinder(h=length,r=1);
    color("blue") cylinder(h=length,r=1);
}
assembly();
