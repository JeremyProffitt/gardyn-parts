/**
 * objects.scad — Reference library of real-world objects this project mounts,
 * holds, or designs around. Import into a part with:
 *
 *     use <lib/objects.scad>          // brings modules into scope
 *     include <lib/objects.scad>      // also brings constants into scope
 *
 * Conventions:
 *   - Coordinate system matches the project: X=width, Y=depth, Z=height.
 *   - Each object's origin is the front-left-bottom of its bounding box,
 *     so it lines up with the project's "front-left-bottom" origin convention.
 *   - Each object exposes:
 *       <name>_w_mm, <name>_d_mm, <name>_h_mm   (or _dia_mm / _h_mm for cylinders)
 *       module <name>(color_name = "<default>") — draws a placeholder solid
 *   - Placeholders are bounding-box-accurate solids, NOT cosmetic models.
 *     Their job is to validate clearances and mounting geometry in assemblies.
 *
 * OBJECT INDEX
 *
 * | Object | Module | Bounding mm | Notes |
 * |--------|--------|-------------|-------|
 * | V2 on edge | gardyn_v2 | 14 x 56.3 x 56.3 | Flange vertical |
 *
 * Each object also exposes a `<name>_clearance(c = object_clearance_mm)` module
 * that returns the placeholder inflated by `c` on every face. Subtract this
 * from your part to get a pocket with the project-standard gap baked in.
 */

// ===========================================
// DESIGN STANDARDS (project-wide defaults)
// ===========================================

// Default wall thickness for printable parts.
wall_thickness_mm = 4;

// Standard slip-fit clearance around real-world objects (per face).
object_clearance_mm = 1;

// Nominal envelope from gardyn-cap-v2.scad, axis along X, origin at box minimum.
gardyn_v2_dia_mm = 56.3;
gardyn_v2_h_mm = 14;
module gardyn_v2() {
    translate([0,gardyn_v2_dia_mm/2,gardyn_v2_dia_mm/2])
        rotate([0,90,0]) cylinder(d=gardyn_v2_dia_mm,h=gardyn_v2_h_mm,$fn=128);
}
// Horizontal ends of the 12 mm crossbar reach the flange width.
gardyn_v2_tab_radius_mm = 6;
// Radius and both flat faces get clearance c. The cap settles by c under
// gravity. Extend the mouth past the crossbar ends for that seated position.
module gardyn_v2_clearance(c=object_clearance_mm) {
    radius_mm = gardyn_v2_dia_mm/2 + c;
    width_mm = gardyn_v2_h_mm + 2*c;
    relief_mm = gardyn_v2_tab_radius_mm + c;
    translate([-c,gardyn_v2_dia_mm/2,gardyn_v2_dia_mm/2]) {
        translate([0,0,c]) rotate([0,90,0])
            cylinder(r=radius_mm,h=width_mm,$fn=256);
        translate([0,-radius_mm,-relief_mm])
            cube([width_mm,2*radius_mm,2*relief_mm]);
    }
}
