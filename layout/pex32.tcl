load sram_array_32x32
select top cell
expand
extract do local
extract all
ext2spice cthresh 0
ext2spice -o sram_array_32x32_pex.spice
quit -noprompt
