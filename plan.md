# Gardyn V2 holder

## Locked decisions (user-confirmed; do not revisit)
2026-12-24 - "The v2, I need you to create a storage holder for them, 9 inches wide, and hold atleast 30, and the v2 lid needs to sit 1/2 way into the holder"

2026-12-24 - "create it then open in bambulabs to print using sparkle black pla on my h3c"

2026-12-24 - "um, no, the bottons need to match the contour of the lid, with 1mm clearan e on all sides, try again"

2026-12-24 - "yeah, stil not right, the holder shoudl be a negative cut out of the holder on it's side, with cut outs foer the lip, etc"

## Verified facts
C:/dev/gardyn-parts/build/gardyn-cap-v2.stl measures 56.281 x 56.281 x 13.981 mm. Live H3C 9-Baller has GFA08 #2D2B28 in 32-5.

## holder-design — store lids upright
### tray-fit — verify mesh and profile
- [x] tray-export — build in C:/dev/gardyn-parts with OpenSCAD on PATH. Require exit 0.
- [x] slice-check — require Studio exit 0 and a single standard 0.4 mm filament.

## Stop conditions (only these)
Do not start a print or close another project. Stop for missing printer or material.

## Execution log
2026-12-24 - lip-fit replaced the single arc with the side profile from gardyn-cap-v2.scad. Re-slice passed at 36134 seconds and 371.74 g. Physical fit untested.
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
w,depth,h=[max(a)-min(a) for a in zip(*v)]
assert abs(depth-190.9)<.001 and abs(w-228.6)<.001 and abs(h-32.15)<.001
assert abs(h-4-max(y for x,y,z in lid))<.01
web=(228.6-160)/11
# Check a center section in every pocket. X is relative to the lid back.
for i in range(10):
 for j in range(3):
  ox=web+1+i*(web+16)
  oy=33.15+j*62.3
  pts=[(x-ox,y-oy,z) for x,y,z in v if abs(x-ox-7)<8.1 and abs(y-oy)<29.2]
  assert abs(max(x for x,y,z in pts)-15)<.001 and abs(min(x for x,y,z in pts)+1)<.001
  assert abs(max(y for x,y,z in pts)-29.15)<.001 and abs(min(y for x,y,z in pts)+29.15)<.001
  for a,b in [(-1,5.05),(3,4),(7,4),(10,6.30),(10,32.15)]:
   assert any(abs(x-a)<.002 and abs(y)<.002 and abs(z-b)<.002 for x,y,z in pts),(a,b)
# Test vertical insertion against the top surface of the first pocket.
# The same negative is used at each seat. Ignore vertical faces.
grid=collections.defaultdict(list)
for t in m:
 (a,b,g),(c,d,k),(e,f,n)=t
 det=(d-f)*(a-e)+(e-c)*(b-f)
 if det<=0: continue
 for i in range(max(6,int(min(a,c,e))),min(23,int(max(a,c,e))+1)):
  for j in range(max(4,int(min(b,d,f))),min(63,int(max(b,d,f))+1)):
   grid[i,j].append((a,b,g,c,d,k,e,f,n,det))
def top(x,y):
 for a,b,g,c,d,k,e,f,n,det in grid[int(x),int(y)]:
  u=((d-f)*(x-e)+(e-c)*(y-f))/det
  q=((f-b)*(x-e)+(a-e)*(y-f))/det
  if min(u,q,1-u-q)>=-1e-8: return u*g+q*k+(1-u-q)*n
 raise AssertionError((x,y))
gaps=[32.15-x-top(web+1+z,33.15+y) for x,y,z in lid if x>=0]
assert min(gaps)>=-0.001
print(w,depth,h,'30 stepped seats',len(gaps),'lower lid vertices',min(gaps))

```

An unsliced intermediate failed Studio reload slicing (-100). Rebuilt directly from the STL with full H3C machine, process and filament profiles. Sliced and reloaded successfully. Repeat from build with a fresh output filename.

    "C:/Program Files/Bambu Studio/bambu-studio.exe" --slice 0 --export-3mf reslice.3mf gardyn-v2-lip-fit-H3C-Sparkle.3mf

Passed with 371.74 g, 36144 seconds, 30 stepped seats and 5823 lower V2 vertices checked, zero supports. Studio title confirmed. Saved device preference left unchanged because an unsaved shelf project was open.
