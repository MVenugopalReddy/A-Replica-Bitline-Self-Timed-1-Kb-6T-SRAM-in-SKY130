#!/usr/bin/env python3
"""Generate a Magic script that tiles the 6T cell (sram6t_t) into an R x C array,
plus the matching schematic netlist for LVS.  Usage: python3 gen_array.py ROWS COLS"""
import sys
R, C = int(sys.argv[1]), int(sys.argv[2])
W, H = 3.92, 5.40            # cell pitch (um), from the FIXED_BBOX of sram6t_t
X0, Y0 = 0.20, -1.00         # lower-left corner of the cell boundary (cell coordinates)
name = f'sram_array_{R}x{C}'
L = [f'load {name} -force', 'snap internal']
for r in range(R):
    for c in range(C):
        L.append(f'getcell sram6t_t child {X0}um {Y0}um parent {c*W:.2f}um {r*H:.2f}um')
def port(net, layer, x0, y0, x1, y1, n):
    L.extend([f'box {x0:.3f}um {y0:.3f}um {x1:.3f}um {y1:.3f}um', f'paint {layer}', f'label {net} c {layer}', f'port make {n}'])
n = 1
for c in range(C):     # bit-line pins at the top of each column
    ox = c*W - X0
    port(f'BL{c}',  'locali', ox+0.30, R*H-0.20, ox+0.47, R*H, n); n += 1
    port(f'BLB{c}', 'locali', ox+3.85, R*H-0.20, ox+4.02, R*H, n); n += 1
for r in range(R):     # word-line pins at the left of each row
    oy = r*H - Y0
    port(f'WL{r}', 'poly', 0.00, oy-0.88, 0.15, oy-0.73, n); n += 1
# ---- power straps on metal2 at the left edge: tie the VDD and GND rails of all rows together ----
L += [f'box -1.10um 0um -0.80um {R*H:.3f}um', 'paint metal2', f'box -0.60um 0um -0.30um {R*H:.3f}um', 'paint metal2']
for r in range(R):
    oy = r*H - Y0
    L += [f'box -1.10um {oy+3.79:.3f}um 0.20um {oy+4.12:.3f}um', 'paint metal1',
          f'box -1.08um {oy+3.825:.3f}um -0.82um {oy+4.085:.3f}um', 'paint via1',
          f'box -0.60um {oy+0.45:.3f}um 0.20um {oy+0.78:.3f}um', 'paint metal1',
          f'box -0.58um {oy+0.485:.3f}um -0.32um {oy+0.745:.3f}um', 'paint via1']
L += [f'box -1.10um 0.10um -0.80um 0.40um', 'label VDD c metal2', f'port make {n}',
      f'box -0.60um 0.10um -0.30um 0.40um', 'label GND c metal2', f'port make {n+1}']
L += ['select top cell', 'expand', 'drc check', 'drc catchup', 'puts "DRC_COUNT [drc list count total]"', 'puts [drc listall why]',
      f'save {name}', 'extract all', 'ext2spice lvs', 'ext2spice', 'quit -noprompt']
open(f'{name}.tcl', 'w').write('\n'.join(L) + '\n')
# ---- schematic netlist for LVS ----
pins = ' '.join([f'BL{c} BLB{c}' for c in range(C)] + [f'WL{r}' for r in range(R)] + ['VDD', 'GND'])
S = [f'* schematic of {R}x{C} array of 01_6t_sram_cell', f'.subckt {name}_sch {pins}']
for r in range(R):
    for c in range(C):
        S.append(f'Xr{r}c{c} BL{c} BLB{c} WL{r} VDD GND 01_6t_sram_cell')
S.append('.ends')
open(f'{name}_sch.spice', 'w').write('\n'.join(S) + '\n')
print(f'Wrote {name}.tcl and {name}_sch.spice  ({R*C} cells, {C*W:.2f} x {R*H:.2f} um)')
