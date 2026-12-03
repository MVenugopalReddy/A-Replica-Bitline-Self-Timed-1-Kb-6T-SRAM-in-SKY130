#!/usr/bin/env python3
"""Tile the compact cell sram6t_c into an R x C array.
Rows alternate normal / flipped (mirror about the shared boundary), so neighbouring rows share
BL/BLB, VDD and GND contacts.  Tap rows at the bottom and top tie the p-substrate to GND and the
n-well stripes to VDD; metal1 buses join all GND and all VDD metal2 columns.
Usage: python3 gen_array_c.py ROWS COLS"""
import sys, json
R, C = int(sys.argv[1]), int(sys.argv[2])
g = json.load(open('cellgeo.json')); WC, H, col, nw = g['WC'], g['H'], g['cols'], g['nw']
name = f'sram_c_{R}x{C}'
L = [f'load {name} -force', 'snap internal']
def paint(l, x0, y0, x1, y1): L.extend([f'box {x0:.3f}um {y0:.3f}um {x1:.3f}um {y1:.3f}um', f'paint {l}'])
for r in range(R):
    for c in range(C):
        if r % 2 == 0: L.append(f'getcell sram6t_c child 0um 0um parent {c*WC:.3f}um {r*H:.3f}um')
        else:          L.append(f'getcell sram6t_c v child 0um 0um parent {c*WC:.3f}um {(r+1)*H:.3f}um')
TOP = R*H
# ---- tap + bus rows: bottom (below y=0) and top (above y=TOP) ----
def tap_row(y_tap, y_bus_g, y_bus_v, side):
    # side=-1 bottom, +1 top ; nwell stripes extended to cover the n-taps
    for c in range(C):
        ox = c*WC
        for key in ('GL', 'GR'):          # p-substrate taps under the GND columns
            x0, x1 = col[key]; cx = (x0+x1)/2
            paint('psubdiff', cx-0.21, y_bus_g-0.165, cx+0.21, y_bus_g+0.165)
            paint('psubdiffcont', cx-0.085+ox, y_bus_g-0.085, cx+0.085+ox, y_bus_g+0.085) if False else None
        for key in ('VL', 'VR'):
            pass
    return
L_extra = []
def stack_tap(kind, cx, y):
    d = 'psubdiff' if kind == 'p' else 'nsubdiff'; ct = 'psubdiffcont' if kind == 'p' else 'nsubdiffcont'
    paint(d, cx-0.21, y-0.165, cx+0.21, y+0.165)
    paint(ct, cx-0.085, y-0.085, cx+0.085, y+0.085)
    paint('locali', cx-0.165, y-0.085, cx+0.165, y+0.085)
    paint('mcon', cx-0.085, y-0.085, cx+0.085, y+0.085)
    paint('via1', cx-0.13, y-0.13, cx+0.13, y+0.13)
for side in ('bot', 'top'):
    if side == 'bot': yg, yv, ylo, yhi = -0.75, -1.45, -1.80, 0.0
    else:             yg, yv, ylo, yhi = TOP+0.75, TOP+1.45, TOP, TOP+1.80
    paint('metal1', -0.2, yg-0.165, C*WC+0.2, yg+0.165)          # GND bus
    paint('metal1', -0.2, yv-0.165, C*WC+0.2, yv+0.165)          # VDD bus
    for c in range(C):
        ox = c*WC
        for key in ('BL', 'BLB', 'GL', 'GR', 'VL', 'VR'):        # extend metal2 columns over the tap rows
            x0, x1 = col[key]; paint('metal2', ox+x0, ylo, ox+x1, yhi)
        for key in ('GL', 'GR'):
            x0, x1 = col[key]; stack_tap('p', ox+(x0+x1)/2, yg)
        for key in ('VL', 'VR'):
            x0, x1 = col[key]; stack_tap('n', ox+(x0+x1)/2, yv)
        paint('nwell', ox+nw[0], ylo, ox+nw[1], yhi)              # n-well stripe continues to the n-taps
for c in range(C):
    ox = c*WC
    L.extend([f'box {ox+col["BL"][0]:.3f}um {TOP+1.6:.3f}um {ox+col["BL"][1]:.3f}um {TOP+1.8:.3f}um', f'label BL{c} c metal2', 'port make',
              f'box {ox+col["BLB"][0]:.3f}um {TOP+1.6:.3f}um {ox+col["BLB"][1]:.3f}um {TOP+1.8:.3f}um', f'label BLB{c} c metal2', 'port make'])
for r in range(R):
    y = r*H + (0.48 if r % 2 == 0 else H-0.48)
    L.extend([f'box 0.07um {y-0.05:.3f}um 0.30um {y+0.05:.3f}um', 'paint metal1', f'label WL{r} c metal1', 'port make'])
L.extend(['box -0.2um -0.80um 0.0um -0.70um', 'label GND c metal1', 'port make', 'box -0.2um -1.50um 0.0um -1.40um', 'label VDD c metal1', 'port make'])
pins = [f'BL{c}' for c in range(C)] + [f'BLB{c}' for c in range(C)] + [f'WL{r}' for r in range(R)] + ['VDD', 'GND']
L.extend([f'port {p} make' if False else '' for p in []])
L += ['select top cell', 'expand', 'drc check', 'drc catchup', 'puts "DRC_COUNT [drc list count total]"', 'puts [drc listall why]',
      f'save {name}', 'extract all', 'ext2spice lvs', 'ext2spice', 'quit -noprompt']
open(f'build_{name}.tcl', 'w').write('\n'.join(x for x in L if x) + '\n')
S = [f'.subckt {name}_sch ' + ' '.join(pins)]
for r in range(R):
    for c in range(C): S.append(f'Xr{r}c{c} BL{c} BLB{c} WL{r} VDD GND 01_6t_sram_cell')
S.append('.ends')
open(f'{name}_sch.spice', 'w').write('\n'.join(S) + '\n')
print(f'{name}: {C*WC:.2f} x {R*H:.2f} um core ({R*C} cells)')
