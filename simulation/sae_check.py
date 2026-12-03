#!/usr/bin/env python3
"""Evaluate the SAE timing sweep (sae_waves.txt + sae_plan.txt).  Use: python3 sae_check.py [pex]"""
import sys
WAVES = f"sae_waves_{sys.argv[1]}.txt" if len(sys.argv) > 1 else "sae_waves.txt"
import os
_m = sys.argv[1] if len(sys.argv) > 1 else ''
_pf = f'sae_plan_{_m}.txt' if _m and os.path.exists(f'sae_plan_{_m}.txt') else 'sae_plan.txt'
p = open(_pf).read().split('\n')
SL = float(p[0]) * 1e-9
plan = [tuple(int(x) for x in l.split()) for l in p[1:] if l.strip()]
rows = []
for line in open(WAVES):
    try: rows.append([float(v) for v in line.split()])
    except ValueError: pass
t = [r[0] for r in rows]; en = [r[1] for r in rows]; sae = [r[3] for r in rows]
dl = [r[5] for r in rows]; dlb = [r[7] for r in rows]
dout = [[r[9 + 2*b] for r in rows] for b in range(8)]
def idx(ts): return min(range(len(t)), key=lambda i: abs(t[i] - ts))
def cross(ys, lvl, t0, t1):
    for i in range(1, len(t)):
        if t[i] < t0 or t[i-1] > t1: continue
        if ys[i-1] < lvl <= ys[i]:
            return t[i-1] + (lvl - ys[i-1]) * (t[i] - t[i-1]) / (ys[i] - ys[i-1])
    return None
res = {}
for k, dly, a, d in plan:
    t0 = k*SL
    i = idx(t0 + 2.25e-9)
    got = sum((1 if dout[b][i] > 0.9 else 0) << b for b in range(8))
    ts = cross(sae, 0.9, t0, t0 + SL); te = cross(en, 0.9, t0, t0 + SL)
    dv = abs(dl[idx(ts)] - dlb[idx(ts)]) if ts else float('nan')
    acc = [cross(dout[b], 0.9, ts, t0 + SL) - te for b in range(8) if (d >> b) & 1 and ts and cross(dout[b], 0.9, ts, t0 + SL)]
    r = res.setdefault(dly, {'ok': True, 'dv': [], 'acc': []})
    r['ok'] &= (got == d); r['dv'].append(dv); r['acc'] += acc
print(" SAE delay | reads  | min dV at SAE | access time (EN->DOUT)")
for dly in sorted(res, reverse=True):
    r = res[dly]
    acc = f"{max(r['acc'])*1e12:4.0f} ps" if r['acc'] else "  -  "
    print(f"  {dly:4d} ps  | {'PASS' if r['ok'] else 'FAIL'}   |   {min(r['dv'])*1000:6.1f} mV   | {acc}")
safe = [d for d in res if res[d]['ok'] and min(res[d]['dv']) >= 0.1]
if safe:
    d = min(safe)
    print(f"\nRecommended: SAE {d} ps after EN (earliest timing that passes with >= 100 mV margin)")
    print(f"  -> read access time {max(res[d]['acc'])*1e12:.0f} ps")
