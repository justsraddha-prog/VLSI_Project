# VLSI Course Project – Asmitha Sraddha (2025102045)

Registered 4 bit CLA adder and SIMD reconfigurable 8 bit adder (180 nm, VDD = 1.8 V).

## Folders
- `magic layouts/` – Magic layouts (.mag) + SCN6M_DEEP.09.tech27
- `magic extracted/` – extracted SPICE netlists + models
- `ngspice netlists/prelayout/` – schematic-level decks
- `ngspice netlists/postlayout/` – post-layout decks
- `ngspice results/` – all plots (.eps), pre- and post-layout
- `verilog/` – RTL + testbenches
- `fpga/` – Vivado projects (CLA, SIMD) with bitstreams
- `images/` – layout, GTKWave and oscilloscope screenshots

## Running simulations
Prelayout: run from `ngspice netlists/prelayout/`
    ngspice p1_q9_cla4_tpd.sp

Postlayout: the decks include `models.sp` and the extracted `.spice` files,
which live in `magic extracted/`, so run them from there:
    cd "magic extracted"
    ngspice "../ngspice netlists/postlayout/p1_q9_cla4_tpd.sp"