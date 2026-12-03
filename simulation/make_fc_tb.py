#!/usr/bin/env python3
"""Phase 3: full-chip post-layout read test with REPLICA-generated SAE (or a FIXED SAE delay).
Reads address 127 (0xA5) and address 0 (0x5A), twice each (4 slots of 2.5 ns).
Usage: python3 make_fc_tb.py TAG key=value ...
  mode=rep|fixed   dly=260 (ps, fixed mode)   k=24   cwl=55f (replica WL wire load)   crbl=10f
  corner=tt temp=27 vdd=1.8   net=09_sram_1kb_top_pexcw.spice
Writes tb_fc_TAG.spice (waves -> fc_waves_TAG.txt) and fc_plan_TAG.txt"""
import sys, random, os
tag = sys.argv[1]
a = dict(rcol='sch', rwlx='38f', rcolnet='replica_col_rcx_red.spice', mode='rep', dly='260', k='24', cwl='55f', crbl='10f', corner='tt', temp='27', vdd='1.8',
         net='09_sram_1kb_top_pexcw.spice',
         lib=os.path.expanduser('~/VLSI/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice'))
for x in sys.argv[2:]:
    kk, v = x.split('=', 1); a[kk] = v
V = float(a['vdd']); k = int(a['k']); SL = 2.5
N, P = 'sky130_fd_pr__nfet_01v8', 'sky130_fd_pr__pfet_01v8'
WORDS = [(127, 0xA5), (0, 0x5A)]
slots = WORDS * 2
random.seed(2)
init = [[random.randint(0, 1) for c in range(32)] for r in range(32)]
for ad, d in WORDS:
    for b in range(8): init[ad >> 2][4*b + (ad & 3)] = (d >> b) & 1
L = []; A = L.append
A(f"* Phase 3 full-chip read test: {tag}  {' '.join(sys.argv[2:])}")
A(f".lib {a['lib']} {a['corner']}")
A(f".temp {a['temp']}")
A(f".include {a['net']}")
if a['rcol'] == 'layout': A(f".include {a['rcolnet']}")
A(f"""* ---------------- replica bit-line SAE generator ----------------
.subckt rep_inv A Y VDD GND wp=0.84 wn=0.42
XMP1 Y A VDD VDD {P} L=0.15 W={{wp}}
XMN1 Y A GND GND {N} L=0.15 W={{wn}}
.ends
.subckt rep_nand3 A B C Y VDD GND
XMP1 Y A VDD VDD {P} L=0.15 W=0.84
XMP2 Y B VDD VDD {P} L=0.15 W=0.84
XMP3 Y C VDD VDD {P} L=0.15 W=0.84
XMN1 Y A n1 GND {N} L=0.15 W=1.26
XMN2 n1 B n2 GND {N} L=0.15 W=1.26
XMN3 n2 C GND GND {N} L=0.15 W=1.26
.ends
.subckt rcell RBL RWL VDD GND
XA RBL RWL q GND {N} L=0.15 W=0.5
XD q VDD GND GND {N} L=0.15 W=1.0
.ends
.subckt dcell RBL VDD GND
XA RBL GND q GND {N} L=0.15 W=0.5
XD q VDD GND GND {N} L=0.15 W=1.0
.ends
.subckt replica_sae EN PRE_B WE SAE VDD GND
Xweb WE web VDD GND rep_inv
Xg VDD web EN rwlb VDD GND rep_nand3
Xd rwlb rwl VDD GND rep_inv wp=6.0 wn=3.0
""")
if a['rcol'] == 'layout':      # replica column taken from the extracted layout (k is fixed in the layout)
    A(f"Xcol rbl VDD rwl GND VDD replica_col_flat")
    for i in range(64 - 2*k): A(f"Xw{i} GND rwl GND GND {N} L=0.15 W=0.5")   # rest of a real WL's gate load
    A(f"CRWL rwl GND {a['rwlx']}")                                             # rest of a real WL's wire load
