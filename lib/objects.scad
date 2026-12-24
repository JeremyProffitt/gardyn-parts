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

// Sideways V2, from gardyn-cap-v2.scad. X follows the original cap Z.
// Each band is [start, length, diameter] in mm, measured from the closed face.
v2_back_mm = [0,4,54.2];
v2_lip_mm = [4,2,56.3];
v2_rim_mm = [6,8,51.7];
gardyn_v2_dia_mm = v2_lip_mm[2];
gardyn_v2_h_mm = v2_rim_mm[0]+v2_rim_mm[1];
v2_tab_radius_mm = 6;
v2_scallop_radius_mm = gardyn_v2_dia_mm*0.6;
v2_scallop_start_mm = 9;

// Real seated part for visual checks. The crossbar lies along Y.
module gardyn_v2() {
    translate([0,gardyn_v2_dia_mm/2,gardyn_v2_dia_mm/2])
        rotate([0,90,0]) import("../build/gardyn-cap-v2.stl");
}

// Negative of the outer V2 solids on edge. The open socket is swept clear
// during vertical insertion. Each band extends c beyond both axial faces.
// Lift the arc centers by c so the flange rests on the floor at half depth.
module gardyn_v2_clearance(c=object_clearance_mm) {
    radius_mm = gardyn_v2_dia_mm/2;
    span_mm = gardyn_v2_dia_mm+2*c;
    translate([0,radius_mm,radius_mm]) difference() {
        union() {
            for (band=[v2_back_mm,v2_lip_mm,v2_rim_mm])
                translate([band[0]-c,0,c]) rotate([0,90,0])
                    cylinder(d=band[2]+2*c,h=band[1]+2*c,$fn=128);
            // Rounded recesses for the two ends of the horizontal crossbar.
            translate([v2_tab_radius_mm,0,0]) rotate([90,0,0])
                cylinder(r=v2_tab_radius_mm+c,h=span_mm,center=true,$fn=64);
        }
        // V2 has a concave open rim. Shrink its bore to leave clearance.
        translate([v2_scallop_start_mm+v2_scallop_radius_mm,0,0])
            cylinder(r=v2_scallop_radius_mm-c,h=span_mm,center=true,$fn=128);
    }
}
