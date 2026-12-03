#!/usr/bin/env python3
"""Replica bit-line column: 32 compact cells in one column (rows mirrored like the array).
Rows 0..K-1 use sram6t_r (stores 0, WL -> RWL rail on the left), the other rows use sram6t_d
(WL -> GND rail on the right).  Tap rows + GND/VDD buses as in the array.
Usage: python3 gen_replica_col.py K   -> build_replica_col.tcl, replica_col_sch.spice"""
import sys, json
K = int(sys.argv[1]) if len(sys.argv) > 1 else 12
R = 32
g = json.load(open('cellgeo.json')); WC, H, col, nw = g['WC'], g['H'], g['cols'], g['nw']
name = 'replica_col'
L = [f'load {name} -force', 'snap internal']
def paint(l, x0, y0, x1, y1): L.extend([f'box {x0:.3f}um {y0:.3f}um {x1:.3f}um {y1:.3f}um', f'paint {l}'])
for r in range(R):
    cell = 'sram6t_r' if r < K else 'sram6t_d'
    if r % 2 == 0: L.append(f'getcell {cell} child 0um 0um parent 0um {r*H:.3f}um')
    else:          L.append(f'getcell {cell} v child 0um 0um parent 0um {(r+1)*H:.3f}um')
TOP = R*H
paint('metal1', -0.30, 0.0, -0.10, TOP)                    # RWL rail (left)
paint('metal1', WC+0.10, -0.915, WC+0.30, TOP+0.915)       # GND rail (right), joins both GND buses
def stack_tap(kind, cx, y):
    d = 'psubdiff' if kind == 'p' else 'nsubdiff'; ct = 'psubdiffcont' if kind == 'p' else 'nsubdiffcont'
    paint(d, cx-0.21, y-0.165, cx+0.21, y+0.165); paint(ct, cx-0.085, y-0.085, cx+0.085, y+0.085)
    paint('locali', cx-0.165, y-0.085, cx+0.165, y+0.085); paint('mcon', cx-0.085, y-0.085, cx+0.085, y+0.085)
    paint('via1', cx-0.13, y-0.13, cx+0.13, y+0.13)
for side in ('bot', 'top'):
    if side == 'bot': yg, yv, ylo, yhi = -0.75, -1.45, -1.80, 0.0
    else:             yg, yv, ylo, yhi = TOP+0.75, TOP+1.45, TOP, TOP+1.80
    paint('metal1', -0.50, yg-0.165, WC+0.30, yg+0.165)
    paint('metal1', -0.50, yv-0.165, WC+0.50, yv+0.165)
    for key in ('BL', 'BLB', 'GL', 'GR', 'VL', 'VR'):
        x0, x1 = col[key]; paint('metal2', x0, ylo, x1, yhi)
    for key in ('GL', 'GR'): x0, x1 = col[key]; stack_tap('p', (x0+x1)/2, yg)
    for key in ('VL', 'VR'): x0, x1 = col[key]; stack_tap('n', (x0+x1)/2, yv)
    paint('nwell', nw[0], ylo, nw[1], yhi)
def pin(net, layer, x0, y0, x1, y1):
    L.extend([f'box {x0:.3f}um {y0:.3f}um {x1:.3f}um {y1:.3f}um', f'paint {layer}', f'label {net} c {layer}', 'port make'])
pin('RBL', 'metal2', col['BL'][0], TOP+1.6, col['BL'][1], TOP+1.8)
pin('RBLB', 'metal2', col['BLB'][0], TOP+1.6, col['BLB'][1], TOP+1.8)
pin('RWL', 'metal1', -0.30, 1.0, -0.10, 1.2)
pin('GND', 'metal1', -0.50, -0.80, -0.30, -0.70)
pin('VDD', 'metal1', -0.50, -1.50, -0.30, -1.40)
L += ['select top cell', 'expand', 'drc check', 'drc catchup', 'puts "DRC_COUNT [drc list count total]"', 'puts [drc listall why]',
      f'save {name}', 'extract all', 'ext2spice lvs', 'ext2spice', 'quit -noprompt']
open('build_replica_col.tcl', 'w').write('\n'.join(L) + '\n')
P, N = 'sky130_fd_pr__pfet_01v8', 'sky130_fd_pr__nfet_01v8'
S = ['* schematic of the replica column',
     '.subckt rep6t BL BLB WL VDD GND',
     f'XP1 Q VDD VDD VDD {P} L=0.15 W=0.42', f'XN1 Q VDD GND GND {N} L=0.15 W=1.0',
     f'XP2 VDD Q VDD VDD {P} L=0.15 W=0.42', f'XN2 VDD Q GND GND {N} L=0.15 W=1.0',
     f'XN3 BL WL Q GND {N} L=0.15 W=0.5', f'XN4 BLB WL VDD GND {N} L=0.15 W=0.5', '.ends',
     '.subckt replica_col_sch RBL RBLB RWL GND VDD']
for r in range(R):
    S.append(f'Xr{r} RBL RBLB RWL VDD GND rep6t' if r < K else f'Xd{r} RBL RBLB GND VDD GND 01_6t_sram_cell')
S.append('.ends')
open('replica_col_sch.spice', 'w').write('\n'.join(S) + '\n')
print(f'replica column: K={K} active + {R-K} dummy cells, {WC:.2f} x {TOP:.2f} um core')
