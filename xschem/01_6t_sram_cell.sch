G {}
V {}
S {}
E {}
T {6T SRAM cell - Sky130A (P1/P2 pull-up, N1/N2 pull-down, N3/N4 access)} -160 -400 0 0 0.4 0.4 {}
T {Sizing (um): PU W=0.42  PD W=1.0  ACC W=0.5  L=0.15 all -> CR=2, PR~0.84} -160 -370 0 0 0.3 0.3 {}
N 220 -210 220 -190 {lab=VDD}
N 220 -130 220 -110 {lab=Q}
N 160 -160 180 -160 {lab=QB}
N 220 -160 240 -160 {lab=VDD}
N 220 -10 220 10 {lab=Q}
N 220 70 220 90 {lab=GND}
N 160 40 180 40 {lab=QB}
N 220 40 240 40 {lab=GND}
N 700 -210 700 -190 {lab=VDD}
N 700 -130 700 -110 {lab=QB}
N 740 -160 760 -160 {lab=Q}
N 680 -160 700 -160 {lab=VDD}
N 700 -10 700 10 {lab=QB}
N 700 70 700 90 {lab=GND}
N 740 40 760 40 {lab=Q}
N 680 40 700 40 {lab=GND}
N 60 190 60 210 {lab=BL}
N 60 270 60 290 {lab=Q}
N 0 240 20 240 {lab=WL}
N 60 240 80 240 {lab=GND}
N 900 190 900 210 {lab=BLB}
N 900 270 900 290 {lab=QB}
N 940 240 960 240 {lab=WL}
N 880 240 900 240 {lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 200 -160 0 0 {name=P1
L=0.15
W=0.42
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 220 -210 0 1 {name=l8 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 220 -110 0 1 {name=l10 sig_type=std_logic lab=Q}
C {lab_pin.sym} 160 -160 0 0 {name=l12 sig_type=std_logic lab=QB}
C {lab_pin.sym} 240 -160 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 200 40 0 0 {name=N1
L=0.15
W=1.0
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 220 -10 0 1 {name=l17 sig_type=std_logic lab=Q}
C {lab_pin.sym} 220 90 0 1 {name=l19 sig_type=std_logic lab=GND}
C {lab_pin.sym} 160 40 0 0 {name=l21 sig_type=std_logic lab=QB}
C {lab_pin.sym} 240 40 0 1 {name=l23 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 720 -160 0 1 {name=P2
L=0.15
W=0.42
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=pfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 700 -210 0 0 {name=l26 sig_type=std_logic lab=VDD}
C {lab_pin.sym} 700 -110 0 0 {name=l28 sig_type=std_logic lab=QB}
C {lab_pin.sym} 760 -160 0 1 {name=l30 sig_type=std_logic lab=Q}
C {lab_pin.sym} 680 -160 0 0 {name=l32 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 720 40 0 1 {name=N2
L=0.15
W=1.0
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 700 -10 0 0 {name=l35 sig_type=std_logic lab=QB}
C {lab_pin.sym} 700 90 0 0 {name=l37 sig_type=std_logic lab=GND}
C {lab_pin.sym} 760 40 0 1 {name=l39 sig_type=std_logic lab=Q}
C {lab_pin.sym} 680 40 0 0 {name=l41 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 40 240 0 0 {name=N3
L=0.15
W=0.5
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 60 190 0 1 {name=l44 sig_type=std_logic lab=BL}
C {lab_pin.sym} 60 290 0 1 {name=l46 sig_type=std_logic lab=Q}
C {lab_pin.sym} 0 240 0 0 {name=l48 sig_type=std_logic lab=WL}
C {lab_pin.sym} 80 240 0 1 {name=l50 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 920 240 0 1 {name=N4
L=0.15
W=0.5
nf=1
mult=1
ad="'int((nf+1)/2) * W/nf * 0.29'"
pd="'2*int((nf+1)/2) * (W/nf + 0.29)'"
as="'int((nf+2)/2) * W/nf * 0.29'"
ps="'2*int((nf+2)/2) * (W/nf + 0.29)'"
nrd="'0.29 / W'" nrs="'0.29 / W'"
sa=0 sb=0 sd=0
model=nfet_01v8
spiceprefix=X
}
C {lab_pin.sym} 900 190 0 0 {name=l53 sig_type=std_logic lab=BLB}
C {lab_pin.sym} 900 290 0 0 {name=l55 sig_type=std_logic lab=QB}
C {lab_pin.sym} 960 240 0 1 {name=l57 sig_type=std_logic lab=WL}
C {lab_pin.sym} 880 240 0 0 {name=l59 sig_type=std_logic lab=GND}
C {iopin.sym} -140 -320 0 0 {name=p1 lab=BL}
C {iopin.sym} -140 -290 0 0 {name=p2 lab=BLB}
C {iopin.sym} -140 -260 0 0 {name=p3 lab=WL}
C {iopin.sym} -140 -230 0 0 {name=p4 lab=VDD}
C {iopin.sym} -140 -200 0 0 {name=p5 lab=GND}
