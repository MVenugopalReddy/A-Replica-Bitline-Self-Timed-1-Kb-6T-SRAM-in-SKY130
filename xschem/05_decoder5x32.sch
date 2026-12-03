v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {05 - 5:32 row decoder: 2:4 predecode (A1 A0) x 3:8 predecode (A4 A3 A2), NAND3 with EN, word-line drivers} -200 -420 0 0 0.4 0.4 {}
T {WLk = 1 only when address = k AND EN = 1   (k = 4*j + i,  i from A1A0,  j from A4A3A2)} -200 -390 0 0 0.3 0.3 {}
C {06_decoder2x4.sym} 0 -200 0 0 {name=xpre_lo}
N -70 -230 -90 -230 {lab=A0}
C {lab_pin.sym} -90 -230 0 0 {name=l1 sig_type=std_logic lab=A0}
N -70 -210 -90 -210 {lab=A1}
C {lab_pin.sym} -90 -210 0 0 {name=l2 sig_type=std_logic lab=A1}
N 70 -230 90 -230 {lab=P0}
C {lab_pin.sym} 90 -230 0 1 {name=l3 sig_type=std_logic lab=P0}
N 70 -210 90 -210 {lab=P1}
C {lab_pin.sym} 90 -210 0 1 {name=l4 sig_type=std_logic lab=P1}
N 70 -190 90 -190 {lab=P2}
C {lab_pin.sym} 90 -190 0 1 {name=l5 sig_type=std_logic lab=P2}
N 70 -170 90 -170 {lab=P3}
C {lab_pin.sym} 90 -170 0 1 {name=l6 sig_type=std_logic lab=P3}
N -30 -270 -30 -290 {lab=VDD}
C {lab_pin.sym} -30 -290 0 1 {name=l7 sig_type=std_logic lab=VDD}
N -30 -130 -30 -110 {lab=GND}
C {lab_pin.sym} -30 -110 0 1 {name=l8 sig_type=std_logic lab=GND}
C {decoder3x8.sym} 0 100 0 0 {name=xpre_hi}
N -70 30 -90 30 {lab=A2}
C {lab_pin.sym} -90 30 0 0 {name=l9 sig_type=std_logic lab=A2}
N -70 50 -90 50 {lab=A3}
C {lab_pin.sym} -90 50 0 0 {name=l10 sig_type=std_logic lab=A3}
N -70 70 -90 70 {lab=A4}
C {lab_pin.sym} -90 70 0 0 {name=l11 sig_type=std_logic lab=A4}
N 70 30 90 30 {lab=Q0}
C {lab_pin.sym} 90 30 0 1 {name=l12 sig_type=std_logic lab=Q0}
N 70 50 90 50 {lab=Q1}
C {lab_pin.sym} 90 50 0 1 {name=l13 sig_type=std_logic lab=Q1}
N 70 70 90 70 {lab=Q2}
C {lab_pin.sym} 90 70 0 1 {name=l14 sig_type=std_logic lab=Q2}
N 70 90 90 90 {lab=Q3}
C {lab_pin.sym} 90 90 0 1 {name=l15 sig_type=std_logic lab=Q3}
N 70 110 90 110 {lab=Q4}
C {lab_pin.sym} 90 110 0 1 {name=l16 sig_type=std_logic lab=Q4}
N 70 130 90 130 {lab=Q5}
C {lab_pin.sym} 90 130 0 1 {name=l17 sig_type=std_logic lab=Q5}
N 70 150 90 150 {lab=Q6}
C {lab_pin.sym} 90 150 0 1 {name=l18 sig_type=std_logic lab=Q6}
N 70 170 90 170 {lab=Q7}
C {lab_pin.sym} 90 170 0 1 {name=l19 sig_type=std_logic lab=Q7}
N -30 -10 -30 -30 {lab=VDD}
C {lab_pin.sym} -30 -30 0 1 {name=l20 sig_type=std_logic lab=VDD}
N -30 210 -30 230 {lab=GND}
C {lab_pin.sym} -30 230 0 1 {name=l21 sig_type=std_logic lab=GND}
C {nand3.sym} 400 -300 0 0 {name=xg0}
N 340 -320 320 -320 {lab=P0}
C {lab_pin.sym} 320 -320 0 0 {name=l22 sig_type=std_logic lab=P0}
N 340 -300 320 -300 {lab=Q0}
C {lab_pin.sym} 320 -300 0 0 {name=l23 sig_type=std_logic lab=Q0}
N 340 -280 320 -280 {lab=EN}
C {lab_pin.sym} 320 -280 0 0 {name=l24 sig_type=std_logic lab=EN}
N 460 -320 480 -320 {lab=WLB0}
C {lab_pin.sym} 480 -320 0 1 {name=l25 sig_type=std_logic lab=WLB0}
N 380 -360 380 -380 {lab=VDD}
C {lab_pin.sym} 380 -380 0 1 {name=l26 sig_type=std_logic lab=VDD}
N 380 -240 380 -220 {lab=GND}
C {lab_pin.sym} 380 -220 0 1 {name=l27 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 -300 0 0 {name=xd0}
N 600 -300 580 -300 {lab=WLB0}
C {lab_pin.sym} 580 -300 0 0 {name=l28 sig_type=std_logic lab=WLB0}
N 720 -300 740 -300 {lab=WL0}
C {lab_pin.sym} 740 -300 0 1 {name=l29 sig_type=std_logic lab=WL0}
N 640 -340 640 -360 {lab=VDD}
C {lab_pin.sym} 640 -360 0 1 {name=l30 sig_type=std_logic lab=VDD}
N 640 -260 640 -240 {lab=GND}
C {lab_pin.sym} 640 -240 0 1 {name=l31 sig_type=std_logic lab=GND}
C {nand3.sym} 400 -80 0 0 {name=xg1}
N 340 -100 320 -100 {lab=P1}
C {lab_pin.sym} 320 -100 0 0 {name=l32 sig_type=std_logic lab=P1}
N 340 -80 320 -80 {lab=Q0}
C {lab_pin.sym} 320 -80 0 0 {name=l33 sig_type=std_logic lab=Q0}
N 340 -60 320 -60 {lab=EN}
C {lab_pin.sym} 320 -60 0 0 {name=l34 sig_type=std_logic lab=EN}
N 460 -100 480 -100 {lab=WLB1}
C {lab_pin.sym} 480 -100 0 1 {name=l35 sig_type=std_logic lab=WLB1}
N 380 -140 380 -160 {lab=VDD}
C {lab_pin.sym} 380 -160 0 1 {name=l36 sig_type=std_logic lab=VDD}
N 380 -20 380 0 {lab=GND}
C {lab_pin.sym} 380 0 0 1 {name=l37 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 -80 0 0 {name=xd1}
N 600 -80 580 -80 {lab=WLB1}
C {lab_pin.sym} 580 -80 0 0 {name=l38 sig_type=std_logic lab=WLB1}
N 720 -80 740 -80 {lab=WL1}
C {lab_pin.sym} 740 -80 0 1 {name=l39 sig_type=std_logic lab=WL1}
N 640 -120 640 -140 {lab=VDD}
C {lab_pin.sym} 640 -140 0 1 {name=l40 sig_type=std_logic lab=VDD}
N 640 -40 640 -20 {lab=GND}
C {lab_pin.sym} 640 -20 0 1 {name=l41 sig_type=std_logic lab=GND}
C {nand3.sym} 400 140 0 0 {name=xg2}
N 340 120 320 120 {lab=P2}
C {lab_pin.sym} 320 120 0 0 {name=l42 sig_type=std_logic lab=P2}
N 340 140 320 140 {lab=Q0}
C {lab_pin.sym} 320 140 0 0 {name=l43 sig_type=std_logic lab=Q0}
N 340 160 320 160 {lab=EN}
C {lab_pin.sym} 320 160 0 0 {name=l44 sig_type=std_logic lab=EN}
N 460 120 480 120 {lab=WLB2}
C {lab_pin.sym} 480 120 0 1 {name=l45 sig_type=std_logic lab=WLB2}
N 380 80 380 60 {lab=VDD}
C {lab_pin.sym} 380 60 0 1 {name=l46 sig_type=std_logic lab=VDD}
N 380 200 380 220 {lab=GND}
C {lab_pin.sym} 380 220 0 1 {name=l47 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 140 0 0 {name=xd2}
N 600 140 580 140 {lab=WLB2}
C {lab_pin.sym} 580 140 0 0 {name=l48 sig_type=std_logic lab=WLB2}
N 720 140 740 140 {lab=WL2}
C {lab_pin.sym} 740 140 0 1 {name=l49 sig_type=std_logic lab=WL2}
N 640 100 640 80 {lab=VDD}
C {lab_pin.sym} 640 80 0 1 {name=l50 sig_type=std_logic lab=VDD}
N 640 180 640 200 {lab=GND}
C {lab_pin.sym} 640 200 0 1 {name=l51 sig_type=std_logic lab=GND}
C {nand3.sym} 400 360 0 0 {name=xg3}
N 340 340 320 340 {lab=P3}
C {lab_pin.sym} 320 340 0 0 {name=l52 sig_type=std_logic lab=P3}
N 340 360 320 360 {lab=Q0}
C {lab_pin.sym} 320 360 0 0 {name=l53 sig_type=std_logic lab=Q0}
N 340 380 320 380 {lab=EN}
C {lab_pin.sym} 320 380 0 0 {name=l54 sig_type=std_logic lab=EN}
N 460 340 480 340 {lab=WLB3}
C {lab_pin.sym} 480 340 0 1 {name=l55 sig_type=std_logic lab=WLB3}
N 380 300 380 280 {lab=VDD}
C {lab_pin.sym} 380 280 0 1 {name=l56 sig_type=std_logic lab=VDD}
N 380 420 380 440 {lab=GND}
C {lab_pin.sym} 380 440 0 1 {name=l57 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 360 0 0 {name=xd3}
N 600 360 580 360 {lab=WLB3}
C {lab_pin.sym} 580 360 0 0 {name=l58 sig_type=std_logic lab=WLB3}
N 720 360 740 360 {lab=WL3}
C {lab_pin.sym} 740 360 0 1 {name=l59 sig_type=std_logic lab=WL3}
N 640 320 640 300 {lab=VDD}
C {lab_pin.sym} 640 300 0 1 {name=l60 sig_type=std_logic lab=VDD}
N 640 400 640 420 {lab=GND}
C {lab_pin.sym} 640 420 0 1 {name=l61 sig_type=std_logic lab=GND}
C {nand3.sym} 400 580 0 0 {name=xg4}
N 340 560 320 560 {lab=P0}
C {lab_pin.sym} 320 560 0 0 {name=l62 sig_type=std_logic lab=P0}
N 340 580 320 580 {lab=Q1}
C {lab_pin.sym} 320 580 0 0 {name=l63 sig_type=std_logic lab=Q1}
N 340 600 320 600 {lab=EN}
C {lab_pin.sym} 320 600 0 0 {name=l64 sig_type=std_logic lab=EN}
N 460 560 480 560 {lab=WLB4}
C {lab_pin.sym} 480 560 0 1 {name=l65 sig_type=std_logic lab=WLB4}
N 380 520 380 500 {lab=VDD}
C {lab_pin.sym} 380 500 0 1 {name=l66 sig_type=std_logic lab=VDD}
N 380 640 380 660 {lab=GND}
C {lab_pin.sym} 380 660 0 1 {name=l67 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 580 0 0 {name=xd4}
N 600 580 580 580 {lab=WLB4}
C {lab_pin.sym} 580 580 0 0 {name=l68 sig_type=std_logic lab=WLB4}
N 720 580 740 580 {lab=WL4}
C {lab_pin.sym} 740 580 0 1 {name=l69 sig_type=std_logic lab=WL4}
N 640 540 640 520 {lab=VDD}
C {lab_pin.sym} 640 520 0 1 {name=l70 sig_type=std_logic lab=VDD}
N 640 620 640 640 {lab=GND}
C {lab_pin.sym} 640 640 0 1 {name=l71 sig_type=std_logic lab=GND}
C {nand3.sym} 400 800 0 0 {name=xg5}
N 340 780 320 780 {lab=P1}
C {lab_pin.sym} 320 780 0 0 {name=l72 sig_type=std_logic lab=P1}
N 340 800 320 800 {lab=Q1}
C {lab_pin.sym} 320 800 0 0 {name=l73 sig_type=std_logic lab=Q1}
N 340 820 320 820 {lab=EN}
C {lab_pin.sym} 320 820 0 0 {name=l74 sig_type=std_logic lab=EN}
N 460 780 480 780 {lab=WLB5}
C {lab_pin.sym} 480 780 0 1 {name=l75 sig_type=std_logic lab=WLB5}
N 380 740 380 720 {lab=VDD}
C {lab_pin.sym} 380 720 0 1 {name=l76 sig_type=std_logic lab=VDD}
N 380 860 380 880 {lab=GND}
C {lab_pin.sym} 380 880 0 1 {name=l77 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 800 0 0 {name=xd5}
N 600 800 580 800 {lab=WLB5}
C {lab_pin.sym} 580 800 0 0 {name=l78 sig_type=std_logic lab=WLB5}
N 720 800 740 800 {lab=WL5}
C {lab_pin.sym} 740 800 0 1 {name=l79 sig_type=std_logic lab=WL5}
N 640 760 640 740 {lab=VDD}
C {lab_pin.sym} 640 740 0 1 {name=l80 sig_type=std_logic lab=VDD}
N 640 840 640 860 {lab=GND}
C {lab_pin.sym} 640 860 0 1 {name=l81 sig_type=std_logic lab=GND}
C {nand3.sym} 400 1020 0 0 {name=xg6}
N 340 1000 320 1000 {lab=P2}
C {lab_pin.sym} 320 1000 0 0 {name=l82 sig_type=std_logic lab=P2}
N 340 1020 320 1020 {lab=Q1}
C {lab_pin.sym} 320 1020 0 0 {name=l83 sig_type=std_logic lab=Q1}
N 340 1040 320 1040 {lab=EN}
C {lab_pin.sym} 320 1040 0 0 {name=l84 sig_type=std_logic lab=EN}
N 460 1000 480 1000 {lab=WLB6}
C {lab_pin.sym} 480 1000 0 1 {name=l85 sig_type=std_logic lab=WLB6}
N 380 960 380 940 {lab=VDD}
C {lab_pin.sym} 380 940 0 1 {name=l86 sig_type=std_logic lab=VDD}
N 380 1080 380 1100 {lab=GND}
C {lab_pin.sym} 380 1100 0 1 {name=l87 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 1020 0 0 {name=xd6}
N 600 1020 580 1020 {lab=WLB6}
C {lab_pin.sym} 580 1020 0 0 {name=l88 sig_type=std_logic lab=WLB6}
N 720 1020 740 1020 {lab=WL6}
C {lab_pin.sym} 740 1020 0 1 {name=l89 sig_type=std_logic lab=WL6}
N 640 980 640 960 {lab=VDD}
C {lab_pin.sym} 640 960 0 1 {name=l90 sig_type=std_logic lab=VDD}
N 640 1060 640 1080 {lab=GND}
C {lab_pin.sym} 640 1080 0 1 {name=l91 sig_type=std_logic lab=GND}
C {nand3.sym} 400 1240 0 0 {name=xg7}
N 340 1220 320 1220 {lab=P3}
C {lab_pin.sym} 320 1220 0 0 {name=l92 sig_type=std_logic lab=P3}
N 340 1240 320 1240 {lab=Q1}
C {lab_pin.sym} 320 1240 0 0 {name=l93 sig_type=std_logic lab=Q1}
N 340 1260 320 1260 {lab=EN}
C {lab_pin.sym} 320 1260 0 0 {name=l94 sig_type=std_logic lab=EN}
N 460 1220 480 1220 {lab=WLB7}
C {lab_pin.sym} 480 1220 0 1 {name=l95 sig_type=std_logic lab=WLB7}
N 380 1180 380 1160 {lab=VDD}
C {lab_pin.sym} 380 1160 0 1 {name=l96 sig_type=std_logic lab=VDD}
N 380 1300 380 1320 {lab=GND}
C {lab_pin.sym} 380 1320 0 1 {name=l97 sig_type=std_logic lab=GND}
C {wldrv.sym} 660 1240 0 0 {name=xd7}
N 600 1240 580 1240 {lab=WLB7}
C {lab_pin.sym} 580 1240 0 0 {name=l98 sig_type=std_logic lab=WLB7}
N 720 1240 740 1240 {lab=WL7}
C {lab_pin.sym} 740 1240 0 1 {name=l99 sig_type=std_logic lab=WL7}
N 640 1200 640 1180 {lab=VDD}
C {lab_pin.sym} 640 1180 0 1 {name=l100 sig_type=std_logic lab=VDD}
N 640 1280 640 1300 {lab=GND}
C {lab_pin.sym} 640 1300 0 1 {name=l101 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 -300 0 0 {name=xg8}
N 940 -320 920 -320 {lab=P0}
C {lab_pin.sym} 920 -320 0 0 {name=l102 sig_type=std_logic lab=P0}
N 940 -300 920 -300 {lab=Q2}
C {lab_pin.sym} 920 -300 0 0 {name=l103 sig_type=std_logic lab=Q2}
N 940 -280 920 -280 {lab=EN}
C {lab_pin.sym} 920 -280 0 0 {name=l104 sig_type=std_logic lab=EN}
N 1060 -320 1080 -320 {lab=WLB8}
C {lab_pin.sym} 1080 -320 0 1 {name=l105 sig_type=std_logic lab=WLB8}
N 980 -360 980 -380 {lab=VDD}
C {lab_pin.sym} 980 -380 0 1 {name=l106 sig_type=std_logic lab=VDD}
N 980 -240 980 -220 {lab=GND}
C {lab_pin.sym} 980 -220 0 1 {name=l107 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 -300 0 0 {name=xd8}
N 1200 -300 1180 -300 {lab=WLB8}
C {lab_pin.sym} 1180 -300 0 0 {name=l108 sig_type=std_logic lab=WLB8}
N 1320 -300 1340 -300 {lab=WL8}
C {lab_pin.sym} 1340 -300 0 1 {name=l109 sig_type=std_logic lab=WL8}
N 1240 -340 1240 -360 {lab=VDD}
C {lab_pin.sym} 1240 -360 0 1 {name=l110 sig_type=std_logic lab=VDD}
N 1240 -260 1240 -240 {lab=GND}
C {lab_pin.sym} 1240 -240 0 1 {name=l111 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 -80 0 0 {name=xg9}
N 940 -100 920 -100 {lab=P1}
C {lab_pin.sym} 920 -100 0 0 {name=l112 sig_type=std_logic lab=P1}
N 940 -80 920 -80 {lab=Q2}
C {lab_pin.sym} 920 -80 0 0 {name=l113 sig_type=std_logic lab=Q2}
N 940 -60 920 -60 {lab=EN}
C {lab_pin.sym} 920 -60 0 0 {name=l114 sig_type=std_logic lab=EN}
N 1060 -100 1080 -100 {lab=WLB9}
C {lab_pin.sym} 1080 -100 0 1 {name=l115 sig_type=std_logic lab=WLB9}
N 980 -140 980 -160 {lab=VDD}
C {lab_pin.sym} 980 -160 0 1 {name=l116 sig_type=std_logic lab=VDD}
N 980 -20 980 0 {lab=GND}
C {lab_pin.sym} 980 0 0 1 {name=l117 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 -80 0 0 {name=xd9}
N 1200 -80 1180 -80 {lab=WLB9}
C {lab_pin.sym} 1180 -80 0 0 {name=l118 sig_type=std_logic lab=WLB9}
N 1320 -80 1340 -80 {lab=WL9}
C {lab_pin.sym} 1340 -80 0 1 {name=l119 sig_type=std_logic lab=WL9}
N 1240 -120 1240 -140 {lab=VDD}
C {lab_pin.sym} 1240 -140 0 1 {name=l120 sig_type=std_logic lab=VDD}
N 1240 -40 1240 -20 {lab=GND}
C {lab_pin.sym} 1240 -20 0 1 {name=l121 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 140 0 0 {name=xg10}
N 940 120 920 120 {lab=P2}
C {lab_pin.sym} 920 120 0 0 {name=l122 sig_type=std_logic lab=P2}
N 940 140 920 140 {lab=Q2}
C {lab_pin.sym} 920 140 0 0 {name=l123 sig_type=std_logic lab=Q2}
N 940 160 920 160 {lab=EN}
C {lab_pin.sym} 920 160 0 0 {name=l124 sig_type=std_logic lab=EN}
N 1060 120 1080 120 {lab=WLB10}
C {lab_pin.sym} 1080 120 0 1 {name=l125 sig_type=std_logic lab=WLB10}
N 980 80 980 60 {lab=VDD}
C {lab_pin.sym} 980 60 0 1 {name=l126 sig_type=std_logic lab=VDD}
N 980 200 980 220 {lab=GND}
C {lab_pin.sym} 980 220 0 1 {name=l127 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 140 0 0 {name=xd10}
N 1200 140 1180 140 {lab=WLB10}
C {lab_pin.sym} 1180 140 0 0 {name=l128 sig_type=std_logic lab=WLB10}
N 1320 140 1340 140 {lab=WL10}
C {lab_pin.sym} 1340 140 0 1 {name=l129 sig_type=std_logic lab=WL10}
N 1240 100 1240 80 {lab=VDD}
C {lab_pin.sym} 1240 80 0 1 {name=l130 sig_type=std_logic lab=VDD}
N 1240 180 1240 200 {lab=GND}
C {lab_pin.sym} 1240 200 0 1 {name=l131 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 360 0 0 {name=xg11}
N 940 340 920 340 {lab=P3}
C {lab_pin.sym} 920 340 0 0 {name=l132 sig_type=std_logic lab=P3}
N 940 360 920 360 {lab=Q2}
C {lab_pin.sym} 920 360 0 0 {name=l133 sig_type=std_logic lab=Q2}
N 940 380 920 380 {lab=EN}
C {lab_pin.sym} 920 380 0 0 {name=l134 sig_type=std_logic lab=EN}
N 1060 340 1080 340 {lab=WLB11}
C {lab_pin.sym} 1080 340 0 1 {name=l135 sig_type=std_logic lab=WLB11}
N 980 300 980 280 {lab=VDD}
C {lab_pin.sym} 980 280 0 1 {name=l136 sig_type=std_logic lab=VDD}
N 980 420 980 440 {lab=GND}
C {lab_pin.sym} 980 440 0 1 {name=l137 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 360 0 0 {name=xd11}
N 1200 360 1180 360 {lab=WLB11}
C {lab_pin.sym} 1180 360 0 0 {name=l138 sig_type=std_logic lab=WLB11}
N 1320 360 1340 360 {lab=WL11}
C {lab_pin.sym} 1340 360 0 1 {name=l139 sig_type=std_logic lab=WL11}
N 1240 320 1240 300 {lab=VDD}
C {lab_pin.sym} 1240 300 0 1 {name=l140 sig_type=std_logic lab=VDD}
N 1240 400 1240 420 {lab=GND}
C {lab_pin.sym} 1240 420 0 1 {name=l141 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 580 0 0 {name=xg12}
N 940 560 920 560 {lab=P0}
C {lab_pin.sym} 920 560 0 0 {name=l142 sig_type=std_logic lab=P0}
N 940 580 920 580 {lab=Q3}
C {lab_pin.sym} 920 580 0 0 {name=l143 sig_type=std_logic lab=Q3}
N 940 600 920 600 {lab=EN}
C {lab_pin.sym} 920 600 0 0 {name=l144 sig_type=std_logic lab=EN}
N 1060 560 1080 560 {lab=WLB12}
C {lab_pin.sym} 1080 560 0 1 {name=l145 sig_type=std_logic lab=WLB12}
N 980 520 980 500 {lab=VDD}
C {lab_pin.sym} 980 500 0 1 {name=l146 sig_type=std_logic lab=VDD}
N 980 640 980 660 {lab=GND}
C {lab_pin.sym} 980 660 0 1 {name=l147 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 580 0 0 {name=xd12}
N 1200 580 1180 580 {lab=WLB12}
C {lab_pin.sym} 1180 580 0 0 {name=l148 sig_type=std_logic lab=WLB12}
N 1320 580 1340 580 {lab=WL12}
C {lab_pin.sym} 1340 580 0 1 {name=l149 sig_type=std_logic lab=WL12}
N 1240 540 1240 520 {lab=VDD}
C {lab_pin.sym} 1240 520 0 1 {name=l150 sig_type=std_logic lab=VDD}
N 1240 620 1240 640 {lab=GND}
C {lab_pin.sym} 1240 640 0 1 {name=l151 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 800 0 0 {name=xg13}
N 940 780 920 780 {lab=P1}
C {lab_pin.sym} 920 780 0 0 {name=l152 sig_type=std_logic lab=P1}
N 940 800 920 800 {lab=Q3}
C {lab_pin.sym} 920 800 0 0 {name=l153 sig_type=std_logic lab=Q3}
N 940 820 920 820 {lab=EN}
C {lab_pin.sym} 920 820 0 0 {name=l154 sig_type=std_logic lab=EN}
N 1060 780 1080 780 {lab=WLB13}
C {lab_pin.sym} 1080 780 0 1 {name=l155 sig_type=std_logic lab=WLB13}
N 980 740 980 720 {lab=VDD}
C {lab_pin.sym} 980 720 0 1 {name=l156 sig_type=std_logic lab=VDD}
N 980 860 980 880 {lab=GND}
C {lab_pin.sym} 980 880 0 1 {name=l157 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 800 0 0 {name=xd13}
N 1200 800 1180 800 {lab=WLB13}
C {lab_pin.sym} 1180 800 0 0 {name=l158 sig_type=std_logic lab=WLB13}
N 1320 800 1340 800 {lab=WL13}
C {lab_pin.sym} 1340 800 0 1 {name=l159 sig_type=std_logic lab=WL13}
N 1240 760 1240 740 {lab=VDD}
C {lab_pin.sym} 1240 740 0 1 {name=l160 sig_type=std_logic lab=VDD}
N 1240 840 1240 860 {lab=GND}
C {lab_pin.sym} 1240 860 0 1 {name=l161 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 1020 0 0 {name=xg14}
N 940 1000 920 1000 {lab=P2}
C {lab_pin.sym} 920 1000 0 0 {name=l162 sig_type=std_logic lab=P2}
N 940 1020 920 1020 {lab=Q3}
C {lab_pin.sym} 920 1020 0 0 {name=l163 sig_type=std_logic lab=Q3}
N 940 1040 920 1040 {lab=EN}
C {lab_pin.sym} 920 1040 0 0 {name=l164 sig_type=std_logic lab=EN}
N 1060 1000 1080 1000 {lab=WLB14}
C {lab_pin.sym} 1080 1000 0 1 {name=l165 sig_type=std_logic lab=WLB14}
N 980 960 980 940 {lab=VDD}
C {lab_pin.sym} 980 940 0 1 {name=l166 sig_type=std_logic lab=VDD}
N 980 1080 980 1100 {lab=GND}
C {lab_pin.sym} 980 1100 0 1 {name=l167 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 1020 0 0 {name=xd14}
N 1200 1020 1180 1020 {lab=WLB14}
C {lab_pin.sym} 1180 1020 0 0 {name=l168 sig_type=std_logic lab=WLB14}
N 1320 1020 1340 1020 {lab=WL14}
C {lab_pin.sym} 1340 1020 0 1 {name=l169 sig_type=std_logic lab=WL14}
N 1240 980 1240 960 {lab=VDD}
C {lab_pin.sym} 1240 960 0 1 {name=l170 sig_type=std_logic lab=VDD}
N 1240 1060 1240 1080 {lab=GND}
C {lab_pin.sym} 1240 1080 0 1 {name=l171 sig_type=std_logic lab=GND}
C {nand3.sym} 1000 1240 0 0 {name=xg15}
N 940 1220 920 1220 {lab=P3}
C {lab_pin.sym} 920 1220 0 0 {name=l172 sig_type=std_logic lab=P3}
N 940 1240 920 1240 {lab=Q3}
C {lab_pin.sym} 920 1240 0 0 {name=l173 sig_type=std_logic lab=Q3}
N 940 1260 920 1260 {lab=EN}
C {lab_pin.sym} 920 1260 0 0 {name=l174 sig_type=std_logic lab=EN}
N 1060 1220 1080 1220 {lab=WLB15}
C {lab_pin.sym} 1080 1220 0 1 {name=l175 sig_type=std_logic lab=WLB15}
N 980 1180 980 1160 {lab=VDD}
C {lab_pin.sym} 980 1160 0 1 {name=l176 sig_type=std_logic lab=VDD}
N 980 1300 980 1320 {lab=GND}
C {lab_pin.sym} 980 1320 0 1 {name=l177 sig_type=std_logic lab=GND}
C {wldrv.sym} 1260 1240 0 0 {name=xd15}
N 1200 1240 1180 1240 {lab=WLB15}
C {lab_pin.sym} 1180 1240 0 0 {name=l178 sig_type=std_logic lab=WLB15}
N 1320 1240 1340 1240 {lab=WL15}
C {lab_pin.sym} 1340 1240 0 1 {name=l179 sig_type=std_logic lab=WL15}
N 1240 1200 1240 1180 {lab=VDD}
C {lab_pin.sym} 1240 1180 0 1 {name=l180 sig_type=std_logic lab=VDD}
N 1240 1280 1240 1300 {lab=GND}
C {lab_pin.sym} 1240 1300 0 1 {name=l181 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 -300 0 0 {name=xg16}
N 1540 -320 1520 -320 {lab=P0}
C {lab_pin.sym} 1520 -320 0 0 {name=l182 sig_type=std_logic lab=P0}
N 1540 -300 1520 -300 {lab=Q4}
C {lab_pin.sym} 1520 -300 0 0 {name=l183 sig_type=std_logic lab=Q4}
N 1540 -280 1520 -280 {lab=EN}
C {lab_pin.sym} 1520 -280 0 0 {name=l184 sig_type=std_logic lab=EN}
N 1660 -320 1680 -320 {lab=WLB16}
C {lab_pin.sym} 1680 -320 0 1 {name=l185 sig_type=std_logic lab=WLB16}
N 1580 -360 1580 -380 {lab=VDD}
C {lab_pin.sym} 1580 -380 0 1 {name=l186 sig_type=std_logic lab=VDD}
N 1580 -240 1580 -220 {lab=GND}
C {lab_pin.sym} 1580 -220 0 1 {name=l187 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 -300 0 0 {name=xd16}
N 1800 -300 1780 -300 {lab=WLB16}
C {lab_pin.sym} 1780 -300 0 0 {name=l188 sig_type=std_logic lab=WLB16}
N 1920 -300 1940 -300 {lab=WL16}
C {lab_pin.sym} 1940 -300 0 1 {name=l189 sig_type=std_logic lab=WL16}
N 1840 -340 1840 -360 {lab=VDD}
C {lab_pin.sym} 1840 -360 0 1 {name=l190 sig_type=std_logic lab=VDD}
N 1840 -260 1840 -240 {lab=GND}
C {lab_pin.sym} 1840 -240 0 1 {name=l191 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 -80 0 0 {name=xg17}
N 1540 -100 1520 -100 {lab=P1}
C {lab_pin.sym} 1520 -100 0 0 {name=l192 sig_type=std_logic lab=P1}
N 1540 -80 1520 -80 {lab=Q4}
C {lab_pin.sym} 1520 -80 0 0 {name=l193 sig_type=std_logic lab=Q4}
N 1540 -60 1520 -60 {lab=EN}
C {lab_pin.sym} 1520 -60 0 0 {name=l194 sig_type=std_logic lab=EN}
N 1660 -100 1680 -100 {lab=WLB17}
C {lab_pin.sym} 1680 -100 0 1 {name=l195 sig_type=std_logic lab=WLB17}
N 1580 -140 1580 -160 {lab=VDD}
C {lab_pin.sym} 1580 -160 0 1 {name=l196 sig_type=std_logic lab=VDD}
N 1580 -20 1580 0 {lab=GND}
C {lab_pin.sym} 1580 0 0 1 {name=l197 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 -80 0 0 {name=xd17}
N 1800 -80 1780 -80 {lab=WLB17}
C {lab_pin.sym} 1780 -80 0 0 {name=l198 sig_type=std_logic lab=WLB17}
N 1920 -80 1940 -80 {lab=WL17}
C {lab_pin.sym} 1940 -80 0 1 {name=l199 sig_type=std_logic lab=WL17}
N 1840 -120 1840 -140 {lab=VDD}
C {lab_pin.sym} 1840 -140 0 1 {name=l200 sig_type=std_logic lab=VDD}
N 1840 -40 1840 -20 {lab=GND}
C {lab_pin.sym} 1840 -20 0 1 {name=l201 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 140 0 0 {name=xg18}
N 1540 120 1520 120 {lab=P2}
C {lab_pin.sym} 1520 120 0 0 {name=l202 sig_type=std_logic lab=P2}
N 1540 140 1520 140 {lab=Q4}
C {lab_pin.sym} 1520 140 0 0 {name=l203 sig_type=std_logic lab=Q4}
N 1540 160 1520 160 {lab=EN}
C {lab_pin.sym} 1520 160 0 0 {name=l204 sig_type=std_logic lab=EN}
N 1660 120 1680 120 {lab=WLB18}
C {lab_pin.sym} 1680 120 0 1 {name=l205 sig_type=std_logic lab=WLB18}
N 1580 80 1580 60 {lab=VDD}
C {lab_pin.sym} 1580 60 0 1 {name=l206 sig_type=std_logic lab=VDD}
N 1580 200 1580 220 {lab=GND}
C {lab_pin.sym} 1580 220 0 1 {name=l207 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 140 0 0 {name=xd18}
N 1800 140 1780 140 {lab=WLB18}
C {lab_pin.sym} 1780 140 0 0 {name=l208 sig_type=std_logic lab=WLB18}
N 1920 140 1940 140 {lab=WL18}
C {lab_pin.sym} 1940 140 0 1 {name=l209 sig_type=std_logic lab=WL18}
N 1840 100 1840 80 {lab=VDD}
C {lab_pin.sym} 1840 80 0 1 {name=l210 sig_type=std_logic lab=VDD}
N 1840 180 1840 200 {lab=GND}
C {lab_pin.sym} 1840 200 0 1 {name=l211 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 360 0 0 {name=xg19}
N 1540 340 1520 340 {lab=P3}
C {lab_pin.sym} 1520 340 0 0 {name=l212 sig_type=std_logic lab=P3}
N 1540 360 1520 360 {lab=Q4}
C {lab_pin.sym} 1520 360 0 0 {name=l213 sig_type=std_logic lab=Q4}
N 1540 380 1520 380 {lab=EN}
C {lab_pin.sym} 1520 380 0 0 {name=l214 sig_type=std_logic lab=EN}
N 1660 340 1680 340 {lab=WLB19}
C {lab_pin.sym} 1680 340 0 1 {name=l215 sig_type=std_logic lab=WLB19}
N 1580 300 1580 280 {lab=VDD}
C {lab_pin.sym} 1580 280 0 1 {name=l216 sig_type=std_logic lab=VDD}
N 1580 420 1580 440 {lab=GND}
C {lab_pin.sym} 1580 440 0 1 {name=l217 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 360 0 0 {name=xd19}
N 1800 360 1780 360 {lab=WLB19}
C {lab_pin.sym} 1780 360 0 0 {name=l218 sig_type=std_logic lab=WLB19}
N 1920 360 1940 360 {lab=WL19}
C {lab_pin.sym} 1940 360 0 1 {name=l219 sig_type=std_logic lab=WL19}
N 1840 320 1840 300 {lab=VDD}
C {lab_pin.sym} 1840 300 0 1 {name=l220 sig_type=std_logic lab=VDD}
N 1840 400 1840 420 {lab=GND}
C {lab_pin.sym} 1840 420 0 1 {name=l221 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 580 0 0 {name=xg20}
N 1540 560 1520 560 {lab=P0}
C {lab_pin.sym} 1520 560 0 0 {name=l222 sig_type=std_logic lab=P0}
N 1540 580 1520 580 {lab=Q5}
C {lab_pin.sym} 1520 580 0 0 {name=l223 sig_type=std_logic lab=Q5}
N 1540 600 1520 600 {lab=EN}
C {lab_pin.sym} 1520 600 0 0 {name=l224 sig_type=std_logic lab=EN}
N 1660 560 1680 560 {lab=WLB20}
C {lab_pin.sym} 1680 560 0 1 {name=l225 sig_type=std_logic lab=WLB20}
N 1580 520 1580 500 {lab=VDD}
C {lab_pin.sym} 1580 500 0 1 {name=l226 sig_type=std_logic lab=VDD}
N 1580 640 1580 660 {lab=GND}
C {lab_pin.sym} 1580 660 0 1 {name=l227 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 580 0 0 {name=xd20}
N 1800 580 1780 580 {lab=WLB20}
C {lab_pin.sym} 1780 580 0 0 {name=l228 sig_type=std_logic lab=WLB20}
N 1920 580 1940 580 {lab=WL20}
C {lab_pin.sym} 1940 580 0 1 {name=l229 sig_type=std_logic lab=WL20}
N 1840 540 1840 520 {lab=VDD}
C {lab_pin.sym} 1840 520 0 1 {name=l230 sig_type=std_logic lab=VDD}
N 1840 620 1840 640 {lab=GND}
C {lab_pin.sym} 1840 640 0 1 {name=l231 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 800 0 0 {name=xg21}
N 1540 780 1520 780 {lab=P1}
C {lab_pin.sym} 1520 780 0 0 {name=l232 sig_type=std_logic lab=P1}
N 1540 800 1520 800 {lab=Q5}
C {lab_pin.sym} 1520 800 0 0 {name=l233 sig_type=std_logic lab=Q5}
N 1540 820 1520 820 {lab=EN}
C {lab_pin.sym} 1520 820 0 0 {name=l234 sig_type=std_logic lab=EN}
N 1660 780 1680 780 {lab=WLB21}
C {lab_pin.sym} 1680 780 0 1 {name=l235 sig_type=std_logic lab=WLB21}
N 1580 740 1580 720 {lab=VDD}
C {lab_pin.sym} 1580 720 0 1 {name=l236 sig_type=std_logic lab=VDD}
N 1580 860 1580 880 {lab=GND}
C {lab_pin.sym} 1580 880 0 1 {name=l237 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 800 0 0 {name=xd21}
N 1800 800 1780 800 {lab=WLB21}
C {lab_pin.sym} 1780 800 0 0 {name=l238 sig_type=std_logic lab=WLB21}
N 1920 800 1940 800 {lab=WL21}
C {lab_pin.sym} 1940 800 0 1 {name=l239 sig_type=std_logic lab=WL21}
N 1840 760 1840 740 {lab=VDD}
C {lab_pin.sym} 1840 740 0 1 {name=l240 sig_type=std_logic lab=VDD}
N 1840 840 1840 860 {lab=GND}
C {lab_pin.sym} 1840 860 0 1 {name=l241 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 1020 0 0 {name=xg22}
N 1540 1000 1520 1000 {lab=P2}
C {lab_pin.sym} 1520 1000 0 0 {name=l242 sig_type=std_logic lab=P2}
N 1540 1020 1520 1020 {lab=Q5}
C {lab_pin.sym} 1520 1020 0 0 {name=l243 sig_type=std_logic lab=Q5}
N 1540 1040 1520 1040 {lab=EN}
C {lab_pin.sym} 1520 1040 0 0 {name=l244 sig_type=std_logic lab=EN}
N 1660 1000 1680 1000 {lab=WLB22}
C {lab_pin.sym} 1680 1000 0 1 {name=l245 sig_type=std_logic lab=WLB22}
N 1580 960 1580 940 {lab=VDD}
C {lab_pin.sym} 1580 940 0 1 {name=l246 sig_type=std_logic lab=VDD}
N 1580 1080 1580 1100 {lab=GND}
C {lab_pin.sym} 1580 1100 0 1 {name=l247 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 1020 0 0 {name=xd22}
N 1800 1020 1780 1020 {lab=WLB22}
C {lab_pin.sym} 1780 1020 0 0 {name=l248 sig_type=std_logic lab=WLB22}
N 1920 1020 1940 1020 {lab=WL22}
C {lab_pin.sym} 1940 1020 0 1 {name=l249 sig_type=std_logic lab=WL22}
N 1840 980 1840 960 {lab=VDD}
C {lab_pin.sym} 1840 960 0 1 {name=l250 sig_type=std_logic lab=VDD}
N 1840 1060 1840 1080 {lab=GND}
C {lab_pin.sym} 1840 1080 0 1 {name=l251 sig_type=std_logic lab=GND}
C {nand3.sym} 1600 1240 0 0 {name=xg23}
N 1540 1220 1520 1220 {lab=P3}
C {lab_pin.sym} 1520 1220 0 0 {name=l252 sig_type=std_logic lab=P3}
N 1540 1240 1520 1240 {lab=Q5}
C {lab_pin.sym} 1520 1240 0 0 {name=l253 sig_type=std_logic lab=Q5}
N 1540 1260 1520 1260 {lab=EN}
C {lab_pin.sym} 1520 1260 0 0 {name=l254 sig_type=std_logic lab=EN}
N 1660 1220 1680 1220 {lab=WLB23}
C {lab_pin.sym} 1680 1220 0 1 {name=l255 sig_type=std_logic lab=WLB23}
N 1580 1180 1580 1160 {lab=VDD}
C {lab_pin.sym} 1580 1160 0 1 {name=l256 sig_type=std_logic lab=VDD}
N 1580 1300 1580 1320 {lab=GND}
C {lab_pin.sym} 1580 1320 0 1 {name=l257 sig_type=std_logic lab=GND}
C {wldrv.sym} 1860 1240 0 0 {name=xd23}
N 1800 1240 1780 1240 {lab=WLB23}
C {lab_pin.sym} 1780 1240 0 0 {name=l258 sig_type=std_logic lab=WLB23}
N 1920 1240 1940 1240 {lab=WL23}
C {lab_pin.sym} 1940 1240 0 1 {name=l259 sig_type=std_logic lab=WL23}
N 1840 1200 1840 1180 {lab=VDD}
C {lab_pin.sym} 1840 1180 0 1 {name=l260 sig_type=std_logic lab=VDD}
N 1840 1280 1840 1300 {lab=GND}
C {lab_pin.sym} 1840 1300 0 1 {name=l261 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 -300 0 0 {name=xg24}
N 2140 -320 2120 -320 {lab=P0}
C {lab_pin.sym} 2120 -320 0 0 {name=l262 sig_type=std_logic lab=P0}
N 2140 -300 2120 -300 {lab=Q6}
C {lab_pin.sym} 2120 -300 0 0 {name=l263 sig_type=std_logic lab=Q6}
N 2140 -280 2120 -280 {lab=EN}
C {lab_pin.sym} 2120 -280 0 0 {name=l264 sig_type=std_logic lab=EN}
N 2260 -320 2280 -320 {lab=WLB24}
C {lab_pin.sym} 2280 -320 0 1 {name=l265 sig_type=std_logic lab=WLB24}
N 2180 -360 2180 -380 {lab=VDD}
C {lab_pin.sym} 2180 -380 0 1 {name=l266 sig_type=std_logic lab=VDD}
N 2180 -240 2180 -220 {lab=GND}
C {lab_pin.sym} 2180 -220 0 1 {name=l267 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 -300 0 0 {name=xd24}
N 2400 -300 2380 -300 {lab=WLB24}
C {lab_pin.sym} 2380 -300 0 0 {name=l268 sig_type=std_logic lab=WLB24}
N 2520 -300 2540 -300 {lab=WL24}
C {lab_pin.sym} 2540 -300 0 1 {name=l269 sig_type=std_logic lab=WL24}
N 2440 -340 2440 -360 {lab=VDD}
C {lab_pin.sym} 2440 -360 0 1 {name=l270 sig_type=std_logic lab=VDD}
N 2440 -260 2440 -240 {lab=GND}
C {lab_pin.sym} 2440 -240 0 1 {name=l271 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 -80 0 0 {name=xg25}
N 2140 -100 2120 -100 {lab=P1}
C {lab_pin.sym} 2120 -100 0 0 {name=l272 sig_type=std_logic lab=P1}
N 2140 -80 2120 -80 {lab=Q6}
C {lab_pin.sym} 2120 -80 0 0 {name=l273 sig_type=std_logic lab=Q6}
N 2140 -60 2120 -60 {lab=EN}
C {lab_pin.sym} 2120 -60 0 0 {name=l274 sig_type=std_logic lab=EN}
N 2260 -100 2280 -100 {lab=WLB25}
C {lab_pin.sym} 2280 -100 0 1 {name=l275 sig_type=std_logic lab=WLB25}
N 2180 -140 2180 -160 {lab=VDD}
C {lab_pin.sym} 2180 -160 0 1 {name=l276 sig_type=std_logic lab=VDD}
N 2180 -20 2180 0 {lab=GND}
C {lab_pin.sym} 2180 0 0 1 {name=l277 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 -80 0 0 {name=xd25}
N 2400 -80 2380 -80 {lab=WLB25}
C {lab_pin.sym} 2380 -80 0 0 {name=l278 sig_type=std_logic lab=WLB25}
N 2520 -80 2540 -80 {lab=WL25}
C {lab_pin.sym} 2540 -80 0 1 {name=l279 sig_type=std_logic lab=WL25}
N 2440 -120 2440 -140 {lab=VDD}
C {lab_pin.sym} 2440 -140 0 1 {name=l280 sig_type=std_logic lab=VDD}
N 2440 -40 2440 -20 {lab=GND}
C {lab_pin.sym} 2440 -20 0 1 {name=l281 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 140 0 0 {name=xg26}
N 2140 120 2120 120 {lab=P2}
C {lab_pin.sym} 2120 120 0 0 {name=l282 sig_type=std_logic lab=P2}
N 2140 140 2120 140 {lab=Q6}
C {lab_pin.sym} 2120 140 0 0 {name=l283 sig_type=std_logic lab=Q6}
N 2140 160 2120 160 {lab=EN}
C {lab_pin.sym} 2120 160 0 0 {name=l284 sig_type=std_logic lab=EN}
N 2260 120 2280 120 {lab=WLB26}
C {lab_pin.sym} 2280 120 0 1 {name=l285 sig_type=std_logic lab=WLB26}
N 2180 80 2180 60 {lab=VDD}
C {lab_pin.sym} 2180 60 0 1 {name=l286 sig_type=std_logic lab=VDD}
N 2180 200 2180 220 {lab=GND}
C {lab_pin.sym} 2180 220 0 1 {name=l287 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 140 0 0 {name=xd26}
N 2400 140 2380 140 {lab=WLB26}
C {lab_pin.sym} 2380 140 0 0 {name=l288 sig_type=std_logic lab=WLB26}
N 2520 140 2540 140 {lab=WL26}
C {lab_pin.sym} 2540 140 0 1 {name=l289 sig_type=std_logic lab=WL26}
N 2440 100 2440 80 {lab=VDD}
C {lab_pin.sym} 2440 80 0 1 {name=l290 sig_type=std_logic lab=VDD}
N 2440 180 2440 200 {lab=GND}
C {lab_pin.sym} 2440 200 0 1 {name=l291 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 360 0 0 {name=xg27}
N 2140 340 2120 340 {lab=P3}
C {lab_pin.sym} 2120 340 0 0 {name=l292 sig_type=std_logic lab=P3}
N 2140 360 2120 360 {lab=Q6}
C {lab_pin.sym} 2120 360 0 0 {name=l293 sig_type=std_logic lab=Q6}
N 2140 380 2120 380 {lab=EN}
C {lab_pin.sym} 2120 380 0 0 {name=l294 sig_type=std_logic lab=EN}
N 2260 340 2280 340 {lab=WLB27}
C {lab_pin.sym} 2280 340 0 1 {name=l295 sig_type=std_logic lab=WLB27}
N 2180 300 2180 280 {lab=VDD}
C {lab_pin.sym} 2180 280 0 1 {name=l296 sig_type=std_logic lab=VDD}
N 2180 420 2180 440 {lab=GND}
C {lab_pin.sym} 2180 440 0 1 {name=l297 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 360 0 0 {name=xd27}
N 2400 360 2380 360 {lab=WLB27}
C {lab_pin.sym} 2380 360 0 0 {name=l298 sig_type=std_logic lab=WLB27}
N 2520 360 2540 360 {lab=WL27}
C {lab_pin.sym} 2540 360 0 1 {name=l299 sig_type=std_logic lab=WL27}
N 2440 320 2440 300 {lab=VDD}
C {lab_pin.sym} 2440 300 0 1 {name=l300 sig_type=std_logic lab=VDD}
N 2440 400 2440 420 {lab=GND}
C {lab_pin.sym} 2440 420 0 1 {name=l301 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 580 0 0 {name=xg28}
N 2140 560 2120 560 {lab=P0}
C {lab_pin.sym} 2120 560 0 0 {name=l302 sig_type=std_logic lab=P0}
N 2140 580 2120 580 {lab=Q7}
C {lab_pin.sym} 2120 580 0 0 {name=l303 sig_type=std_logic lab=Q7}
N 2140 600 2120 600 {lab=EN}
C {lab_pin.sym} 2120 600 0 0 {name=l304 sig_type=std_logic lab=EN}
N 2260 560 2280 560 {lab=WLB28}
C {lab_pin.sym} 2280 560 0 1 {name=l305 sig_type=std_logic lab=WLB28}
N 2180 520 2180 500 {lab=VDD}
C {lab_pin.sym} 2180 500 0 1 {name=l306 sig_type=std_logic lab=VDD}
N 2180 640 2180 660 {lab=GND}
C {lab_pin.sym} 2180 660 0 1 {name=l307 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 580 0 0 {name=xd28}
N 2400 580 2380 580 {lab=WLB28}
C {lab_pin.sym} 2380 580 0 0 {name=l308 sig_type=std_logic lab=WLB28}
N 2520 580 2540 580 {lab=WL28}
C {lab_pin.sym} 2540 580 0 1 {name=l309 sig_type=std_logic lab=WL28}
N 2440 540 2440 520 {lab=VDD}
C {lab_pin.sym} 2440 520 0 1 {name=l310 sig_type=std_logic lab=VDD}
N 2440 620 2440 640 {lab=GND}
C {lab_pin.sym} 2440 640 0 1 {name=l311 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 800 0 0 {name=xg29}
N 2140 780 2120 780 {lab=P1}
C {lab_pin.sym} 2120 780 0 0 {name=l312 sig_type=std_logic lab=P1}
N 2140 800 2120 800 {lab=Q7}
C {lab_pin.sym} 2120 800 0 0 {name=l313 sig_type=std_logic lab=Q7}
N 2140 820 2120 820 {lab=EN}
C {lab_pin.sym} 2120 820 0 0 {name=l314 sig_type=std_logic lab=EN}
N 2260 780 2280 780 {lab=WLB29}
C {lab_pin.sym} 2280 780 0 1 {name=l315 sig_type=std_logic lab=WLB29}
N 2180 740 2180 720 {lab=VDD}
C {lab_pin.sym} 2180 720 0 1 {name=l316 sig_type=std_logic lab=VDD}
N 2180 860 2180 880 {lab=GND}
C {lab_pin.sym} 2180 880 0 1 {name=l317 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 800 0 0 {name=xd29}
N 2400 800 2380 800 {lab=WLB29}
C {lab_pin.sym} 2380 800 0 0 {name=l318 sig_type=std_logic lab=WLB29}
N 2520 800 2540 800 {lab=WL29}
C {lab_pin.sym} 2540 800 0 1 {name=l319 sig_type=std_logic lab=WL29}
N 2440 760 2440 740 {lab=VDD}
C {lab_pin.sym} 2440 740 0 1 {name=l320 sig_type=std_logic lab=VDD}
N 2440 840 2440 860 {lab=GND}
C {lab_pin.sym} 2440 860 0 1 {name=l321 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 1020 0 0 {name=xg30}
N 2140 1000 2120 1000 {lab=P2}
C {lab_pin.sym} 2120 1000 0 0 {name=l322 sig_type=std_logic lab=P2}
N 2140 1020 2120 1020 {lab=Q7}
C {lab_pin.sym} 2120 1020 0 0 {name=l323 sig_type=std_logic lab=Q7}
N 2140 1040 2120 1040 {lab=EN}
C {lab_pin.sym} 2120 1040 0 0 {name=l324 sig_type=std_logic lab=EN}
N 2260 1000 2280 1000 {lab=WLB30}
C {lab_pin.sym} 2280 1000 0 1 {name=l325 sig_type=std_logic lab=WLB30}
N 2180 960 2180 940 {lab=VDD}
C {lab_pin.sym} 2180 940 0 1 {name=l326 sig_type=std_logic lab=VDD}
N 2180 1080 2180 1100 {lab=GND}
C {lab_pin.sym} 2180 1100 0 1 {name=l327 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 1020 0 0 {name=xd30}
N 2400 1020 2380 1020 {lab=WLB30}
C {lab_pin.sym} 2380 1020 0 0 {name=l328 sig_type=std_logic lab=WLB30}
N 2520 1020 2540 1020 {lab=WL30}
C {lab_pin.sym} 2540 1020 0 1 {name=l329 sig_type=std_logic lab=WL30}
N 2440 980 2440 960 {lab=VDD}
C {lab_pin.sym} 2440 960 0 1 {name=l330 sig_type=std_logic lab=VDD}
N 2440 1060 2440 1080 {lab=GND}
C {lab_pin.sym} 2440 1080 0 1 {name=l331 sig_type=std_logic lab=GND}
C {nand3.sym} 2200 1240 0 0 {name=xg31}
N 2140 1220 2120 1220 {lab=P3}
C {lab_pin.sym} 2120 1220 0 0 {name=l332 sig_type=std_logic lab=P3}
N 2140 1240 2120 1240 {lab=Q7}
C {lab_pin.sym} 2120 1240 0 0 {name=l333 sig_type=std_logic lab=Q7}
N 2140 1260 2120 1260 {lab=EN}
C {lab_pin.sym} 2120 1260 0 0 {name=l334 sig_type=std_logic lab=EN}
N 2260 1220 2280 1220 {lab=WLB31}
C {lab_pin.sym} 2280 1220 0 1 {name=l335 sig_type=std_logic lab=WLB31}
N 2180 1180 2180 1160 {lab=VDD}
C {lab_pin.sym} 2180 1160 0 1 {name=l336 sig_type=std_logic lab=VDD}
N 2180 1300 2180 1320 {lab=GND}
C {lab_pin.sym} 2180 1320 0 1 {name=l337 sig_type=std_logic lab=GND}
C {wldrv.sym} 2460 1240 0 0 {name=xd31}
N 2400 1240 2380 1240 {lab=WLB31}
C {lab_pin.sym} 2380 1240 0 0 {name=l338 sig_type=std_logic lab=WLB31}
N 2520 1240 2540 1240 {lab=WL31}
C {lab_pin.sym} 2540 1240 0 1 {name=l339 sig_type=std_logic lab=WL31}
N 2440 1200 2440 1180 {lab=VDD}
C {lab_pin.sym} 2440 1180 0 1 {name=l340 sig_type=std_logic lab=VDD}
N 2440 1280 2440 1300 {lab=GND}
C {lab_pin.sym} 2440 1300 0 1 {name=l341 sig_type=std_logic lab=GND}
C {iopin.sym} -200 -360 0 0 {name=p1 lab=A0}
C {iopin.sym} -200 -330 0 0 {name=p2 lab=A1}
C {iopin.sym} -200 -300 0 0 {name=p3 lab=A2}
C {iopin.sym} -200 -270 0 0 {name=p4 lab=A3}
C {iopin.sym} -200 -240 0 0 {name=p5 lab=A4}
C {iopin.sym} -200 -210 0 0 {name=p6 lab=EN}
C {iopin.sym} -200 -180 0 0 {name=p7 lab=WL0}
C {iopin.sym} -200 -150 0 0 {name=p8 lab=WL1}
C {iopin.sym} -200 -120 0 0 {name=p9 lab=WL2}
C {iopin.sym} -200 -90 0 0 {name=p10 lab=WL3}
C {iopin.sym} -200 -60 0 0 {name=p11 lab=WL4}
C {iopin.sym} -200 -30 0 0 {name=p12 lab=WL5}
C {iopin.sym} -200 0 0 0 {name=p13 lab=WL6}
C {iopin.sym} -200 30 0 0 {name=p14 lab=WL7}
C {iopin.sym} -200 60 0 0 {name=p15 lab=WL8}
C {iopin.sym} -200 90 0 0 {name=p16 lab=WL9}
C {iopin.sym} -200 120 0 0 {name=p17 lab=WL10}
C {iopin.sym} -200 150 0 0 {name=p18 lab=WL11}
C {iopin.sym} -200 180 0 0 {name=p19 lab=WL12}
C {iopin.sym} -200 210 0 0 {name=p20 lab=WL13}
C {iopin.sym} -200 240 0 0 {name=p21 lab=WL14}
C {iopin.sym} -200 270 0 0 {name=p22 lab=WL15}
C {iopin.sym} -200 300 0 0 {name=p23 lab=WL16}
C {iopin.sym} -200 330 0 0 {name=p24 lab=WL17}
C {iopin.sym} -200 360 0 0 {name=p25 lab=WL18}
C {iopin.sym} -200 390 0 0 {name=p26 lab=WL19}
C {iopin.sym} -200 420 0 0 {name=p27 lab=WL20}
C {iopin.sym} -200 450 0 0 {name=p28 lab=WL21}
C {iopin.sym} -200 480 0 0 {name=p29 lab=WL22}
C {iopin.sym} -200 510 0 0 {name=p30 lab=WL23}
C {iopin.sym} -200 540 0 0 {name=p31 lab=WL24}
C {iopin.sym} -200 570 0 0 {name=p32 lab=WL25}
C {iopin.sym} -200 600 0 0 {name=p33 lab=WL26}
C {iopin.sym} -200 630 0 0 {name=p34 lab=WL27}
C {iopin.sym} -200 660 0 0 {name=p35 lab=WL28}
C {iopin.sym} -200 690 0 0 {name=p36 lab=WL29}
C {iopin.sym} -200 720 0 0 {name=p37 lab=WL30}
C {iopin.sym} -200 750 0 0 {name=p38 lab=WL31}
C {iopin.sym} -200 780 0 0 {name=p39 lab=VDD}
C {iopin.sym} -200 810 0 0 {name=p40 lab=GND}
