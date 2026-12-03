v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {07 - 4:1 column multiplexer (transmission gates) - Sky130A} -300 -560 0 0 0.4 0.4 {}
T {SELi = 1 connects column i (BLi, BLBi) to the shared data lines (DL, DLB). SELB generated internally. TG: NMOS W=1.0, PMOS W=1.0} -300 -530 0 0 0.3 0.3 {}
C {sky130_fd_pr/pfet_01v8.sym} 0 -300 0 0 {name=MPI0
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
N 20 -270 20 -250 {lab=SELB0}
C {lab_pin.sym} 20 -250 0 1 {name=l1 sig_type=std_logic lab=SELB0}
N -20 -300 -40 -300 {lab=SEL0}
C {lab_pin.sym} -40 -300 0 0 {name=l2 sig_type=std_logic lab=SEL0}
N 20 -330 20 -350 {lab=VDD}
C {lab_pin.sym} 20 -350 0 1 {name=l3 sig_type=std_logic lab=VDD}
N 20 -300 40 -300 {lab=VDD}
C {lab_pin.sym} 40 -300 0 1 {name=l4 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 0 -140 0 0 {name=MNI0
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
N 20 -170 20 -190 {lab=SELB0}
C {lab_pin.sym} 20 -190 0 1 {name=l5 sig_type=std_logic lab=SELB0}
N -20 -140 -40 -140 {lab=SEL0}
C {lab_pin.sym} -40 -140 0 0 {name=l6 sig_type=std_logic lab=SEL0}
N 20 -110 20 -90 {lab=GND}
C {lab_pin.sym} 20 -90 0 1 {name=l7 sig_type=std_logic lab=GND}
N 20 -140 40 -140 {lab=GND}
C {lab_pin.sym} 40 -140 0 1 {name=l8 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 0 60 0 0 {name=MNA0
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
N 20 30 20 10 {lab=BL0}
C {lab_pin.sym} 20 10 0 1 {name=l9 sig_type=std_logic lab=BL0}
N -20 60 -40 60 {lab=SEL0}
C {lab_pin.sym} -40 60 0 0 {name=l10 sig_type=std_logic lab=SEL0}
N 20 90 20 110 {lab=DL}
C {lab_pin.sym} 20 110 0 1 {name=l11 sig_type=std_logic lab=DL}
N 20 60 40 60 {lab=GND}
C {lab_pin.sym} 40 60 0 1 {name=l12 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 300 60 0 0 {name=MPA0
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
N 320 90 320 110 {lab=DL}
C {lab_pin.sym} 320 110 0 1 {name=l13 sig_type=std_logic lab=DL}
N 280 60 260 60 {lab=SELB0}
C {lab_pin.sym} 260 60 0 0 {name=l14 sig_type=std_logic lab=SELB0}
N 320 30 320 10 {lab=BL0}
C {lab_pin.sym} 320 10 0 1 {name=l15 sig_type=std_logic lab=BL0}
N 320 60 340 60 {lab=VDD}
C {lab_pin.sym} 340 60 0 1 {name=l16 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 0 260 0 0 {name=MNB0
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
N 20 230 20 210 {lab=BLB0}
C {lab_pin.sym} 20 210 0 1 {name=l17 sig_type=std_logic lab=BLB0}
N -20 260 -40 260 {lab=SEL0}
C {lab_pin.sym} -40 260 0 0 {name=l18 sig_type=std_logic lab=SEL0}
N 20 290 20 310 {lab=DLB}
C {lab_pin.sym} 20 310 0 1 {name=l19 sig_type=std_logic lab=DLB}
N 20 260 40 260 {lab=GND}
C {lab_pin.sym} 40 260 0 1 {name=l20 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 300 260 0 0 {name=MPB0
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
N 320 290 320 310 {lab=DLB}
C {lab_pin.sym} 320 310 0 1 {name=l21 sig_type=std_logic lab=DLB}
N 280 260 260 260 {lab=SELB0}
C {lab_pin.sym} 260 260 0 0 {name=l22 sig_type=std_logic lab=SELB0}
N 320 230 320 210 {lab=BLB0}
C {lab_pin.sym} 320 210 0 1 {name=l23 sig_type=std_logic lab=BLB0}
N 320 260 340 260 {lab=VDD}
C {lab_pin.sym} 340 260 0 1 {name=l24 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 700 -300 0 0 {name=MPI1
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
N 720 -270 720 -250 {lab=SELB1}
C {lab_pin.sym} 720 -250 0 1 {name=l25 sig_type=std_logic lab=SELB1}
N 680 -300 660 -300 {lab=SEL1}
C {lab_pin.sym} 660 -300 0 0 {name=l26 sig_type=std_logic lab=SEL1}
N 720 -330 720 -350 {lab=VDD}
C {lab_pin.sym} 720 -350 0 1 {name=l27 sig_type=std_logic lab=VDD}
N 720 -300 740 -300 {lab=VDD}
C {lab_pin.sym} 740 -300 0 1 {name=l28 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 700 -140 0 0 {name=MNI1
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
N 720 -170 720 -190 {lab=SELB1}
C {lab_pin.sym} 720 -190 0 1 {name=l29 sig_type=std_logic lab=SELB1}
N 680 -140 660 -140 {lab=SEL1}
C {lab_pin.sym} 660 -140 0 0 {name=l30 sig_type=std_logic lab=SEL1}
N 720 -110 720 -90 {lab=GND}
C {lab_pin.sym} 720 -90 0 1 {name=l31 sig_type=std_logic lab=GND}
N 720 -140 740 -140 {lab=GND}
C {lab_pin.sym} 740 -140 0 1 {name=l32 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 700 60 0 0 {name=MNA1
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
N 720 30 720 10 {lab=BL1}
C {lab_pin.sym} 720 10 0 1 {name=l33 sig_type=std_logic lab=BL1}
N 680 60 660 60 {lab=SEL1}
C {lab_pin.sym} 660 60 0 0 {name=l34 sig_type=std_logic lab=SEL1}
N 720 90 720 110 {lab=DL}
C {lab_pin.sym} 720 110 0 1 {name=l35 sig_type=std_logic lab=DL}
N 720 60 740 60 {lab=GND}
C {lab_pin.sym} 740 60 0 1 {name=l36 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 1000 60 0 0 {name=MPA1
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
N 1020 90 1020 110 {lab=DL}
C {lab_pin.sym} 1020 110 0 1 {name=l37 sig_type=std_logic lab=DL}
N 980 60 960 60 {lab=SELB1}
C {lab_pin.sym} 960 60 0 0 {name=l38 sig_type=std_logic lab=SELB1}
N 1020 30 1020 10 {lab=BL1}
C {lab_pin.sym} 1020 10 0 1 {name=l39 sig_type=std_logic lab=BL1}
N 1020 60 1040 60 {lab=VDD}
C {lab_pin.sym} 1040 60 0 1 {name=l40 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 700 260 0 0 {name=MNB1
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
N 720 230 720 210 {lab=BLB1}
C {lab_pin.sym} 720 210 0 1 {name=l41 sig_type=std_logic lab=BLB1}
N 680 260 660 260 {lab=SEL1}
C {lab_pin.sym} 660 260 0 0 {name=l42 sig_type=std_logic lab=SEL1}
N 720 290 720 310 {lab=DLB}
C {lab_pin.sym} 720 310 0 1 {name=l43 sig_type=std_logic lab=DLB}
N 720 260 740 260 {lab=GND}
C {lab_pin.sym} 740 260 0 1 {name=l44 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 1000 260 0 0 {name=MPB1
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
N 1020 290 1020 310 {lab=DLB}
C {lab_pin.sym} 1020 310 0 1 {name=l45 sig_type=std_logic lab=DLB}
N 980 260 960 260 {lab=SELB1}
C {lab_pin.sym} 960 260 0 0 {name=l46 sig_type=std_logic lab=SELB1}
N 1020 230 1020 210 {lab=BLB1}
C {lab_pin.sym} 1020 210 0 1 {name=l47 sig_type=std_logic lab=BLB1}
N 1020 260 1040 260 {lab=VDD}
C {lab_pin.sym} 1040 260 0 1 {name=l48 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 1400 -300 0 0 {name=MPI2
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
N 1420 -270 1420 -250 {lab=SELB2}
C {lab_pin.sym} 1420 -250 0 1 {name=l49 sig_type=std_logic lab=SELB2}
N 1380 -300 1360 -300 {lab=SEL2}
C {lab_pin.sym} 1360 -300 0 0 {name=l50 sig_type=std_logic lab=SEL2}
N 1420 -330 1420 -350 {lab=VDD}
C {lab_pin.sym} 1420 -350 0 1 {name=l51 sig_type=std_logic lab=VDD}
N 1420 -300 1440 -300 {lab=VDD}
C {lab_pin.sym} 1440 -300 0 1 {name=l52 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 1400 -140 0 0 {name=MNI2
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
N 1420 -170 1420 -190 {lab=SELB2}
C {lab_pin.sym} 1420 -190 0 1 {name=l53 sig_type=std_logic lab=SELB2}
N 1380 -140 1360 -140 {lab=SEL2}
C {lab_pin.sym} 1360 -140 0 0 {name=l54 sig_type=std_logic lab=SEL2}
N 1420 -110 1420 -90 {lab=GND}
C {lab_pin.sym} 1420 -90 0 1 {name=l55 sig_type=std_logic lab=GND}
N 1420 -140 1440 -140 {lab=GND}
C {lab_pin.sym} 1440 -140 0 1 {name=l56 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 1400 60 0 0 {name=MNA2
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
N 1420 30 1420 10 {lab=BL2}
C {lab_pin.sym} 1420 10 0 1 {name=l57 sig_type=std_logic lab=BL2}
N 1380 60 1360 60 {lab=SEL2}
C {lab_pin.sym} 1360 60 0 0 {name=l58 sig_type=std_logic lab=SEL2}
N 1420 90 1420 110 {lab=DL}
C {lab_pin.sym} 1420 110 0 1 {name=l59 sig_type=std_logic lab=DL}
N 1420 60 1440 60 {lab=GND}
C {lab_pin.sym} 1440 60 0 1 {name=l60 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 1700 60 0 0 {name=MPA2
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
N 1720 90 1720 110 {lab=DL}
C {lab_pin.sym} 1720 110 0 1 {name=l61 sig_type=std_logic lab=DL}
N 1680 60 1660 60 {lab=SELB2}
C {lab_pin.sym} 1660 60 0 0 {name=l62 sig_type=std_logic lab=SELB2}
N 1720 30 1720 10 {lab=BL2}
C {lab_pin.sym} 1720 10 0 1 {name=l63 sig_type=std_logic lab=BL2}
N 1720 60 1740 60 {lab=VDD}
C {lab_pin.sym} 1740 60 0 1 {name=l64 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 1400 260 0 0 {name=MNB2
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
N 1420 230 1420 210 {lab=BLB2}
C {lab_pin.sym} 1420 210 0 1 {name=l65 sig_type=std_logic lab=BLB2}
N 1380 260 1360 260 {lab=SEL2}
C {lab_pin.sym} 1360 260 0 0 {name=l66 sig_type=std_logic lab=SEL2}
N 1420 290 1420 310 {lab=DLB}
C {lab_pin.sym} 1420 310 0 1 {name=l67 sig_type=std_logic lab=DLB}
N 1420 260 1440 260 {lab=GND}
C {lab_pin.sym} 1440 260 0 1 {name=l68 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 1700 260 0 0 {name=MPB2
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
N 1720 290 1720 310 {lab=DLB}
C {lab_pin.sym} 1720 310 0 1 {name=l69 sig_type=std_logic lab=DLB}
N 1680 260 1660 260 {lab=SELB2}
C {lab_pin.sym} 1660 260 0 0 {name=l70 sig_type=std_logic lab=SELB2}
N 1720 230 1720 210 {lab=BLB2}
C {lab_pin.sym} 1720 210 0 1 {name=l71 sig_type=std_logic lab=BLB2}
N 1720 260 1740 260 {lab=VDD}
C {lab_pin.sym} 1740 260 0 1 {name=l72 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 2100 -300 0 0 {name=MPI3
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
N 2120 -270 2120 -250 {lab=SELB3}
C {lab_pin.sym} 2120 -250 0 1 {name=l73 sig_type=std_logic lab=SELB3}
N 2080 -300 2060 -300 {lab=SEL3}
C {lab_pin.sym} 2060 -300 0 0 {name=l74 sig_type=std_logic lab=SEL3}
N 2120 -330 2120 -350 {lab=VDD}
C {lab_pin.sym} 2120 -350 0 1 {name=l75 sig_type=std_logic lab=VDD}
N 2120 -300 2140 -300 {lab=VDD}
C {lab_pin.sym} 2140 -300 0 1 {name=l76 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 2100 -140 0 0 {name=MNI3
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
N 2120 -170 2120 -190 {lab=SELB3}
C {lab_pin.sym} 2120 -190 0 1 {name=l77 sig_type=std_logic lab=SELB3}
N 2080 -140 2060 -140 {lab=SEL3}
C {lab_pin.sym} 2060 -140 0 0 {name=l78 sig_type=std_logic lab=SEL3}
N 2120 -110 2120 -90 {lab=GND}
C {lab_pin.sym} 2120 -90 0 1 {name=l79 sig_type=std_logic lab=GND}
N 2120 -140 2140 -140 {lab=GND}
C {lab_pin.sym} 2140 -140 0 1 {name=l80 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 2100 60 0 0 {name=MNA3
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
N 2120 30 2120 10 {lab=BL3}
C {lab_pin.sym} 2120 10 0 1 {name=l81 sig_type=std_logic lab=BL3}
N 2080 60 2060 60 {lab=SEL3}
C {lab_pin.sym} 2060 60 0 0 {name=l82 sig_type=std_logic lab=SEL3}
N 2120 90 2120 110 {lab=DL}
C {lab_pin.sym} 2120 110 0 1 {name=l83 sig_type=std_logic lab=DL}
N 2120 60 2140 60 {lab=GND}
C {lab_pin.sym} 2140 60 0 1 {name=l84 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 2400 60 0 0 {name=MPA3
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
N 2420 90 2420 110 {lab=DL}
C {lab_pin.sym} 2420 110 0 1 {name=l85 sig_type=std_logic lab=DL}
N 2380 60 2360 60 {lab=SELB3}
C {lab_pin.sym} 2360 60 0 0 {name=l86 sig_type=std_logic lab=SELB3}
N 2420 30 2420 10 {lab=BL3}
C {lab_pin.sym} 2420 10 0 1 {name=l87 sig_type=std_logic lab=BL3}
N 2420 60 2440 60 {lab=VDD}
C {lab_pin.sym} 2440 60 0 1 {name=l88 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 2100 260 0 0 {name=MNB3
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
N 2120 230 2120 210 {lab=BLB3}
C {lab_pin.sym} 2120 210 0 1 {name=l89 sig_type=std_logic lab=BLB3}
N 2080 260 2060 260 {lab=SEL3}
C {lab_pin.sym} 2060 260 0 0 {name=l90 sig_type=std_logic lab=SEL3}
N 2120 290 2120 310 {lab=DLB}
C {lab_pin.sym} 2120 310 0 1 {name=l91 sig_type=std_logic lab=DLB}
N 2120 260 2140 260 {lab=GND}
C {lab_pin.sym} 2140 260 0 1 {name=l92 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 2400 260 0 0 {name=MPB3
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
N 2420 290 2420 310 {lab=DLB}
C {lab_pin.sym} 2420 310 0 1 {name=l93 sig_type=std_logic lab=DLB}
N 2380 260 2360 260 {lab=SELB3}
C {lab_pin.sym} 2360 260 0 0 {name=l94 sig_type=std_logic lab=SELB3}
N 2420 230 2420 210 {lab=BLB3}
C {lab_pin.sym} 2420 210 0 1 {name=l95 sig_type=std_logic lab=BLB3}
N 2420 260 2440 260 {lab=VDD}
C {lab_pin.sym} 2440 260 0 1 {name=l96 sig_type=std_logic lab=VDD}
C {iopin.sym} -300 -480 0 0 {name=p1 lab=BL0}
C {iopin.sym} -300 -450 0 0 {name=p2 lab=BL1}
C {iopin.sym} -300 -420 0 0 {name=p3 lab=BL2}
C {iopin.sym} -300 -390 0 0 {name=p4 lab=BL3}
C {iopin.sym} -300 -360 0 0 {name=p5 lab=BLB0}
C {iopin.sym} -300 -330 0 0 {name=p6 lab=BLB1}
C {iopin.sym} -300 -300 0 0 {name=p7 lab=BLB2}
C {iopin.sym} -300 -270 0 0 {name=p8 lab=BLB3}
C {iopin.sym} -300 -240 0 0 {name=p9 lab=SEL0}
C {iopin.sym} -300 -210 0 0 {name=p10 lab=SEL1}
C {iopin.sym} -300 -180 0 0 {name=p11 lab=SEL2}
C {iopin.sym} -300 -150 0 0 {name=p12 lab=SEL3}
C {iopin.sym} -300 -120 0 0 {name=p13 lab=DL}
C {iopin.sym} -300 -90 0 0 {name=p14 lab=DLB}
C {iopin.sym} -300 -60 0 0 {name=p15 lab=VDD}
C {iopin.sym} -300 -30 0 0 {name=p16 lab=GND}
