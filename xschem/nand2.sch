v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {NAND2  (PMOS parallel W=0.84, NMOS series W=0.84)} -200 -260 0 0 0.4 0.4 {}
C {sky130_fd_pr/pfet_01v8.sym} 0 -60 0 0 {name=MP1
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
N 20 -30 20 -10 {lab=Y}
C {lab_pin.sym} 20 -10 0 1 {name=l1 sig_type=std_logic lab=Y}
N -20 -60 -40 -60 {lab=A}
C {lab_pin.sym} -40 -60 0 0 {name=l2 sig_type=std_logic lab=A}
N 20 -90 20 -110 {lab=VDD}
C {lab_pin.sym} 20 -110 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 20 -60 40 -60 {lab=VDD}
C {lab_pin.sym} 40 -60 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 260 -60 0 0 {name=MP2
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
N 280 -30 280 -10 {lab=Y}
C {lab_pin.sym} 280 -10 0 1 {name=l5 sig_type=std_logic lab=Y}
N 240 -60 220 -60 {lab=B}
C {lab_pin.sym} 220 -60 0 0 {name=l6 sig_type=std_logic lab=B}
N 280 -90 280 -110 {lab=VDD}
C {lab_pin.sym} 280 -110 0 1 {name=l7 sig_type=std_logic lab=VDD}
N 280 -60 300 -60 {lab=VDD}
C {lab_pin.sym} 300 -60 0 1 {name=l8 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 130 80 0 0 {name=MN1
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
model=nfet_01v8
spiceprefix=X
}
N 150 50 150 30 {lab=Y}
C {lab_pin.sym} 150 30 0 1 {name=l9 sig_type=std_logic lab=Y}
N 110 80 90 80 {lab=A}
C {lab_pin.sym} 90 80 0 0 {name=l10 sig_type=std_logic lab=A}
N 150 110 150 130 {lab=n1}
C {lab_pin.sym} 150 130 0 1 {name=l11 sig_type=std_logic lab=n1}
N 150 80 170 80 {lab=GND}
C {lab_pin.sym} 170 80 0 1 {name=l12 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 130 240 0 0 {name=MN2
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
model=nfet_01v8
spiceprefix=X
}
N 150 210 150 190 {lab=n1}
C {lab_pin.sym} 150 190 0 1 {name=l13 sig_type=std_logic lab=n1}
N 110 240 90 240 {lab=B}
C {lab_pin.sym} 90 240 0 0 {name=l14 sig_type=std_logic lab=B}
N 150 270 150 290 {lab=GND}
C {lab_pin.sym} 150 290 0 1 {name=l15 sig_type=std_logic lab=GND}
N 150 240 170 240 {lab=GND}
C {lab_pin.sym} 170 240 0 1 {name=l16 sig_type=std_logic lab=GND}
C {iopin.sym} -180 -200 0 0 {name=p1 lab=A}
C {iopin.sym} -180 -170 0 0 {name=p2 lab=B}
C {iopin.sym} -180 -140 0 0 {name=p3 lab=Y}
C {iopin.sym} -180 -110 0 0 {name=p4 lab=VDD}
C {iopin.sym} -180 -80 0 0 {name=p5 lab=GND}
