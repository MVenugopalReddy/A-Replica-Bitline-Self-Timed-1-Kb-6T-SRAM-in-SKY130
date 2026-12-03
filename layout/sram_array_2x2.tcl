load sram_array_2x2 -force
snap internal
getcell sram6t_t child 0.2um -1.0um parent 0.00um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 0.00um 5.40um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 5.40um
box 0.100um 10.600um 0.270um 10.800um
paint locali
label BL0 c locali
port make 1
box 3.650um 10.600um 3.820um 10.800um
paint locali
label BLB0 c locali
port make 2
box 4.020um 10.600um 4.190um 10.800um
paint locali
label BL1 c locali
port make 3
box 7.570um 10.600um 7.740um 10.800um
paint locali
label BLB1 c locali
port make 4
box 0.000um 0.120um 0.150um 0.270um
paint poly
label WL0 c poly
port make 5
box 0.000um 5.520um 0.150um 5.670um
paint poly
label WL1 c poly
port make 6
box -1.10um 0um -0.80um 10.800um
paint metal2
box -0.60um 0um -0.30um 10.800um
paint metal2
box -1.10um 4.790um 0.20um 5.120um
paint metal1
box -1.08um 4.825um -0.82um 5.085um
paint via1
box -0.60um 1.450um 0.20um 1.780um
paint metal1
box -0.58um 1.485um -0.32um 1.745um
paint via1
box -1.10um 10.190um 0.20um 10.520um
paint metal1
box -1.08um 10.225um -0.82um 10.485um
paint via1
box -0.60um 6.850um 0.20um 7.180um
paint metal1
box -0.58um 6.885um -0.32um 7.145um
paint via1
box -1.10um 0.10um -0.80um 0.40um
label VDD c metal2
port make 7
box -0.60um 0.10um -0.30um 0.40um
label GND c metal2
port make 8
select top cell
expand
drc check
drc catchup
puts "DRC_COUNT [drc list count total]"
puts [drc listall why]
save sram_array_2x2
extract all
ext2spice lvs
ext2spice
quit -noprompt
