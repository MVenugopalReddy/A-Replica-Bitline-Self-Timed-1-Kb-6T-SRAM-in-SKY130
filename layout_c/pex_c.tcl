load sram_c_32x32
flatten sram_c_32x32_flat
load sram_c_32x32_flat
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
ext2spice -o sram_c_32x32_rcx.spice
quit -noprompt
