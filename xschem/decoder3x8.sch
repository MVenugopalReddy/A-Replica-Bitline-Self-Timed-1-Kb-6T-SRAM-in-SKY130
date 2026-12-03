v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {3:8 predecoder (active-high): Yi = 1 when (A2 A1 A0) = i} -200 -300 0 0 0.4 0.4 {}
C {inv.sym} 0 -100 0 0 {name=xi0}
N -60 -100 -80 -100 {lab=A0}
C {lab_pin.sym} -80 -100 0 0 {name=l1 sig_type=std_logic lab=A0}
N 60 -100 80 -100 {lab=A0B}
C {lab_pin.sym} 80 -100 0 1 {name=l2 sig_type=std_logic lab=A0B}
N -20 -140 -20 -160 {lab=VDD}
C {lab_pin.sym} -20 -160 0 1 {name=l3 sig_type=std_logic lab=VDD}
N -20 -60 -20 -40 {lab=GND}
C {lab_pin.sym} -20 -40 0 1 {name=l4 sig_type=std_logic lab=GND}
C {inv.sym} 0 120 0 0 {name=xi1}
N -60 120 -80 120 {lab=A1}
C {lab_pin.sym} -80 120 0 0 {name=l5 sig_type=std_logic lab=A1}
N 60 120 80 120 {lab=A1B}
C {lab_pin.sym} 80 120 0 1 {name=l6 sig_type=std_logic lab=A1B}
N -20 80 -20 60 {lab=VDD}
C {lab_pin.sym} -20 60 0 1 {name=l7 sig_type=std_logic lab=VDD}
N -20 160 -20 180 {lab=GND}
C {lab_pin.sym} -20 180 0 1 {name=l8 sig_type=std_logic lab=GND}
C {inv.sym} 0 340 0 0 {name=xi2}
N -60 340 -80 340 {lab=A2}
C {lab_pin.sym} -80 340 0 0 {name=l9 sig_type=std_logic lab=A2}
N 60 340 80 340 {lab=A2B}
C {lab_pin.sym} 80 340 0 1 {name=l10 sig_type=std_logic lab=A2B}
N -20 300 -20 280 {lab=VDD}
C {lab_pin.sym} -20 280 0 1 {name=l11 sig_type=std_logic lab=VDD}
N -20 380 -20 400 {lab=GND}
C {lab_pin.sym} -20 400 0 1 {name=l12 sig_type=std_logic lab=GND}
C {nand3.sym} 300 -100 0 0 {name=xn0}
N 240 -120 220 -120 {lab=A0B}
C {lab_pin.sym} 220 -120 0 0 {name=l13 sig_type=std_logic lab=A0B}
N 240 -100 220 -100 {lab=A1B}
C {lab_pin.sym} 220 -100 0 0 {name=l14 sig_type=std_logic lab=A1B}
N 240 -80 220 -80 {lab=A2B}
C {lab_pin.sym} 220 -80 0 0 {name=l15 sig_type=std_logic lab=A2B}
N 360 -120 380 -120 {lab=Y0B}
C {lab_pin.sym} 380 -120 0 1 {name=l16 sig_type=std_logic lab=Y0B}
N 280 -160 280 -180 {lab=VDD}
C {lab_pin.sym} 280 -180 0 1 {name=l17 sig_type=std_logic lab=VDD}
N 280 -40 280 -20 {lab=GND}
C {lab_pin.sym} 280 -20 0 1 {name=l18 sig_type=std_logic lab=GND}
C {inv.sym} 560 -100 0 0 {name=xo0}
N 500 -100 480 -100 {lab=Y0B}
C {lab_pin.sym} 480 -100 0 0 {name=l19 sig_type=std_logic lab=Y0B}
N 620 -100 640 -100 {lab=Y0}
C {lab_pin.sym} 640 -100 0 1 {name=l20 sig_type=std_logic lab=Y0}
N 540 -140 540 -160 {lab=VDD}
C {lab_pin.sym} 540 -160 0 1 {name=l21 sig_type=std_logic lab=VDD}
N 540 -60 540 -40 {lab=GND}
C {lab_pin.sym} 540 -40 0 1 {name=l22 sig_type=std_logic lab=GND}
C {nand3.sym} 300 120 0 0 {name=xn1}
N 240 100 220 100 {lab=A0}
C {lab_pin.sym} 220 100 0 0 {name=l23 sig_type=std_logic lab=A0}
N 240 120 220 120 {lab=A1B}
C {lab_pin.sym} 220 120 0 0 {name=l24 sig_type=std_logic lab=A1B}
N 240 140 220 140 {lab=A2B}
C {lab_pin.sym} 220 140 0 0 {name=l25 sig_type=std_logic lab=A2B}
N 360 100 380 100 {lab=Y1B}
C {lab_pin.sym} 380 100 0 1 {name=l26 sig_type=std_logic lab=Y1B}
N 280 60 280 40 {lab=VDD}
C {lab_pin.sym} 280 40 0 1 {name=l27 sig_type=std_logic lab=VDD}
N 280 180 280 200 {lab=GND}
C {lab_pin.sym} 280 200 0 1 {name=l28 sig_type=std_logic lab=GND}
C {inv.sym} 560 120 0 0 {name=xo1}
N 500 120 480 120 {lab=Y1B}
C {lab_pin.sym} 480 120 0 0 {name=l29 sig_type=std_logic lab=Y1B}
N 620 120 640 120 {lab=Y1}
C {lab_pin.sym} 640 120 0 1 {name=l30 sig_type=std_logic lab=Y1}
N 540 80 540 60 {lab=VDD}
C {lab_pin.sym} 540 60 0 1 {name=l31 sig_type=std_logic lab=VDD}
N 540 160 540 180 {lab=GND}
C {lab_pin.sym} 540 180 0 1 {name=l32 sig_type=std_logic lab=GND}
C {nand3.sym} 300 340 0 0 {name=xn2}
N 240 320 220 320 {lab=A0B}
C {lab_pin.sym} 220 320 0 0 {name=l33 sig_type=std_logic lab=A0B}
N 240 340 220 340 {lab=A1}
C {lab_pin.sym} 220 340 0 0 {name=l34 sig_type=std_logic lab=A1}
N 240 360 220 360 {lab=A2B}
C {lab_pin.sym} 220 360 0 0 {name=l35 sig_type=std_logic lab=A2B}
N 360 320 380 320 {lab=Y2B}
C {lab_pin.sym} 380 320 0 1 {name=l36 sig_type=std_logic lab=Y2B}
N 280 280 280 260 {lab=VDD}
C {lab_pin.sym} 280 260 0 1 {name=l37 sig_type=std_logic lab=VDD}
N 280 400 280 420 {lab=GND}
C {lab_pin.sym} 280 420 0 1 {name=l38 sig_type=std_logic lab=GND}
C {inv.sym} 560 340 0 0 {name=xo2}
N 500 340 480 340 {lab=Y2B}
C {lab_pin.sym} 480 340 0 0 {name=l39 sig_type=std_logic lab=Y2B}
N 620 340 640 340 {lab=Y2}
C {lab_pin.sym} 640 340 0 1 {name=l40 sig_type=std_logic lab=Y2}
N 540 300 540 280 {lab=VDD}
C {lab_pin.sym} 540 280 0 1 {name=l41 sig_type=std_logic lab=VDD}
N 540 380 540 400 {lab=GND}
C {lab_pin.sym} 540 400 0 1 {name=l42 sig_type=std_logic lab=GND}
C {nand3.sym} 300 560 0 0 {name=xn3}
N 240 540 220 540 {lab=A0}
C {lab_pin.sym} 220 540 0 0 {name=l43 sig_type=std_logic lab=A0}
N 240 560 220 560 {lab=A1}
C {lab_pin.sym} 220 560 0 0 {name=l44 sig_type=std_logic lab=A1}
N 240 580 220 580 {lab=A2B}
C {lab_pin.sym} 220 580 0 0 {name=l45 sig_type=std_logic lab=A2B}
N 360 540 380 540 {lab=Y3B}
C {lab_pin.sym} 380 540 0 1 {name=l46 sig_type=std_logic lab=Y3B}
N 280 500 280 480 {lab=VDD}
C {lab_pin.sym} 280 480 0 1 {name=l47 sig_type=std_logic lab=VDD}
N 280 620 280 640 {lab=GND}
C {lab_pin.sym} 280 640 0 1 {name=l48 sig_type=std_logic lab=GND}
C {inv.sym} 560 560 0 0 {name=xo3}
N 500 560 480 560 {lab=Y3B}
C {lab_pin.sym} 480 560 0 0 {name=l49 sig_type=std_logic lab=Y3B}
N 620 560 640 560 {lab=Y3}
C {lab_pin.sym} 640 560 0 1 {name=l50 sig_type=std_logic lab=Y3}
N 540 520 540 500 {lab=VDD}
C {lab_pin.sym} 540 500 0 1 {name=l51 sig_type=std_logic lab=VDD}
N 540 600 540 620 {lab=GND}
C {lab_pin.sym} 540 620 0 1 {name=l52 sig_type=std_logic lab=GND}
C {nand3.sym} 300 780 0 0 {name=xn4}
N 240 760 220 760 {lab=A0B}
C {lab_pin.sym} 220 760 0 0 {name=l53 sig_type=std_logic lab=A0B}
N 240 780 220 780 {lab=A1B}
C {lab_pin.sym} 220 780 0 0 {name=l54 sig_type=std_logic lab=A1B}
N 240 800 220 800 {lab=A2}
C {lab_pin.sym} 220 800 0 0 {name=l55 sig_type=std_logic lab=A2}
N 360 760 380 760 {lab=Y4B}
C {lab_pin.sym} 380 760 0 1 {name=l56 sig_type=std_logic lab=Y4B}
N 280 720 280 700 {lab=VDD}
C {lab_pin.sym} 280 700 0 1 {name=l57 sig_type=std_logic lab=VDD}
N 280 840 280 860 {lab=GND}
C {lab_pin.sym} 280 860 0 1 {name=l58 sig_type=std_logic lab=GND}
C {inv.sym} 560 780 0 0 {name=xo4}
N 500 780 480 780 {lab=Y4B}
C {lab_pin.sym} 480 780 0 0 {name=l59 sig_type=std_logic lab=Y4B}
N 620 780 640 780 {lab=Y4}
C {lab_pin.sym} 640 780 0 1 {name=l60 sig_type=std_logic lab=Y4}
N 540 740 540 720 {lab=VDD}
C {lab_pin.sym} 540 720 0 1 {name=l61 sig_type=std_logic lab=VDD}
N 540 820 540 840 {lab=GND}
C {lab_pin.sym} 540 840 0 1 {name=l62 sig_type=std_logic lab=GND}
C {nand3.sym} 300 1000 0 0 {name=xn5}
N 240 980 220 980 {lab=A0}
C {lab_pin.sym} 220 980 0 0 {name=l63 sig_type=std_logic lab=A0}
N 240 1000 220 1000 {lab=A1B}
C {lab_pin.sym} 220 1000 0 0 {name=l64 sig_type=std_logic lab=A1B}
N 240 1020 220 1020 {lab=A2}
C {lab_pin.sym} 220 1020 0 0 {name=l65 sig_type=std_logic lab=A2}
N 360 980 380 980 {lab=Y5B}
C {lab_pin.sym} 380 980 0 1 {name=l66 sig_type=std_logic lab=Y5B}
N 280 940 280 920 {lab=VDD}
C {lab_pin.sym} 280 920 0 1 {name=l67 sig_type=std_logic lab=VDD}
N 280 1060 280 1080 {lab=GND}
C {lab_pin.sym} 280 1080 0 1 {name=l68 sig_type=std_logic lab=GND}
C {inv.sym} 560 1000 0 0 {name=xo5}
N 500 1000 480 1000 {lab=Y5B}
C {lab_pin.sym} 480 1000 0 0 {name=l69 sig_type=std_logic lab=Y5B}
N 620 1000 640 1000 {lab=Y5}
C {lab_pin.sym} 640 1000 0 1 {name=l70 sig_type=std_logic lab=Y5}
N 540 960 540 940 {lab=VDD}
C {lab_pin.sym} 540 940 0 1 {name=l71 sig_type=std_logic lab=VDD}
N 540 1040 540 1060 {lab=GND}
C {lab_pin.sym} 540 1060 0 1 {name=l72 sig_type=std_logic lab=GND}
C {nand3.sym} 300 1220 0 0 {name=xn6}
N 240 1200 220 1200 {lab=A0B}
C {lab_pin.sym} 220 1200 0 0 {name=l73 sig_type=std_logic lab=A0B}
N 240 1220 220 1220 {lab=A1}
C {lab_pin.sym} 220 1220 0 0 {name=l74 sig_type=std_logic lab=A1}
N 240 1240 220 1240 {lab=A2}
C {lab_pin.sym} 220 1240 0 0 {name=l75 sig_type=std_logic lab=A2}
N 360 1200 380 1200 {lab=Y6B}
C {lab_pin.sym} 380 1200 0 1 {name=l76 sig_type=std_logic lab=Y6B}
N 280 1160 280 1140 {lab=VDD}
C {lab_pin.sym} 280 1140 0 1 {name=l77 sig_type=std_logic lab=VDD}
N 280 1280 280 1300 {lab=GND}
C {lab_pin.sym} 280 1300 0 1 {name=l78 sig_type=std_logic lab=GND}
C {inv.sym} 560 1220 0 0 {name=xo6}
N 500 1220 480 1220 {lab=Y6B}
C {lab_pin.sym} 480 1220 0 0 {name=l79 sig_type=std_logic lab=Y6B}
N 620 1220 640 1220 {lab=Y6}
C {lab_pin.sym} 640 1220 0 1 {name=l80 sig_type=std_logic lab=Y6}
N 540 1180 540 1160 {lab=VDD}
C {lab_pin.sym} 540 1160 0 1 {name=l81 sig_type=std_logic lab=VDD}
N 540 1260 540 1280 {lab=GND}
C {lab_pin.sym} 540 1280 0 1 {name=l82 sig_type=std_logic lab=GND}
C {nand3.sym} 300 1440 0 0 {name=xn7}
N 240 1420 220 1420 {lab=A0}
C {lab_pin.sym} 220 1420 0 0 {name=l83 sig_type=std_logic lab=A0}
N 240 1440 220 1440 {lab=A1}
C {lab_pin.sym} 220 1440 0 0 {name=l84 sig_type=std_logic lab=A1}
N 240 1460 220 1460 {lab=A2}
C {lab_pin.sym} 220 1460 0 0 {name=l85 sig_type=std_logic lab=A2}
N 360 1420 380 1420 {lab=Y7B}
C {lab_pin.sym} 380 1420 0 1 {name=l86 sig_type=std_logic lab=Y7B}
N 280 1380 280 1360 {lab=VDD}
C {lab_pin.sym} 280 1360 0 1 {name=l87 sig_type=std_logic lab=VDD}
N 280 1500 280 1520 {lab=GND}
C {lab_pin.sym} 280 1520 0 1 {name=l88 sig_type=std_logic lab=GND}
C {inv.sym} 560 1440 0 0 {name=xo7}
N 500 1440 480 1440 {lab=Y7B}
C {lab_pin.sym} 480 1440 0 0 {name=l89 sig_type=std_logic lab=Y7B}
N 620 1440 640 1440 {lab=Y7}
C {lab_pin.sym} 640 1440 0 1 {name=l90 sig_type=std_logic lab=Y7}
N 540 1400 540 1380 {lab=VDD}
C {lab_pin.sym} 540 1380 0 1 {name=l91 sig_type=std_logic lab=VDD}
N 540 1480 540 1500 {lab=GND}
C {lab_pin.sym} 540 1500 0 1 {name=l92 sig_type=std_logic lab=GND}
C {iopin.sym} -200 -460 0 0 {name=p1 lab=A0}
C {iopin.sym} -200 -430 0 0 {name=p2 lab=A1}
C {iopin.sym} -200 -400 0 0 {name=p3 lab=A2}
C {iopin.sym} -200 -370 0 0 {name=p4 lab=Y0}
C {iopin.sym} -200 -340 0 0 {name=p5 lab=Y1}
C {iopin.sym} -200 -310 0 0 {name=p6 lab=Y2}
C {iopin.sym} -200 -280 0 0 {name=p7 lab=Y3}
C {iopin.sym} -200 -250 0 0 {name=p8 lab=Y4}
C {iopin.sym} -200 -220 0 0 {name=p9 lab=Y5}
C {iopin.sym} -200 -190 0 0 {name=p10 lab=Y6}
C {iopin.sym} -200 -160 0 0 {name=p11 lab=Y7}
C {iopin.sym} -200 -130 0 0 {name=p12 lab=VDD}
C {iopin.sym} -200 -100 0 0 {name=p13 lab=GND}
