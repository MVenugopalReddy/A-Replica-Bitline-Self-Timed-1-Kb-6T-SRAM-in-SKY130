v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {06 - 2:4 decoder (active-high outputs): Yi = 1 when (A1 A0) = i} -200 -300 0 0 0.4 0.4 {}
C {inv.sym} 0 -100 0 0 {name=xi0}
N -60 -100 -80 -100 {lab=A0}
C {lab_pin.sym} -80 -100 0 0 {name=l1 sig_type=std_logic lab=A0}
N 60 -100 80 -100 {lab=A0B}
C {lab_pin.sym} 80 -100 0 1 {name=l2 sig_type=std_logic lab=A0B}
N -20 -140 -20 -160 {lab=VDD}
C {lab_pin.sym} -20 -160 0 1 {name=l3 sig_type=std_logic lab=VDD}
N -20 -60 -20 -40 {lab=GND}
C {lab_pin.sym} -20 -40 0 1 {name=l4 sig_type=std_logic lab=GND}
C {inv.sym} 0 40 0 0 {name=xi1}
N -60 40 -80 40 {lab=A1}
C {lab_pin.sym} -80 40 0 0 {name=l5 sig_type=std_logic lab=A1}
N 60 40 80 40 {lab=A1B}
C {lab_pin.sym} 80 40 0 1 {name=l6 sig_type=std_logic lab=A1B}
N -20 0 -20 -20 {lab=VDD}
C {lab_pin.sym} -20 -20 0 1 {name=l7 sig_type=std_logic lab=VDD}
N -20 80 -20 100 {lab=GND}
C {lab_pin.sym} -20 100 0 1 {name=l8 sig_type=std_logic lab=GND}
C {nand2.sym} 300 -100 0 0 {name=xn0}
N 240 -110 220 -110 {lab=A1B}
C {lab_pin.sym} 220 -110 0 0 {name=l9 sig_type=std_logic lab=A1B}
N 240 -90 220 -90 {lab=A0B}
C {lab_pin.sym} 220 -90 0 0 {name=l10 sig_type=std_logic lab=A0B}
N 360 -110 380 -110 {lab=Y0B}
C {lab_pin.sym} 380 -110 0 1 {name=l11 sig_type=std_logic lab=Y0B}
N 280 -150 280 -170 {lab=VDD}
C {lab_pin.sym} 280 -170 0 1 {name=l12 sig_type=std_logic lab=VDD}
N 280 -50 280 -30 {lab=GND}
C {lab_pin.sym} 280 -30 0 1 {name=l13 sig_type=std_logic lab=GND}
C {inv.sym} 560 -100 0 0 {name=xo0}
N 500 -100 480 -100 {lab=Y0B}
C {lab_pin.sym} 480 -100 0 0 {name=l14 sig_type=std_logic lab=Y0B}
N 620 -100 640 -100 {lab=Y0}
C {lab_pin.sym} 640 -100 0 1 {name=l15 sig_type=std_logic lab=Y0}
N 540 -140 540 -160 {lab=VDD}
C {lab_pin.sym} 540 -160 0 1 {name=l16 sig_type=std_logic lab=VDD}
N 540 -60 540 -40 {lab=GND}
C {lab_pin.sym} 540 -40 0 1 {name=l17 sig_type=std_logic lab=GND}
C {nand2.sym} 300 100 0 0 {name=xn1}
N 240 90 220 90 {lab=A1B}
C {lab_pin.sym} 220 90 0 0 {name=l18 sig_type=std_logic lab=A1B}
N 240 110 220 110 {lab=A0}
C {lab_pin.sym} 220 110 0 0 {name=l19 sig_type=std_logic lab=A0}
N 360 90 380 90 {lab=Y1B}
C {lab_pin.sym} 380 90 0 1 {name=l20 sig_type=std_logic lab=Y1B}
N 280 50 280 30 {lab=VDD}
C {lab_pin.sym} 280 30 0 1 {name=l21 sig_type=std_logic lab=VDD}
N 280 150 280 170 {lab=GND}
C {lab_pin.sym} 280 170 0 1 {name=l22 sig_type=std_logic lab=GND}
C {inv.sym} 560 100 0 0 {name=xo1}
N 500 100 480 100 {lab=Y1B}
C {lab_pin.sym} 480 100 0 0 {name=l23 sig_type=std_logic lab=Y1B}
N 620 100 640 100 {lab=Y1}
C {lab_pin.sym} 640 100 0 1 {name=l24 sig_type=std_logic lab=Y1}
N 540 60 540 40 {lab=VDD}
C {lab_pin.sym} 540 40 0 1 {name=l25 sig_type=std_logic lab=VDD}
N 540 140 540 160 {lab=GND}
C {lab_pin.sym} 540 160 0 1 {name=l26 sig_type=std_logic lab=GND}
C {nand2.sym} 300 300 0 0 {name=xn2}
N 240 290 220 290 {lab=A1}
C {lab_pin.sym} 220 290 0 0 {name=l27 sig_type=std_logic lab=A1}
N 240 310 220 310 {lab=A0B}
C {lab_pin.sym} 220 310 0 0 {name=l28 sig_type=std_logic lab=A0B}
N 360 290 380 290 {lab=Y2B}
C {lab_pin.sym} 380 290 0 1 {name=l29 sig_type=std_logic lab=Y2B}
N 280 250 280 230 {lab=VDD}
C {lab_pin.sym} 280 230 0 1 {name=l30 sig_type=std_logic lab=VDD}
N 280 350 280 370 {lab=GND}
C {lab_pin.sym} 280 370 0 1 {name=l31 sig_type=std_logic lab=GND}
C {inv.sym} 560 300 0 0 {name=xo2}
N 500 300 480 300 {lab=Y2B}
C {lab_pin.sym} 480 300 0 0 {name=l32 sig_type=std_logic lab=Y2B}
N 620 300 640 300 {lab=Y2}
C {lab_pin.sym} 640 300 0 1 {name=l33 sig_type=std_logic lab=Y2}
N 540 260 540 240 {lab=VDD}
C {lab_pin.sym} 540 240 0 1 {name=l34 sig_type=std_logic lab=VDD}
N 540 340 540 360 {lab=GND}
C {lab_pin.sym} 540 360 0 1 {name=l35 sig_type=std_logic lab=GND}
C {nand2.sym} 300 500 0 0 {name=xn3}
N 240 490 220 490 {lab=A1}
C {lab_pin.sym} 220 490 0 0 {name=l36 sig_type=std_logic lab=A1}
N 240 510 220 510 {lab=A0}
C {lab_pin.sym} 220 510 0 0 {name=l37 sig_type=std_logic lab=A0}
N 360 490 380 490 {lab=Y3B}
C {lab_pin.sym} 380 490 0 1 {name=l38 sig_type=std_logic lab=Y3B}
N 280 450 280 430 {lab=VDD}
C {lab_pin.sym} 280 430 0 1 {name=l39 sig_type=std_logic lab=VDD}
N 280 550 280 570 {lab=GND}
C {lab_pin.sym} 280 570 0 1 {name=l40 sig_type=std_logic lab=GND}
C {inv.sym} 560 500 0 0 {name=xo3}
N 500 500 480 500 {lab=Y3B}
C {lab_pin.sym} 480 500 0 0 {name=l41 sig_type=std_logic lab=Y3B}
N 620 500 640 500 {lab=Y3}
C {lab_pin.sym} 640 500 0 1 {name=l42 sig_type=std_logic lab=Y3}
N 540 460 540 440 {lab=VDD}
C {lab_pin.sym} 540 440 0 1 {name=l43 sig_type=std_logic lab=VDD}
N 540 540 540 560 {lab=GND}
C {lab_pin.sym} 540 560 0 1 {name=l44 sig_type=std_logic lab=GND}
C {iopin.sym} -200 -260 0 0 {name=p1 lab=A0}
C {iopin.sym} -200 -230 0 0 {name=p2 lab=A1}
C {iopin.sym} -200 -200 0 0 {name=p3 lab=Y0}
C {iopin.sym} -200 -170 0 0 {name=p4 lab=Y1}
C {iopin.sym} -200 -140 0 0 {name=p5 lab=Y2}
C {iopin.sym} -200 -110 0 0 {name=p6 lab=Y3}
C {iopin.sym} -200 -80 0 0 {name=p7 lab=VDD}
C {iopin.sym} -200 -50 0 0 {name=p8 lab=GND}
