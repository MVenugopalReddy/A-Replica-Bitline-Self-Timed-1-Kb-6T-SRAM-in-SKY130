#!/usr/bin/env python3
"""Build 09_sram_1kb_top_pexc.spice: full SRAM with the COMPACT array extracted from layout
with resistance and capacitance (sram_c_32x32_rcx.spice)."""
import re, sys
SRC = sys.argv[1] if len(sys.argv) > 1 else '09_sram_1kb_top_sub.spice'
OUT = sys.argv[2] if len(sys.argv) > 2 else '09_sram_1kb_top_pexc.spice'
top = open(SRC).read().split('\n')
out, skip = [], False
for l in top:
    if l.startswith('.subckt 08_sram_array'): skip = True
    if not skip: out.append(l)
    if skip and l.startswith('.ends'): skip = False
txt = open('../layout_c/sram_c_32x32_rcx_red.spice').read()
hdr = re.search(r'^\.subckt sram_c_32x32_flat(.*?)\n(?!\+)', txt, re.S | re.M).group(1)
pins = hdr.replace('\n+', ' ').split()
ports = ' '.join([f'WL{r}' for r in range(32)] + [x for c in range(32) for x in (f'BL{c}', f'BLB{c}')] + ['VDD', 'GND'])
out += ['', '* ---- compact 32x32 array extracted from layout with R and C (Magic extresist) ----',
        f'.subckt 08_sram_array {ports}', 'Xc ' + ' '.join(pins) + ' sram_c_32x32_flat', '.ends']
body = [l for l in txt.split('\n') if not l.startswith('*') and l.strip() != '.end']
out += body
open(OUT, 'w').write('\n'.join(out) + '\n')
print('Wrote', OUT)
