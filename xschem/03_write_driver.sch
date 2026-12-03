v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/pfet_01v8.sym} 0 -140 0 0 {name=MP1
L=0.15
W=0.84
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
N 20 -170 20 -190 {lab=VDD}
C {lab_pin.sym} 20 -190 0 1 {name=l8 sig_type=std_logic lab=VDD}
N 20 -110 20 -90 {lab=DINB}
C {lab_pin.sym} 20 -90 0 1 {name=l10 sig_type=std_logic lab=DINB}
N -20 -140 -40 -140 {lab=DIN}
C {lab_pin.sym} -40 -140 0 0 {name=l12 sig_type=std_logic lab=DIN}
N 20 -140 40 -140 {lab=VDD}
C {lab_pin.sym} 40 -140 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 0 60 0 0 {name=MN1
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
model=nfet_01v8
spiceprefix=X
}
N 20 30 20 10 {lab=DINB}
C {lab_pin.sym} 20 10 0 1 {name=l17 sig_type=std_logic lab=DINB}
N 20 90 20 110 {lab=GND}
C {lab_pin.sym} 20 110 0 1 {name=l19 sig_type=std_logic lab=GND}
N -20 60 -40 60 {lab=DIN}
C {lab_pin.sym} -40 60 0 0 {name=l21 sig_type=std_logic lab=DIN}
N 20 60 40 60 {lab=GND}
C {lab_pin.sym} 40 60 0 1 {name=l23 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 300 -140 0 0 {name=MN2
L=0.15
W=2.0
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
N 320 -170 320 -190 {lab=BL}
C {lab_pin.sym} 320 -190 0 1 {name=l26 sig_type=std_logic lab=BL}
N 320 -110 320 -90 {lab=n1}
C {lab_pin.sym} 320 -90 0 1 {name=l28 sig_type=std_logic lab=n1}
N 280 -140 260 -140 {lab=WE}
C {lab_pin.sym} 260 -140 0 0 {name=l30 sig_type=std_logic lab=WE}
N 320 -140 340 -140 {lab=GND}
C {lab_pin.sym} 340 -140 0 1 {name=l32 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 300 60 0 0 {name=MN3
L=0.15
W=2.0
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
N 320 30 320 10 {lab=n1}
C {lab_pin.sym} 320 10 0 1 {name=l35 sig_type=std_logic lab=n1}
N 320 90 320 110 {lab=GND}
C {lab_pin.sym} 320 110 0 1 {name=l37 sig_type=std_logic lab=GND}
N 280 60 260 60 {lab=DINB}
C {lab_pin.sym} 260 60 0 0 {name=l39 sig_type=std_logic lab=DINB}
N 320 60 340 60 {lab=GND}
C {lab_pin.sym} 340 60 0 1 {name=l41 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 600 -140 0 0 {name=MN4
L=0.15
W=2.0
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
N 620 -170 620 -190 {lab=BLB}
C {lab_pin.sym} 620 -190 0 1 {name=l44 sig_type=std_logic lab=BLB}
N 620 -110 620 -90 {lab=n2}
C {lab_pin.sym} 620 -90 0 1 {name=l46 sig_type=std_logic lab=n2}
N 580 -140 560 -140 {lab=WE}
C {lab_pin.sym} 560 -140 0 0 {name=l48 sig_type=std_logic lab=WE}
N 620 -140 640 -140 {lab=GND}
C {lab_pin.sym} 640 -140 0 1 {name=l50 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 600 60 0 0 {name=MN5
L=0.15
W=2.0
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
N 620 30 620 10 {lab=n2}
C {lab_pin.sym} 620 10 0 1 {name=l53 sig_type=std_logic lab=n2}
N 620 90 620 110 {lab=GND}
C {lab_pin.sym} 620 110 0 1 {name=l55 sig_type=std_logic lab=GND}
N 580 60 560 60 {lab=DIN}
C {lab_pin.sym} 560 60 0 0 {name=l57 sig_type=std_logic lab=DIN}
N 620 60 640 60 {lab=GND}
C {lab_pin.sym} 640 60 0 1 {name=l59 sig_type=std_logic lab=GND}
C {iopin.sym} -260 -300 0 0 {name=p1 lab=DIN}
C {iopin.sym} -260 -270 0 0 {name=p2 lab=WE}
C {iopin.sym} -260 -240 0 0 {name=p3 lab=BL}
C {iopin.sym} -260 -210 0 0 {name=p4 lab=BLB}
C {iopin.sym} -260 -180 0 0 {name=p5 lab=VDD}
C {iopin.sym} -260 -150 0 0 {name=p6 lab=GND}
T {Write driver - Sky130A (bit lines precharged high; driver pulls one low)} -280 -400 0 0 0.4 0.4 {}
T {WE=1,DIN=1 -> BLB pulled to 0 (writes Q=1)   WE=1,DIN=0 -> BL pulled to 0 (writes Q=0)   WE=0 -> both off} -280 -370 0 0 0.3 0.3 {}
T {MP1/MN1: data inverter (0.84/0.42)   MN2-MN5: W=2.0 L=0.15 pull-down stacks} -280 -345 0 0 0.3 0.3 {}
