#!/bin/bash
# Tileable 6T cell + arrays: DRC, extraction and LVS.
# Usage:  cd ~/VLSI/SRAM_1KB/layout && ./lay_array.sh          (does 2x2, 4x4 and 32x32)
#         ./lay_array.sh 8                                      (only an 8x8 array)
set -e
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
RC=$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc
SETUP=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
NG=$(command -v netgen-lvs || command -v netgen)
cd ~/VLSI/SRAM_1KB/layout
echo "=== Tileable cell sram6t_t ==="
rm -f sram6t_t.mag sram6t_t.ext sram6t_t.spice
magic -dnull -noconsole -rcfile "$RC" sram6t_tile.tcl 2>&1 | grep -E "DRC_COUNT|^\{" || true
(cd ~/VLSI/SRAM_1KB/xschem && ./mknet.sh 01_6t_sram_cell > /dev/null)
CELL_SCH=../simulation/01_6t_sram_cell_sub.spice
$NG -batch lvs "sram6t_t.spice sram6t_t" "$CELL_SCH 01_6t_sram_cell" "$SETUP" lvs_cell_t.txt 2>&1 | grep "Result" | tail -1
for N in ${1:-2 4 32}; do
  echo "=== Array ${N}x${N} ==="
  python3 gen_array.py $N $N
  rm -f sram_array_${N}x${N}.mag
  magic -dnull -noconsole -rcfile "$RC" sram_array_${N}x${N}.tcl 2>&1 | grep -E "DRC_COUNT" || true
  cat $CELL_SCH sram_array_${N}x${N}_sch.spice > tmp_sch.spice
  $NG -batch lvs "sram_array_${N}x${N}.spice sram_array_${N}x${N}" "tmp_sch.spice sram_array_${N}x${N}_sch" "$SETUP" lvs_array_${N}x${N}.txt 2>&1 | grep "Result" | tail -1
done
