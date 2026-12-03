#!/bin/bash
# Monte Carlo of the sense-amplifier input offset at TT, SS and FF (300 samples each).
# Usage: cd ~/VLSI/SRAM_1KB/montecarlo && ./run_mc.sh          (about 20-45 minutes)
#        SAMPLES=100 ./run_mc.sh                                (quicker, less accurate)
cd ~/VLSI/SRAM_1KB/montecarlo
[ -f .spiceinit ] || printf 'set ngbehavior=hsa\nset ng_nomodcheck\n' > .spiceinit
S=${SAMPLES:-300}
for c in tt ss ff; do
  echo "=== $c corner, $S samples ($(date +%H:%M)) ==="
  python3 make_mc.py mc_$c.spice samples=$S corner=$c
  ngspice -b mc_$c.spice 2>&1 | grep "^OFFSET" > off_$c.txt
  python3 mc_stats.py off_$c.txt
done
echo; echo "=== SUMMARY ==="; python3 mc_stats.py off_tt.txt off_ss.txt off_ff.txt
