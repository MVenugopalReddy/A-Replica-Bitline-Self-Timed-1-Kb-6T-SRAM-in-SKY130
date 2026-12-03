v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {Word-line driver (sized inverter)  (WP=3.0 WN=1.5 L=0.15)} -200 -260 0 0 0.4 0.4 {}
C {sky130_fd_pr/pfet_01v8.sym} 100 -60 0 0 {name=MP1
L=0.15
W=6.0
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
N 120 -30 120 -10 {lab=Y}
C {lab_pin.sym} 120 -10 0 1 {name=l1 sig_type=std_logic lab=Y}
N 80 -60 60 -60 {lab=A}
C {lab_pin.sym} 60 -60 0 0 {name=l2 sig_type=std_logic lab=A}
N 120 -90 120 -110 {lab=VDD}
C {lab_pin.sym} 120 -110 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 120 -60 140 -60 {lab=VDD}
C {lab_pin.sym} 140 -60 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 100 80 0 0 {name=MN1
L=0.15
W=3.0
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
N 120 50 120 30 {lab=Y}
C {lab_pin.sym} 120 30 0 1 {name=l5 sig_type=std_logic lab=Y}
N 80 80 60 80 {lab=A}
C {lab_pin.sym} 60 80 0 0 {name=l6 sig_type=std_logic lab=A}
N 120 110 120 130 {lab=GND}
C {lab_pin.sym} 120 130 0 1 {name=l7 sig_type=std_logic lab=GND}
N 120 80 140 80 {lab=GND}
C {lab_pin.sym} 140 80 0 1 {name=l8 sig_type=std_logic lab=GND}
C {iopin.sym} -180 -200 0 0 {name=p1 lab=A}
C {iopin.sym} -180 -170 0 0 {name=p2 lab=Y}
C {iopin.sym} -180 -140 0 0 {name=p3 lab=VDD}
C {iopin.sym} -180 -110 0 0 {name=p4 lab=GND}
