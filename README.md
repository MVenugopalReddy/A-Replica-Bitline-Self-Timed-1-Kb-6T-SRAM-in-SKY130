# Replica-Timed 1-Kb 6T SRAM in SkyWater SKY130

A 1-Kb (128 words x 8 bits) 6T SRAM designed with a fully open-source flow in the SkyWater SKY130 130 nm process. The design was taken through schematic, simulation, layout, DRC, LVS and R+C parasitic extraction.

The project studies one question: **when should the sense amplifier fire?** A fixed sense-enable (SAE) delay that works at schematic level becomes unsafe after layout and fails at the slow process corner. This repository contains a compact array layout and a **replica bit-line SAE generator** that tracks layout parasitics and process, voltage and temperature (PVT) variation.

M.Tech project, Department of Electronics and Communication Engineering, S.K.U. College of Engineering & Technology, Anantapuramu (2024-2026).

- **Author:** M Venugopal Reddy
- **Guide:** Dr. S. Anjaneyulu

## Key results (post-layout, extracted R+C, 1.8 V, 27 °C)

| Corner | Fixed SAE (260 ps): signal / access | Replica SAE (k = 10): signal / access |
|---|---|---|
| TT | 111.6 mV / 346 ps | 86.7 mV / 347 ps |
| SS | 0.4 mV / **read fails** | 106.0 mV / 499 ps |
| FF | 424.9 mV / 315 ps | 113.7 mV / 255 ps |

- Compact mirrored bit cell: 6.01 x 0.94 µm (5.65 µm²), 73.3 % smaller than the first layout (21.2 µm²); bit-line capacitance 10-13 fF (was 23-28 fF).
- 32 x 32 array and replica column: DRC clean, LVS match.
- Sense-amplifier offset (Monte Carlo, 300 samples per corner): sigma about 20 mV, so the replica margin is at least 4.4 sigma.
- 6T cell static noise margin: 703.9 mV hold, 406.8 mV read, 695.8 mV write.

All values are from simulation (ngspice with SKY130 models and extracted parasitics), not silicon measurement.

## Repository layout

| Folder | Contents |
|---|---|
| `xschem/` | Schematics and symbols: 6T cell, precharge, write driver, sense amplifier, decoders, column mux, array, top level |
| `simulation/` | Testbenches and check scripts for each block and the full chip |
| `netlists/` | Reference and generated netlists |
| `layout/` | First (tileable) cell and array layout |
| `layout_c/` | Compact cell, 32 x 32 array, replica and dummy cells, replica column (generator scripts) |
| `replica/` | Replica bit-line SAE design study |
| `montecarlo/` | Sense-amplifier offset Monte Carlo |
| `spice/` | Extracted and reduced post-layout netlists |
| `scripts/` | Helper scripts (netlisting, RC reduction, result parsing) |

## Tools

| Tool | Version |
|---|---|
| Xschem | 3.4.8 |
| ngspice | 36 |
| Magic | 8.3.677 |
| netgen | 1.5.133 |
| PDK | SKY130A built with open_pdks |

Ubuntu 22.04 (WSL2 on Windows 11).

## Running

1. Install the tools and the SKY130A PDK. Set `PDK_ROOT` to the folder that contains `sky130A`.
2. Edit the `.lib` line in each testbench to point at your `sky130.lib.spice`. The files use `/home/venugopal/VLSI/open_pdks/sky130/...`.
3. Run the examples:

```bash
cd simulation
ngspice tb_6t_sram.spice      # cell write/read waveforms and delays
ngspice tb_6t_snm.spice       # butterfly curves
python3 snm.py                # SNM by the 45-degree method

cd ../layout_c
magic -rcfile $PDK_ROOT/sky130A/libs.tech/magic/sky130A.magicrc <cell>.mag
```

Full-chip post-layout and Monte Carlo runs take several hours on a laptop.

## Limitations

- The periphery (decoders, sense amplifiers, drivers, replica word-line driver and detector) is at schematic level.
- Full-chip corners were run at 27 °C and 1.8 V only.
- The Monte Carlo analysis covers sense-amplifier mismatch only.

## Credits and references

- The 32 x 32, 128 x 8 memory organisation is adapted from S. G. Naik and P. Kumar S, "Design and implementation of high speed SRAM cell," IJARSCT, vol. 4, no. 1, pp. 487-493, 2024, doi: 10.48175/IJARSCT-18761. No files from that work are included here. All sizing, circuits, testbenches, layouts and analysis in this repository are original.
- B. S. Amrutur and M. A. Horowitz, "A replica technique for wordline and sense control in low-power SRAM's," IEEE JSSC, vol. 33, no. 8, 1998.
- E. Seevinck, F. J. List and J. Lohstroh, "Static-noise margin analysis of MOS SRAM cells," IEEE JSSC, vol. 22, no. 5, 1987.
- SkyWater Technology and Google, SKY130 open-source PDK.

Related paper: M. Venugopal Reddy and S. Anjaneyulu, "A Replica-Bitline Self-Timed 1-Kb 6T SRAM in SKY130: Compact Layout and Post-Layout PVT Validation Using Open-Source Tools," IJERT, vol. 15, issue 11, 2026.

An AI assistant helped write scripts and edit text. All designs and simulations were run and checked by the author.

## License

Apache License 2.0 (see `LICENSE`), the same licence as the SKY130 PDK.
