#!/bin/bash
# Post-layout SAE sweep with the COMPACT array (R + C extracted).  Run lay_compact.sh first.
# Usage: cd ~/VLSI/SRAM_1KB/simulation && ./run_pex_c.sh      (long run: 1-3 hours on a laptop)
cd ~/VLSI/SRAM_1KB/simulation
python3 make_pex_top_c.py
python3 make_sae_tb.py pexc
ngspice -b tb_sae_sweep_pexc.spice > sae_run_pexc.log 2>&1 || true
echo "=== COMPACT ARRAY, POST-LAYOUT (R+C) ==="; python3 sae_check.py pexc
echo; echo "=== OLD ARRAY, POST-LAYOUT (C only) ==="; python3 sae_check.py pex
echo; echo "=== PRE-LAYOUT ==="; python3 sae_check.py
