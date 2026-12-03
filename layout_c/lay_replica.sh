#!/bin/bash
# Replica bit-line column layout: replica/dummy cell variants -> 32-cell column -> DRC, LVS, RC extraction.
# Usage: cd ~/VLSI/SRAM_1KB/layout_c && ./lay_replica.sh        (K=12 replica cells; change with K=16 ./lay_replica.sh)
set -e
export PDK_ROOT=${PDK_ROOT:-$HOME/VLSI/open_pdks/sky130}
RC=$PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc
SETUP=$PDK_ROOT/sky130A/libs.tech/netgen/sky130A_setup.tcl
NG=$(command -v netgen-lvs || command -v netgen)
K=${K:-12}
cd ~/VLSI/SRAM_1KB/layout_c
for v in r d; do
  echo "=== cell variant sram6t_$v ==="
  VARIANT=$v python3 thin.py
  rm -f sram6t_$v.mag
  magic -dnull -noconsole -rcfile "$RC" build_$v.tcl 2>&1 | grep -E "DRC_COUNT|^\{" || true
done
echo "=== replica column (K=$K) ==="
python3 gen_replica_col.py $K
rm -f replica_col.mag
magic -dnull -noconsole -rcfile "$RC" build_replica_col.tcl 2>&1 | grep -E "DRC_COUNT|^\{" || true
cat ../simulation/01_6t_sram_cell_sub.spice replica_col_sch.spice > tmp_rc_sch.spice
$NG -batch lvs "replica_col.spice replica_col" "tmp_rc_sch.spice replica_col_sch" "$SETUP" lvs_replica_col.txt 2>&1 | grep "Result" | tail -1 || true
echo "=== RC extraction of the replica column ==="
magic -dnull -noconsole -rcfile "$RC" pex_rc.tcl > pex_rc.log 2>&1 || true
python3 netstat.py replica_col_rcx.spice RBL RBLB RWL
python3 -c "
import re
out=open('replica_col_rcx_fixed.spice','w')
for l in open('replica_col_rcx.spice'):
    p=l.split()
    if p and p[0][0]=='C':
        m=re.match(r'([\d.eE+-]+)([fp]?)',p[3]); v=float(m.group(1))*(1000 if m.group(2)=='p' else 1)
        if v>20: print('removed artifact',l.strip()); continue
    out.write(l)
"
python3 reduce_rc.py replica_col_rcx_fixed.spice replica_col_rcx_red.spice 50 1e-18
cp replica_col_rcx_red.spice ../simulation/
