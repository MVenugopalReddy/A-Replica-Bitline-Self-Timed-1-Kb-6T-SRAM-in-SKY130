#!/usr/bin/env python3
"""Column-level testbench: one SRAM column read + replica bit-line (RBL) SAE generation.
Usage: python3 make_rep.py OUT.spice key=value ...
  k=8         replica cells that discharge the RBL
  cbl=10f     extra wire capacitance on BL/BLB/RBL (0 = schematic, ~10f compact layout, ~25f old layout)
  cwl=55f     extra wire capacitance on WL and replica WL
  corner=tt   tt/ss/ff/sf/fs     vdd=1.8     temp=27
  mode=rep    rep = replica-generated SAE ;  fixed = SAE at fixed delay 'dly' (ps) after EN
"""
import sys
a = dict(k='8', cbl='10f', cwl='55f', corner='tt', vdd='1.8', temp='27', mode='rep', dly='350',
         lib='/home/venugopal/VLSI/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice')
for x in sys.argv[2:]:
    kk, v = x.split('=', 1); a[kk] = v
k = int(a['k']); V = a['vdd']
N, P = 'sky130_fd_pr__nfet_01v8', 'sky130_fd_pr__pfet_01v8'
L = []; A = L.append
A(f"* replica-bitline column test  {' '.join(sys.argv[2:])}")
A(f".lib {a['lib']} {a['corner']}")
A(f".temp {a['temp']}")
A(f""".subckt sram6t BL BLB WL VDD GND
XP1 Q  QB VDD VDD {P} L=0.15 W=0.42
XN1 Q  QB GND GND {N} L=0.15 W=1.0
XP2 QB Q  VDD VDD {P} L=0.15 W=0.42
XN2 QB Q  GND GND {N} L=0.15 W=1.0
XN3 BL  WL Q  GND {N} L=0.15 W=0.5
XN4 BLB WL QB GND {N} L=0.15 W=0.5
.ends
* replica cell: access + pull-down of a cell permanently storing 0 (matches a real read-0 path)
.subckt rcell RBL RWL VDD GND
XA RBL RWL q GND {N} L=0.15 W=0.5
XD q VDD GND GND {N} L=0.15 W=1.0
.ends
* dummy replica cell: access transistor off (same RBL junction load as an unselected cell)
.subckt dcell RBL VDD GND
XA RBL GND q GND {N} L=0.15 W=0.5
XD q VDD GND GND {N} L=0.15 W=1.0
.ends
.subckt precharge BL BLB PRE_B VDD
XMP1 BL  PRE_B VDD VDD {P} L=0.15 W=1.0
XMP2 BLB PRE_B VDD VDD {P} L=0.15 W=1.0
XMP3 BLB PRE_B BL  VDD {P} L=0.15 W=0.5
.ends
.subckt sense_amp BL BLB SAE DOUT DOUTB VDD GND
XMP3 SO  SAE BL  VDD {P} L=0.15 W=1.0
XMP4 SOB SAE BLB VDD {P} L=0.15 W=1.0
XMP1 SO  SOB VDD VDD {P} L=0.15 W=0.5
XMN1 SO  SOB TAIL GND {N} L=0.15 W=1.0
XMP2 SOB SO  VDD VDD {P} L=0.15 W=0.5
XMN2 SOB SO  TAIL GND {N} L=0.15 W=1.0
XMN3 TAIL SAE GND GND {N} L=0.15 W=2.0
XMP5 DOUT  SOB VDD VDD {P} L=0.15 W=0.84
XMN5 DOUT  SOB GND GND {N} L=0.15 W=0.42
XMP6 DOUTB SO  VDD VDD {P} L=0.15 W=0.84
XMN6 DOUTB SO  GND GND {N} L=0.15 W=0.42
.ends
.subckt nand3 A B C Y VDD GND
XMP1 Y A VDD VDD {P} L=0.15 W=0.84
XMP2 Y B VDD VDD {P} L=0.15 W=0.84
XMP3 Y C VDD VDD {P} L=0.15 W=0.84
XMN1 Y A n1 GND {N} L=0.15 W=1.26
XMN2 n1 B n2 GND {N} L=0.15 W=1.26
XMN3 n2 C GND GND {N} L=0.15 W=1.26
.ends
.subckt nand2 A B Y VDD GND
XMP1 Y A VDD VDD {P} L=0.15 W=0.84
XMP2 Y B VDD VDD {P} L=0.15 W=0.84
XMN1 Y A n1 GND {N} L=0.15 W=0.84
XMN2 n1 B GND GND {N} L=0.15 W=0.84
.ends
.subckt inv A Y VDD GND wp=0.84 wn=0.42
XMP1 Y A VDD VDD {P} L=0.15 W={{wp}}
XMN1 Y A GND GND {N} L=0.15 W={{wn}}
.ends
.subckt tg A B S SB VDD GND
XN A S B GND {N} L=0.15 W=1.0
XP B SB A VDD {P} L=0.15 W=1.0
.ends
""")
A(f"VDD vdd 0 {V}")
A(f"VPRE pre_b 0 PWL(0 0 1n 0 1.05n {V} 3n {V} 3.05n 0)")
A(f"VEN en 0 PWL(0 0 1.2n 0 1.25n {V} 1.9n {V} 1.95n 0)")
A(f"VWEB web 0 {V}")
# ---- real row path: EN -> NAND3 -> WL driver (6.0/3.0) -> WL, loaded like a full 32-cell row
A("Xg  vdd vdd en wlb vdd 0 nand3")
A("Xd  wlb wl vdd 0 inv wp=6.0 wn=3.0")
A("Xcell bl blb wl vdd 0 sram6t")
for i in range(62): A(f"XWg{i} 0 wl 0 0 {N} L=0.15 W=0.5")     # other 31 cells' access gates
A(f"CWL wl 0 {a['cwl']}")
for i in range(31): A(f"Xo{i} bl blb 0 vdd 0 sram6t")           # unselected cells on the column
A("Xpc bl blb pre_b vdd precharge")
A(f"CBL bl 0 {a['cbl']}"); A(f"CBLB blb 0 {a['cbl']}")
A(f"Xinvs vdd selb vdd 0 inv"); A("Xmux bl dl vdd selb vdd 0 tg"); A("Xmuxb blb dlb vdd selb vdd 0 tg")
for i in range(3): A(f"Xmo{i} 0 dl 0 vdd vdd 0 tg"); A(f"Xmob{i} 0 dlb 0 vdd vdd 0 tg")   # 3 unselected columns on the mux
A("Xpcd dl dlb pre_b vdd precharge")
A("Xsa dl dlb sae dout doutb vdd 0 sense_amp")
A("CDO dout 0 5f")
# ---- replica path
if a['mode'] == 'rep':
    A("Xrg vdd web en rwlb vdd 0 nand3")           # replica WL fires only in reads (WEB=1)
    A("Xrd rwlb rwl vdd 0 inv wp=6.0 wn=3.0")
    for i in range(k): A(f"Xr{i} rbl rwl vdd 0 rcell")
    for i in range(32 - k): A(f"Xdm{i} rbl vdd 0 dcell")
    if a.get('rwl', 'full') == 'full':
        for i in range(64 - k): A(f"XRg{i} 0 rwl 0 0 {N} L=0.15 W=0.5")   # replica WL loaded like a real WL
        A(f"CRWL rwl 0 {a['cwl']}")
    else:
        A("CRWL rwl 0 5f")                                                  # short replica WL (one column)
    A("Xrpc rbl rbld pre_b vdd precharge"); A(f"CRBL rbl 0 {a['cbl']}")
    if a.get('chain', '3') == '3':
        A(f"Xdet rbl det vdd 0 inv wp={a.get('dwp','2.0')} wn={a.get('dwn','0.42')}")   # skewed: trips early (high switching point)
        A("Xb2 det s2 vdd 0 inv wp=2.0 wn=1.0")
        A("Xb3 s2 sae vdd 0 inv wp=10.0 wn=5.0")        # SAE driver
    else:
        A(f"Xdet rbl sae vdd 0 inv wp={a.get('dwp','6.0')} wn={a.get('dwn','1.0')}")    # single skewed SAE driver
