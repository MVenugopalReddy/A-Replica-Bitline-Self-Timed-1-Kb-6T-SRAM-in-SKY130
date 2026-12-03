v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
C {sky130_fd_pr/pfet_01v8.sym} 0 -300 0 0 {name=MP3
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
N 20 -330 20 -350 {lab=BL}
C {lab_pin.sym} 20 -350 0 1 {name=l8 sig_type=std_logic lab=BL}
N 20 -270 20 -250 {lab=SO}
C {lab_pin.sym} 20 -250 0 1 {name=l10 sig_type=std_logic lab=SO}
N -20 -300 -40 -300 {lab=SAE}
C {lab_pin.sym} -40 -300 0 0 {name=l12 sig_type=std_logic lab=SAE}
N 20 -300 40 -300 {lab=VDD}
C {lab_pin.sym} 40 -300 0 1 {name=l14 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 600 -300 0 0 {name=MP4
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
N 620 -330 620 -350 {lab=BLB}
C {lab_pin.sym} 620 -350 0 1 {name=l17 sig_type=std_logic lab=BLB}
N 620 -270 620 -250 {lab=SOB}
C {lab_pin.sym} 620 -250 0 1 {name=l19 sig_type=std_logic lab=SOB}
N 580 -300 560 -300 {lab=SAE}
C {lab_pin.sym} 560 -300 0 0 {name=l21 sig_type=std_logic lab=SAE}
N 620 -300 640 -300 {lab=VDD}
C {lab_pin.sym} 640 -300 0 1 {name=l23 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/pfet_01v8.sym} 0 -100 0 0 {name=MP1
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
N 20 -130 20 -150 {lab=VDD}
C {lab_pin.sym} 20 -150 0 1 {name=l26 sig_type=std_logic lab=VDD}
N 20 -70 20 -50 {lab=SO}
C {lab_pin.sym} 20 -50 0 1 {name=l28 sig_type=std_logic lab=SO}
N -20 -100 -40 -100 {lab=SOB}
C {lab_pin.sym} -40 -100 0 0 {name=l30 sig_type=std_logic lab=SOB}
N 20 -100 40 -100 {lab=VDD}
C {lab_pin.sym} 40 -100 0 1 {name=l32 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 0 100 0 0 {name=MN1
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
N 20 70 20 50 {lab=SO}
C {lab_pin.sym} 20 50 0 1 {name=l35 sig_type=std_logic lab=SO}
N 20 130 20 150 {lab=TAIL}
C {lab_pin.sym} 20 150 0 1 {name=l37 sig_type=std_logic lab=TAIL}
N -20 100 -40 100 {lab=SOB}
C {lab_pin.sym} -40 100 0 0 {name=l39 sig_type=std_logic lab=SOB}
N 20 100 40 100 {lab=GND}
C {lab_pin.sym} 40 100 0 1 {name=l41 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 300 -100 0 0 {name=MP2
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
N 320 -130 320 -150 {lab=VDD}
C {lab_pin.sym} 320 -150 0 1 {name=l44 sig_type=std_logic lab=VDD}
N 320 -70 320 -50 {lab=SOB}
C {lab_pin.sym} 320 -50 0 1 {name=l46 sig_type=std_logic lab=SOB}
N 280 -100 260 -100 {lab=SO}
C {lab_pin.sym} 260 -100 0 0 {name=l48 sig_type=std_logic lab=SO}
N 320 -100 340 -100 {lab=VDD}
C {lab_pin.sym} 340 -100 0 1 {name=l50 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 300 100 0 0 {name=MN2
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
N 320 70 320 50 {lab=SOB}
C {lab_pin.sym} 320 50 0 1 {name=l53 sig_type=std_logic lab=SOB}
N 320 130 320 150 {lab=TAIL}
C {lab_pin.sym} 320 150 0 1 {name=l55 sig_type=std_logic lab=TAIL}
N 280 100 260 100 {lab=SO}
C {lab_pin.sym} 260 100 0 0 {name=l57 sig_type=std_logic lab=SO}
N 320 100 340 100 {lab=GND}
C {lab_pin.sym} 340 100 0 1 {name=l59 sig_type=std_logic lab=GND}
C {sky130_fd_pr/nfet_01v8.sym} 150 300 0 0 {name=MN3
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
N 170 270 170 250 {lab=TAIL}
C {lab_pin.sym} 170 250 0 1 {name=l62 sig_type=std_logic lab=TAIL}
N 170 330 170 350 {lab=GND}
C {lab_pin.sym} 170 350 0 1 {name=l64 sig_type=std_logic lab=GND}
N 130 300 110 300 {lab=SAE}
C {lab_pin.sym} 110 300 0 0 {name=l66 sig_type=std_logic lab=SAE}
N 170 300 190 300 {lab=GND}
C {lab_pin.sym} 190 300 0 1 {name=l68 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 900 -100 0 0 {name=MP5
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
N 920 -130 920 -150 {lab=VDD}
C {lab_pin.sym} 920 -150 0 1 {name=l71 sig_type=std_logic lab=VDD}
N 920 -70 920 -50 {lab=DOUT}
C {lab_pin.sym} 920 -50 0 1 {name=l73 sig_type=std_logic lab=DOUT}
N 880 -100 860 -100 {lab=SOB}
C {lab_pin.sym} 860 -100 0 0 {name=l75 sig_type=std_logic lab=SOB}
N 920 -100 940 -100 {lab=VDD}
C {lab_pin.sym} 940 -100 0 1 {name=l77 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 900 100 0 0 {name=MN5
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
N 920 70 920 50 {lab=DOUT}
C {lab_pin.sym} 920 50 0 1 {name=l80 sig_type=std_logic lab=DOUT}
N 920 130 920 150 {lab=GND}
C {lab_pin.sym} 920 150 0 1 {name=l82 sig_type=std_logic lab=GND}
N 880 100 860 100 {lab=SOB}
C {lab_pin.sym} 860 100 0 0 {name=l84 sig_type=std_logic lab=SOB}
N 920 100 940 100 {lab=GND}
C {lab_pin.sym} 940 100 0 1 {name=l86 sig_type=std_logic lab=GND}
C {sky130_fd_pr/pfet_01v8.sym} 1200 -100 0 0 {name=MP6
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
N 1220 -130 1220 -150 {lab=VDD}
C {lab_pin.sym} 1220 -150 0 1 {name=l89 sig_type=std_logic lab=VDD}
N 1220 -70 1220 -50 {lab=DOUTB}
C {lab_pin.sym} 1220 -50 0 1 {name=l91 sig_type=std_logic lab=DOUTB}
N 1180 -100 1160 -100 {lab=SO}
C {lab_pin.sym} 1160 -100 0 0 {name=l93 sig_type=std_logic lab=SO}
N 1220 -100 1240 -100 {lab=VDD}
C {lab_pin.sym} 1240 -100 0 1 {name=l95 sig_type=std_logic lab=VDD}
C {sky130_fd_pr/nfet_01v8.sym} 1200 100 0 0 {name=MN6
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
N 1220 70 1220 50 {lab=DOUTB}
C {lab_pin.sym} 1220 50 0 1 {name=l98 sig_type=std_logic lab=DOUTB}
N 1220 130 1220 150 {lab=GND}
C {lab_pin.sym} 1220 150 0 1 {name=l100 sig_type=std_logic lab=GND}
N 1180 100 1160 100 {lab=SO}
C {lab_pin.sym} 1160 100 0 0 {name=l102 sig_type=std_logic lab=SO}
N 1220 100 1240 100 {lab=GND}
C {lab_pin.sym} 1240 100 0 1 {name=l104 sig_type=std_logic lab=GND}
C {iopin.sym} -300 -460 0 0 {name=p1 lab=BL}
C {iopin.sym} -300 -430 0 0 {name=p2 lab=BLB}
C {iopin.sym} -300 -400 0 0 {name=p3 lab=SAE}
C {iopin.sym} -300 -370 0 0 {name=p4 lab=DOUT}
C {iopin.sym} -300 -340 0 0 {name=p5 lab=DOUTB}
C {iopin.sym} -300 -310 0 0 {name=p6 lab=VDD}
C {iopin.sym} -300 -280 0 0 {name=p7 lab=GND}
T {Latch-type sense amplifier - Sky130A} -320 -580 0 0 0.4 0.4 {}
T {SAE=0: MP3/MP4 pass BL/BLB onto latch nodes SO/SOB   SAE=1: bit lines isolated, MN3 enables latch -> full swing} -320 -550 0 0 0.3 0.3 {}
T {Latch MP1/MP2 W=0.5, MN1/MN2 W=1.0, tail MN3 W=2.0, pass MP3/MP4 W=1.0, output inverters 0.84/0.42   DOUT = stored Q} -320 -525 0 0 0.3 0.3 {}
