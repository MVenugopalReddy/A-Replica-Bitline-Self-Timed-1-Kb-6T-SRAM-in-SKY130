#!/usr/bin/env python3
"""Compute SRAM SNM from ngspice VTC data (Seevinck 45-degree rotation method)
and draw butterfly plots as SVG files. Uses only standard Python (no numpy)."""
import math

def load(fname):
    vin, ql, qr = [], [], []
    for line in open(fname):
        p = line.split()
        if len(p) < 4:
            continue
        try:
            vin.append(float(p[0])); ql.append(float(p[1])); qr.append(float(p[3]))
        except ValueError:
            continue
    return vin, ql, qr

def interp(xs, ys, x):
    # xs ascending
    if x <= xs[0] or x >= xs[-1]:
        return None
    lo, hi = 0, len(xs) - 1
    while hi - lo > 1:
        m = (lo + hi) // 2
        if xs[m] <= x: lo = m
        else: hi = m
    t = (x - xs[lo]) / (xs[hi] - xs[lo])
    return ys[lo] + t * (ys[hi] - ys[lo])

def snm(vin, ql, qr):
    r = 1 / math.sqrt(2)
    # Curve A: x = vin, y = QL(vin)     Curve B (mirrored): x = QR(vin), y = vin
    A = sorted(((x - y) * r, (x + y) * r) for x, y in zip(vin, ql))
    B = sorted(((x - y) * r, (x + y) * r) for x, y in zip(qr, vin))
    ua, va = [p[0] for p in A], [p[1] for p in A]
    ub, vb = [p[0] for p in B], [p[1] for p in B]
    lo, hi = max(ua[0], ub[0]), min(ua[-1], ub[-1])
    n = 2000
    pos, neg = 0.0, 0.0
    for i in range(n + 1):
        u = lo + (hi - lo) * i / n
        a, b = interp(ua, va, u), interp(ub, vb, u)
        if a is None or b is None:
            continue
        d = a - b
        pos, neg = max(pos, d), max(neg, -d)
    # diagonal of largest square = max separation along rotated axis; side = diag/sqrt2
    return min(pos, neg) * r, pos * r, neg * r

def svg(fname, title, vin, ql, qr, s):
    W, H, M, V = 420, 440, 50, 1.8
    sx = lambda x: M + x / V * (W - 2 * M)
    sy = lambda y: H - M - 20 - y / V * (W - 2 * M)
    pa = " ".join(f"{sx(x):.1f},{sy(y):.1f}" for x, y in zip(vin, ql))
    pb = " ".join(f"{sx(x):.1f},{sy(y):.1f}" for x, y in zip(qr, vin))
    o = [f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" font-family="sans-serif" font-size="12">',
         f'<rect width="{W}" height="{H}" fill="white"/>',
         f'<text x="{W/2}" y="20" text-anchor="middle" font-size="14">{title}: SNM = {s*1000:.1f} mV</text>',
         f'<rect x="{sx(0)}" y="{sy(V)}" width="{sx(V)-sx(0)}" height="{sy(0)-sy(V)}" fill="none" stroke="black"/>']
    for k in range(0, 10):
        v = k * 0.2
        o.append(f'<text x="{sx(v)}" y="{sy(0)+15}" text-anchor="middle">{v:.1f}</text>')
        o.append(f'<text x="{sx(0)-5}" y="{sy(v)+4}" text-anchor="end">{v:.1f}</text>')
    o.append(f'<polyline points="{pa}" fill="none" stroke="blue" stroke-width="2"/>')
    o.append(f'<polyline points="{pb}" fill="none" stroke="red" stroke-width="2"/>')
    o.append(f'<text x="{W/2}" y="{H-12}" text-anchor="middle">V(QB) [V]   (blue: left inverter, red: right inverter mirrored)</text>')
    o.append(f'<text x="14" y="{H/2}" transform="rotate(-90 14 {H/2})" text-anchor="middle">V(Q) [V]</text>')
    o.append('</svg>')
    open(fname, "w").write("\n".join(o))


def write_snm(vin, ql, qr):
    """Write SNM: in write mode the butterfly has only one eye left open.
    WSNM = side of the smallest square that fits in the gap where the
    second eye used to be (minimum curve separation along the 45-degree axis,
    taken from the open end up to the widest point of the gap)."""
    r = 1 / math.sqrt(2)
    A = sorted(((x - y) * r, (x + y) * r) for x, y in zip(vin, ql))
    B = sorted(((x - y) * r, (x + y) * r) for x, y in zip(qr, vin))
    ua, va = [p[0] for p in A], [p[1] for p in A]
    ub, vb = [p[0] for p in B], [p[1] for p in B]
    lo, hi = max(ua[0], ub[0]), min(ua[-1], ub[-1])
    d = []
    for i in range(2001):
        u = lo + (hi - lo) * i / 2000
        a, b = interp(ua, va, u), interp(ub, vb, u)
        if a is not None and b is not None:
            d.append(abs(a - b))
    # the curves meet at one end (the single stable write point); start there
    if d[0] < d[-1]:
        d = d[::-1]
    d = d[::-1]                      # now d[0] is at the crossing
    k = 1
    while k < len(d) - 1 and d[k + 1] >= d[k]:
        k += 1                       # climb to the first peak of the gap
    return min(d[k:]) * r            # narrowest point beyond that peak

import os
for name, f in (("HOLD", "snm_hold.txt"), ("READ", "snm_read.txt"), ("WRITE", "snm_write.txt")):
    if not os.path.exists(f):
        continue
    vin, ql, qr = load(f)
    if name == "WRITE":
        s = write_snm(vin, ql, qr)
        svg("butterfly_write.svg", "WRITE butterfly (write SNM)", vin, ql, qr, s)
        print(f"WRITE SNM = {s*1000:6.1f} mV  -> butterfly_write.svg")
        continue
    s, l1, l2 = snm(vin, ql, qr)
    svg(f"butterfly_{name.lower()}.svg", f"{name} butterfly", vin, ql, qr, s)
    print(f"{name} SNM = {s*1000:6.1f} mV   (lobe 1 = {l1*1000:.1f} mV, lobe 2 = {l2*1000:.1f} mV)"
          f"  -> butterfly_{name.lower()}.svg")
