# Gardyn V2 holder

## Locked decisions (user-confirmed; do not revisit)
2026-12-24 - "The v2, I need you to create a storage holder for them, 9 inches wide, and hold atleast 30, and the v2 lid needs to sit 1/2 way into the holder"

2026-12-24 - "create it then open in bambulabs to print using sparkle black pla on my h3c"

2026-12-24 - "um, no, the bottons need to match the contour of the lid, with 1mm clearan e on all sides, try again"

## Verified facts
C:/dev/gardyn-parts/build/gardyn-cap-v2.stl measures 56.281 x 56.281 x 13.981 mm. Live H3C 9-Baller has GFA08 #2D2B28 in 32-5.

## holder-design — store lids upright
### tray-fit — verify mesh and profile
- [x] tray-export — build in C:/dev/gardyn-parts with OpenSCAD on PATH. Require exit 0.
- [x] slice-check — require Studio exit 0 and a single standard 0.4 mm filament.

## Stop conditions (only these)
Do not start a print or close another project. Stop for missing printer or material.

## Execution log
2026-12-24 - Export commands passed using C:/Program Files/OpenSCAD/openscad.com.

    openscad -D enable_edge_rounding=true --export-format=binstl -o build/gardyn-v2-holder.stl gardyn-v2-holder.scad
    openscad -D enable_edge_rounding=true --autocenter --viewall --camera=0,0,0,55,0,45,0 --imgsize=1000,750 -o build/gardyn-v2-holder_front.png gardyn-v2-holder.scad
    openscad -D enable_edge_rounding=true --autocenter --viewall --camera=0,0,0,55,0,225,0 --imgsize=1000,750 -o build/gardyn-v2-holder_rear.png gardyn-v2-holder.scad

Run with Python from C:/dev/gardyn-parts/build to repeat the mesh check. Passed with 30 seats and 28.15 mm depth.

```python
import struct,collections
def mesh(f):
 b=open(f,'rb').read()
 return [tuple(struct.unpack_from('<3f',b,i+j) for j in (12,24,36)) for i in range(84,len(b),50)]
m=mesh('gardyn-v2-holder.stl')
edges=collections.Counter((t[i-1],t[i]) for t in m for i in range(3))
assert all(n==1 and edges[b,a]==1 for (a,b),n in edges.items())
import math
v=set(p for t in m for p in t)
lid=set(p for t in mesh('gardyn-cap-v2.stl') for p in t)
w,d,h=[max(a)-min(a) for a in zip(*v)]
assert abs(w-228.6)<.001 and abs(h-32.15)<.001
assert abs(h-4-max(y for x,y,z in lid))<.01
web=(228.6-160)/11
for i in range(10):
 for j in range(3):
  cx=web+8+i*(web+16)
  cy=33.15+j*62.3
  pts=[(x-cx,y-cy,z) for x,y,z in v if abs(x-cx)<8.1 and abs(y-cy)<29.2]
  assert abs(max(x for x,y,z in pts)-8)<.001 and abs(min(x for x,y,z in pts)+8)<.001
  assert abs(max(y for x,y,z in pts)-29.15)<.001 and abs(min(y for x,y,z in pts)+29.15)<.001
  arc=[math.hypot(y,z-33.15) for x,y,z in pts if z<25.149]
  assert len(arc)>180 and max(abs(r-29.15) for r in arc)<.001
  assert abs(min(z for x,y,z in pts)-4)<.001
for x,y,z in lid:
 assert abs(z-7)<=7 and abs(y)<=28.15
 if x < -6: assert math.hypot(x,y)<=28.15
print(w,d,h,'30 curved pockets verified')
```

An unsliced intermediate failed Studio reload slicing (-100). Rebuilt directly from the STL with full H3C machine, process and filament profiles. Sliced and reloaded successfully. Repeat from build with a fresh output filename.

    "C:/Program Files/Bambu Studio/bambu-studio.exe" --slice 0 --export-3mf reslice.3mf gardyn-v2-curved-H3C-Sparkle.3mf

Passed with 347.58 g, 31015 seconds, 30 curved seats with a 29.15 mm radius, zero supports. Studio title confirmed. Saved device preference left unchanged because an unsaved shelf project was open.
