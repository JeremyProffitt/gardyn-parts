# Gardyn V2 countertop holder

Stand one cap on edge in each pocket with its round face toward the short end of the tray. With the 9-inch edge toward you, face the closed back left and the open rim right. Keep both tabs horizontal. Lift straight up. Half the diameter stays above the rim.

| Parameter (mm) | Value | Purpose |
|---|---:|---|
| width_mm | 228.6 | Overall width |
| depth_mm | 190.9 | Three rows |
| height_mm | 32.15 | Base plus half the flange |
| wall_thickness_mm | 4 | Floor, end walls and row dividers |
| object_clearance_mm | 1 | Nominal clearance per face and on the radius |
| gardyn_v2_dia_mm | 56.3 | Nominal flange diameter |
| gardyn_v2_h_mm | 14 | Cap thickness |
| slot_width_mm | 16 | Opening across X |
| slot_depth_mm | 58.3 | Opening along Y |
| web_mm | 6.236 | Equal side walls and column dividers |
| v2_back_mm | 0, 4, 54.2 | Start, length and diameter of back |
| v2_lip_mm | 4, 2, 56.3 | Lip, same order. The groove spans X 3 to 7 relative to the back |
| v2_rim_mm | 6, 8, 51.7 | Open rim, same order |
| v2_tab_radius_mm | 6 | Round tab ends |
| v2_scallop_radius_mm | 33.78 | Concave rim radius before clearance |
| v2_scallop_start_mm | 9 | Deepest cut from the back |
| radius_mm | 28.15 | Axis height above the floor |
| span_mm | 58.3 | Clearance cutter span |
| corner_mm | 4 or 0 | Outside radius for export or preview |

    Top (10 columns)       Front (one slot)    Side (one row)
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]     | |             .---.
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]    #| |#          #/     \#
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]    #|_|#          #\_____ /#
                                      #####          #########

## Components

- body forms the footprint at the origin. Its size is 228.6 x 190.9 x 32.15 mm.
- seats places a 10 by 3 array above the 4 mm floor.
- slots cuts stepped 16 x 58.3 x 28.15 mm pockets starting at X 6.236, Y 4, Z 4.
- assembly subtracts slots from body.
- assembly_colored shows the V2 STL in the tray.
- debug_axes marks the origin.

At the center, the back, lip and rim rest on separate curves. The 1 mm allowance applies to each side and radius before the lid settles onto the bearing surfaces. The open socket stays clear so the lid lifts straight out.

    Section along X
     back   lip   rim
     ____         ____
         |_______|

[Seated and empty center sections](build/gardyn-v2-lip-section.png)

## Printing

Print flat with the pockets up. Use Bambu PLA Sparkle, a standard 0.4 mm nozzle, 0.20 mm Standard and 15% infill. No supports. Check the physical fit after printing.

## Changelog

2026-12-24 - Matched the back, flange, rim scallop and tabs.

2026-12-24 - Curved 30-cap holder. The arc center is 1 mm above the rim so the lid settles onto the bottom with half exposed.
