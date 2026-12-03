#!/usr/bin/env python3
"""Statistics of the sense-amp offset Monte Carlo: python3 mc_stats.py off_tt.txt [off_ss.txt ...]"""
import sys, statistics as st, math
for f in sys.argv[1:]:
    v = [float(l.split()[2]) for l in open(f) if l.startswith('OFFSET')]
    if not v: print(f, 'no data'); continue
    m, s = st.mean(v), st.stdev(v)
    print(f"{f:12s} N={len(v):4d}  mean {m:6.2f} mV  sigma {s:5.2f} mV  "
          f"|mean|+3sigma {abs(m)+3*s:6.1f} mV  |mean|+4sigma {abs(m)+4*s:6.1f} mV  worst sample {max(abs(x) for x in v):6.1f} mV")
