#!/usr/bin/env python3
"""Simplify an extracted RC netlist for faster simulation:
merge nodes joined by resistors below RMIN (shorts), drop capacitors below CMIN.
Usage: python3 reduce_rc.py in.spice out.spice [RMIN_ohm] [CMIN_F]"""
import re, sys
fi, fo = sys.argv[1], sys.argv[2]
RMIN = float(sys.argv[3]) if len(sys.argv) > 3 else 50.0
CMIN = float(sys.argv[4]) if len(sys.argv) > 4 else 1e-18
def val(s):
    m = re.match(r'([\d.eE+-]+)([a-zA-Z]*)', s); v = float(m.group(1)); u = m.group(2).lower()
    return v * {'f': 1e-15, 'p': 1e-12, 'n': 1e-9, 'u': 1e-6, 'm': 1e-3, 'k': 1e3}.get(u[:1], 1)
lines = open(fi).read().replace('\n+', ' ').split('\n')
hdr = [l for l in lines if l.startswith('.subckt')][0]; ports = set(hdr.split()[2:])
par = {}
def find(a):
    while par.get(a, a) != a:
        par[a] = par.get(par[a], par[a]); a = par[a]
    return a
def union(a, b):
    ra, rb = find(a), find(b)
    if ra == rb: return
    if rb in ports or (ra not in ports and len(rb) < len(ra)): ra, rb = rb, ra   # keep port / shorter names
    par[rb] = ra
for l in lines:
    p = l.split()
    if p and p[0][0] == 'R' and val(p[3]) < RMIN: union(p[1], p[2])
out, nr, nc, nd = [], 0, 0, 0
for l in lines:
    p = l.split()
    if not p or l.startswith('*'): continue
    t = p[0][0]
    if t == 'R':
        a, b = find(p[1]), find(p[2])
        if a == b or val(p[3]) < RMIN: continue
        out.append(f'{p[0]} {a} {b} {p[3]}'); nr += 1
    elif t == 'C':
        a, b = find(p[1]), find(p[2])
        if a == b or val(p[3]) < CMIN: continue
        out.append(f'{p[0]} {a} {b} {p[3]}'); nc += 1
    elif t == 'X':
        k = next(i for i, x in enumerate(p) if x.startswith('sky130_fd_pr'))
        out.append(' '.join([p[0]] + [find(n) for n in p[1:k]] + p[k:])); nd += 1
    else:
        out.append(l)
open(fo, 'w').write('\n'.join(out) + '\n')
print(f'kept {nd} devices, {nr} resistors (>= {RMIN} ohm), {nc} capacitors (>= {CMIN:g} F)')
