v {xschem version=3.4.4 file_version=1.2}
G {}
K {}
V {}
S {}
E {}
T {09 - 1Kb SRAM top: 128 words x 8 bits.  Address A6..A0: A1A0 = column (4:1 mux), A6..A2 = row (5:32 decoder)} -300 -600 0 0 0.4 0.4 {}
T {Bit b uses columns 4b..4b+3.  Control: PRE_B (precharge, active low), EN (word-line enable), WE (write), SAE (sense enable)} -300 -570 0 0 0.3 0.3 {}
C {05_decoder5x32.sym} 0 0 0 0 {name=xrowdec}
N -80 -310 -100 -310 {lab=A2}
C {lab_pin.sym} -100 -310 0 0 {name=l1 sig_type=std_logic lab=A2}
N -80 -290 -100 -290 {lab=A3}
C {lab_pin.sym} -100 -290 0 0 {name=l2 sig_type=std_logic lab=A3}
N -80 -270 -100 -270 {lab=A4}
C {lab_pin.sym} -100 -270 0 0 {name=l3 sig_type=std_logic lab=A4}
N -80 -250 -100 -250 {lab=A5}
C {lab_pin.sym} -100 -250 0 0 {name=l4 sig_type=std_logic lab=A5}
N -80 -230 -100 -230 {lab=A6}
C {lab_pin.sym} -100 -230 0 0 {name=l5 sig_type=std_logic lab=A6}
N -80 -210 -100 -210 {lab=EN}
C {lab_pin.sym} -100 -210 0 0 {name=l6 sig_type=std_logic lab=EN}
N 80 -310 100 -310 {lab=WL0}
C {lab_pin.sym} 100 -310 0 1 {name=l7 sig_type=std_logic lab=WL0}
N 80 -290 100 -290 {lab=WL1}
C {lab_pin.sym} 100 -290 0 1 {name=l8 sig_type=std_logic lab=WL1}
N 80 -270 100 -270 {lab=WL2}
C {lab_pin.sym} 100 -270 0 1 {name=l9 sig_type=std_logic lab=WL2}
N 80 -250 100 -250 {lab=WL3}
C {lab_pin.sym} 100 -250 0 1 {name=l10 sig_type=std_logic lab=WL3}
N 80 -230 100 -230 {lab=WL4}
C {lab_pin.sym} 100 -230 0 1 {name=l11 sig_type=std_logic lab=WL4}
N 80 -210 100 -210 {lab=WL5}
C {lab_pin.sym} 100 -210 0 1 {name=l12 sig_type=std_logic lab=WL5}
N 80 -190 100 -190 {lab=WL6}
C {lab_pin.sym} 100 -190 0 1 {name=l13 sig_type=std_logic lab=WL6}
N 80 -170 100 -170 {lab=WL7}
C {lab_pin.sym} 100 -170 0 1 {name=l14 sig_type=std_logic lab=WL7}
N 80 -150 100 -150 {lab=WL8}
C {lab_pin.sym} 100 -150 0 1 {name=l15 sig_type=std_logic lab=WL8}
N 80 -130 100 -130 {lab=WL9}
C {lab_pin.sym} 100 -130 0 1 {name=l16 sig_type=std_logic lab=WL9}
N 80 -110 100 -110 {lab=WL10}
C {lab_pin.sym} 100 -110 0 1 {name=l17 sig_type=std_logic lab=WL10}
N 80 -90 100 -90 {lab=WL11}
C {lab_pin.sym} 100 -90 0 1 {name=l18 sig_type=std_logic lab=WL11}
N 80 -70 100 -70 {lab=WL12}
C {lab_pin.sym} 100 -70 0 1 {name=l19 sig_type=std_logic lab=WL12}
N 80 -50 100 -50 {lab=WL13}
C {lab_pin.sym} 100 -50 0 1 {name=l20 sig_type=std_logic lab=WL13}
N 80 -30 100 -30 {lab=WL14}
C {lab_pin.sym} 100 -30 0 1 {name=l21 sig_type=std_logic lab=WL14}
N 80 -10 100 -10 {lab=WL15}
C {lab_pin.sym} 100 -10 0 1 {name=l22 sig_type=std_logic lab=WL15}
N 80 10 100 10 {lab=WL16}
C {lab_pin.sym} 100 10 0 1 {name=l23 sig_type=std_logic lab=WL16}
N 80 30 100 30 {lab=WL17}
C {lab_pin.sym} 100 30 0 1 {name=l24 sig_type=std_logic lab=WL17}
N 80 50 100 50 {lab=WL18}
C {lab_pin.sym} 100 50 0 1 {name=l25 sig_type=std_logic lab=WL18}
N 80 70 100 70 {lab=WL19}
C {lab_pin.sym} 100 70 0 1 {name=l26 sig_type=std_logic lab=WL19}
N 80 90 100 90 {lab=WL20}
C {lab_pin.sym} 100 90 0 1 {name=l27 sig_type=std_logic lab=WL20}
N 80 110 100 110 {lab=WL21}
C {lab_pin.sym} 100 110 0 1 {name=l28 sig_type=std_logic lab=WL21}
N 80 130 100 130 {lab=WL22}
C {lab_pin.sym} 100 130 0 1 {name=l29 sig_type=std_logic lab=WL22}
N 80 150 100 150 {lab=WL23}
C {lab_pin.sym} 100 150 0 1 {name=l30 sig_type=std_logic lab=WL23}
N 80 170 100 170 {lab=WL24}
C {lab_pin.sym} 100 170 0 1 {name=l31 sig_type=std_logic lab=WL24}
N 80 190 100 190 {lab=WL25}
C {lab_pin.sym} 100 190 0 1 {name=l32 sig_type=std_logic lab=WL25}
N 80 210 100 210 {lab=WL26}
C {lab_pin.sym} 100 210 0 1 {name=l33 sig_type=std_logic lab=WL26}
N 80 230 100 230 {lab=WL27}
C {lab_pin.sym} 100 230 0 1 {name=l34 sig_type=std_logic lab=WL27}
N 80 250 100 250 {lab=WL28}
C {lab_pin.sym} 100 250 0 1 {name=l35 sig_type=std_logic lab=WL28}
N 80 270 100 270 {lab=WL29}
C {lab_pin.sym} 100 270 0 1 {name=l36 sig_type=std_logic lab=WL29}
N 80 290 100 290 {lab=WL30}
C {lab_pin.sym} 100 290 0 1 {name=l37 sig_type=std_logic lab=WL30}
N 80 310 100 310 {lab=WL31}
C {lab_pin.sym} 100 310 0 1 {name=l38 sig_type=std_logic lab=WL31}
N -40 -350 -40 -370 {lab=VDD}
C {lab_pin.sym} -40 -370 0 1 {name=l39 sig_type=std_logic lab=VDD}
N -40 350 -40 370 {lab=GND}
C {lab_pin.sym} -40 370 0 1 {name=l40 sig_type=std_logic lab=GND}
C {06_decoder2x4.sym} 0 900 0 0 {name=xcoldec}
N -70 870 -90 870 {lab=A0}
C {lab_pin.sym} -90 870 0 0 {name=l41 sig_type=std_logic lab=A0}
N -70 890 -90 890 {lab=A1}
C {lab_pin.sym} -90 890 0 0 {name=l42 sig_type=std_logic lab=A1}
N 70 870 90 870 {lab=CS0}
C {lab_pin.sym} 90 870 0 1 {name=l43 sig_type=std_logic lab=CS0}
N 70 890 90 890 {lab=CS1}
C {lab_pin.sym} 90 890 0 1 {name=l44 sig_type=std_logic lab=CS1}
N 70 910 90 910 {lab=CS2}
C {lab_pin.sym} 90 910 0 1 {name=l45 sig_type=std_logic lab=CS2}
N 70 930 90 930 {lab=CS3}
C {lab_pin.sym} 90 930 0 1 {name=l46 sig_type=std_logic lab=CS3}
N -30 830 -30 810 {lab=VDD}
C {lab_pin.sym} -30 810 0 1 {name=l47 sig_type=std_logic lab=VDD}
N -30 970 -30 990 {lab=GND}
C {lab_pin.sym} -30 990 0 1 {name=l48 sig_type=std_logic lab=GND}
C {08_sram_array.sym} 2000 300 0 0 {name=xarr}
N 1320 -10 1300 -10 {lab=WL0}
C {lab_pin.sym} 1300 -10 0 0 {name=l49 sig_type=std_logic lab=WL0}
N 1320 10 1300 10 {lab=WL1}
C {lab_pin.sym} 1300 10 0 0 {name=l50 sig_type=std_logic lab=WL1}
N 1320 30 1300 30 {lab=WL2}
C {lab_pin.sym} 1300 30 0 0 {name=l51 sig_type=std_logic lab=WL2}
N 1320 50 1300 50 {lab=WL3}
C {lab_pin.sym} 1300 50 0 0 {name=l52 sig_type=std_logic lab=WL3}
N 1320 70 1300 70 {lab=WL4}
C {lab_pin.sym} 1300 70 0 0 {name=l53 sig_type=std_logic lab=WL4}
N 1320 90 1300 90 {lab=WL5}
C {lab_pin.sym} 1300 90 0 0 {name=l54 sig_type=std_logic lab=WL5}
N 1320 110 1300 110 {lab=WL6}
C {lab_pin.sym} 1300 110 0 0 {name=l55 sig_type=std_logic lab=WL6}
N 1320 130 1300 130 {lab=WL7}
C {lab_pin.sym} 1300 130 0 0 {name=l56 sig_type=std_logic lab=WL7}
N 1320 150 1300 150 {lab=WL8}
C {lab_pin.sym} 1300 150 0 0 {name=l57 sig_type=std_logic lab=WL8}
N 1320 170 1300 170 {lab=WL9}
C {lab_pin.sym} 1300 170 0 0 {name=l58 sig_type=std_logic lab=WL9}
N 1320 190 1300 190 {lab=WL10}
C {lab_pin.sym} 1300 190 0 0 {name=l59 sig_type=std_logic lab=WL10}
N 1320 210 1300 210 {lab=WL11}
C {lab_pin.sym} 1300 210 0 0 {name=l60 sig_type=std_logic lab=WL11}
N 1320 230 1300 230 {lab=WL12}
C {lab_pin.sym} 1300 230 0 0 {name=l61 sig_type=std_logic lab=WL12}
N 1320 250 1300 250 {lab=WL13}
C {lab_pin.sym} 1300 250 0 0 {name=l62 sig_type=std_logic lab=WL13}
N 1320 270 1300 270 {lab=WL14}
C {lab_pin.sym} 1300 270 0 0 {name=l63 sig_type=std_logic lab=WL14}
N 1320 290 1300 290 {lab=WL15}
C {lab_pin.sym} 1300 290 0 0 {name=l64 sig_type=std_logic lab=WL15}
N 1320 310 1300 310 {lab=WL16}
C {lab_pin.sym} 1300 310 0 0 {name=l65 sig_type=std_logic lab=WL16}
N 1320 330 1300 330 {lab=WL17}
C {lab_pin.sym} 1300 330 0 0 {name=l66 sig_type=std_logic lab=WL17}
N 1320 350 1300 350 {lab=WL18}
C {lab_pin.sym} 1300 350 0 0 {name=l67 sig_type=std_logic lab=WL18}
N 1320 370 1300 370 {lab=WL19}
C {lab_pin.sym} 1300 370 0 0 {name=l68 sig_type=std_logic lab=WL19}
N 1320 390 1300 390 {lab=WL20}
C {lab_pin.sym} 1300 390 0 0 {name=l69 sig_type=std_logic lab=WL20}
N 1320 410 1300 410 {lab=WL21}
C {lab_pin.sym} 1300 410 0 0 {name=l70 sig_type=std_logic lab=WL21}
N 1320 430 1300 430 {lab=WL22}
C {lab_pin.sym} 1300 430 0 0 {name=l71 sig_type=std_logic lab=WL22}
N 1320 450 1300 450 {lab=WL23}
C {lab_pin.sym} 1300 450 0 0 {name=l72 sig_type=std_logic lab=WL23}
N 1320 470 1300 470 {lab=WL24}
C {lab_pin.sym} 1300 470 0 0 {name=l73 sig_type=std_logic lab=WL24}
N 1320 490 1300 490 {lab=WL25}
C {lab_pin.sym} 1300 490 0 0 {name=l74 sig_type=std_logic lab=WL25}
N 1320 510 1300 510 {lab=WL26}
C {lab_pin.sym} 1300 510 0 0 {name=l75 sig_type=std_logic lab=WL26}
N 1320 530 1300 530 {lab=WL27}
C {lab_pin.sym} 1300 530 0 0 {name=l76 sig_type=std_logic lab=WL27}
N 1320 550 1300 550 {lab=WL28}
C {lab_pin.sym} 1300 550 0 0 {name=l77 sig_type=std_logic lab=WL28}
N 1320 570 1300 570 {lab=WL29}
C {lab_pin.sym} 1300 570 0 0 {name=l78 sig_type=std_logic lab=WL29}
N 1320 590 1300 590 {lab=WL30}
C {lab_pin.sym} 1300 590 0 0 {name=l79 sig_type=std_logic lab=WL30}
N 1320 610 1300 610 {lab=WL31}
C {lab_pin.sym} 1300 610 0 0 {name=l80 sig_type=std_logic lab=WL31}
N 1360 -50 1360 -70 {lab=BL0}
C {lab_pin.sym} 1360 -70 0 1 {name=l81 sig_type=std_logic lab=BL0}
N 1400 -50 1400 -70 {lab=BL1}
C {lab_pin.sym} 1400 -70 0 1 {name=l82 sig_type=std_logic lab=BL1}
N 1440 -50 1440 -70 {lab=BL2}
C {lab_pin.sym} 1440 -70 0 1 {name=l83 sig_type=std_logic lab=BL2}
N 1480 -50 1480 -70 {lab=BL3}
C {lab_pin.sym} 1480 -70 0 1 {name=l84 sig_type=std_logic lab=BL3}
N 1520 -50 1520 -70 {lab=BL4}
C {lab_pin.sym} 1520 -70 0 1 {name=l85 sig_type=std_logic lab=BL4}
N 1560 -50 1560 -70 {lab=BL5}
C {lab_pin.sym} 1560 -70 0 1 {name=l86 sig_type=std_logic lab=BL5}
N 1600 -50 1600 -70 {lab=BL6}
C {lab_pin.sym} 1600 -70 0 1 {name=l87 sig_type=std_logic lab=BL6}
N 1640 -50 1640 -70 {lab=BL7}
C {lab_pin.sym} 1640 -70 0 1 {name=l88 sig_type=std_logic lab=BL7}
N 1680 -50 1680 -70 {lab=BL8}
C {lab_pin.sym} 1680 -70 0 1 {name=l89 sig_type=std_logic lab=BL8}
N 1720 -50 1720 -70 {lab=BL9}
C {lab_pin.sym} 1720 -70 0 1 {name=l90 sig_type=std_logic lab=BL9}
N 1760 -50 1760 -70 {lab=BL10}
C {lab_pin.sym} 1760 -70 0 1 {name=l91 sig_type=std_logic lab=BL10}
N 1800 -50 1800 -70 {lab=BL11}
C {lab_pin.sym} 1800 -70 0 1 {name=l92 sig_type=std_logic lab=BL11}
N 1840 -50 1840 -70 {lab=BL12}
C {lab_pin.sym} 1840 -70 0 1 {name=l93 sig_type=std_logic lab=BL12}
N 1880 -50 1880 -70 {lab=BL13}
C {lab_pin.sym} 1880 -70 0 1 {name=l94 sig_type=std_logic lab=BL13}
N 1920 -50 1920 -70 {lab=BL14}
C {lab_pin.sym} 1920 -70 0 1 {name=l95 sig_type=std_logic lab=BL14}
N 1960 -50 1960 -70 {lab=BL15}
C {lab_pin.sym} 1960 -70 0 1 {name=l96 sig_type=std_logic lab=BL15}
N 2000 -50 2000 -70 {lab=BL16}
C {lab_pin.sym} 2000 -70 0 1 {name=l97 sig_type=std_logic lab=BL16}
N 2040 -50 2040 -70 {lab=BL17}
C {lab_pin.sym} 2040 -70 0 1 {name=l98 sig_type=std_logic lab=BL17}
N 2080 -50 2080 -70 {lab=BL18}
C {lab_pin.sym} 2080 -70 0 1 {name=l99 sig_type=std_logic lab=BL18}
N 2120 -50 2120 -70 {lab=BL19}
C {lab_pin.sym} 2120 -70 0 1 {name=l100 sig_type=std_logic lab=BL19}
N 2160 -50 2160 -70 {lab=BL20}
C {lab_pin.sym} 2160 -70 0 1 {name=l101 sig_type=std_logic lab=BL20}
N 2200 -50 2200 -70 {lab=BL21}
C {lab_pin.sym} 2200 -70 0 1 {name=l102 sig_type=std_logic lab=BL21}
N 2240 -50 2240 -70 {lab=BL22}
C {lab_pin.sym} 2240 -70 0 1 {name=l103 sig_type=std_logic lab=BL22}
N 2280 -50 2280 -70 {lab=BL23}
C {lab_pin.sym} 2280 -70 0 1 {name=l104 sig_type=std_logic lab=BL23}
N 2320 -50 2320 -70 {lab=BL24}
C {lab_pin.sym} 2320 -70 0 1 {name=l105 sig_type=std_logic lab=BL24}
N 2360 -50 2360 -70 {lab=BL25}
C {lab_pin.sym} 2360 -70 0 1 {name=l106 sig_type=std_logic lab=BL25}
N 2400 -50 2400 -70 {lab=BL26}
C {lab_pin.sym} 2400 -70 0 1 {name=l107 sig_type=std_logic lab=BL26}
N 2440 -50 2440 -70 {lab=BL27}
C {lab_pin.sym} 2440 -70 0 1 {name=l108 sig_type=std_logic lab=BL27}
N 2480 -50 2480 -70 {lab=BL28}
C {lab_pin.sym} 2480 -70 0 1 {name=l109 sig_type=std_logic lab=BL28}
N 2520 -50 2520 -70 {lab=BL29}
C {lab_pin.sym} 2520 -70 0 1 {name=l110 sig_type=std_logic lab=BL29}
N 2560 -50 2560 -70 {lab=BL30}
C {lab_pin.sym} 2560 -70 0 1 {name=l111 sig_type=std_logic lab=BL30}
N 2600 -50 2600 -70 {lab=BL31}
C {lab_pin.sym} 2600 -70 0 1 {name=l112 sig_type=std_logic lab=BL31}
N 1380 -50 1380 -70 {lab=BLB0}
C {lab_pin.sym} 1380 -70 0 1 {name=l113 sig_type=std_logic lab=BLB0}
N 1420 -50 1420 -70 {lab=BLB1}
C {lab_pin.sym} 1420 -70 0 1 {name=l114 sig_type=std_logic lab=BLB1}
N 1460 -50 1460 -70 {lab=BLB2}
C {lab_pin.sym} 1460 -70 0 1 {name=l115 sig_type=std_logic lab=BLB2}
N 1500 -50 1500 -70 {lab=BLB3}
C {lab_pin.sym} 1500 -70 0 1 {name=l116 sig_type=std_logic lab=BLB3}
N 1540 -50 1540 -70 {lab=BLB4}
C {lab_pin.sym} 1540 -70 0 1 {name=l117 sig_type=std_logic lab=BLB4}
N 1580 -50 1580 -70 {lab=BLB5}
C {lab_pin.sym} 1580 -70 0 1 {name=l118 sig_type=std_logic lab=BLB5}
N 1620 -50 1620 -70 {lab=BLB6}
C {lab_pin.sym} 1620 -70 0 1 {name=l119 sig_type=std_logic lab=BLB6}
N 1660 -50 1660 -70 {lab=BLB7}
C {lab_pin.sym} 1660 -70 0 1 {name=l120 sig_type=std_logic lab=BLB7}
N 1700 -50 1700 -70 {lab=BLB8}
C {lab_pin.sym} 1700 -70 0 1 {name=l121 sig_type=std_logic lab=BLB8}
N 1740 -50 1740 -70 {lab=BLB9}
C {lab_pin.sym} 1740 -70 0 1 {name=l122 sig_type=std_logic lab=BLB9}
N 1780 -50 1780 -70 {lab=BLB10}
C {lab_pin.sym} 1780 -70 0 1 {name=l123 sig_type=std_logic lab=BLB10}
N 1820 -50 1820 -70 {lab=BLB11}
C {lab_pin.sym} 1820 -70 0 1 {name=l124 sig_type=std_logic lab=BLB11}
N 1860 -50 1860 -70 {lab=BLB12}
C {lab_pin.sym} 1860 -70 0 1 {name=l125 sig_type=std_logic lab=BLB12}
N 1900 -50 1900 -70 {lab=BLB13}
C {lab_pin.sym} 1900 -70 0 1 {name=l126 sig_type=std_logic lab=BLB13}
N 1940 -50 1940 -70 {lab=BLB14}
C {lab_pin.sym} 1940 -70 0 1 {name=l127 sig_type=std_logic lab=BLB14}
N 1980 -50 1980 -70 {lab=BLB15}
C {lab_pin.sym} 1980 -70 0 1 {name=l128 sig_type=std_logic lab=BLB15}
N 2020 -50 2020 -70 {lab=BLB16}
C {lab_pin.sym} 2020 -70 0 1 {name=l129 sig_type=std_logic lab=BLB16}
N 2060 -50 2060 -70 {lab=BLB17}
C {lab_pin.sym} 2060 -70 0 1 {name=l130 sig_type=std_logic lab=BLB17}
N 2100 -50 2100 -70 {lab=BLB18}
C {lab_pin.sym} 2100 -70 0 1 {name=l131 sig_type=std_logic lab=BLB18}
N 2140 -50 2140 -70 {lab=BLB19}
C {lab_pin.sym} 2140 -70 0 1 {name=l132 sig_type=std_logic lab=BLB19}
N 2180 -50 2180 -70 {lab=BLB20}
C {lab_pin.sym} 2180 -70 0 1 {name=l133 sig_type=std_logic lab=BLB20}
N 2220 -50 2220 -70 {lab=BLB21}
C {lab_pin.sym} 2220 -70 0 1 {name=l134 sig_type=std_logic lab=BLB21}
N 2260 -50 2260 -70 {lab=BLB22}
C {lab_pin.sym} 2260 -70 0 1 {name=l135 sig_type=std_logic lab=BLB22}
N 2300 -50 2300 -70 {lab=BLB23}
C {lab_pin.sym} 2300 -70 0 1 {name=l136 sig_type=std_logic lab=BLB23}
N 2340 -50 2340 -70 {lab=BLB24}
C {lab_pin.sym} 2340 -70 0 1 {name=l137 sig_type=std_logic lab=BLB24}
N 2380 -50 2380 -70 {lab=BLB25}
C {lab_pin.sym} 2380 -70 0 1 {name=l138 sig_type=std_logic lab=BLB25}
N 2420 -50 2420 -70 {lab=BLB26}
C {lab_pin.sym} 2420 -70 0 1 {name=l139 sig_type=std_logic lab=BLB26}
N 2460 -50 2460 -70 {lab=BLB27}
C {lab_pin.sym} 2460 -70 0 1 {name=l140 sig_type=std_logic lab=BLB27}
N 2500 -50 2500 -70 {lab=BLB28}
C {lab_pin.sym} 2500 -70 0 1 {name=l141 sig_type=std_logic lab=BLB28}
N 2540 -50 2540 -70 {lab=BLB29}
C {lab_pin.sym} 2540 -70 0 1 {name=l142 sig_type=std_logic lab=BLB29}
N 2580 -50 2580 -70 {lab=BLB30}
C {lab_pin.sym} 2580 -70 0 1 {name=l143 sig_type=std_logic lab=BLB30}
N 2620 -50 2620 -70 {lab=BLB31}
C {lab_pin.sym} 2620 -70 0 1 {name=l144 sig_type=std_logic lab=BLB31}
N 1360 650 1360 670 {lab=VDD}
C {lab_pin.sym} 1360 670 0 1 {name=l145 sig_type=std_logic lab=VDD}
N 1380 650 1380 670 {lab=GND}
C {lab_pin.sym} 1380 670 0 1 {name=l146 sig_type=std_logic lab=GND}
C {02_precharge.sym} 3600 -500 0 0 {name=xpc0}
N 3560 -440 3560 -420 {lab=BL0}
C {lab_pin.sym} 3560 -420 0 1 {name=l147 sig_type=std_logic lab=BL0}
N 3640 -440 3640 -420 {lab=BLB0}
C {lab_pin.sym} 3640 -420 0 1 {name=l148 sig_type=std_logic lab=BLB0}
N 3520 -500 3500 -500 {lab=PRE_B}
C {lab_pin.sym} 3500 -500 0 0 {name=l149 sig_type=std_logic lab=PRE_B}
N 3600 -560 3600 -580 {lab=VDD}
C {lab_pin.sym} 3600 -580 0 1 {name=l150 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3860 -500 0 0 {name=xpc1}
N 3820 -440 3820 -420 {lab=BL1}
C {lab_pin.sym} 3820 -420 0 1 {name=l151 sig_type=std_logic lab=BL1}
N 3900 -440 3900 -420 {lab=BLB1}
C {lab_pin.sym} 3900 -420 0 1 {name=l152 sig_type=std_logic lab=BLB1}
N 3780 -500 3760 -500 {lab=PRE_B}
C {lab_pin.sym} 3760 -500 0 0 {name=l153 sig_type=std_logic lab=PRE_B}
N 3860 -560 3860 -580 {lab=VDD}
C {lab_pin.sym} 3860 -580 0 1 {name=l154 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4120 -500 0 0 {name=xpc2}
N 4080 -440 4080 -420 {lab=BL2}
C {lab_pin.sym} 4080 -420 0 1 {name=l155 sig_type=std_logic lab=BL2}
N 4160 -440 4160 -420 {lab=BLB2}
C {lab_pin.sym} 4160 -420 0 1 {name=l156 sig_type=std_logic lab=BLB2}
N 4040 -500 4020 -500 {lab=PRE_B}
C {lab_pin.sym} 4020 -500 0 0 {name=l157 sig_type=std_logic lab=PRE_B}
N 4120 -560 4120 -580 {lab=VDD}
C {lab_pin.sym} 4120 -580 0 1 {name=l158 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4380 -500 0 0 {name=xpc3}
N 4340 -440 4340 -420 {lab=BL3}
C {lab_pin.sym} 4340 -420 0 1 {name=l159 sig_type=std_logic lab=BL3}
N 4420 -440 4420 -420 {lab=BLB3}
C {lab_pin.sym} 4420 -420 0 1 {name=l160 sig_type=std_logic lab=BLB3}
N 4300 -500 4280 -500 {lab=PRE_B}
C {lab_pin.sym} 4280 -500 0 0 {name=l161 sig_type=std_logic lab=PRE_B}
N 4380 -560 4380 -580 {lab=VDD}
C {lab_pin.sym} 4380 -580 0 1 {name=l162 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4640 -500 0 0 {name=xpc4}
N 4600 -440 4600 -420 {lab=BL4}
C {lab_pin.sym} 4600 -420 0 1 {name=l163 sig_type=std_logic lab=BL4}
N 4680 -440 4680 -420 {lab=BLB4}
C {lab_pin.sym} 4680 -420 0 1 {name=l164 sig_type=std_logic lab=BLB4}
N 4560 -500 4540 -500 {lab=PRE_B}
C {lab_pin.sym} 4540 -500 0 0 {name=l165 sig_type=std_logic lab=PRE_B}
N 4640 -560 4640 -580 {lab=VDD}
C {lab_pin.sym} 4640 -580 0 1 {name=l166 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4900 -500 0 0 {name=xpc5}
N 4860 -440 4860 -420 {lab=BL5}
C {lab_pin.sym} 4860 -420 0 1 {name=l167 sig_type=std_logic lab=BL5}
N 4940 -440 4940 -420 {lab=BLB5}
C {lab_pin.sym} 4940 -420 0 1 {name=l168 sig_type=std_logic lab=BLB5}
N 4820 -500 4800 -500 {lab=PRE_B}
C {lab_pin.sym} 4800 -500 0 0 {name=l169 sig_type=std_logic lab=PRE_B}
N 4900 -560 4900 -580 {lab=VDD}
C {lab_pin.sym} 4900 -580 0 1 {name=l170 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5160 -500 0 0 {name=xpc6}
N 5120 -440 5120 -420 {lab=BL6}
C {lab_pin.sym} 5120 -420 0 1 {name=l171 sig_type=std_logic lab=BL6}
N 5200 -440 5200 -420 {lab=BLB6}
C {lab_pin.sym} 5200 -420 0 1 {name=l172 sig_type=std_logic lab=BLB6}
N 5080 -500 5060 -500 {lab=PRE_B}
C {lab_pin.sym} 5060 -500 0 0 {name=l173 sig_type=std_logic lab=PRE_B}
N 5160 -560 5160 -580 {lab=VDD}
C {lab_pin.sym} 5160 -580 0 1 {name=l174 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5420 -500 0 0 {name=xpc7}
N 5380 -440 5380 -420 {lab=BL7}
C {lab_pin.sym} 5380 -420 0 1 {name=l175 sig_type=std_logic lab=BL7}
N 5460 -440 5460 -420 {lab=BLB7}
C {lab_pin.sym} 5460 -420 0 1 {name=l176 sig_type=std_logic lab=BLB7}
N 5340 -500 5320 -500 {lab=PRE_B}
C {lab_pin.sym} 5320 -500 0 0 {name=l177 sig_type=std_logic lab=PRE_B}
N 5420 -560 5420 -580 {lab=VDD}
C {lab_pin.sym} 5420 -580 0 1 {name=l178 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3600 -300 0 0 {name=xpc8}
N 3560 -240 3560 -220 {lab=BL8}
C {lab_pin.sym} 3560 -220 0 1 {name=l179 sig_type=std_logic lab=BL8}
N 3640 -240 3640 -220 {lab=BLB8}
C {lab_pin.sym} 3640 -220 0 1 {name=l180 sig_type=std_logic lab=BLB8}
N 3520 -300 3500 -300 {lab=PRE_B}
C {lab_pin.sym} 3500 -300 0 0 {name=l181 sig_type=std_logic lab=PRE_B}
N 3600 -360 3600 -380 {lab=VDD}
C {lab_pin.sym} 3600 -380 0 1 {name=l182 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3860 -300 0 0 {name=xpc9}
N 3820 -240 3820 -220 {lab=BL9}
C {lab_pin.sym} 3820 -220 0 1 {name=l183 sig_type=std_logic lab=BL9}
N 3900 -240 3900 -220 {lab=BLB9}
C {lab_pin.sym} 3900 -220 0 1 {name=l184 sig_type=std_logic lab=BLB9}
N 3780 -300 3760 -300 {lab=PRE_B}
C {lab_pin.sym} 3760 -300 0 0 {name=l185 sig_type=std_logic lab=PRE_B}
N 3860 -360 3860 -380 {lab=VDD}
C {lab_pin.sym} 3860 -380 0 1 {name=l186 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4120 -300 0 0 {name=xpc10}
N 4080 -240 4080 -220 {lab=BL10}
C {lab_pin.sym} 4080 -220 0 1 {name=l187 sig_type=std_logic lab=BL10}
N 4160 -240 4160 -220 {lab=BLB10}
C {lab_pin.sym} 4160 -220 0 1 {name=l188 sig_type=std_logic lab=BLB10}
N 4040 -300 4020 -300 {lab=PRE_B}
C {lab_pin.sym} 4020 -300 0 0 {name=l189 sig_type=std_logic lab=PRE_B}
N 4120 -360 4120 -380 {lab=VDD}
C {lab_pin.sym} 4120 -380 0 1 {name=l190 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4380 -300 0 0 {name=xpc11}
N 4340 -240 4340 -220 {lab=BL11}
C {lab_pin.sym} 4340 -220 0 1 {name=l191 sig_type=std_logic lab=BL11}
N 4420 -240 4420 -220 {lab=BLB11}
C {lab_pin.sym} 4420 -220 0 1 {name=l192 sig_type=std_logic lab=BLB11}
N 4300 -300 4280 -300 {lab=PRE_B}
C {lab_pin.sym} 4280 -300 0 0 {name=l193 sig_type=std_logic lab=PRE_B}
N 4380 -360 4380 -380 {lab=VDD}
C {lab_pin.sym} 4380 -380 0 1 {name=l194 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4640 -300 0 0 {name=xpc12}
N 4600 -240 4600 -220 {lab=BL12}
C {lab_pin.sym} 4600 -220 0 1 {name=l195 sig_type=std_logic lab=BL12}
N 4680 -240 4680 -220 {lab=BLB12}
C {lab_pin.sym} 4680 -220 0 1 {name=l196 sig_type=std_logic lab=BLB12}
N 4560 -300 4540 -300 {lab=PRE_B}
C {lab_pin.sym} 4540 -300 0 0 {name=l197 sig_type=std_logic lab=PRE_B}
N 4640 -360 4640 -380 {lab=VDD}
C {lab_pin.sym} 4640 -380 0 1 {name=l198 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4900 -300 0 0 {name=xpc13}
N 4860 -240 4860 -220 {lab=BL13}
C {lab_pin.sym} 4860 -220 0 1 {name=l199 sig_type=std_logic lab=BL13}
N 4940 -240 4940 -220 {lab=BLB13}
C {lab_pin.sym} 4940 -220 0 1 {name=l200 sig_type=std_logic lab=BLB13}
N 4820 -300 4800 -300 {lab=PRE_B}
C {lab_pin.sym} 4800 -300 0 0 {name=l201 sig_type=std_logic lab=PRE_B}
N 4900 -360 4900 -380 {lab=VDD}
C {lab_pin.sym} 4900 -380 0 1 {name=l202 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5160 -300 0 0 {name=xpc14}
N 5120 -240 5120 -220 {lab=BL14}
C {lab_pin.sym} 5120 -220 0 1 {name=l203 sig_type=std_logic lab=BL14}
N 5200 -240 5200 -220 {lab=BLB14}
C {lab_pin.sym} 5200 -220 0 1 {name=l204 sig_type=std_logic lab=BLB14}
N 5080 -300 5060 -300 {lab=PRE_B}
C {lab_pin.sym} 5060 -300 0 0 {name=l205 sig_type=std_logic lab=PRE_B}
N 5160 -360 5160 -380 {lab=VDD}
C {lab_pin.sym} 5160 -380 0 1 {name=l206 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5420 -300 0 0 {name=xpc15}
N 5380 -240 5380 -220 {lab=BL15}
C {lab_pin.sym} 5380 -220 0 1 {name=l207 sig_type=std_logic lab=BL15}
N 5460 -240 5460 -220 {lab=BLB15}
C {lab_pin.sym} 5460 -220 0 1 {name=l208 sig_type=std_logic lab=BLB15}
N 5340 -300 5320 -300 {lab=PRE_B}
C {lab_pin.sym} 5320 -300 0 0 {name=l209 sig_type=std_logic lab=PRE_B}
N 5420 -360 5420 -380 {lab=VDD}
C {lab_pin.sym} 5420 -380 0 1 {name=l210 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3600 -100 0 0 {name=xpc16}
N 3560 -40 3560 -20 {lab=BL16}
C {lab_pin.sym} 3560 -20 0 1 {name=l211 sig_type=std_logic lab=BL16}
N 3640 -40 3640 -20 {lab=BLB16}
C {lab_pin.sym} 3640 -20 0 1 {name=l212 sig_type=std_logic lab=BLB16}
N 3520 -100 3500 -100 {lab=PRE_B}
C {lab_pin.sym} 3500 -100 0 0 {name=l213 sig_type=std_logic lab=PRE_B}
N 3600 -160 3600 -180 {lab=VDD}
C {lab_pin.sym} 3600 -180 0 1 {name=l214 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3860 -100 0 0 {name=xpc17}
N 3820 -40 3820 -20 {lab=BL17}
C {lab_pin.sym} 3820 -20 0 1 {name=l215 sig_type=std_logic lab=BL17}
N 3900 -40 3900 -20 {lab=BLB17}
C {lab_pin.sym} 3900 -20 0 1 {name=l216 sig_type=std_logic lab=BLB17}
N 3780 -100 3760 -100 {lab=PRE_B}
C {lab_pin.sym} 3760 -100 0 0 {name=l217 sig_type=std_logic lab=PRE_B}
N 3860 -160 3860 -180 {lab=VDD}
C {lab_pin.sym} 3860 -180 0 1 {name=l218 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4120 -100 0 0 {name=xpc18}
N 4080 -40 4080 -20 {lab=BL18}
C {lab_pin.sym} 4080 -20 0 1 {name=l219 sig_type=std_logic lab=BL18}
N 4160 -40 4160 -20 {lab=BLB18}
C {lab_pin.sym} 4160 -20 0 1 {name=l220 sig_type=std_logic lab=BLB18}
N 4040 -100 4020 -100 {lab=PRE_B}
C {lab_pin.sym} 4020 -100 0 0 {name=l221 sig_type=std_logic lab=PRE_B}
N 4120 -160 4120 -180 {lab=VDD}
C {lab_pin.sym} 4120 -180 0 1 {name=l222 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4380 -100 0 0 {name=xpc19}
N 4340 -40 4340 -20 {lab=BL19}
C {lab_pin.sym} 4340 -20 0 1 {name=l223 sig_type=std_logic lab=BL19}
N 4420 -40 4420 -20 {lab=BLB19}
C {lab_pin.sym} 4420 -20 0 1 {name=l224 sig_type=std_logic lab=BLB19}
N 4300 -100 4280 -100 {lab=PRE_B}
C {lab_pin.sym} 4280 -100 0 0 {name=l225 sig_type=std_logic lab=PRE_B}
N 4380 -160 4380 -180 {lab=VDD}
C {lab_pin.sym} 4380 -180 0 1 {name=l226 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4640 -100 0 0 {name=xpc20}
N 4600 -40 4600 -20 {lab=BL20}
C {lab_pin.sym} 4600 -20 0 1 {name=l227 sig_type=std_logic lab=BL20}
N 4680 -40 4680 -20 {lab=BLB20}
C {lab_pin.sym} 4680 -20 0 1 {name=l228 sig_type=std_logic lab=BLB20}
N 4560 -100 4540 -100 {lab=PRE_B}
C {lab_pin.sym} 4540 -100 0 0 {name=l229 sig_type=std_logic lab=PRE_B}
N 4640 -160 4640 -180 {lab=VDD}
C {lab_pin.sym} 4640 -180 0 1 {name=l230 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4900 -100 0 0 {name=xpc21}
N 4860 -40 4860 -20 {lab=BL21}
C {lab_pin.sym} 4860 -20 0 1 {name=l231 sig_type=std_logic lab=BL21}
N 4940 -40 4940 -20 {lab=BLB21}
C {lab_pin.sym} 4940 -20 0 1 {name=l232 sig_type=std_logic lab=BLB21}
N 4820 -100 4800 -100 {lab=PRE_B}
C {lab_pin.sym} 4800 -100 0 0 {name=l233 sig_type=std_logic lab=PRE_B}
N 4900 -160 4900 -180 {lab=VDD}
C {lab_pin.sym} 4900 -180 0 1 {name=l234 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5160 -100 0 0 {name=xpc22}
N 5120 -40 5120 -20 {lab=BL22}
C {lab_pin.sym} 5120 -20 0 1 {name=l235 sig_type=std_logic lab=BL22}
N 5200 -40 5200 -20 {lab=BLB22}
C {lab_pin.sym} 5200 -20 0 1 {name=l236 sig_type=std_logic lab=BLB22}
N 5080 -100 5060 -100 {lab=PRE_B}
C {lab_pin.sym} 5060 -100 0 0 {name=l237 sig_type=std_logic lab=PRE_B}
N 5160 -160 5160 -180 {lab=VDD}
C {lab_pin.sym} 5160 -180 0 1 {name=l238 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5420 -100 0 0 {name=xpc23}
N 5380 -40 5380 -20 {lab=BL23}
C {lab_pin.sym} 5380 -20 0 1 {name=l239 sig_type=std_logic lab=BL23}
N 5460 -40 5460 -20 {lab=BLB23}
C {lab_pin.sym} 5460 -20 0 1 {name=l240 sig_type=std_logic lab=BLB23}
N 5340 -100 5320 -100 {lab=PRE_B}
C {lab_pin.sym} 5320 -100 0 0 {name=l241 sig_type=std_logic lab=PRE_B}
N 5420 -160 5420 -180 {lab=VDD}
C {lab_pin.sym} 5420 -180 0 1 {name=l242 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3600 100 0 0 {name=xpc24}
N 3560 160 3560 180 {lab=BL24}
C {lab_pin.sym} 3560 180 0 1 {name=l243 sig_type=std_logic lab=BL24}
N 3640 160 3640 180 {lab=BLB24}
C {lab_pin.sym} 3640 180 0 1 {name=l244 sig_type=std_logic lab=BLB24}
N 3520 100 3500 100 {lab=PRE_B}
C {lab_pin.sym} 3500 100 0 0 {name=l245 sig_type=std_logic lab=PRE_B}
N 3600 40 3600 20 {lab=VDD}
C {lab_pin.sym} 3600 20 0 1 {name=l246 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 3860 100 0 0 {name=xpc25}
N 3820 160 3820 180 {lab=BL25}
C {lab_pin.sym} 3820 180 0 1 {name=l247 sig_type=std_logic lab=BL25}
N 3900 160 3900 180 {lab=BLB25}
C {lab_pin.sym} 3900 180 0 1 {name=l248 sig_type=std_logic lab=BLB25}
N 3780 100 3760 100 {lab=PRE_B}
C {lab_pin.sym} 3760 100 0 0 {name=l249 sig_type=std_logic lab=PRE_B}
N 3860 40 3860 20 {lab=VDD}
C {lab_pin.sym} 3860 20 0 1 {name=l250 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4120 100 0 0 {name=xpc26}
N 4080 160 4080 180 {lab=BL26}
C {lab_pin.sym} 4080 180 0 1 {name=l251 sig_type=std_logic lab=BL26}
N 4160 160 4160 180 {lab=BLB26}
C {lab_pin.sym} 4160 180 0 1 {name=l252 sig_type=std_logic lab=BLB26}
N 4040 100 4020 100 {lab=PRE_B}
C {lab_pin.sym} 4020 100 0 0 {name=l253 sig_type=std_logic lab=PRE_B}
N 4120 40 4120 20 {lab=VDD}
C {lab_pin.sym} 4120 20 0 1 {name=l254 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4380 100 0 0 {name=xpc27}
N 4340 160 4340 180 {lab=BL27}
C {lab_pin.sym} 4340 180 0 1 {name=l255 sig_type=std_logic lab=BL27}
N 4420 160 4420 180 {lab=BLB27}
C {lab_pin.sym} 4420 180 0 1 {name=l256 sig_type=std_logic lab=BLB27}
N 4300 100 4280 100 {lab=PRE_B}
C {lab_pin.sym} 4280 100 0 0 {name=l257 sig_type=std_logic lab=PRE_B}
N 4380 40 4380 20 {lab=VDD}
C {lab_pin.sym} 4380 20 0 1 {name=l258 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4640 100 0 0 {name=xpc28}
N 4600 160 4600 180 {lab=BL28}
C {lab_pin.sym} 4600 180 0 1 {name=l259 sig_type=std_logic lab=BL28}
N 4680 160 4680 180 {lab=BLB28}
C {lab_pin.sym} 4680 180 0 1 {name=l260 sig_type=std_logic lab=BLB28}
N 4560 100 4540 100 {lab=PRE_B}
C {lab_pin.sym} 4540 100 0 0 {name=l261 sig_type=std_logic lab=PRE_B}
N 4640 40 4640 20 {lab=VDD}
C {lab_pin.sym} 4640 20 0 1 {name=l262 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 4900 100 0 0 {name=xpc29}
N 4860 160 4860 180 {lab=BL29}
C {lab_pin.sym} 4860 180 0 1 {name=l263 sig_type=std_logic lab=BL29}
N 4940 160 4940 180 {lab=BLB29}
C {lab_pin.sym} 4940 180 0 1 {name=l264 sig_type=std_logic lab=BLB29}
N 4820 100 4800 100 {lab=PRE_B}
C {lab_pin.sym} 4800 100 0 0 {name=l265 sig_type=std_logic lab=PRE_B}
N 4900 40 4900 20 {lab=VDD}
C {lab_pin.sym} 4900 20 0 1 {name=l266 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5160 100 0 0 {name=xpc30}
N 5120 160 5120 180 {lab=BL30}
C {lab_pin.sym} 5120 180 0 1 {name=l267 sig_type=std_logic lab=BL30}
N 5200 160 5200 180 {lab=BLB30}
C {lab_pin.sym} 5200 180 0 1 {name=l268 sig_type=std_logic lab=BLB30}
N 5080 100 5060 100 {lab=PRE_B}
C {lab_pin.sym} 5060 100 0 0 {name=l269 sig_type=std_logic lab=PRE_B}
N 5160 40 5160 20 {lab=VDD}
C {lab_pin.sym} 5160 20 0 1 {name=l270 sig_type=std_logic lab=VDD}
C {02_precharge.sym} 5420 100 0 0 {name=xpc31}
N 5380 160 5380 180 {lab=BL31}
C {lab_pin.sym} 5380 180 0 1 {name=l271 sig_type=std_logic lab=BL31}
N 5460 160 5460 180 {lab=BLB31}
C {lab_pin.sym} 5460 180 0 1 {name=l272 sig_type=std_logic lab=BLB31}
N 5340 100 5320 100 {lab=PRE_B}
C {lab_pin.sym} 5320 100 0 0 {name=l273 sig_type=std_logic lab=PRE_B}
N 5420 40 5420 20 {lab=VDD}
C {lab_pin.sym} 5420 20 0 1 {name=l274 sig_type=std_logic lab=VDD}
C {07_mux4to1.sym} 400 1400 0 0 {name=xmux0}
N 320 1330 320 1310 {lab=BL0}
C {lab_pin.sym} 320 1310 0 1 {name=l275 sig_type=std_logic lab=BL0}
N 360 1330 360 1310 {lab=BL1}
C {lab_pin.sym} 360 1310 0 1 {name=l276 sig_type=std_logic lab=BL1}
N 400 1330 400 1310 {lab=BL2}
C {lab_pin.sym} 400 1310 0 1 {name=l277 sig_type=std_logic lab=BL2}
N 440 1330 440 1310 {lab=BL3}
C {lab_pin.sym} 440 1310 0 1 {name=l278 sig_type=std_logic lab=BL3}
N 340 1330 340 1310 {lab=BLB0}
C {lab_pin.sym} 340 1310 0 1 {name=l279 sig_type=std_logic lab=BLB0}
N 380 1330 380 1310 {lab=BLB1}
C {lab_pin.sym} 380 1310 0 1 {name=l280 sig_type=std_logic lab=BLB1}
N 420 1330 420 1310 {lab=BLB2}
C {lab_pin.sym} 420 1310 0 1 {name=l281 sig_type=std_logic lab=BLB2}
N 460 1330 460 1310 {lab=BLB3}
C {lab_pin.sym} 460 1310 0 1 {name=l282 sig_type=std_logic lab=BLB3}
N 280 1370 260 1370 {lab=CS0}
C {lab_pin.sym} 260 1370 0 0 {name=l283 sig_type=std_logic lab=CS0}
N 280 1390 260 1390 {lab=CS1}
C {lab_pin.sym} 260 1390 0 0 {name=l284 sig_type=std_logic lab=CS1}
N 280 1410 260 1410 {lab=CS2}
C {lab_pin.sym} 260 1410 0 0 {name=l285 sig_type=std_logic lab=CS2}
N 280 1430 260 1430 {lab=CS3}
C {lab_pin.sym} 260 1430 0 0 {name=l286 sig_type=std_logic lab=CS3}
N 520 1370 540 1370 {lab=DL0}
C {lab_pin.sym} 540 1370 0 1 {name=l287 sig_type=std_logic lab=DL0}
N 520 1390 540 1390 {lab=DLB0}
C {lab_pin.sym} 540 1390 0 1 {name=l288 sig_type=std_logic lab=DLB0}
N 320 1470 320 1490 {lab=VDD}
C {lab_pin.sym} 320 1490 0 1 {name=l289 sig_type=std_logic lab=VDD}
N 340 1470 340 1490 {lab=GND}
C {lab_pin.sym} 340 1490 0 1 {name=l290 sig_type=std_logic lab=GND}
C {02_precharge.sym} 400 1700 0 0 {name=xpcd0}
N 360 1760 360 1780 {lab=DL0}
C {lab_pin.sym} 360 1780 0 1 {name=l291 sig_type=std_logic lab=DL0}
N 440 1760 440 1780 {lab=DLB0}
C {lab_pin.sym} 440 1780 0 1 {name=l292 sig_type=std_logic lab=DLB0}
N 320 1700 300 1700 {lab=PRE_B}
C {lab_pin.sym} 300 1700 0 0 {name=l293 sig_type=std_logic lab=PRE_B}
N 400 1640 400 1620 {lab=VDD}
C {lab_pin.sym} 400 1620 0 1 {name=l294 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 400 1950 0 0 {name=xwd0}
N 320 1930 300 1930 {lab=DIN0}
C {lab_pin.sym} 300 1930 0 0 {name=l295 sig_type=std_logic lab=DIN0}
N 320 1970 300 1970 {lab=WE}
C {lab_pin.sym} 300 1970 0 0 {name=l296 sig_type=std_logic lab=WE}
N 360 1890 360 1870 {lab=DL0}
C {lab_pin.sym} 360 1870 0 1 {name=l297 sig_type=std_logic lab=DL0}
N 440 1890 440 1870 {lab=DLB0}
C {lab_pin.sym} 440 1870 0 1 {name=l298 sig_type=std_logic lab=DLB0}
N 380 2010 380 2030 {lab=VDD}
C {lab_pin.sym} 380 2030 0 1 {name=l299 sig_type=std_logic lab=VDD}
N 420 2010 420 2030 {lab=GND}
C {lab_pin.sym} 420 2030 0 1 {name=l300 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 400 2200 0 0 {name=xsa0}
N 360 2130 360 2110 {lab=DL0}
C {lab_pin.sym} 360 2110 0 1 {name=l301 sig_type=std_logic lab=DL0}
N 440 2130 440 2110 {lab=DLB0}
C {lab_pin.sym} 440 2110 0 1 {name=l302 sig_type=std_logic lab=DLB0}
N 320 2200 300 2200 {lab=SAE}
C {lab_pin.sym} 300 2200 0 0 {name=l303 sig_type=std_logic lab=SAE}
N 480 2180 500 2180 {lab=DOUT0}
C {lab_pin.sym} 500 2180 0 1 {name=l304 sig_type=std_logic lab=DOUT0}
N 480 2220 500 2220 {lab=DOUTB0}
C {lab_pin.sym} 500 2220 0 1 {name=l305 sig_type=std_logic lab=DOUTB0}
N 380 2270 380 2290 {lab=VDD}
C {lab_pin.sym} 380 2290 0 1 {name=l306 sig_type=std_logic lab=VDD}
N 420 2270 420 2290 {lab=GND}
C {lab_pin.sym} 420 2290 0 1 {name=l307 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 1000 1400 0 0 {name=xmux1}
N 920 1330 920 1310 {lab=BL4}
C {lab_pin.sym} 920 1310 0 1 {name=l308 sig_type=std_logic lab=BL4}
N 960 1330 960 1310 {lab=BL5}
C {lab_pin.sym} 960 1310 0 1 {name=l309 sig_type=std_logic lab=BL5}
N 1000 1330 1000 1310 {lab=BL6}
C {lab_pin.sym} 1000 1310 0 1 {name=l310 sig_type=std_logic lab=BL6}
N 1040 1330 1040 1310 {lab=BL7}
C {lab_pin.sym} 1040 1310 0 1 {name=l311 sig_type=std_logic lab=BL7}
N 940 1330 940 1310 {lab=BLB4}
C {lab_pin.sym} 940 1310 0 1 {name=l312 sig_type=std_logic lab=BLB4}
N 980 1330 980 1310 {lab=BLB5}
C {lab_pin.sym} 980 1310 0 1 {name=l313 sig_type=std_logic lab=BLB5}
N 1020 1330 1020 1310 {lab=BLB6}
C {lab_pin.sym} 1020 1310 0 1 {name=l314 sig_type=std_logic lab=BLB6}
N 1060 1330 1060 1310 {lab=BLB7}
C {lab_pin.sym} 1060 1310 0 1 {name=l315 sig_type=std_logic lab=BLB7}
N 880 1370 860 1370 {lab=CS0}
C {lab_pin.sym} 860 1370 0 0 {name=l316 sig_type=std_logic lab=CS0}
N 880 1390 860 1390 {lab=CS1}
C {lab_pin.sym} 860 1390 0 0 {name=l317 sig_type=std_logic lab=CS1}
N 880 1410 860 1410 {lab=CS2}
C {lab_pin.sym} 860 1410 0 0 {name=l318 sig_type=std_logic lab=CS2}
N 880 1430 860 1430 {lab=CS3}
C {lab_pin.sym} 860 1430 0 0 {name=l319 sig_type=std_logic lab=CS3}
N 1120 1370 1140 1370 {lab=DL1}
C {lab_pin.sym} 1140 1370 0 1 {name=l320 sig_type=std_logic lab=DL1}
N 1120 1390 1140 1390 {lab=DLB1}
C {lab_pin.sym} 1140 1390 0 1 {name=l321 sig_type=std_logic lab=DLB1}
N 920 1470 920 1490 {lab=VDD}
C {lab_pin.sym} 920 1490 0 1 {name=l322 sig_type=std_logic lab=VDD}
N 940 1470 940 1490 {lab=GND}
C {lab_pin.sym} 940 1490 0 1 {name=l323 sig_type=std_logic lab=GND}
C {02_precharge.sym} 1000 1700 0 0 {name=xpcd1}
N 960 1760 960 1780 {lab=DL1}
C {lab_pin.sym} 960 1780 0 1 {name=l324 sig_type=std_logic lab=DL1}
N 1040 1760 1040 1780 {lab=DLB1}
C {lab_pin.sym} 1040 1780 0 1 {name=l325 sig_type=std_logic lab=DLB1}
N 920 1700 900 1700 {lab=PRE_B}
C {lab_pin.sym} 900 1700 0 0 {name=l326 sig_type=std_logic lab=PRE_B}
N 1000 1640 1000 1620 {lab=VDD}
C {lab_pin.sym} 1000 1620 0 1 {name=l327 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 1000 1950 0 0 {name=xwd1}
N 920 1930 900 1930 {lab=DIN1}
C {lab_pin.sym} 900 1930 0 0 {name=l328 sig_type=std_logic lab=DIN1}
N 920 1970 900 1970 {lab=WE}
C {lab_pin.sym} 900 1970 0 0 {name=l329 sig_type=std_logic lab=WE}
N 960 1890 960 1870 {lab=DL1}
C {lab_pin.sym} 960 1870 0 1 {name=l330 sig_type=std_logic lab=DL1}
N 1040 1890 1040 1870 {lab=DLB1}
C {lab_pin.sym} 1040 1870 0 1 {name=l331 sig_type=std_logic lab=DLB1}
N 980 2010 980 2030 {lab=VDD}
C {lab_pin.sym} 980 2030 0 1 {name=l332 sig_type=std_logic lab=VDD}
N 1020 2010 1020 2030 {lab=GND}
C {lab_pin.sym} 1020 2030 0 1 {name=l333 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 1000 2200 0 0 {name=xsa1}
N 960 2130 960 2110 {lab=DL1}
C {lab_pin.sym} 960 2110 0 1 {name=l334 sig_type=std_logic lab=DL1}
N 1040 2130 1040 2110 {lab=DLB1}
C {lab_pin.sym} 1040 2110 0 1 {name=l335 sig_type=std_logic lab=DLB1}
N 920 2200 900 2200 {lab=SAE}
C {lab_pin.sym} 900 2200 0 0 {name=l336 sig_type=std_logic lab=SAE}
N 1080 2180 1100 2180 {lab=DOUT1}
C {lab_pin.sym} 1100 2180 0 1 {name=l337 sig_type=std_logic lab=DOUT1}
N 1080 2220 1100 2220 {lab=DOUTB1}
C {lab_pin.sym} 1100 2220 0 1 {name=l338 sig_type=std_logic lab=DOUTB1}
N 980 2270 980 2290 {lab=VDD}
C {lab_pin.sym} 980 2290 0 1 {name=l339 sig_type=std_logic lab=VDD}
N 1020 2270 1020 2290 {lab=GND}
C {lab_pin.sym} 1020 2290 0 1 {name=l340 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 1600 1400 0 0 {name=xmux2}
N 1520 1330 1520 1310 {lab=BL8}
C {lab_pin.sym} 1520 1310 0 1 {name=l341 sig_type=std_logic lab=BL8}
N 1560 1330 1560 1310 {lab=BL9}
C {lab_pin.sym} 1560 1310 0 1 {name=l342 sig_type=std_logic lab=BL9}
N 1600 1330 1600 1310 {lab=BL10}
C {lab_pin.sym} 1600 1310 0 1 {name=l343 sig_type=std_logic lab=BL10}
N 1640 1330 1640 1310 {lab=BL11}
C {lab_pin.sym} 1640 1310 0 1 {name=l344 sig_type=std_logic lab=BL11}
N 1540 1330 1540 1310 {lab=BLB8}
C {lab_pin.sym} 1540 1310 0 1 {name=l345 sig_type=std_logic lab=BLB8}
N 1580 1330 1580 1310 {lab=BLB9}
C {lab_pin.sym} 1580 1310 0 1 {name=l346 sig_type=std_logic lab=BLB9}
N 1620 1330 1620 1310 {lab=BLB10}
C {lab_pin.sym} 1620 1310 0 1 {name=l347 sig_type=std_logic lab=BLB10}
N 1660 1330 1660 1310 {lab=BLB11}
C {lab_pin.sym} 1660 1310 0 1 {name=l348 sig_type=std_logic lab=BLB11}
N 1480 1370 1460 1370 {lab=CS0}
C {lab_pin.sym} 1460 1370 0 0 {name=l349 sig_type=std_logic lab=CS0}
N 1480 1390 1460 1390 {lab=CS1}
C {lab_pin.sym} 1460 1390 0 0 {name=l350 sig_type=std_logic lab=CS1}
N 1480 1410 1460 1410 {lab=CS2}
C {lab_pin.sym} 1460 1410 0 0 {name=l351 sig_type=std_logic lab=CS2}
N 1480 1430 1460 1430 {lab=CS3}
C {lab_pin.sym} 1460 1430 0 0 {name=l352 sig_type=std_logic lab=CS3}
N 1720 1370 1740 1370 {lab=DL2}
C {lab_pin.sym} 1740 1370 0 1 {name=l353 sig_type=std_logic lab=DL2}
N 1720 1390 1740 1390 {lab=DLB2}
C {lab_pin.sym} 1740 1390 0 1 {name=l354 sig_type=std_logic lab=DLB2}
N 1520 1470 1520 1490 {lab=VDD}
C {lab_pin.sym} 1520 1490 0 1 {name=l355 sig_type=std_logic lab=VDD}
N 1540 1470 1540 1490 {lab=GND}
C {lab_pin.sym} 1540 1490 0 1 {name=l356 sig_type=std_logic lab=GND}
C {02_precharge.sym} 1600 1700 0 0 {name=xpcd2}
N 1560 1760 1560 1780 {lab=DL2}
C {lab_pin.sym} 1560 1780 0 1 {name=l357 sig_type=std_logic lab=DL2}
N 1640 1760 1640 1780 {lab=DLB2}
C {lab_pin.sym} 1640 1780 0 1 {name=l358 sig_type=std_logic lab=DLB2}
N 1520 1700 1500 1700 {lab=PRE_B}
C {lab_pin.sym} 1500 1700 0 0 {name=l359 sig_type=std_logic lab=PRE_B}
N 1600 1640 1600 1620 {lab=VDD}
C {lab_pin.sym} 1600 1620 0 1 {name=l360 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 1600 1950 0 0 {name=xwd2}
N 1520 1930 1500 1930 {lab=DIN2}
C {lab_pin.sym} 1500 1930 0 0 {name=l361 sig_type=std_logic lab=DIN2}
N 1520 1970 1500 1970 {lab=WE}
C {lab_pin.sym} 1500 1970 0 0 {name=l362 sig_type=std_logic lab=WE}
N 1560 1890 1560 1870 {lab=DL2}
C {lab_pin.sym} 1560 1870 0 1 {name=l363 sig_type=std_logic lab=DL2}
N 1640 1890 1640 1870 {lab=DLB2}
C {lab_pin.sym} 1640 1870 0 1 {name=l364 sig_type=std_logic lab=DLB2}
N 1580 2010 1580 2030 {lab=VDD}
C {lab_pin.sym} 1580 2030 0 1 {name=l365 sig_type=std_logic lab=VDD}
N 1620 2010 1620 2030 {lab=GND}
C {lab_pin.sym} 1620 2030 0 1 {name=l366 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 1600 2200 0 0 {name=xsa2}
N 1560 2130 1560 2110 {lab=DL2}
C {lab_pin.sym} 1560 2110 0 1 {name=l367 sig_type=std_logic lab=DL2}
N 1640 2130 1640 2110 {lab=DLB2}
C {lab_pin.sym} 1640 2110 0 1 {name=l368 sig_type=std_logic lab=DLB2}
N 1520 2200 1500 2200 {lab=SAE}
C {lab_pin.sym} 1500 2200 0 0 {name=l369 sig_type=std_logic lab=SAE}
N 1680 2180 1700 2180 {lab=DOUT2}
C {lab_pin.sym} 1700 2180 0 1 {name=l370 sig_type=std_logic lab=DOUT2}
N 1680 2220 1700 2220 {lab=DOUTB2}
C {lab_pin.sym} 1700 2220 0 1 {name=l371 sig_type=std_logic lab=DOUTB2}
N 1580 2270 1580 2290 {lab=VDD}
C {lab_pin.sym} 1580 2290 0 1 {name=l372 sig_type=std_logic lab=VDD}
N 1620 2270 1620 2290 {lab=GND}
C {lab_pin.sym} 1620 2290 0 1 {name=l373 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 2200 1400 0 0 {name=xmux3}
N 2120 1330 2120 1310 {lab=BL12}
C {lab_pin.sym} 2120 1310 0 1 {name=l374 sig_type=std_logic lab=BL12}
N 2160 1330 2160 1310 {lab=BL13}
C {lab_pin.sym} 2160 1310 0 1 {name=l375 sig_type=std_logic lab=BL13}
N 2200 1330 2200 1310 {lab=BL14}
C {lab_pin.sym} 2200 1310 0 1 {name=l376 sig_type=std_logic lab=BL14}
N 2240 1330 2240 1310 {lab=BL15}
C {lab_pin.sym} 2240 1310 0 1 {name=l377 sig_type=std_logic lab=BL15}
N 2140 1330 2140 1310 {lab=BLB12}
C {lab_pin.sym} 2140 1310 0 1 {name=l378 sig_type=std_logic lab=BLB12}
N 2180 1330 2180 1310 {lab=BLB13}
C {lab_pin.sym} 2180 1310 0 1 {name=l379 sig_type=std_logic lab=BLB13}
N 2220 1330 2220 1310 {lab=BLB14}
C {lab_pin.sym} 2220 1310 0 1 {name=l380 sig_type=std_logic lab=BLB14}
N 2260 1330 2260 1310 {lab=BLB15}
C {lab_pin.sym} 2260 1310 0 1 {name=l381 sig_type=std_logic lab=BLB15}
N 2080 1370 2060 1370 {lab=CS0}
C {lab_pin.sym} 2060 1370 0 0 {name=l382 sig_type=std_logic lab=CS0}
N 2080 1390 2060 1390 {lab=CS1}
C {lab_pin.sym} 2060 1390 0 0 {name=l383 sig_type=std_logic lab=CS1}
N 2080 1410 2060 1410 {lab=CS2}
C {lab_pin.sym} 2060 1410 0 0 {name=l384 sig_type=std_logic lab=CS2}
N 2080 1430 2060 1430 {lab=CS3}
C {lab_pin.sym} 2060 1430 0 0 {name=l385 sig_type=std_logic lab=CS3}
N 2320 1370 2340 1370 {lab=DL3}
C {lab_pin.sym} 2340 1370 0 1 {name=l386 sig_type=std_logic lab=DL3}
N 2320 1390 2340 1390 {lab=DLB3}
C {lab_pin.sym} 2340 1390 0 1 {name=l387 sig_type=std_logic lab=DLB3}
N 2120 1470 2120 1490 {lab=VDD}
C {lab_pin.sym} 2120 1490 0 1 {name=l388 sig_type=std_logic lab=VDD}
N 2140 1470 2140 1490 {lab=GND}
C {lab_pin.sym} 2140 1490 0 1 {name=l389 sig_type=std_logic lab=GND}
C {02_precharge.sym} 2200 1700 0 0 {name=xpcd3}
N 2160 1760 2160 1780 {lab=DL3}
C {lab_pin.sym} 2160 1780 0 1 {name=l390 sig_type=std_logic lab=DL3}
N 2240 1760 2240 1780 {lab=DLB3}
C {lab_pin.sym} 2240 1780 0 1 {name=l391 sig_type=std_logic lab=DLB3}
N 2120 1700 2100 1700 {lab=PRE_B}
C {lab_pin.sym} 2100 1700 0 0 {name=l392 sig_type=std_logic lab=PRE_B}
N 2200 1640 2200 1620 {lab=VDD}
C {lab_pin.sym} 2200 1620 0 1 {name=l393 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 2200 1950 0 0 {name=xwd3}
N 2120 1930 2100 1930 {lab=DIN3}
C {lab_pin.sym} 2100 1930 0 0 {name=l394 sig_type=std_logic lab=DIN3}
N 2120 1970 2100 1970 {lab=WE}
C {lab_pin.sym} 2100 1970 0 0 {name=l395 sig_type=std_logic lab=WE}
N 2160 1890 2160 1870 {lab=DL3}
C {lab_pin.sym} 2160 1870 0 1 {name=l396 sig_type=std_logic lab=DL3}
N 2240 1890 2240 1870 {lab=DLB3}
C {lab_pin.sym} 2240 1870 0 1 {name=l397 sig_type=std_logic lab=DLB3}
N 2180 2010 2180 2030 {lab=VDD}
C {lab_pin.sym} 2180 2030 0 1 {name=l398 sig_type=std_logic lab=VDD}
N 2220 2010 2220 2030 {lab=GND}
C {lab_pin.sym} 2220 2030 0 1 {name=l399 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 2200 2200 0 0 {name=xsa3}
N 2160 2130 2160 2110 {lab=DL3}
C {lab_pin.sym} 2160 2110 0 1 {name=l400 sig_type=std_logic lab=DL3}
N 2240 2130 2240 2110 {lab=DLB3}
C {lab_pin.sym} 2240 2110 0 1 {name=l401 sig_type=std_logic lab=DLB3}
N 2120 2200 2100 2200 {lab=SAE}
C {lab_pin.sym} 2100 2200 0 0 {name=l402 sig_type=std_logic lab=SAE}
N 2280 2180 2300 2180 {lab=DOUT3}
C {lab_pin.sym} 2300 2180 0 1 {name=l403 sig_type=std_logic lab=DOUT3}
N 2280 2220 2300 2220 {lab=DOUTB3}
C {lab_pin.sym} 2300 2220 0 1 {name=l404 sig_type=std_logic lab=DOUTB3}
N 2180 2270 2180 2290 {lab=VDD}
C {lab_pin.sym} 2180 2290 0 1 {name=l405 sig_type=std_logic lab=VDD}
N 2220 2270 2220 2290 {lab=GND}
C {lab_pin.sym} 2220 2290 0 1 {name=l406 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 2800 1400 0 0 {name=xmux4}
N 2720 1330 2720 1310 {lab=BL16}
C {lab_pin.sym} 2720 1310 0 1 {name=l407 sig_type=std_logic lab=BL16}
N 2760 1330 2760 1310 {lab=BL17}
C {lab_pin.sym} 2760 1310 0 1 {name=l408 sig_type=std_logic lab=BL17}
N 2800 1330 2800 1310 {lab=BL18}
C {lab_pin.sym} 2800 1310 0 1 {name=l409 sig_type=std_logic lab=BL18}
N 2840 1330 2840 1310 {lab=BL19}
C {lab_pin.sym} 2840 1310 0 1 {name=l410 sig_type=std_logic lab=BL19}
N 2740 1330 2740 1310 {lab=BLB16}
C {lab_pin.sym} 2740 1310 0 1 {name=l411 sig_type=std_logic lab=BLB16}
N 2780 1330 2780 1310 {lab=BLB17}
C {lab_pin.sym} 2780 1310 0 1 {name=l412 sig_type=std_logic lab=BLB17}
N 2820 1330 2820 1310 {lab=BLB18}
C {lab_pin.sym} 2820 1310 0 1 {name=l413 sig_type=std_logic lab=BLB18}
N 2860 1330 2860 1310 {lab=BLB19}
C {lab_pin.sym} 2860 1310 0 1 {name=l414 sig_type=std_logic lab=BLB19}
N 2680 1370 2660 1370 {lab=CS0}
C {lab_pin.sym} 2660 1370 0 0 {name=l415 sig_type=std_logic lab=CS0}
N 2680 1390 2660 1390 {lab=CS1}
C {lab_pin.sym} 2660 1390 0 0 {name=l416 sig_type=std_logic lab=CS1}
N 2680 1410 2660 1410 {lab=CS2}
C {lab_pin.sym} 2660 1410 0 0 {name=l417 sig_type=std_logic lab=CS2}
N 2680 1430 2660 1430 {lab=CS3}
C {lab_pin.sym} 2660 1430 0 0 {name=l418 sig_type=std_logic lab=CS3}
N 2920 1370 2940 1370 {lab=DL4}
C {lab_pin.sym} 2940 1370 0 1 {name=l419 sig_type=std_logic lab=DL4}
N 2920 1390 2940 1390 {lab=DLB4}
C {lab_pin.sym} 2940 1390 0 1 {name=l420 sig_type=std_logic lab=DLB4}
N 2720 1470 2720 1490 {lab=VDD}
C {lab_pin.sym} 2720 1490 0 1 {name=l421 sig_type=std_logic lab=VDD}
N 2740 1470 2740 1490 {lab=GND}
C {lab_pin.sym} 2740 1490 0 1 {name=l422 sig_type=std_logic lab=GND}
C {02_precharge.sym} 2800 1700 0 0 {name=xpcd4}
N 2760 1760 2760 1780 {lab=DL4}
C {lab_pin.sym} 2760 1780 0 1 {name=l423 sig_type=std_logic lab=DL4}
N 2840 1760 2840 1780 {lab=DLB4}
C {lab_pin.sym} 2840 1780 0 1 {name=l424 sig_type=std_logic lab=DLB4}
N 2720 1700 2700 1700 {lab=PRE_B}
C {lab_pin.sym} 2700 1700 0 0 {name=l425 sig_type=std_logic lab=PRE_B}
N 2800 1640 2800 1620 {lab=VDD}
C {lab_pin.sym} 2800 1620 0 1 {name=l426 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 2800 1950 0 0 {name=xwd4}
N 2720 1930 2700 1930 {lab=DIN4}
C {lab_pin.sym} 2700 1930 0 0 {name=l427 sig_type=std_logic lab=DIN4}
N 2720 1970 2700 1970 {lab=WE}
C {lab_pin.sym} 2700 1970 0 0 {name=l428 sig_type=std_logic lab=WE}
N 2760 1890 2760 1870 {lab=DL4}
C {lab_pin.sym} 2760 1870 0 1 {name=l429 sig_type=std_logic lab=DL4}
N 2840 1890 2840 1870 {lab=DLB4}
C {lab_pin.sym} 2840 1870 0 1 {name=l430 sig_type=std_logic lab=DLB4}
N 2780 2010 2780 2030 {lab=VDD}
C {lab_pin.sym} 2780 2030 0 1 {name=l431 sig_type=std_logic lab=VDD}
N 2820 2010 2820 2030 {lab=GND}
C {lab_pin.sym} 2820 2030 0 1 {name=l432 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 2800 2200 0 0 {name=xsa4}
N 2760 2130 2760 2110 {lab=DL4}
C {lab_pin.sym} 2760 2110 0 1 {name=l433 sig_type=std_logic lab=DL4}
N 2840 2130 2840 2110 {lab=DLB4}
C {lab_pin.sym} 2840 2110 0 1 {name=l434 sig_type=std_logic lab=DLB4}
N 2720 2200 2700 2200 {lab=SAE}
C {lab_pin.sym} 2700 2200 0 0 {name=l435 sig_type=std_logic lab=SAE}
N 2880 2180 2900 2180 {lab=DOUT4}
C {lab_pin.sym} 2900 2180 0 1 {name=l436 sig_type=std_logic lab=DOUT4}
N 2880 2220 2900 2220 {lab=DOUTB4}
C {lab_pin.sym} 2900 2220 0 1 {name=l437 sig_type=std_logic lab=DOUTB4}
N 2780 2270 2780 2290 {lab=VDD}
C {lab_pin.sym} 2780 2290 0 1 {name=l438 sig_type=std_logic lab=VDD}
N 2820 2270 2820 2290 {lab=GND}
C {lab_pin.sym} 2820 2290 0 1 {name=l439 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 3400 1400 0 0 {name=xmux5}
N 3320 1330 3320 1310 {lab=BL20}
C {lab_pin.sym} 3320 1310 0 1 {name=l440 sig_type=std_logic lab=BL20}
N 3360 1330 3360 1310 {lab=BL21}
C {lab_pin.sym} 3360 1310 0 1 {name=l441 sig_type=std_logic lab=BL21}
N 3400 1330 3400 1310 {lab=BL22}
C {lab_pin.sym} 3400 1310 0 1 {name=l442 sig_type=std_logic lab=BL22}
N 3440 1330 3440 1310 {lab=BL23}
C {lab_pin.sym} 3440 1310 0 1 {name=l443 sig_type=std_logic lab=BL23}
N 3340 1330 3340 1310 {lab=BLB20}
C {lab_pin.sym} 3340 1310 0 1 {name=l444 sig_type=std_logic lab=BLB20}
N 3380 1330 3380 1310 {lab=BLB21}
C {lab_pin.sym} 3380 1310 0 1 {name=l445 sig_type=std_logic lab=BLB21}
N 3420 1330 3420 1310 {lab=BLB22}
C {lab_pin.sym} 3420 1310 0 1 {name=l446 sig_type=std_logic lab=BLB22}
N 3460 1330 3460 1310 {lab=BLB23}
C {lab_pin.sym} 3460 1310 0 1 {name=l447 sig_type=std_logic lab=BLB23}
N 3280 1370 3260 1370 {lab=CS0}
C {lab_pin.sym} 3260 1370 0 0 {name=l448 sig_type=std_logic lab=CS0}
N 3280 1390 3260 1390 {lab=CS1}
C {lab_pin.sym} 3260 1390 0 0 {name=l449 sig_type=std_logic lab=CS1}
N 3280 1410 3260 1410 {lab=CS2}
C {lab_pin.sym} 3260 1410 0 0 {name=l450 sig_type=std_logic lab=CS2}
N 3280 1430 3260 1430 {lab=CS3}
C {lab_pin.sym} 3260 1430 0 0 {name=l451 sig_type=std_logic lab=CS3}
N 3520 1370 3540 1370 {lab=DL5}
C {lab_pin.sym} 3540 1370 0 1 {name=l452 sig_type=std_logic lab=DL5}
N 3520 1390 3540 1390 {lab=DLB5}
C {lab_pin.sym} 3540 1390 0 1 {name=l453 sig_type=std_logic lab=DLB5}
N 3320 1470 3320 1490 {lab=VDD}
C {lab_pin.sym} 3320 1490 0 1 {name=l454 sig_type=std_logic lab=VDD}
N 3340 1470 3340 1490 {lab=GND}
C {lab_pin.sym} 3340 1490 0 1 {name=l455 sig_type=std_logic lab=GND}
C {02_precharge.sym} 3400 1700 0 0 {name=xpcd5}
N 3360 1760 3360 1780 {lab=DL5}
C {lab_pin.sym} 3360 1780 0 1 {name=l456 sig_type=std_logic lab=DL5}
N 3440 1760 3440 1780 {lab=DLB5}
C {lab_pin.sym} 3440 1780 0 1 {name=l457 sig_type=std_logic lab=DLB5}
N 3320 1700 3300 1700 {lab=PRE_B}
C {lab_pin.sym} 3300 1700 0 0 {name=l458 sig_type=std_logic lab=PRE_B}
N 3400 1640 3400 1620 {lab=VDD}
C {lab_pin.sym} 3400 1620 0 1 {name=l459 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 3400 1950 0 0 {name=xwd5}
N 3320 1930 3300 1930 {lab=DIN5}
C {lab_pin.sym} 3300 1930 0 0 {name=l460 sig_type=std_logic lab=DIN5}
N 3320 1970 3300 1970 {lab=WE}
C {lab_pin.sym} 3300 1970 0 0 {name=l461 sig_type=std_logic lab=WE}
N 3360 1890 3360 1870 {lab=DL5}
C {lab_pin.sym} 3360 1870 0 1 {name=l462 sig_type=std_logic lab=DL5}
N 3440 1890 3440 1870 {lab=DLB5}
C {lab_pin.sym} 3440 1870 0 1 {name=l463 sig_type=std_logic lab=DLB5}
N 3380 2010 3380 2030 {lab=VDD}
C {lab_pin.sym} 3380 2030 0 1 {name=l464 sig_type=std_logic lab=VDD}
N 3420 2010 3420 2030 {lab=GND}
C {lab_pin.sym} 3420 2030 0 1 {name=l465 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 3400 2200 0 0 {name=xsa5}
N 3360 2130 3360 2110 {lab=DL5}
C {lab_pin.sym} 3360 2110 0 1 {name=l466 sig_type=std_logic lab=DL5}
N 3440 2130 3440 2110 {lab=DLB5}
C {lab_pin.sym} 3440 2110 0 1 {name=l467 sig_type=std_logic lab=DLB5}
N 3320 2200 3300 2200 {lab=SAE}
C {lab_pin.sym} 3300 2200 0 0 {name=l468 sig_type=std_logic lab=SAE}
N 3480 2180 3500 2180 {lab=DOUT5}
C {lab_pin.sym} 3500 2180 0 1 {name=l469 sig_type=std_logic lab=DOUT5}
N 3480 2220 3500 2220 {lab=DOUTB5}
C {lab_pin.sym} 3500 2220 0 1 {name=l470 sig_type=std_logic lab=DOUTB5}
N 3380 2270 3380 2290 {lab=VDD}
C {lab_pin.sym} 3380 2290 0 1 {name=l471 sig_type=std_logic lab=VDD}
N 3420 2270 3420 2290 {lab=GND}
C {lab_pin.sym} 3420 2290 0 1 {name=l472 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 4000 1400 0 0 {name=xmux6}
N 3920 1330 3920 1310 {lab=BL24}
C {lab_pin.sym} 3920 1310 0 1 {name=l473 sig_type=std_logic lab=BL24}
N 3960 1330 3960 1310 {lab=BL25}
C {lab_pin.sym} 3960 1310 0 1 {name=l474 sig_type=std_logic lab=BL25}
N 4000 1330 4000 1310 {lab=BL26}
C {lab_pin.sym} 4000 1310 0 1 {name=l475 sig_type=std_logic lab=BL26}
N 4040 1330 4040 1310 {lab=BL27}
C {lab_pin.sym} 4040 1310 0 1 {name=l476 sig_type=std_logic lab=BL27}
N 3940 1330 3940 1310 {lab=BLB24}
C {lab_pin.sym} 3940 1310 0 1 {name=l477 sig_type=std_logic lab=BLB24}
N 3980 1330 3980 1310 {lab=BLB25}
C {lab_pin.sym} 3980 1310 0 1 {name=l478 sig_type=std_logic lab=BLB25}
N 4020 1330 4020 1310 {lab=BLB26}
C {lab_pin.sym} 4020 1310 0 1 {name=l479 sig_type=std_logic lab=BLB26}
N 4060 1330 4060 1310 {lab=BLB27}
C {lab_pin.sym} 4060 1310 0 1 {name=l480 sig_type=std_logic lab=BLB27}
N 3880 1370 3860 1370 {lab=CS0}
C {lab_pin.sym} 3860 1370 0 0 {name=l481 sig_type=std_logic lab=CS0}
N 3880 1390 3860 1390 {lab=CS1}
C {lab_pin.sym} 3860 1390 0 0 {name=l482 sig_type=std_logic lab=CS1}
N 3880 1410 3860 1410 {lab=CS2}
C {lab_pin.sym} 3860 1410 0 0 {name=l483 sig_type=std_logic lab=CS2}
N 3880 1430 3860 1430 {lab=CS3}
C {lab_pin.sym} 3860 1430 0 0 {name=l484 sig_type=std_logic lab=CS3}
N 4120 1370 4140 1370 {lab=DL6}
C {lab_pin.sym} 4140 1370 0 1 {name=l485 sig_type=std_logic lab=DL6}
N 4120 1390 4140 1390 {lab=DLB6}
C {lab_pin.sym} 4140 1390 0 1 {name=l486 sig_type=std_logic lab=DLB6}
N 3920 1470 3920 1490 {lab=VDD}
C {lab_pin.sym} 3920 1490 0 1 {name=l487 sig_type=std_logic lab=VDD}
N 3940 1470 3940 1490 {lab=GND}
C {lab_pin.sym} 3940 1490 0 1 {name=l488 sig_type=std_logic lab=GND}
C {02_precharge.sym} 4000 1700 0 0 {name=xpcd6}
N 3960 1760 3960 1780 {lab=DL6}
C {lab_pin.sym} 3960 1780 0 1 {name=l489 sig_type=std_logic lab=DL6}
N 4040 1760 4040 1780 {lab=DLB6}
C {lab_pin.sym} 4040 1780 0 1 {name=l490 sig_type=std_logic lab=DLB6}
N 3920 1700 3900 1700 {lab=PRE_B}
C {lab_pin.sym} 3900 1700 0 0 {name=l491 sig_type=std_logic lab=PRE_B}
N 4000 1640 4000 1620 {lab=VDD}
C {lab_pin.sym} 4000 1620 0 1 {name=l492 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 4000 1950 0 0 {name=xwd6}
N 3920 1930 3900 1930 {lab=DIN6}
C {lab_pin.sym} 3900 1930 0 0 {name=l493 sig_type=std_logic lab=DIN6}
N 3920 1970 3900 1970 {lab=WE}
C {lab_pin.sym} 3900 1970 0 0 {name=l494 sig_type=std_logic lab=WE}
N 3960 1890 3960 1870 {lab=DL6}
C {lab_pin.sym} 3960 1870 0 1 {name=l495 sig_type=std_logic lab=DL6}
N 4040 1890 4040 1870 {lab=DLB6}
C {lab_pin.sym} 4040 1870 0 1 {name=l496 sig_type=std_logic lab=DLB6}
N 3980 2010 3980 2030 {lab=VDD}
C {lab_pin.sym} 3980 2030 0 1 {name=l497 sig_type=std_logic lab=VDD}
N 4020 2010 4020 2030 {lab=GND}
C {lab_pin.sym} 4020 2030 0 1 {name=l498 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 4000 2200 0 0 {name=xsa6}
N 3960 2130 3960 2110 {lab=DL6}
C {lab_pin.sym} 3960 2110 0 1 {name=l499 sig_type=std_logic lab=DL6}
N 4040 2130 4040 2110 {lab=DLB6}
C {lab_pin.sym} 4040 2110 0 1 {name=l500 sig_type=std_logic lab=DLB6}
N 3920 2200 3900 2200 {lab=SAE}
C {lab_pin.sym} 3900 2200 0 0 {name=l501 sig_type=std_logic lab=SAE}
N 4080 2180 4100 2180 {lab=DOUT6}
C {lab_pin.sym} 4100 2180 0 1 {name=l502 sig_type=std_logic lab=DOUT6}
N 4080 2220 4100 2220 {lab=DOUTB6}
C {lab_pin.sym} 4100 2220 0 1 {name=l503 sig_type=std_logic lab=DOUTB6}
N 3980 2270 3980 2290 {lab=VDD}
C {lab_pin.sym} 3980 2290 0 1 {name=l504 sig_type=std_logic lab=VDD}
N 4020 2270 4020 2290 {lab=GND}
C {lab_pin.sym} 4020 2290 0 1 {name=l505 sig_type=std_logic lab=GND}
C {07_mux4to1.sym} 4600 1400 0 0 {name=xmux7}
N 4520 1330 4520 1310 {lab=BL28}
C {lab_pin.sym} 4520 1310 0 1 {name=l506 sig_type=std_logic lab=BL28}
N 4560 1330 4560 1310 {lab=BL29}
C {lab_pin.sym} 4560 1310 0 1 {name=l507 sig_type=std_logic lab=BL29}
N 4600 1330 4600 1310 {lab=BL30}
C {lab_pin.sym} 4600 1310 0 1 {name=l508 sig_type=std_logic lab=BL30}
N 4640 1330 4640 1310 {lab=BL31}
C {lab_pin.sym} 4640 1310 0 1 {name=l509 sig_type=std_logic lab=BL31}
N 4540 1330 4540 1310 {lab=BLB28}
C {lab_pin.sym} 4540 1310 0 1 {name=l510 sig_type=std_logic lab=BLB28}
N 4580 1330 4580 1310 {lab=BLB29}
C {lab_pin.sym} 4580 1310 0 1 {name=l511 sig_type=std_logic lab=BLB29}
N 4620 1330 4620 1310 {lab=BLB30}
C {lab_pin.sym} 4620 1310 0 1 {name=l512 sig_type=std_logic lab=BLB30}
N 4660 1330 4660 1310 {lab=BLB31}
C {lab_pin.sym} 4660 1310 0 1 {name=l513 sig_type=std_logic lab=BLB31}
N 4480 1370 4460 1370 {lab=CS0}
C {lab_pin.sym} 4460 1370 0 0 {name=l514 sig_type=std_logic lab=CS0}
N 4480 1390 4460 1390 {lab=CS1}
C {lab_pin.sym} 4460 1390 0 0 {name=l515 sig_type=std_logic lab=CS1}
N 4480 1410 4460 1410 {lab=CS2}
C {lab_pin.sym} 4460 1410 0 0 {name=l516 sig_type=std_logic lab=CS2}
N 4480 1430 4460 1430 {lab=CS3}
C {lab_pin.sym} 4460 1430 0 0 {name=l517 sig_type=std_logic lab=CS3}
N 4720 1370 4740 1370 {lab=DL7}
C {lab_pin.sym} 4740 1370 0 1 {name=l518 sig_type=std_logic lab=DL7}
N 4720 1390 4740 1390 {lab=DLB7}
C {lab_pin.sym} 4740 1390 0 1 {name=l519 sig_type=std_logic lab=DLB7}
N 4520 1470 4520 1490 {lab=VDD}
C {lab_pin.sym} 4520 1490 0 1 {name=l520 sig_type=std_logic lab=VDD}
N 4540 1470 4540 1490 {lab=GND}
C {lab_pin.sym} 4540 1490 0 1 {name=l521 sig_type=std_logic lab=GND}
C {02_precharge.sym} 4600 1700 0 0 {name=xpcd7}
N 4560 1760 4560 1780 {lab=DL7}
C {lab_pin.sym} 4560 1780 0 1 {name=l522 sig_type=std_logic lab=DL7}
N 4640 1760 4640 1780 {lab=DLB7}
C {lab_pin.sym} 4640 1780 0 1 {name=l523 sig_type=std_logic lab=DLB7}
N 4520 1700 4500 1700 {lab=PRE_B}
C {lab_pin.sym} 4500 1700 0 0 {name=l524 sig_type=std_logic lab=PRE_B}
N 4600 1640 4600 1620 {lab=VDD}
C {lab_pin.sym} 4600 1620 0 1 {name=l525 sig_type=std_logic lab=VDD}
C {03_write_driver.sym} 4600 1950 0 0 {name=xwd7}
N 4520 1930 4500 1930 {lab=DIN7}
C {lab_pin.sym} 4500 1930 0 0 {name=l526 sig_type=std_logic lab=DIN7}
N 4520 1970 4500 1970 {lab=WE}
C {lab_pin.sym} 4500 1970 0 0 {name=l527 sig_type=std_logic lab=WE}
N 4560 1890 4560 1870 {lab=DL7}
C {lab_pin.sym} 4560 1870 0 1 {name=l528 sig_type=std_logic lab=DL7}
N 4640 1890 4640 1870 {lab=DLB7}
C {lab_pin.sym} 4640 1870 0 1 {name=l529 sig_type=std_logic lab=DLB7}
N 4580 2010 4580 2030 {lab=VDD}
C {lab_pin.sym} 4580 2030 0 1 {name=l530 sig_type=std_logic lab=VDD}
N 4620 2010 4620 2030 {lab=GND}
C {lab_pin.sym} 4620 2030 0 1 {name=l531 sig_type=std_logic lab=GND}
C {04_sense_amp.sym} 4600 2200 0 0 {name=xsa7}
N 4560 2130 4560 2110 {lab=DL7}
C {lab_pin.sym} 4560 2110 0 1 {name=l532 sig_type=std_logic lab=DL7}
N 4640 2130 4640 2110 {lab=DLB7}
C {lab_pin.sym} 4640 2110 0 1 {name=l533 sig_type=std_logic lab=DLB7}
N 4520 2200 4500 2200 {lab=SAE}
C {lab_pin.sym} 4500 2200 0 0 {name=l534 sig_type=std_logic lab=SAE}
N 4680 2180 4700 2180 {lab=DOUT7}
C {lab_pin.sym} 4700 2180 0 1 {name=l535 sig_type=std_logic lab=DOUT7}
N 4680 2220 4700 2220 {lab=DOUTB7}
C {lab_pin.sym} 4700 2220 0 1 {name=l536 sig_type=std_logic lab=DOUTB7}
N 4580 2270 4580 2290 {lab=VDD}
C {lab_pin.sym} 4580 2290 0 1 {name=l537 sig_type=std_logic lab=VDD}
N 4620 2270 4620 2290 {lab=GND}
C {lab_pin.sym} 4620 2290 0 1 {name=l538 sig_type=std_logic lab=GND}
C {iopin.sym} -300 -520 0 0 {name=p1 lab=A0}
C {iopin.sym} -300 -490 0 0 {name=p2 lab=A1}
C {iopin.sym} -300 -460 0 0 {name=p3 lab=A2}
C {iopin.sym} -300 -430 0 0 {name=p4 lab=A3}
C {iopin.sym} -300 -400 0 0 {name=p5 lab=A4}
C {iopin.sym} -300 -370 0 0 {name=p6 lab=A5}
C {iopin.sym} -300 -340 0 0 {name=p7 lab=A6}
C {iopin.sym} -300 -310 0 0 {name=p8 lab=EN}
C {iopin.sym} -300 -280 0 0 {name=p9 lab=PRE_B}
C {iopin.sym} -300 -250 0 0 {name=p10 lab=WE}
C {iopin.sym} -300 -220 0 0 {name=p11 lab=SAE}
C {iopin.sym} -300 -190 0 0 {name=p12 lab=DIN0}
C {iopin.sym} -300 -160 0 0 {name=p13 lab=DIN1}
C {iopin.sym} -300 -130 0 0 {name=p14 lab=DIN2}
C {iopin.sym} -300 -100 0 0 {name=p15 lab=DIN3}
C {iopin.sym} -300 -70 0 0 {name=p16 lab=DIN4}
C {iopin.sym} -300 -40 0 0 {name=p17 lab=DIN5}
C {iopin.sym} -300 -10 0 0 {name=p18 lab=DIN6}
C {iopin.sym} -300 20 0 0 {name=p19 lab=DIN7}
C {iopin.sym} -300 50 0 0 {name=p20 lab=DOUT0}
C {iopin.sym} -300 80 0 0 {name=p21 lab=DOUT1}
C {iopin.sym} -300 110 0 0 {name=p22 lab=DOUT2}
C {iopin.sym} -300 140 0 0 {name=p23 lab=DOUT3}
C {iopin.sym} -300 170 0 0 {name=p24 lab=DOUT4}
C {iopin.sym} -300 200 0 0 {name=p25 lab=DOUT5}
C {iopin.sym} -300 230 0 0 {name=p26 lab=DOUT6}
C {iopin.sym} -300 260 0 0 {name=p27 lab=DOUT7}
C {iopin.sym} -300 290 0 0 {name=p28 lab=VDD}
C {iopin.sym} -300 320 0 0 {name=p29 lab=GND}
