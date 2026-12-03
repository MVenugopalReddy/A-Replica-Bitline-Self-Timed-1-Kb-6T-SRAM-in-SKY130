#!/bin/bash
# Build the 6T cell layout in Magic, run DRC, extract, and run LVS against the Xschem schematic.
# Usage:  cd ~/VLSI/SRAM_1KB/layout && ./lay_6t.sh
set -e
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
RC=$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc
SETUP=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
cd ~/VLSI/SRAM_1KB/layout
echo "=== 1. Magic: draw layout, DRC, extract ==="
rm -f sram6t.mag sram6t.ext sram6t.spice
magic -dnull -noconsole -rcfile "$RC" sram6t_layout.tcl 2>&1 | grep -E "DRC_COUNT|^\{" || true
echo "--- extracted layout netlist (sram6t.spice) ---"
grep -E "^X" sram6t.spice | awk '{print $1,$2,$3,$4,$5,$6,$(NF-1),$NF}'
echo "=== 2. Schematic netlist from Xschem ==="
(cd ~/VLSI/SRAM_1KB/xschem && ./mknet.sh 01_6t_sram_cell)
echo "=== 3. LVS (layout vs schematic) ==="
NG=$(command -v netgen-lvs || command -v netgen)
$NG -batch lvs "sram6t.spice sram6t" "../simulation/01_6t_sram_cell_sub.spice 01_6t_sram_cell" "$SETUP" lvs_report.txt > netgen.log 2>&1
grep -E "Circuits match|Netlists do not match|Result:" netgen.log | tail -3
echo "Full LVS report: ~/VLSI/SRAM_1KB/layout/lvs_report.txt"
