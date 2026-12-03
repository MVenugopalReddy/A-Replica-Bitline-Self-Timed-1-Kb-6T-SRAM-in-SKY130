v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/pfet_01v8.sym} 0 0 0 0 {name=MP1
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
model=pfet_01v8
spiceprefix=X
}
N 20 -30 20 -50 {lab=VDD}
C {lab_pin.sym} 20 -50 0 1 {name=l8 sig_type=std_logic lab=VDD}
N 20 30 20 50 {lab=BL}
C {lab_pin.sym} 20 50 0 1 {name=l10 sig_type=std_logic lab=BL}
N -20 0 -40 0 {lab=PRE_B}
C {lab_pin.sym} -40 0 0 0 {name=l12 sig_type=std_logic lab=PRE_B}
N 20 0 40 0 {lab=VDD}
C {lab_pin.sym} 40 0 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 260 0 0 0 {name=MP2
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
model=pfet_01v8
spiceprefix=X
}
N 280 -30 280 -50 {lab=VDD}
C {lab_pin.sym} 280 -50 0 1 {name=l17 sig_type=std_logic lab=VDD}
N 280 30 280 50 {lab=BLB}
C {lab_pin.sym} 280 50 0 1 {name=l19 sig_type=std_logic lab=BLB}
N 240 0 220 0 {lab=PRE_B}
C {lab_pin.sym} 220 0 0 0 {name=l21 sig_type=std_logic lab=PRE_B}
N 280 0 300 0 {lab=VDD}
C {lab_pin.sym} 300 0 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 520 0 0 0 {name=MP3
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
model=pfet_01v8
spiceprefix=X
}
N 540 -30 540 -50 {lab=BL}
C {lab_pin.sym} 540 -50 0 1 {name=l26 sig_type=std_logic lab=BL}
N 540 30 540 50 {lab=BLB}
C {lab_pin.sym} 540 50 0 1 {name=l28 sig_type=std_logic lab=BLB}
N 500 0 480 0 {lab=PRE_B}
C {lab_pin.sym} 480 0 0 0 {name=l30 sig_type=std_logic lab=PRE_B}
N 540 0 560 0 {lab=VDD}
C {lab_pin.sym} 560 0 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {iopin.sym} -200 -160 0 0 {name=p1 lab=BL}
C {iopin.sym} -200 -130 0 0 {name=p2 lab=BLB}
C {iopin.sym} -200 -100 0 0 {name=p3 lab=PRE_B}
C {iopin.sym} -200 -70 0 0 {name=p4 lab=VDD}
T {Bit-line precharge + equaliser - Sky130A (active-low PRE_B)} -220 -240 0 0 0.4 0.4 {}
T {MP1/MP2: W=1.0 L=0.15 (charge BL/BLB to VDD)   MP3: W=0.5 L=0.15 (equalise BL=BLB)} -220 -210 0 0 0.3 0.3 {}
