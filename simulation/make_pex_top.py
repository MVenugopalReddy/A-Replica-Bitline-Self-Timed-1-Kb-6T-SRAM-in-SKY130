#!/usr/bin/env python3
"""Build 09_sram_1kb_top_pex.spice: the full SRAM netlist with the schematic array (08_sram_array)
replaced by the layout-extracted array including parasitic capacitances (sram_array_32x32_pex.spice)."""
import re
top = open('09_sram_1kb_top_sub.spice').read().split('\n')
out, skip = [], False
for l in top:
    if l.startswith('.subckt 08_sram_array'): skip = True
    if not skip: out.append(l)
    if skip and l.startswith('.ends'): skip = False
ports = ' '.join([f'WL{r}' for r in range(32)] + [x for c in range(32) for x in (f'BL{c}', f'BLB{c}')] + ['VDD', 'GND'])
out += ['', '* ---- 32x32 array extracted from layout (Magic, with parasitic capacitance) ----', f'.subckt 08_sram_array {ports}']
for l in open('../layout/sram_array_32x32_pex.spice'):
    if l.startswith(('X', 'C')): out.append(l.split(' **')[0].rstrip())
out.append('.ends')
open('09_sram_1kb_top_pex.spice', 'w').write('\n'.join(out) + '\n')
print('Wrote 09_sram_1kb_top_pex.spice')
