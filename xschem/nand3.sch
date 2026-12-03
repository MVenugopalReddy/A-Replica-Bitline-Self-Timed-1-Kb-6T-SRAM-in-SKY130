v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {NAND3  (PMOS parallel W=0.84, NMOS series W=1.26)} -200 -260 0 0 0.4 0.4 {}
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
C {sky130_fd_pr/pfet_01v8.sym} 520 -60 0 0 {name=MP3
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
N 540 -30 540 -10 {lab=Y}
C {lab_pin.sym} 540 -10 0 1 {name=l9 sig_type=std_logic lab=Y}
N 500 -60 480 -60 {lab=C}
C {lab_pin.sym} 480 -60 0 0 {name=l10 sig_type=std_logic lab=C}
N 540 -90 540 -110 {lab=VDD}
C {lab_pin.sym} 540 -110 0 1 {name=l11 sig_type=std_logic lab=VDD}
N 540 -60 560 -60 {lab=VDD}
C {lab_pin.sym} 560 -60 0 1 {name=l12 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 260 80 0 0 {name=MN1
L=0.15
W=1.26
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
N 280 50 280 30 {lab=Y}
C {lab_pin.sym} 280 30 0 1 {name=l13 sig_type=std_logic lab=Y}
N 240 80 220 80 {lab=A}
C {lab_pin.sym} 220 80 0 0 {name=l14 sig_type=std_logic lab=A}
N 280 110 280 130 {lab=n1}
C {lab_pin.sym} 280 130 0 1 {name=l15 sig_type=std_logic lab=n1}
N 280 80 300 80 {lab=GND}
C {lab_pin.sym} 300 80 0 1 {name=l16 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 260 240 0 0 {name=MN2
L=0.15
W=1.26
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
N 280 210 280 190 {lab=n1}
C {lab_pin.sym} 280 190 0 1 {name=l17 sig_type=std_logic lab=n1}
N 240 240 220 240 {lab=B}
C {lab_pin.sym} 220 240 0 0 {name=l18 sig_type=std_logic lab=B}
N 280 270 280 290 {lab=n2}
C {lab_pin.sym} 280 290 0 1 {name=l19 sig_type=std_logic lab=n2}
N 280 240 300 240 {lab=GND}
C {lab_pin.sym} 300 240 0 1 {name=l20 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 260 400 0 0 {name=MN3
L=0.15
W=1.26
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
N 280 370 280 350 {lab=n2}
C {lab_pin.sym} 280 350 0 1 {name=l21 sig_type=std_logic lab=n2}
N 240 400 220 400 {lab=C}
C {lab_pin.sym} 220 400 0 0 {name=l22 sig_type=std_logic lab=C}
N 280 430 280 450 {lab=GND}
C {lab_pin.sym} 280 450 0 1 {name=l23 sig_type=std_logic lab=GND}
N 280 400 300 400 {lab=GND}
C {lab_pin.sym} 300 400 0 1 {name=l24 sig_type=std_logic lab=GND}
C {iopin.sym} -180 -200 0 0 {name=p1 lab=A}
C {iopin.sym} -180 -170 0 0 {name=p2 lab=B}
C {iopin.sym} -180 -140 0 0 {name=p3 lab=C}
C {iopin.sym} -180 -110 0 0 {name=p4 lab=Y}
C {iopin.sym} -180 -80 0 0 {name=p5 lab=VDD}
C {iopin.sym} -180 -50 0 0 {name=p6 lab=GND}
