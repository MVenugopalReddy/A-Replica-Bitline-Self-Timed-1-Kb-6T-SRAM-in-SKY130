#!/usr/bin/env python3
"""Check the 1Kb SRAM simulation (sram_waves.txt) against sram_expected.txt."""
lines = open('sram_expected.txt').read().split('\n')
SL = float(lines[0]) * 1e-9
ops, exp = [], []
for l in lines[1:]:
    p = l.split()
    if not p: continue
    if p[0] == 'EXP': exp.append((int(p[1]), int(p[2]), int(p[3])))
    else: ops.append((int(p[0]), p[1], int(p[2]), int(p[3])))
rows = []
for line in open('sram_waves.txt'):
    try: rows.append([float(v) for v in line.split()])
    except ValueError: pass
t = [r[0] for r in rows]; en = [r[1] for r in rows]; sae = [r[3] for r in rows]; idd = [r[5] for r in rows]
dout = [[r[7 + 2*b] for r in rows] for b in range(8)]
def at(ts):
    return min(range(len(t)), key=lambda i: abs(t[i] - ts))
def cross(ys, lvl, t0, t1, rising=True):
    for i in range(1, len(t)):
        if t[i] < t0 or t[i-1] > t1: continue
        a, b = ys[i-1], ys[i]
        if (rising and a < lvl <= b) or (not rising and a > lvl >= b):
            return t[i-1] + (lvl - a) * (t[i] - t[i-1]) / (b - a)
    return None
fails = 0; acc = []
print("slot  addr  expected  read   result")
for k, a, v in exp:
    i = at(k*SL + 2.6e-9)
    bits = [1 if dout[b][i] > 0.9 else 0 for b in range(8)]
    got = sum(bits[b] << b for b in range(8))
    ok = got == v; fails += not ok
    print(f"{k:4d}  {a:4d}    0x{v:02X}     0x{got:02X}   {'PASS' if ok else 'FAIL'}")
    te = cross(en, 0.9, k*SL, (k+1)*SL)
    for b in range(8):
        if (v >> b) & 1:
            td = cross(dout[b], 0.9, k*SL + 1.2e-9, (k+1)*SL)
            if te and td: acc.append(td - te)
print(f"\n{len(exp)-fails}/{len(exp)} reads correct")
if acc: print(f"Read access time (EN rise -> DOUT rise, 50%): min {min(acc)*1e12:.0f} ps, max {max(acc)*1e12:.0f} ps")
print("\nEnergy per operation (from supply current):")
for k, op, a, d in ops:
    e = 0.0
    for i in range(1, len(t)):
        if k*SL <= t[i] <= (k+1)*SL:
            e += -1.8 * 0.5 * (idd[i] + idd[i-1]) * (t[i] - t[i-1])
    print(f"  slot {k}: {'WRITE' if op=='W' else 'READ '} addr {a:3d}: {e*1e12:6.2f} pJ")
