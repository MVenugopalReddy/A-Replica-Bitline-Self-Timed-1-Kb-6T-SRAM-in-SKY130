#!/usr/bin/env python3
"""Monte Carlo of the sense-amplifier input offset (Sky130 mismatch models, *_mm corners).
For every sample, a bisection finds the input difference dV (BL - BLB) at which the
sense amp output flips.  That dV is the sample's input-referred offset.
Usage: python3 make_mc.py OUT.spice [samples=200] [corner=tt] [lib=...]"""
import sys, os
a = dict(samples='200', corner='tt', vdd='1.8',
         lib=os.path.expanduser('~/VLSI/open_pdks/sky130/sky130A/libs.tech/ngspice/sky130.lib.spice'))
for x in sys.argv[2:]:
    k, v = x.split('=', 1); a[k] = v
V = float(a['vdd']); N, P = 'sky130_fd_pr__nfet_01v8', 'sky130_fd_pr__pfet_01v8'
net = f"""* sense-amplifier offset Monte Carlo ({a['corner']}_mm, {a['samples']} samples)
.lib {a['lib']} {a['corner']}_mm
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
VDD vdd 0 {V}
VBL  bl  0 {V}
VBLB blb 0 {V}
VSAE sae 0 PWL(0 0 0.2n 0 0.25n {V})
Xsa bl blb sae dout doutb vdd 0 sense_amp
CDO dout 0 5f
CDOB doutb 0 5f
.control
let n = 0
let nmax = {a['samples']}
while n < nmax
  setseed $&n
  reset
  let lo = -0.15
  let hi = 0.15
  let it = 0
  while it < 11
    let mid = (lo + hi)/2
    let vb = {V} - mid
    alter vblb dc = $&vb
    tran 2p 0.5n
    let d = v(dout)[length(v(dout))-1]
    if d > {V/2}
      let hi = mid
    else
      let lo = mid
    end
    let it = it + 1
    destroy all
  end
  let off_mv = (lo + hi)/2*1000
  echo "OFFSET $&n $&off_mv"
  let n = n + 1
end
.endc
.end
"""
open(sys.argv[1], 'w').write(net)
