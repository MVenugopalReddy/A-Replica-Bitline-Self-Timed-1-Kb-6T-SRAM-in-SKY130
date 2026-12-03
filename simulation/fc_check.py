#!/usr/bin/env python3
"""Evaluate Phase 3 runs:  python3 fc_check.py TAG [TAG ...]"""
import sys
def ev(tag):
    p = open(f'fc_plan_{tag}.txt').read().split('\n')
    SL, V = [float(x) for x in p[0].split()]; SL *= 1e-9
    plan = [tuple(int(x) for x in l.split()) for l in p[1:] if l.strip()]
    rows = []
    for line in open(f'fc_waves_{tag}.txt'):
        try: rows.append([float(v) for v in line.split()])
        except ValueError: pass
    t = [r[0] for r in rows]; en = [r[1] for r in rows]; sae = [r[3] for r in rows]
    dl = [r[5] for r in rows]; dlb = [r[7] for r in rows]; dout = [[r[9+2*b] for r in rows] for b in range(8)]
    idx = lambda ts: min(range(len(t)), key=lambda i: abs(t[i]-ts))
    def cross(ys, lvl, t0, t1):
        for i in range(1, len(t)):
            if t[i] < t0 or t[i-1] > t1: continue
            if ys[i-1] < lvl <= ys[i]: return t[i-1] + (lvl-ys[i-1])*(t[i]-t[i-1])/(ys[i]-ys[i-1])
        return None
    ok = True; dvs = []; sd = []; acc = []
    for s, ad, d in plan:
        t0 = s*SL; i = idx(t0 + 2.25e-9)
        got = sum((1 if dout[b][i] > V/2 else 0) << b for b in range(8)); ok &= (got == d)
        te = cross(en, V/2, t0+1.0e-9, t0+SL); ts = cross(sae, V/2, t0+1.1e-9, t0+SL)
        if ts: dvs.append(abs(dl[idx(ts)]-dlb[idx(ts)])); sd.append(ts-te)
        for b in range(8):
            if (d >> b) & 1 and ts:
                to = cross(dout[b], V/2, ts, t0+SL)
                if to: acc.append(to-te)
    print(f"{tag:22s} reads {'PASS' if ok else 'FAIL'}  SAE {sum(sd)/len(sd)*1e12:5.0f} ps  "
          f"min dV {min(dvs)*1000:6.1f} mV  access {max(acc)*1e12 if acc else float('nan'):5.0f} ps")
for tag in sys.argv[1:]:
    try: ev(tag)
    except FileNotFoundError: print(f"{tag:22s} (not run)")
