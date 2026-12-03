#!/bin/bash
# Post-layout simulation of the 1Kb SRAM:
#   1) extract the 32x32 array layout WITH parasitic capacitance (Magic)
#   2) put the extracted array into the full SRAM netlist
#   3) rerun the SAE timing sweep and compare with the pre-layout result
# Usage:  cd ~/VLSI/SRAM_1KB/simulation && ./run_pex.sh        (takes 20-40 minutes)
set -e
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
RC=$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc
echo "=== 1. Parasitic extraction of the 32x32 array ==="
cd ~/VLSI/SRAM_1KB/layout
magic -dnull -noconsole -rcfile "$RC" pex32.tcl > pex_extract.log 2>&1
echo "devices: $(grep -c '^X' sram_array_32x32_pex.spice)   parasitic capacitors: $(grep -c '^C' sram_array_32x32_pex.spice)"
echo "=== 2. Full SRAM netlist with the extracted array ==="
cd ~/VLSI/SRAM_1KB/simulation
python3 make_pex_top.py
python3 make_sae_tb.py pex
echo "=== 3. Post-layout SAE sweep (ngspice, please wait) ==="
ngspice -b tb_sae_sweep_pex.spice > sae_run_pex.log 2>&1
echo "=== POST-LAYOUT ==="; python3 sae_check.py pex
echo; echo "=== PRE-LAYOUT (for comparison) ==="; python3 sae_check.py
