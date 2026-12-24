# Gardyn V2 countertop holder

Stand one cap on edge in each pocket with its round face toward the short end of the tray. Keep both tabs horizontal. Lift straight up. Half the diameter stays above the rim.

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
| radius_mm | 29.15 | Circular seat radius |
| width_mm (cutter) | 16 | Slot width |
| gardyn_v2_tab_radius_mm | 6 | Crossbar end radius |
| relief_mm | 7 | Straight entry for tabs |
| corner_mm | 4 or 0 | Outside radius for export or preview |

    Top (10 columns)       Front (one slot)    Side (one row)
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]     | |             .---.
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]    #| |#          #/     \#
    [ ][ ][ ][ ][ ][ ][ ][ ][ ][ ]    #|_|#          #\_____ /#
                                      #####          #########

## Components

- body forms the footprint at the origin. Its size is 228.6 x 190.9 x 32.15 mm.
- seats places a 10 by 3 array above the 4 mm floor.
- slots cuts curved 16 x 58.3 x 28.15 mm pockets starting at X 6.236, Y 4, Z 4.
- assembly subtracts slots from body.
- assembly_colored shows reference envelopes in the tray.
- debug_axes marks the origin.

## Printing

Print flat with the pockets up. Use Bambu PLA Sparkle, a standard 0.4 mm nozzle, 0.20 mm Standard and 15% infill. No supports. Check the physical fit after printing.

## Changelog

2026-12-24 - Curved 30-cap holder. The arc center is 1 mm above the rim so the lid settles onto the bottom with half exposed.
