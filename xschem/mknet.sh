#!/bin/bash
# Make a simulation-ready .subckt netlist from an Xschem schematic.
# Usage (from ~/VLSI/SRAM_1KB/xschem):   ./mknet.sh 05_decoder5x32
# Output: ../simulation/<name>_sub.spice
set -e
NAME=$1
SIM=~/VLSI/SRAM_1KB/simulation
xschem -q -n -s -x "$NAME.sch" >/dev/null 2>&1
sed -e 's/^\*\*\.subckt/.subckt/' -e 's/^\*+/+/' -e 's/^\*\*\.ends/.ends/' -e '/^\.end$/d' \
    "$SIM/$NAME.spice" > "$SIM/${NAME}_sub.spice"
echo "Created $SIM/${NAME}_sub.spice"
grep -c '^XM' "$SIM/${NAME}_sub.spice" | xargs echo "Transistor lines (one per gate type):"
