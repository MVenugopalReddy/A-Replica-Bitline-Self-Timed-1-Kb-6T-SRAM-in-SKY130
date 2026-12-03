#!/bin/bash
# Compact 6T cell (metal-2 bit lines) -> arrays -> DRC/LVS -> RC extraction of the 32x32 array.
# Usage: cd ~/VLSI/SRAM_1KB/layout_c && ./lay_compact.sh
set -e
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
RC=$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc
SETUP=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
NG=$(command -v netgen-lvs || command -v netgen)
cd ~/VLSI/SRAM_1KB/layout_c
echo "=== Compact cell sram6t_c ==="
python3 thin.py
rm -f sram6t_c.mag sram6t_c.ext sram6t_c.spice
magic -dnull -noconsole -rcfile "$RC" build_c.tcl 2>&1 | grep -E "DRC_COUNT|^\{" || true
CELL_SCH=../simulation/01_6t_sram_cell_sub.spice
[ -f $CELL_SCH ] || (cd ~/VLSI/SRAM_1KB/xschem && ./mknet.sh 01_6t_sram_cell > /dev/null)
for N in 2 4 32; do
  echo "=== Array ${N}x${N} (mirrored rows + tap rows) ==="
  python3 gen_array_c.py $N $N
  rm -f sram_c_${N}x${N}.mag
  magic -dnull -noconsole -rcfile "$RC" build_sram_c_${N}x${N}.tcl 2>&1 | grep -E "DRC_COUNT" || true
  cat $CELL_SCH sram_c_${N}x${N}_sch.spice > tmp_sch.spice
  $NG -batch lvs "sram_c_${N}x${N}.spice sram_c_${N}x${N}" "tmp_sch.spice sram_c_${N}x${N}_sch" "$SETUP" lvs_c_${N}x${N}.txt 2>&1 | grep "Result" | tail -1 || true
done
echo "=== RC extraction of the 32x32 array (a few minutes) ==="
magic -dnull -noconsole -rcfile "$RC" pex_c.tcl > pex_c.log 2>&1 || true
echo "resistors: $(grep -c '^R' sram_c_32x32_rcx.spice)  capacitors: $(grep -c '^C' sram_c_32x32_rcx.spice)"
python3 netstat.py sram_c_32x32_rcx.spice BL0 BLB0 WL0
python3 reduce_rc.py sram_c_32x32_rcx.spice sram_c_32x32_rcx_red.spice 50 1e-18