else:
    for i in range(k): A(f"Xr{i} rbl rwl VDD GND rcell")
    for i in range(32 - k): A(f"Xm{i} rbl VDD GND dcell")
    for i in range(64 - k): A(f"Xw{i} GND rwl GND GND {N} L=0.15 W=0.5")
    A(f"CRWL rwl GND {a['cwl']}")
    A(f"CRBL rbl GND {a['crbl']}")
A(f"XP1 rbl PRE_B VDD VDD {P} L=0.15 W=1.0")
A("Xdet rbl SAE VDD GND rep_inv wp=6.0 wn=1.0")
A(".ends")
A(f"VDD vdd 0 {V}")
A("Xsram " + " ".join(f"a{i}" for i in range(7)) + " en pre_b we sae")
A("+ " + " ".join(f"din{b}" for b in range(8)) + " " + " ".join(f"dout{b}" for b in range(8)) + " vdd 0 09_sram_1kb_top")
for b in range(8): A(f"CDO{b} dout{b} 0 5f")
A("VWE we 0 0")
for b in range(8): A(f"VDIN{b} din{b} 0 0")
def step(name, node, vals):
    pts = [f"0 {V*vals[0]:g}"]
    for s in range(1, len(vals)):
        if vals[s] != vals[s-1]: pts += [f"{s*SL:g}n {V*vals[s-1]:g}", f"{s*SL+0.05:g}n {V*vals[s]:g}"]
    A(f"{name} {node} 0 PWL({' '.join(pts)})")
for i in range(7): step(f"VA{i}", f"a{i}", [(ad >> i) & 1 for ad, _ in slots])
pre, en, sae = [], ["0 0"], ["0 0"]
for s in range(len(slots)):
    t0 = s*SL
    pre += [f"{t0:g}n 0", f"{t0+1.0:g}n 0", f"{t0+1.05:g}n {V:g}", f"{t0+SL-0.05:g}n {V:g}"]
    en += [f"{t0+1.2:g}n 0", f"{t0+1.25:g}n {V:g}", f"{t0+1.9:g}n {V:g}", f"{t0+1.95:g}n 0"]
    ts = t0 + 1.2 + float(a['dly'])/1000
    sae += [f"{ts:g}n 0", f"{ts+0.05:g}n {V:g}", f"{t0+2.3:g}n {V:g}", f"{t0+2.35:g}n 0"]
A(f"VPRE pre_b 0 PWL({' '.join(pre)} {len(slots)*SL:g}n 0)")
A(f"VEN en 0 PWL({' '.join(en)})")
if a['mode'] == 'rep': A("Xrep en pre_b we sae vdd 0 replica_sae")
else: A(f"VSAE sae 0 PWL({' '.join(sae)})")
ic = []
for r in range(32):
    for c in range(32):
        q = V*init[r][c]
        ic.append(f"V(xsram.xarr.xc.sram6t_c_{r*32+c}.Q)={q:g} V(xsram.xarr.xc.sram6t_c_{r*32+c}.QB)={V-q:g}")
for i in range(0, len(ic), 4): A(".ic " + " ".join(ic[i:i+4]))
A(f".tran 10p {len(slots)*SL:g}n uic")
A(".control\nrun")
A(f"wrdata fc_waves_{tag}.txt v(en) v(sae) v(xsram.dl0) v(xsram.dlb0) " + " ".join(f"v(dout{b})" for b in range(8)))
A(".endc\n.end")
open(f"tb_fc_{tag}.spice", "w").write("\n".join(L) + "\n")
with open(f"fc_plan_{tag}.txt", "w") as f:
    f.write(f"{SL} {V}\n")
    for s, (ad, d) in enumerate(slots): f.write(f"{s} {ad} {d}\n")
print(f"Wrote tb_fc_{tag}.spice ({len(slots)} reads, {len(slots)*SL:g} ns)")
