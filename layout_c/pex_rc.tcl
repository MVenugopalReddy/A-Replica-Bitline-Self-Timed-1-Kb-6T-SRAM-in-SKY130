load replica_col
flatten replica_col_flat
load replica_col_flat
select top cell
extract do resistance
extract all
ext2sim labels on
ext2sim
extresist tolerance 10
extresist all
ext2spice lvs
ext2spice cthresh 0
ext2spice extresist on
ext2spice -o replica_col_rcx.spice
quit -noprompt
