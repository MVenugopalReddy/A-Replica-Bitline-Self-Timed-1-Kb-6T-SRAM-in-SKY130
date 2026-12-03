#!/bin/bash
# Phase 2: replica bit-line (RBL) self-timed SAE -- column-level design check.
# Compares REPLICA-generated SAE with a FIXED SAE delay (tuned at TT) across
# wire loads, process corners, temperature and supply.   (about 15-30 minutes)
# Usage: cd ~/VLSI/SRAM_1KB/replica && ./run_replica.sh
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
LIB=$PDK_ROOT/sky130A/libs.tech/ngspice/sky130.lib.spice
cd ~/VLSI/SRAM_1KB/replica
[ -f .spiceinit ] || printf 'set ngbehavior=hsa\nset ng_nomodcheck\n' > .spiceinit
REP="k=24 chain=1"            # 24 replica cells, single skewed SAE driver, replica WL loaded like a real WL
FIX="mode=fixed dly=241"      # fixed SAE delay that gives the same margin at TT, 27 C, 1.8 V
run() {  # label, args
  python3 make_rep.py c.spice $2 lib=$LIB
  ngspice -b c.spice 2>&1 | grep "^RESULT" | tail -1 | \
    awk -v l="$1" '{printf "%-34s SAE %6.0f ps   dV %7.1f mV   access %5.0f ps\n", l, $3, $5, $7}'
}
echo "=== Replica design: number of replica cells k (TT, 27 C, 1.8 V) ==="
for k in 8 16 24 32; do run "replica k=$k" "k=$k chain=1"; done
echo
echo "=== Replica (k=24) vs fixed SAE delay (241 ps) ==="
for c in "corner=tt" "cbl=0f" "cbl=25f" "cwl=22f" "cwl=100f" "corner=ss" "corner=ff" "corner=sf" "corner=fs" \
         "corner=ss temp=125 vdd=1.62" "corner=ff temp=-40 vdd=1.98" "corner=tt temp=125" "corner=tt vdd=1.62"; do
  run "REPLICA  $c" "$REP $c"
  run "FIXED    $c" "$FIX $c"
done