else:
    d = float(a['dly']) / 1000
    A(f"VSAE sae 0 PWL(0 0 {1.2+d:.4f}n 0 {1.25+d:.4f}n {V} 2.5n {V} 2.55n 0)")
A("CSAE sae 0 40f")                                 # 7 other sense amps on the SAE line
A(".ic V(xcell.q)=0 V(xcell.qb)=" + V)
for i in range(31): A(f".ic V(xo{i}.q)={V} V(xo{i}.qb)=0")
A(".tran 2p 3n uic")
A(".control\nrun")
A(f"meas tran t_en  WHEN v(en)={float(V)/2} RISE=1 TD=1n")
A(f"meas tran t_sae WHEN v(sae)={float(V)/2} RISE=1 TD=1.1n")
A("let sae_dly = (t_sae - t_en)*1e12")
A("meas tran dv FIND v(dlb) AT=t_sae")
A("meas tran dv2 FIND v(dl) AT=t_sae")
A("let dv_mv = (dv - dv2)*1000")
A(f"meas tran t_out WHEN v(doutb)={float(V)/2} RISE=1 TD=1.1n")
A("let acc = (t_out - t_en)*1e12")
A("meas tran doutb_end FIND v(doutb) AT=2.4n")
A('echo "RESULT sae_dly_ps $&sae_dly dv_mV $&dv_mv access_ps $&acc doutb $&doutb_end"')
A(".endc\n.end")
open(sys.argv[1], 'w').write('\n'.join(L) + '\n')
