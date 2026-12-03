#!/bin/bash
# Phase 3: full chip (compact array, R+C extracted, 6.0/3.0 WL driver) with REPLICA-generated SAE,
# compared with the FIXED SAE delay (260 ps) across process corners.
# Needs 09_sram_1kb_top_pexcw.spice (made by run_wl_fix.sh).
# Usage: cd ~/VLSI/SRAM_1KB/simulation && ./run_phase3.sh            (all 6 runs, ~3-5 hours)
#        RUNS="tt_rep tt_fix" ./run_phase3.sh                          (only some runs)
# Each run reads 0xA5 / 0x5A twice (10 ns), roughly 30-50 minutes on a laptop.
cd ~/VLSI/SRAM_1KB/simulation
[ -f 09_sram_1kb_top_pexcw.spice ] || { echo "Run ./run_wl_fix.sh first"; exit 1; }
K=${K:-12}
declare -A ARGS=(
  [tt_rep]="mode=rep k=$K corner=tt"            [tt_fix]="mode=fixed dly=260 corner=tt"
  [ss_rep]="mode=rep k=$K corner=ss"            [ss_fix]="mode=fixed dly=260 corner=ss"
  [ff_rep]="mode=rep k=$K corner=ff"            [ff_fix]="mode=fixed dly=260 corner=ff" )
RUNS=${RUNS:-"tt_rep ss_rep ss_fix ff_rep ff_fix tt_fix"}
for r in $RUNS; do
  echo "=== $r : ${ARGS[$r]}  ($(date +%H:%M)) ==="
  python3 make_fc_tb.py $r ${ARGS[$r]}
  ngspice -b tb_fc_$r.spice > fc_run_$r.log 2>&1 || true
  python3 fc_check.py $r
done
echo; echo "=== SUMMARY ==="; python3 fc_check.py tt_rep tt_fix ss_rep ss_fix ff_rep ff_fix
