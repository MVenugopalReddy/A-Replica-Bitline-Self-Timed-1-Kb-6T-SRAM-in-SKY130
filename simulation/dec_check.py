#!/usr/bin/env python3
"""Check the 5:32 decoder simulation (dec_waves.txt from tb_decoder.spice).
- one-hot: in each 2 ns slot, only WL<address> goes high
- no glitches on unselected word lines
- EN -> WL rise / fall delay for every address (min / max)"""
SLOT, EN_ON, VDD = 2e-9, 0.5e-9, 1.8
rows = []
for line in open('dec_waves.txt'):
    p = line.split()
    try: rows.append([float(v) for v in p])
    except ValueError: pass
t   = [r[0] for r in rows]
en  = [r[1] for r in rows]
wl  = [[r[3 + 2*k] for r in rows] for k in range(32)]   # wrdata: t v t v ...

def cross(ts, ys, level, rising, t0, t1):
    for i in range(1, len(ts)):
        if ts[i] < t0 or ts[i-1] > t1: continue
        a, b = ys[i-1], ys[i]
        if (rising and a < level <= b) or (not rising and a > level >= b):
            return ts[i-1] + (level - a) * (ts[i] - ts[i-1]) / (b - a)
    return None

errors, rise_d, fall_d = 0, [], []
for k in range(32):
    t0, t1 = k*SLOT, (k+1)*SLOT
    idx = [i for i, x in enumerate(t) if t0 <= x < t1]
    sel_max = max(wl[k][i] for i in idx)
    other_max, who = max((max(wl[j][i] for i in idx), j) for j in range(32) if j != k)
    ok = sel_max > 0.9*VDD and other_max < 0.2*VDD
    if not ok:
        errors += 1
        print(f"addr {k:2d}: FAIL  WL{k} max={sel_max:.2f} V, worst other WL{who} max={other_max:.2f} V")
    te_r = cross(t, en, VDD/2, True,  t0, t1); tw_r = cross(t, wl[k], VDD/2, True,  t0, t1)
    te_f = cross(t, en, VDD/2, False, t0, t1); tw_f = cross(t, wl[k], VDD/2, False, t0, t1)
    if None not in (te_r, tw_r): rise_d.append((tw_r - te_r, k))
    if None not in (te_f, tw_f): fall_d.append((tw_f - te_f, k))

print(f"One-hot check: {32-errors}/32 addresses correct, {errors} errors")
if rise_d:
    print(f"EN->WL rise delay: min {min(rise_d)[0]*1e12:.1f} ps (WL{min(rise_d)[1]}), "
          f"max {max(rise_d)[0]*1e12:.1f} ps (WL{max(rise_d)[1]})")
if fall_d:
    print(f"EN->WL fall delay: min {min(fall_d)[0]*1e12:.1f} ps, max {max(fall_d)[0]*1e12:.1f} ps")
glitch = max(max(wl[j][i] for i in range(len(t)) if not (int(t[i]//SLOT) == j)) for j in range(32))
print(f"Largest glitch on any unselected word line: {glitch*1000:.1f} mV")
