#!/bin/bash
# Phase 3 with the LAID-OUT replica column (extracted R+C) on the post-layout full chip.
# Run ../layout_c/lay_replica.sh first.   Usage: ./run_phase3_layout.sh   (3 runs, ~1.5-2.5 h)
cd ~/VLSI/SRAM_1KB/simulation
[ -f replica_col_rcx_red.spice ] || { echo "Run ../layout_c/lay_replica.sh first"; exit 1; }
RUNS=${RUNS:-"tt ss ff"}
for c in $RUNS; do
  echo "=== ${c}_replay : corner=$c, replica column from layout ($(date +%H:%M)) ==="
  python3 make_fc_tb.py ${c}_replay mode=rep rcol=layout k=10 corner=$c
  ngspice -b tb_fc_${c}_replay.spice > fc_run_${c}_replay.log 2>&1 || true
  python3 fc_check.py ${c}_replay
done
echo; echo "=== SUMMARY (schematic replica vs layout replica vs fixed) ==="
python3 fc_check.py tt_rep tt_replay tt_fix ss_rep ss_replay ss_fix ff_rep ff_replay ff_fix
