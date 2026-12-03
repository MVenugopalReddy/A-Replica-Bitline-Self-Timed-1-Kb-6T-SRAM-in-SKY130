load sram_array_4x4 -force
snap internal
getcell sram6t_t child 0.2um -1.0um parent 0.00um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 7.84um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 11.76um 0.00um
getcell sram6t_t child 0.2um -1.0um parent 0.00um 5.40um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 5.40um
getcell sram6t_t child 0.2um -1.0um parent 7.84um 5.40um
getcell sram6t_t child 0.2um -1.0um parent 11.76um 5.40um
getcell sram6t_t child 0.2um -1.0um parent 0.00um 10.80um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 10.80um
getcell sram6t_t child 0.2um -1.0um parent 7.84um 10.80um
getcell sram6t_t child 0.2um -1.0um parent 11.76um 10.80um
getcell sram6t_t child 0.2um -1.0um parent 0.00um 16.20um
getcell sram6t_t child 0.2um -1.0um parent 3.92um 16.20um
getcell sram6t_t child 0.2um -1.0um parent 7.84um 16.20um
getcell sram6t_t child 0.2um -1.0um parent 11.76um 16.20um
box 0.100um 21.400um 0.270um 21.600um
paint locali
label BL0 c locali
port make 1
box 3.650um 21.400um 3.820um 21.600um
paint locali
label BLB0 c locali
port make 2
box 4.020um 21.400um 4.190um 21.600um
paint locali
label BL1 c locali
port make 3
box 7.570um 21.400um 7.740um 21.600um
paint locali
label BLB1 c locali
port make 4
box 7.940um 21.400um 8.110um 21.600um
paint locali
label BL2 c locali
port make 5
box 11.490um 21.400um 11.660um 21.600um
paint locali
label BLB2 c locali
port make 6
box 11.860um 21.400um 12.030um 21.600um
paint locali
label BL3 c locali
port make 7
box 15.410um 21.400um 15.580um 21.600um
paint locali
label BLB3 c locali
port make 8
box 0.000um 0.120um 0.150um 0.270um
paint poly
label WL0 c poly
port make 9
box 0.000um 5.520um 0.150um 5.670um
paint poly
label WL1 c poly
port make 10
box 0.000um 10.920um 0.150um 11.070um
paint poly
label WL2 c poly
port make 11
box 0.000um 16.320um 0.150um 16.470um
paint poly
label WL3 c poly
port make 12
box -1.10um 0um -0.80um 21.600um
paint metal2
box -0.60um 0um -0.30um 21.600um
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
box -1.10um 15.590um 0.20um 15.920um
paint metal1
box -1.08um 15.625um -0.82um 15.885um
paint via1
box -0.60um 12.250um 0.20um 12.580um
paint metal1
box -0.58um 12.285um -0.32um 12.545um
paint via1
box -1.10um 20.990um 0.20um 21.320um
paint metal1
box -1.08um 21.025um -0.82um 21.285um
paint via1
box -0.60um 17.650um 0.20um 17.980um
paint metal1
box -0.58um 17.685um -0.32um 17.945um
paint via1
box -1.10um 0.10um -0.80um 0.40um
label VDD c metal2
port make 13
box -0.60um 0.10um -0.30um 0.40um
label GND c metal2
port make 14
select top cell
expand
drc check
drc catchup
puts "DRC_COUNT [drc list count total]"
puts [drc listall why]
save sram_array_4x4
extract all
ext2spice lvs
ext2spice
quit -noprompt
