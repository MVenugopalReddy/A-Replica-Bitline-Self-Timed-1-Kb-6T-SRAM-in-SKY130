#!/bin/bash
# Phase 1b: stronger word-line driver (wldrv 3.0/1.5 um -> 6.0/3.0 um) for the compact array,
# then post-layout SAE sweep (compact array, R+C).
# Usage: cd ~/VLSI/SRAM_1KB/simulation && ./run_wl_fix.sh
# Optional: SAE_DELAYS=300,260,230,190,170 ./run_wl_fix.sh   (fewer delays = faster run)
set -e
SIM=~/VLSI/SRAM_1KB/simulation
XS=~/VLSI/SRAM_1KB/xschem
WP=${WP:-6.0}; WN=${WN:-3.0}
echo "=== 1. Word-line driver in the schematic: W = $WP (PMOS) / $WN (NMOS) ==="
cd $XS
[ -f wldrv_orig.sch ] || cp wldrv.sch wldrv_orig.sch          # keep the original (3.0 / 1.5)
awk -v wp="$WP" -v wn="$WN" 'BEGIN{n=0} /^W=/{n++; if(n==1){print "W=" wp; next} if(n==2){print "W=" wn; next}} {print}' wldrv_orig.sch > wldrv.sch
grep -n "^W=" wldrv.sch
echo "=== 2. Netlist of the full SRAM with the new driver ==="
cd $SIM
[ -f 09_sram_1kb_top_sub_base.spice ] || cp 09_sram_1kb_top_sub.spice 09_sram_1kb_top_sub_base.spice
(cd $XS && ./mknet.sh 09_sram_1kb_top > /dev/null)
mv 09_sram_1kb_top_sub.spice 09_sram_1kb_top_wl_sub.spice
cp 09_sram_1kb_top_sub_base.spice 09_sram_1kb_top_sub.spice     # keep the baseline netlist unchanged
awk '/^.subckt wldrv/,/^.ends/' 09_sram_1kb_top_wl_sub.spice | grep "^XM" | awk '{print "   ", $1, $8}'
python3 make_pex_top_c.py 09_sram_1kb_top_wl_sub.spice 09_sram_1kb_top_pexcw.spice
export SAE_DELAYS=${SAE_DELAYS:-300,260,230,190}
python3 make_sae_tb.py pexcw
echo "=== 3. Post-layout SAE sweep (please wait, 1-3 hours) ==="
ngspice -b tb_sae_sweep_pexcw.spice > sae_run_pexcw.log 2>&1 || true
echo "=== COMPACT ARRAY + STRONGER WL DRIVER (R+C) ==="; python3 sae_check.py pexcw
echo; echo "=== COMPACT ARRAY, ORIGINAL WL DRIVER (R+C) ==="; python3 sae_check.py pexc
