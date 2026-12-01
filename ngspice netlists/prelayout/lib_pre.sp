* lib_pre.sp : PRE-LAYOUT (schematic) netlists, Sraddha 2025102045
* Every block below has the SAME name and port order as the Magic-extracted .spice,
* so the testbenches are identical in pre/ and post/.
* (same transistor count, types, W/L, stack order and named nets).
* models: CMOSN / CMOSP from TSMC_180nm.txt (L = 2 lambda = 0.18u, lambda = 0.09u)

* ---------------- cell library (schematic) ----------------
* all L = 2 lambda = 0.18u ; NMOS body -> gnd, PMOS body -> vdd
.subckt inv_c in out vdd gnd
Mp out in vdd vdd CMOSP W=1.8u L=0.18u
Mn out in gnd gnd CMOSN W=0.9u L=0.18u
.ends inv_c
* AND2 = NAND2 + INV. i1 = series NMOS next to the NAND output, i2 = next to GND
* NAND2: NMOS W=1.8u (series), PMOS W=1.8u (parallel); INV 0.9u/1.8u
.subckt and2_c i1 i2 out vdd gnd
Mp1 nd i1 vdd vdd CMOSP W=1.8u L=0.18u
Mp2 nd i2 vdd vdd CMOSP W=1.8u L=0.18u
Mn1 nd i1 x1 gnd CMOSN W=1.8u L=0.18u
Mn2 x1 i2 gnd gnd CMOSN W=1.8u L=0.18u
Xinv nd out vdd gnd inv_c
.ends and2_c
* AND3 = NAND3 + INV. i1 = series NMOS next to the NAND output, i3 = next to GND
* NAND3: NMOS W=2.7u (series), PMOS W=1.8u (parallel); INV 0.9u/1.8u
.subckt and3_c i1 i2 i3 out vdd gnd
Mp1 nd i1 vdd vdd CMOSP W=1.8u L=0.18u
Mp2 nd i2 vdd vdd CMOSP W=1.8u L=0.18u
Mp3 nd i3 vdd vdd CMOSP W=1.8u L=0.18u
Mn1 nd i1 x1 gnd CMOSN W=2.7u L=0.18u
Mn2 x1 i2 x2 gnd CMOSN W=2.7u L=0.18u
Mn3 x2 i3 gnd gnd CMOSN W=2.7u L=0.18u
Xinv nd out vdd gnd inv_c
.ends and3_c
* AND4 = NAND4 + INV. i1 = series NMOS next to the NAND output, i4 = next to GND
* NAND4: NMOS W=3.6u (series), PMOS W=1.8u (parallel); INV 0.9u/1.8u
.subckt and4_c i1 i2 i3 i4 out vdd gnd
Mp1 nd i1 vdd vdd CMOSP W=1.8u L=0.18u
Mp2 nd i2 vdd vdd CMOSP W=1.8u L=0.18u
Mp3 nd i3 vdd vdd CMOSP W=1.8u L=0.18u
Mp4 nd i4 vdd vdd CMOSP W=1.8u L=0.18u
Mn1 nd i1 x1 gnd CMOSN W=3.6u L=0.18u
Mn2 x1 i2 x2 gnd CMOSN W=3.6u L=0.18u
Mn3 x2 i3 x3 gnd CMOSN W=3.6u L=0.18u
Mn4 x3 i4 gnd gnd CMOSN W=3.6u L=0.18u
Xinv nd out vdd gnd inv_c
.ends and4_c
* AND5 = NAND5 + INV. i1 = series NMOS next to the NAND output, i5 = next to GND
* NAND5: NMOS W=4.5u (series), PMOS W=1.8u (parallel); INV 0.9u/1.8u
.subckt and5_c i1 i2 i3 i4 i5 out vdd gnd
Mp1 nd i1 vdd vdd CMOSP W=1.8u L=0.18u
Mp2 nd i2 vdd vdd CMOSP W=1.8u L=0.18u
Mp3 nd i3 vdd vdd CMOSP W=1.8u L=0.18u
Mp4 nd i4 vdd vdd CMOSP W=1.8u L=0.18u
Mp5 nd i5 vdd vdd CMOSP W=1.8u L=0.18u
Mn1 nd i1 x1 gnd CMOSN W=4.5u L=0.18u
Mn2 x1 i2 x2 gnd CMOSN W=4.5u L=0.18u
Mn3 x2 i3 x3 gnd CMOSN W=4.5u L=0.18u
Mn4 x3 i4 x4 gnd CMOSN W=4.5u L=0.18u
Mn5 x4 i5 gnd gnd CMOSN W=4.5u L=0.18u
Xinv nd out vdd gnd inv_c
.ends and5_c
* OR2 = NOR2 + INV. i1 = series PMOS next to the NOR output, i2 = next to VDD
* NOR2: NMOS W=0.9u (parallel), PMOS W=3.6u (series); INV 0.9u/1.8u
.subckt or2_c i1 i2 out vdd gnd
Mp1 nr i1 y1 vdd CMOSP W=3.6u L=0.18u
Mp2 y1 i2 vdd vdd CMOSP W=3.6u L=0.18u
Mn1 nr i1 gnd gnd CMOSN W=0.9u L=0.18u
Mn2 nr i2 gnd gnd CMOSN W=0.9u L=0.18u
Xinv nr out vdd gnd inv_c
.ends or2_c
* OR3 = NOR3 + INV. i1 = series PMOS next to the NOR output, i3 = next to VDD
* NOR3: NMOS W=0.9u (parallel), PMOS W=5.4u (series); INV 0.9u/1.8u
.subckt or3_c i1 i2 i3 out vdd gnd
Mp1 nr i1 y1 vdd CMOSP W=5.4u L=0.18u
Mp2 y1 i2 y2 vdd CMOSP W=5.4u L=0.18u
Mp3 y2 i3 vdd vdd CMOSP W=5.4u L=0.18u
Mn1 nr i1 gnd gnd CMOSN W=0.9u L=0.18u
Mn2 nr i2 gnd gnd CMOSN W=0.9u L=0.18u
Mn3 nr i3 gnd gnd CMOSN W=0.9u L=0.18u
Xinv nr out vdd gnd inv_c
.ends or3_c
* OR4 = NOR4 + INV. i1 = series PMOS next to the NOR output, i4 = next to VDD
* NOR4: NMOS W=0.9u (parallel), PMOS W=7.2u (series); INV 0.9u/1.8u
.subckt or4_c i1 i2 i3 i4 out vdd gnd
Mp1 nr i1 y1 vdd CMOSP W=7.2u L=0.18u
Mp2 y1 i2 y2 vdd CMOSP W=7.2u L=0.18u
Mp3 y2 i3 y3 vdd CMOSP W=7.2u L=0.18u
Mp4 y3 i4 vdd vdd CMOSP W=7.2u L=0.18u
Mn1 nr i1 gnd gnd CMOSN W=0.9u L=0.18u
Mn2 nr i2 gnd gnd CMOSN W=0.9u L=0.18u
Mn3 nr i3 gnd gnd CMOSN W=0.9u L=0.18u
Mn4 nr i4 gnd gnd CMOSN W=0.9u L=0.18u
Xinv nr out vdd gnd inv_c
.ends or4_c
* OR5 = NOR5 + INV. i1 = series PMOS next to the NOR output, i5 = next to VDD
* NOR5: NMOS W=0.9u (parallel), PMOS W=9.0u (series); INV 0.9u/1.8u
.subckt or5_c i1 i2 i3 i4 i5 out vdd gnd
Mp1 nr i1 y1 vdd CMOSP W=9.0u L=0.18u
Mp2 y1 i2 y2 vdd CMOSP W=9.0u L=0.18u
Mp3 y2 i3 y3 vdd CMOSP W=9.0u L=0.18u
Mp4 y3 i4 y4 vdd CMOSP W=9.0u L=0.18u
Mp5 y4 i5 vdd vdd CMOSP W=9.0u L=0.18u
Mn1 nr i1 gnd gnd CMOSN W=0.9u L=0.18u
Mn2 nr i2 gnd gnd CMOSN W=0.9u L=0.18u
Mn3 nr i3 gnd gnd CMOSN W=0.9u L=0.18u
Mn4 nr i4 gnd gnd CMOSN W=0.9u L=0.18u
Mn5 nr i5 gnd gnd CMOSN W=0.9u L=0.18u
Xinv nr out vdd gnd inv_c
.ends or5_c
* static complementary XOR (8T), needs true and complement inputs; NMOS 1.8u, PMOS 3.6u
* pull-up  : vdd-a-n1-bbar-out , vdd-abar-n2-b-out
* pull-down: out-b-n3-a-gnd    , out-bbar-n4-abar-gnd
.subckt xor_c a abar b bbar out vdd gnd
Mp1 n1 a vdd vdd CMOSP W=3.6u L=0.18u
Mp2 out bbar n1 vdd CMOSP W=3.6u L=0.18u
Mp3 n2 abar vdd vdd CMOSP W=3.6u L=0.18u
Mp4 out b n2 vdd CMOSP W=3.6u L=0.18u
Mn1 out b n3 gnd CMOSN W=1.8u L=0.18u
Mn2 n3 a gnd gnd CMOSN W=1.8u L=0.18u
Mn3 out bbar n4 gnd CMOSN W=1.8u L=0.18u
Mn4 n4 abar gnd gnd CMOSN W=1.8u L=0.18u
.ends xor_c
* positive-edge TSPC D flip-flop, 11T (same as dff.mag); NMOS 0.9u, PMOS 1.8u
* stage1 (clocked p-latch, transparent when clk=0): x1 = not D
* stage2 (precharge when clk=0, evaluate when clk=1): x2
* stage3 (clocked n-stage): x3 ; output inverter: q = not x3
.subckt dff_c d clk q vdd gnd
Mp1 y1 d vdd vdd CMOSP W=1.8u L=0.18u
Mp2 x1 clk y1 vdd CMOSP W=1.8u L=0.18u
Mn1 x1 d gnd gnd CMOSN W=0.9u L=0.18u
Mp3 x2 clk vdd vdd CMOSP W=1.8u L=0.18u
Mn2 x2 x1 y2 gnd CMOSN W=0.9u L=0.18u
Mn3 y2 clk gnd gnd CMOSN W=0.9u L=0.18u
Mp4 x3 x2 vdd vdd CMOSP W=1.8u L=0.18u
Mn4 x3 clk y3 gnd CMOSN W=0.9u L=0.18u
Mn5 y3 x2 gnd gnd CMOSN W=0.9u L=0.18u
Xinv x3 q vdd gnd inv_c
.ends dff_c

* ---- and2: 1xand2  (6 transistors)
.subckt and2 A B OUT VDD GND
Xand2_OUT A B OUT VDD GND and2_c
.ends and2

* ---- and3: 1xand3  (8 transistors)
.subckt and3 A B C OUT VDD GND
Xand3_OUT A B C OUT VDD GND and3_c
.ends and3

* ---- and4: 1xand4  (10 transistors)
.subckt and4 A B C D OUT VDD GND
Xand4_OUT A B C D OUT VDD GND and4_c
.ends and4

* ---- and5: 1xand5  (12 transistors)
.subckt and5 A B C D E OUT VDD GND
Xand5_OUT A B C D E OUT VDD GND and5_c
.ends and5

* ---- or2: 1xor2  (6 transistors)
.subckt or2 A B OUT VDD GND
Xor2_OUT B A OUT VDD GND or2_c
.ends or2

* ---- or3: 1xor3  (8 transistors)
.subckt or3 A B C OUT VDD GND
Xor3_OUT A B C OUT VDD GND or3_c
.ends or3

* ---- or4: 1xor4  (10 transistors)
.subckt or4 A B C D OUT VDD GND
Xor4_OUT D C B A OUT VDD GND or4_c
.ends or4

* ---- or5: 1xor5  (12 transistors)
.subckt or5 A B C D E OUT VDD GND
Xor5_OUT A B C D E OUT VDD GND or5_c
.ends or5

* ---- xor: 1xxor  (8 transistors)
.subckt xor vdd gnd a bbar b abar out
Xxor_out a abar b bbar out vdd gnd xor_c
.ends xor

* ---- dff: 1xdff  (11 transistors)
.subckt dff GND VDD CLK D Q
Xdff_Q D CLK Q VDD GND dff_c
.ends dff

* ---- carry_gate: 1xand2, 1xinv  (8 transistors)
.subckt carry_gate cout0 simd_mode cin1 VDD GND
Xinv_simd_mode_b simd_mode simd_mode_b VDD GND inv_c
Xand2_cin1 simd_mode_b cout0 cin1 VDD GND and2_c
.ends carry_gate

* ---- pg4: 4xand2, 8xinv, 4xxor  (72 transistors)
.subckt pg4 a0 a1 a2 a3 b0 b1 b2 b3 g0 g1 g2 g3 p0 p1 p2 p3 VDD GND
Xinv_a0_b a0 a0_b VDD GND inv_c
Xinv_a1_b a1 a1_b VDD GND inv_c
Xinv_a2_b a2 a2_b VDD GND inv_c
Xinv_a3_b a3 a3_b VDD GND inv_c
Xinv_b0_b b0 b0_b VDD GND inv_c
Xinv_b1_b b1 b1_b VDD GND inv_c
Xinv_b2_b b2 b2_b VDD GND inv_c
Xinv_b3_b b3 b3_b VDD GND inv_c
Xand2_g0 b0 a0 g0 VDD GND and2_c
Xand2_g1 b1 a1 g1 VDD GND and2_c
Xand2_g2 b2 a2 g2 VDD GND and2_c
Xand2_g3 b3 a3 g3 VDD GND and2_c
Xxor_p0 a0 a0_b b0 b0_b p0 VDD GND xor_c
Xxor_p1 a1 a1_b b1 b1_b p1 VDD GND xor_c
Xxor_p2 a2 a2_b b2 b2_b p2 VDD GND xor_c
Xxor_p3 a3 a3_b b3 b3_b p3 VDD GND xor_c
.ends pg4

* ---- cla_carry4: 4xand2, 3xand3, 2xand4, 1xand5, 1xor2, 1xor3, 1xor4, 1xor5  (116 transistors)
.subckt cla_carry4 p0 p1 p2 p3 g0 g1 g2 g3 c0 c1 c2 c3 c4 VDD GND
Xand2_p0c0 c0 p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0 p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0 p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0 p3p2p1p0c0 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4 g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4 VDD GND or5_c
.ends cla_carry4

* ---- sum4: 12xinv, 4xxor  (56 transistors)
.subckt sum4 p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 VDD GND
Xinv_c0_b c0 c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xxor_s0 p0 p0_b c0 c0_b s0 VDD GND xor_c
Xxor_s1 p1 p1_b c1 c1_b s1 VDD GND xor_c
Xxor_s2 p2 p2_b c2 c2_b s2 VDD GND xor_c
Xxor_s3 p3 p3_b c3 c3_b s3 VDD GND xor_c
.ends sum4

* ---- cla4: 8xand2, 3xand3, 2xand4, 1xand5, 20xinv, 1xor2, 1xor3, 1xor4, 1xor5, 8xxor  (244 transistors)
.subckt cla4 a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 VDD GND
Xinv_a0_b a0 a0_b VDD GND inv_c
Xinv_a1_b a1 a1_b VDD GND inv_c
Xinv_a2_b a2 a2_b VDD GND inv_c
Xinv_a3_b a3 a3_b VDD GND inv_c
Xinv_b0_b b0 b0_b VDD GND inv_c
Xinv_b1_b b1 b1_b VDD GND inv_c
Xinv_b2_b b2 b2_b VDD GND inv_c
Xinv_b3_b b3 b3_b VDD GND inv_c
Xinv_c0_b c0 c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xand2_g0 b0 a0 g0 VDD GND and2_c
Xand2_g1 b1 a1 g1 VDD GND and2_c
Xand2_g2 b2 a2 g2 VDD GND and2_c
Xand2_g3 b3 a3 g3 VDD GND and2_c
Xand2_p0c0 c0 p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0 p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0 p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0 p3p2p1p0c0 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4 g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4 VDD GND or5_c
Xxor_p0 a0 a0_b b0 b0_b p0 VDD GND xor_c
Xxor_p1 a1 a1_b b1 b1_b p1 VDD GND xor_c
Xxor_p2 a2 a2_b b2 b2_b p2 VDD GND xor_c
Xxor_p3 a3 a3_b b3 b3_b p3 VDD GND xor_c
Xxor_s0 p0 p0_b c0 c0_b s0 VDD GND xor_c
Xxor_s1 p1 p1_b c1 c1_b s1 VDD GND xor_c
Xxor_s2 p2 p2_b c2 c2_b s2 VDD GND xor_c
Xxor_s3 p3 p3_b c3 c3_b s3 VDD GND xor_c
.ends cla4

* ---- cla4_clk: 8xand2, 3xand3, 2xand4, 1xand5, 14xdff, 20xinv, 1xor2, 1xor3, 1xor4, 1xor5, 8xxor  (398 transistors)
.subckt cla4_clk a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 VDD GND
Xinv_a0_b a0_q a0_b VDD GND inv_c
Xinv_a1_b a1_q a1_b VDD GND inv_c
Xinv_a2_b a2_q a2_b VDD GND inv_c
Xinv_a3_b a3_q a3_b VDD GND inv_c
Xinv_b0_b b0_q b0_b VDD GND inv_c
Xinv_b1_b b1_q b1_b VDD GND inv_c
Xinv_b2_b b2_q b2_b VDD GND inv_c
Xinv_b3_b b3_q b3_b VDD GND inv_c
Xinv_c0_b c0_q c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xand2_g0 b0_q a0_q g0 VDD GND and2_c
Xand2_g1 b1_q a1_q g1 VDD GND and2_c
Xand2_g2 b2_q a2_q g2 VDD GND and2_c
Xand2_g3 b3_q a3_q g3 VDD GND and2_c
Xand2_p0c0 c0_q p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0_q p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0_q p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0_q p3p2p1p0c0 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4_c g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4_c VDD GND or5_c
Xxor_p0 a0_q a0_b b0_q b0_b p0 VDD GND xor_c
Xxor_p1 a1_q a1_b b1_q b1_b p1 VDD GND xor_c
Xxor_p2 a2_q a2_b b2_q b2_b p2 VDD GND xor_c
Xxor_p3 a3_q a3_b b3_q b3_b p3 VDD GND xor_c
Xxor_s0_c p0 p0_b c0_q c0_b s0_c VDD GND xor_c
Xxor_s1_c p1 p1_b c1 c1_b s1_c VDD GND xor_c
Xxor_s2_c p2 p2_b c2 c2_b s2_c VDD GND xor_c
Xxor_s3_c p3 p3_b c3 c3_b s3_c VDD GND xor_c
Xdff_a0_q a0 clk a0_q VDD GND dff_c
Xdff_a1_q a1 clk a1_q VDD GND dff_c
Xdff_a2_q a2 clk a2_q VDD GND dff_c
Xdff_a3_q a3 clk a3_q VDD GND dff_c
Xdff_b0_q b0 clk b0_q VDD GND dff_c
Xdff_b1_q b1 clk b1_q VDD GND dff_c
Xdff_b2_q b2 clk b2_q VDD GND dff_c
Xdff_b3_q b3 clk b3_q VDD GND dff_c
Xdff_c0_q c0 clk c0_q VDD GND dff_c
Xdff_c4 c4_c clk c4 VDD GND dff_c
Xdff_s0 s0_c clk s0 VDD GND dff_c
Xdff_s1 s1_c clk s1 VDD GND dff_c
Xdff_s2 s2_c clk s2 VDD GND dff_c
Xdff_s3 s3_c clk s3 VDD GND dff_c
.ends cla4_clk

* ---- simd8: 17xand2, 6xand3, 4xand4, 2xand5, 41xinv, 2xor2, 2xor3, 2xor4, 2xor5, 16xxor  (496 transistors)
.subckt simd8 a0 a1 a2 a3 b0 b1 b2 b3 c0 a4 a5 a6 a7 b4 b5 b6 b7 simd_mode s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 VDD GND
Xinv_a0_b a0 a0_b VDD GND inv_c
Xinv_a1_b a1 a1_b VDD GND inv_c
Xinv_a2_b a2 a2_b VDD GND inv_c
Xinv_a3_b a3 a3_b VDD GND inv_c
Xinv_a4_b a4 a4_b VDD GND inv_c
Xinv_a5_b a5 a5_b VDD GND inv_c
Xinv_a6_b a6 a6_b VDD GND inv_c
Xinv_a7_b a7 a7_b VDD GND inv_c
Xinv_b0_b b0 b0_b VDD GND inv_c
Xinv_b1_b b1 b1_b VDD GND inv_c
Xinv_b2_b b2 b2_b VDD GND inv_c
Xinv_b3_b b3 b3_b VDD GND inv_c
Xinv_b4_b b4 b4_b VDD GND inv_c
Xinv_b5_b b5 b5_b VDD GND inv_c
Xinv_b6_b b6 b6_b VDD GND inv_c
Xinv_b7_b b7 b7_b VDD GND inv_c
Xinv_c0_b c0 c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_c5_b c5 c5_b VDD GND inv_c
Xinv_c6_b c6 c6_b VDD GND inv_c
Xinv_c7_b c7 c7_b VDD GND inv_c
Xinv_cin1_b cin1 cin1_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_p4_b p4 p4_b VDD GND inv_c
Xinv_p5_b p5 p5_b VDD GND inv_c
Xinv_p6_b p6 p6_b VDD GND inv_c
Xinv_p7_b p7 p7_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xinv_s4_ld s4 s4_ld VDD GND inv_c
Xinv_s5_ld s5 s5_ld VDD GND inv_c
Xinv_s6_ld s6 s6_ld VDD GND inv_c
Xinv_s7_ld s7 s7_ld VDD GND inv_c
Xinv_simd_mode_b simd_mode simd_mode_b VDD GND inv_c
Xand2_cin1 simd_mode_b c4 cin1 VDD GND and2_c
Xand2_g0 b0 a0 g0 VDD GND and2_c
Xand2_g1 b1 a1 g1 VDD GND and2_c
Xand2_g2 b2 a2 g2 VDD GND and2_c
Xand2_g3 b3 a3 g3 VDD GND and2_c
Xand2_g4 b4 a4 g4 VDD GND and2_c
Xand2_g5 b5 a5 g5 VDD GND and2_c
Xand2_g6 b6 a6 g6 VDD GND and2_c
Xand2_g7 b7 a7 g7 VDD GND and2_c
Xand2_p0c0 c0 p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0 p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0 p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0 p3p2p1p0c0 VDD GND and5_c
Xand2_p4c4 cin1 p4 p4c4 VDD GND and2_c
Xand2_p5g4 g4 p5 p5g4 VDD GND and2_c
Xand3_p5p4c4 p5 p4 cin1 p5p4c4 VDD GND and3_c
Xand2_p6g5 g5 p6 p6g5 VDD GND and2_c
Xand3_p6p5g4 p6 p5 g4 p6p5g4 VDD GND and3_c
Xand4_p6p5p4c4 p6 p5 p4 cin1 p6p5p4c4 VDD GND and4_c
Xand2_p7g6 g6 p7 p7g6 VDD GND and2_c
Xand3_p7p6g5 p7 p6 g5 p7p6g5 VDD GND and3_c
Xand4_p7p6p5g4 p7 p6 p5 g4 p7p6p5g4 VDD GND and4_c
Xand5_p7p6p5p4c4 p7 p6 p5 p4 cin1 p7p6p5p4c4 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4 g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4 VDD GND or5_c
Xor2_c5 p4c4 g4 c5 VDD GND or2_c
Xor3_c6 g5 p5g4 p5p4c4 c6 VDD GND or3_c
Xor4_c7 p6p5p4c4 p6p5g4 p6g5 g6 c7 VDD GND or4_c
Xor5_c8 g7 p7g6 p7p6g5 p7p6p5g4 p7p6p5p4c4 c8 VDD GND or5_c
Xxor_p0 a0 a0_b b0 b0_b p0 VDD GND xor_c
Xxor_p1 a1 a1_b b1 b1_b p1 VDD GND xor_c
Xxor_p2 a2 a2_b b2 b2_b p2 VDD GND xor_c
Xxor_p3 a3 a3_b b3 b3_b p3 VDD GND xor_c
Xxor_p4 a4 a4_b b4 b4_b p4 VDD GND xor_c
Xxor_p5 a5 a5_b b5 b5_b p5 VDD GND xor_c
Xxor_p6 a6 a6_b b6 b6_b p6 VDD GND xor_c
Xxor_p7 a7 a7_b b7 b7_b p7 VDD GND xor_c
Xxor_s0 p0 p0_b c0 c0_b s0 VDD GND xor_c
Xxor_s1 p1 p1_b c1 c1_b s1 VDD GND xor_c
Xxor_s2 p2 p2_b c2 c2_b s2 VDD GND xor_c
Xxor_s3 p3 p3_b c3 c3_b s3 VDD GND xor_c
Xxor_s4 p4 p4_b cin1 cin1_b s4 VDD GND xor_c
Xxor_s5 p5 p5_b c5 c5_b s5 VDD GND xor_c
Xxor_s6 p6 p6_b c6 c6_b s6 VDD GND xor_c
Xxor_s7 p7 p7_b c7 c7_b s7 VDD GND xor_c
.ends simd8

* ---- base8: 16xand2, 6xand3, 4xand4, 2xand5, 40xinv, 2xor2, 2xor3, 2xor4, 2xor5, 16xxor  (488 transistors)
.subckt base8 a0 a1 a2 a3 b0 b1 b2 b3 c0 a4 a5 a6 a7 b4 b5 b6 b7 s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 VDD GND
Xinv_a0_b a0 a0_b VDD GND inv_c
Xinv_a1_b a1 a1_b VDD GND inv_c
Xinv_a2_b a2 a2_b VDD GND inv_c
Xinv_a3_b a3 a3_b VDD GND inv_c
Xinv_a4_b a4 a4_b VDD GND inv_c
Xinv_a5_b a5 a5_b VDD GND inv_c
Xinv_a6_b a6 a6_b VDD GND inv_c
Xinv_a7_b a7 a7_b VDD GND inv_c
Xinv_b0_b b0 b0_b VDD GND inv_c
Xinv_b1_b b1 b1_b VDD GND inv_c
Xinv_b2_b b2 b2_b VDD GND inv_c
Xinv_b3_b b3 b3_b VDD GND inv_c
Xinv_b4_b b4 b4_b VDD GND inv_c
Xinv_b5_b b5 b5_b VDD GND inv_c
Xinv_b6_b b6 b6_b VDD GND inv_c
Xinv_b7_b b7 b7_b VDD GND inv_c
Xinv_c0_b c0 c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_c4_b c4 c4_b VDD GND inv_c
Xinv_c5_b c5 c5_b VDD GND inv_c
Xinv_c6_b c6 c6_b VDD GND inv_c
Xinv_c7_b c7 c7_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_p4_b p4 p4_b VDD GND inv_c
Xinv_p5_b p5 p5_b VDD GND inv_c
Xinv_p6_b p6 p6_b VDD GND inv_c
Xinv_p7_b p7 p7_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xinv_s4_ld s4 s4_ld VDD GND inv_c
Xinv_s5_ld s5 s5_ld VDD GND inv_c
Xinv_s6_ld s6 s6_ld VDD GND inv_c
Xinv_s7_ld s7 s7_ld VDD GND inv_c
Xand2_g0 b0 a0 g0 VDD GND and2_c
Xand2_g1 b1 a1 g1 VDD GND and2_c
Xand2_g2 b2 a2 g2 VDD GND and2_c
Xand2_g3 b3 a3 g3 VDD GND and2_c
Xand2_g4 b4 a4 g4 VDD GND and2_c
Xand2_g5 b5 a5 g5 VDD GND and2_c
Xand2_g6 b6 a6 g6 VDD GND and2_c
Xand2_g7 b7 a7 g7 VDD GND and2_c
Xand2_p0c0 c0 p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0 p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0 p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0 p3p2p1p0c0 VDD GND and5_c
Xand2_p4c4 c4 p4 p4c4 VDD GND and2_c
Xand2_p5g4 g4 p5 p5g4 VDD GND and2_c
Xand3_p5p4c4 p5 p4 c4 p5p4c4 VDD GND and3_c
Xand2_p6g5 g5 p6 p6g5 VDD GND and2_c
Xand3_p6p5g4 p6 p5 g4 p6p5g4 VDD GND and3_c
Xand4_p6p5p4c4 p6 p5 p4 c4 p6p5p4c4 VDD GND and4_c
Xand2_p7g6 g6 p7 p7g6 VDD GND and2_c
Xand3_p7p6g5 p7 p6 g5 p7p6g5 VDD GND and3_c
Xand4_p7p6p5g4 p7 p6 p5 g4 p7p6p5g4 VDD GND and4_c
Xand5_p7p6p5p4c4 p7 p6 p5 p4 c4 p7p6p5p4c4 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4 g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4 VDD GND or5_c
Xor2_c5 p4c4 g4 c5 VDD GND or2_c
Xor3_c6 g5 p5g4 p5p4c4 c6 VDD GND or3_c
Xor4_c7 p6p5p4c4 p6p5g4 p6g5 g6 c7 VDD GND or4_c
Xor5_c8 g7 p7g6 p7p6g5 p7p6p5g4 p7p6p5p4c4 c8 VDD GND or5_c
Xxor_p0 a0 a0_b b0 b0_b p0 VDD GND xor_c
Xxor_p1 a1 a1_b b1 b1_b p1 VDD GND xor_c
Xxor_p2 a2 a2_b b2 b2_b p2 VDD GND xor_c
Xxor_p3 a3 a3_b b3 b3_b p3 VDD GND xor_c
Xxor_p4 a4 a4_b b4 b4_b p4 VDD GND xor_c
Xxor_p5 a5 a5_b b5 b5_b p5 VDD GND xor_c
Xxor_p6 a6 a6_b b6 b6_b p6 VDD GND xor_c
Xxor_p7 a7 a7_b b7 b7_b p7 VDD GND xor_c
Xxor_s0 p0 p0_b c0 c0_b s0 VDD GND xor_c
Xxor_s1 p1 p1_b c1 c1_b s1 VDD GND xor_c
Xxor_s2 p2 p2_b c2 c2_b s2 VDD GND xor_c
Xxor_s3 p3 p3_b c3 c3_b s3 VDD GND xor_c
Xxor_s4 p4 p4_b c4 c4_b s4 VDD GND xor_c
Xxor_s5 p5 p5_b c5 c5_b s5 VDD GND xor_c
Xxor_s6 p6 p6_b c6 c6_b s6 VDD GND xor_c
Xxor_s7 p7 p7_b c7 c7_b s7 VDD GND xor_c
.ends base8

* ---- simd8_clk: 17xand2, 6xand3, 4xand4, 2xand5, 27xdff, 41xinv, 2xor2, 2xor3, 2xor4, 2xor5, 16xxor  (793 transistors)
.subckt simd8_clk a0 a1 a2 a3 b0 b1 b2 b3 c0 clk a4 a5 a6 a7 b4 b5 b6 b7 simd_mode s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 VDD GND
Xinv_a0_b a0_q a0_b VDD GND inv_c
Xinv_a1_b a1_q a1_b VDD GND inv_c
Xinv_a2_b a2_q a2_b VDD GND inv_c
Xinv_a3_b a3_q a3_b VDD GND inv_c
Xinv_a4_b a4_q a4_b VDD GND inv_c
Xinv_a5_b a5_q a5_b VDD GND inv_c
Xinv_a6_b a6_q a6_b VDD GND inv_c
Xinv_a7_b a7_q a7_b VDD GND inv_c
Xinv_b0_b b0_q b0_b VDD GND inv_c
Xinv_b1_b b1_q b1_b VDD GND inv_c
Xinv_b2_b b2_q b2_b VDD GND inv_c
Xinv_b3_b b3_q b3_b VDD GND inv_c
Xinv_b4_b b4_q b4_b VDD GND inv_c
Xinv_b5_b b5_q b5_b VDD GND inv_c
Xinv_b6_b b6_q b6_b VDD GND inv_c
Xinv_b7_b b7_q b7_b VDD GND inv_c
Xinv_c0_b c0_q c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_c5_b c5 c5_b VDD GND inv_c
Xinv_c6_b c6 c6_b VDD GND inv_c
Xinv_c7_b c7 c7_b VDD GND inv_c
Xinv_cin1_b cin1 cin1_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_p4_b p4 p4_b VDD GND inv_c
Xinv_p5_b p5 p5_b VDD GND inv_c
Xinv_p6_b p6 p6_b VDD GND inv_c
Xinv_p7_b p7 p7_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xinv_s4_ld s4 s4_ld VDD GND inv_c
Xinv_s5_ld s5 s5_ld VDD GND inv_c
Xinv_s6_ld s6 s6_ld VDD GND inv_c
Xinv_s7_ld s7 s7_ld VDD GND inv_c
Xinv_simd_mode_b simd_mode simd_mode_b VDD GND inv_c
Xand2_cin1 simd_mode_b c4_c cin1 VDD GND and2_c
Xand2_g0 b0_q a0_q g0 VDD GND and2_c
Xand2_g1 b1_q a1_q g1 VDD GND and2_c
Xand2_g2 b2_q a2_q g2 VDD GND and2_c
Xand2_g3 b3_q a3_q g3 VDD GND and2_c
Xand2_g4 b4_q a4_q g4 VDD GND and2_c
Xand2_g5 b5_q a5_q g5 VDD GND and2_c
Xand2_g6 b6_q a6_q g6 VDD GND and2_c
Xand2_g7 b7_q a7_q g7 VDD GND and2_c
Xand2_p0c0 c0_q p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0_q p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0_q p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0_q p3p2p1p0c0 VDD GND and5_c
Xand2_p4c4 cin1 p4 p4c4 VDD GND and2_c
Xand2_p5g4 g4 p5 p5g4 VDD GND and2_c
Xand3_p5p4c4 p5 p4 cin1 p5p4c4 VDD GND and3_c
Xand2_p6g5 g5 p6 p6g5 VDD GND and2_c
Xand3_p6p5g4 p6 p5 g4 p6p5g4 VDD GND and3_c
Xand4_p6p5p4c4 p6 p5 p4 cin1 p6p5p4c4 VDD GND and4_c
Xand2_p7g6 g6 p7 p7g6 VDD GND and2_c
Xand3_p7p6g5 p7 p6 g5 p7p6g5 VDD GND and3_c
Xand4_p7p6p5g4 p7 p6 p5 g4 p7p6p5g4 VDD GND and4_c
Xand5_p7p6p5p4c4 p7 p6 p5 p4 cin1 p7p6p5p4c4 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4_c g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4_c VDD GND or5_c
Xor2_c5 p4c4 g4 c5 VDD GND or2_c
Xor3_c6 g5 p5g4 p5p4c4 c6 VDD GND or3_c
Xor4_c7 p6p5p4c4 p6p5g4 p6g5 g6 c7 VDD GND or4_c
Xor5_c8_c g7 p7g6 p7p6g5 p7p6p5g4 p7p6p5p4c4 c8_c VDD GND or5_c
Xxor_p0 a0_q a0_b b0_q b0_b p0 VDD GND xor_c
Xxor_p1 a1_q a1_b b1_q b1_b p1 VDD GND xor_c
Xxor_p2 a2_q a2_b b2_q b2_b p2 VDD GND xor_c
Xxor_p3 a3_q a3_b b3_q b3_b p3 VDD GND xor_c
Xxor_p4 a4_q a4_b b4_q b4_b p4 VDD GND xor_c
Xxor_p5 a5_q a5_b b5_q b5_b p5 VDD GND xor_c
Xxor_p6 a6_q a6_b b6_q b6_b p6 VDD GND xor_c
Xxor_p7 a7_q a7_b b7_q b7_b p7 VDD GND xor_c
Xxor_s0_c p0 p0_b c0_q c0_b s0_c VDD GND xor_c
Xxor_s1_c p1 p1_b c1 c1_b s1_c VDD GND xor_c
Xxor_s2_c p2 p2_b c2 c2_b s2_c VDD GND xor_c
Xxor_s3_c p3 p3_b c3 c3_b s3_c VDD GND xor_c
Xxor_s4_c p4 p4_b cin1 cin1_b s4_c VDD GND xor_c
Xxor_s5_c p5 p5_b c5 c5_b s5_c VDD GND xor_c
Xxor_s6_c p6 p6_b c6 c6_b s6_c VDD GND xor_c
Xxor_s7_c p7 p7_b c7 c7_b s7_c VDD GND xor_c
Xdff_a0_q a0 clk a0_q VDD GND dff_c
Xdff_a1_q a1 clk a1_q VDD GND dff_c
Xdff_a2_q a2 clk a2_q VDD GND dff_c
Xdff_a3_q a3 clk a3_q VDD GND dff_c
Xdff_a4_q a4 clk a4_q VDD GND dff_c
Xdff_a5_q a5 clk a5_q VDD GND dff_c
Xdff_a6_q a6 clk a6_q VDD GND dff_c
Xdff_a7_q a7 clk a7_q VDD GND dff_c
Xdff_b0_q b0 clk b0_q VDD GND dff_c
Xdff_b1_q b1 clk b1_q VDD GND dff_c
Xdff_b2_q b2 clk b2_q VDD GND dff_c
Xdff_b3_q b3 clk b3_q VDD GND dff_c
Xdff_b4_q b4 clk b4_q VDD GND dff_c
Xdff_b5_q b5 clk b5_q VDD GND dff_c
Xdff_b6_q b6 clk b6_q VDD GND dff_c
Xdff_b7_q b7 clk b7_q VDD GND dff_c
Xdff_c0_q c0 clk c0_q VDD GND dff_c
Xdff_c4 c4_c clk c4 VDD GND dff_c
Xdff_c8 c8_c clk c8 VDD GND dff_c
Xdff_s0 s0_c clk s0 VDD GND dff_c
Xdff_s1 s1_c clk s1 VDD GND dff_c
Xdff_s2 s2_c clk s2 VDD GND dff_c
Xdff_s3 s3_c clk s3 VDD GND dff_c
Xdff_s4 s4_c clk s4 VDD GND dff_c
Xdff_s5 s5_c clk s5 VDD GND dff_c
Xdff_s6 s6_c clk s6 VDD GND dff_c
Xdff_s7 s7_c clk s7 VDD GND dff_c
.ends simd8_clk

* ---- base8_clk: 16xand2, 6xand3, 4xand4, 2xand5, 27xdff, 40xinv, 2xor2, 2xor3, 2xor4, 2xor5, 16xxor  (785 transistors)
.subckt base8_clk a0 a1 a2 a3 b0 b1 b2 b3 c0 clk a4 a5 a6 a7 b4 b5 b6 b7 s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 VDD GND
Xinv_a0_b a0_q a0_b VDD GND inv_c
Xinv_a1_b a1_q a1_b VDD GND inv_c
Xinv_a2_b a2_q a2_b VDD GND inv_c
Xinv_a3_b a3_q a3_b VDD GND inv_c
Xinv_a4_b a4_q a4_b VDD GND inv_c
Xinv_a5_b a5_q a5_b VDD GND inv_c
Xinv_a6_b a6_q a6_b VDD GND inv_c
Xinv_a7_b a7_q a7_b VDD GND inv_c
Xinv_b0_b b0_q b0_b VDD GND inv_c
Xinv_b1_b b1_q b1_b VDD GND inv_c
Xinv_b2_b b2_q b2_b VDD GND inv_c
Xinv_b3_b b3_q b3_b VDD GND inv_c
Xinv_b4_b b4_q b4_b VDD GND inv_c
Xinv_b5_b b5_q b5_b VDD GND inv_c
Xinv_b6_b b6_q b6_b VDD GND inv_c
Xinv_b7_b b7_q b7_b VDD GND inv_c
Xinv_c0_b c0_q c0_b VDD GND inv_c
Xinv_c1_b c1 c1_b VDD GND inv_c
Xinv_c2_b c2 c2_b VDD GND inv_c
Xinv_c3_b c3 c3_b VDD GND inv_c
Xinv_c4_c_b c4_c c4_c_b VDD GND inv_c
Xinv_c5_b c5 c5_b VDD GND inv_c
Xinv_c6_b c6 c6_b VDD GND inv_c
Xinv_c7_b c7 c7_b VDD GND inv_c
Xinv_p0_b p0 p0_b VDD GND inv_c
Xinv_p1_b p1 p1_b VDD GND inv_c
Xinv_p2_b p2 p2_b VDD GND inv_c
Xinv_p3_b p3 p3_b VDD GND inv_c
Xinv_p4_b p4 p4_b VDD GND inv_c
Xinv_p5_b p5 p5_b VDD GND inv_c
Xinv_p6_b p6 p6_b VDD GND inv_c
Xinv_p7_b p7 p7_b VDD GND inv_c
Xinv_s0_ld s0 s0_ld VDD GND inv_c
Xinv_s1_ld s1 s1_ld VDD GND inv_c
Xinv_s2_ld s2 s2_ld VDD GND inv_c
Xinv_s3_ld s3 s3_ld VDD GND inv_c
Xinv_s4_ld s4 s4_ld VDD GND inv_c
Xinv_s5_ld s5 s5_ld VDD GND inv_c
Xinv_s6_ld s6 s6_ld VDD GND inv_c
Xinv_s7_ld s7 s7_ld VDD GND inv_c
Xand2_g0 b0_q a0_q g0 VDD GND and2_c
Xand2_g1 b1_q a1_q g1 VDD GND and2_c
Xand2_g2 b2_q a2_q g2 VDD GND and2_c
Xand2_g3 b3_q a3_q g3 VDD GND and2_c
Xand2_g4 b4_q a4_q g4 VDD GND and2_c
Xand2_g5 b5_q a5_q g5 VDD GND and2_c
Xand2_g6 b6_q a6_q g6 VDD GND and2_c
Xand2_g7 b7_q a7_q g7 VDD GND and2_c
Xand2_p0c0 c0_q p0 p0c0 VDD GND and2_c
Xand2_p1g0 g0 p1 p1g0 VDD GND and2_c
Xand3_p1p0c0 p1 p0 c0_q p1p0c0 VDD GND and3_c
Xand2_p2g1 g1 p2 p2g1 VDD GND and2_c
Xand3_p2p1g0 p2 p1 g0 p2p1g0 VDD GND and3_c
Xand4_p2p1p0c0 p2 p1 p0 c0_q p2p1p0c0 VDD GND and4_c
Xand2_p3g2 g2 p3 p3g2 VDD GND and2_c
Xand3_p3p2g1 p3 p2 g1 p3p2g1 VDD GND and3_c
Xand4_p3p2p1g0 p3 p2 p1 g0 p3p2p1g0 VDD GND and4_c
Xand5_p3p2p1p0c0 p3 p2 p1 p0 c0_q p3p2p1p0c0 VDD GND and5_c
Xand2_p4c4 c4_c p4 p4c4 VDD GND and2_c
Xand2_p5g4 g4 p5 p5g4 VDD GND and2_c
Xand3_p5p4c4 p5 p4 c4_c p5p4c4 VDD GND and3_c
Xand2_p6g5 g5 p6 p6g5 VDD GND and2_c
Xand3_p6p5g4 p6 p5 g4 p6p5g4 VDD GND and3_c
Xand4_p6p5p4c4 p6 p5 p4 c4_c p6p5p4c4 VDD GND and4_c
Xand2_p7g6 g6 p7 p7g6 VDD GND and2_c
Xand3_p7p6g5 p7 p6 g5 p7p6g5 VDD GND and3_c
Xand4_p7p6p5g4 p7 p6 p5 g4 p7p6p5g4 VDD GND and4_c
Xand5_p7p6p5p4c4 p7 p6 p5 p4 c4_c p7p6p5p4c4 VDD GND and5_c
Xor2_c1 p0c0 g0 c1 VDD GND or2_c
Xor3_c2 g1 p1g0 p1p0c0 c2 VDD GND or3_c
Xor4_c3 p2p1p0c0 p2p1g0 p2g1 g2 c3 VDD GND or4_c
Xor5_c4_c g3 p3g2 p3p2g1 p3p2p1g0 p3p2p1p0c0 c4_c VDD GND or5_c
Xor2_c5 p4c4 g4 c5 VDD GND or2_c
Xor3_c6 g5 p5g4 p5p4c4 c6 VDD GND or3_c
Xor4_c7 p6p5p4c4 p6p5g4 p6g5 g6 c7 VDD GND or4_c
Xor5_c8_c g7 p7g6 p7p6g5 p7p6p5g4 p7p6p5p4c4 c8_c VDD GND or5_c
Xxor_p0 a0_q a0_b b0_q b0_b p0 VDD GND xor_c
Xxor_p1 a1_q a1_b b1_q b1_b p1 VDD GND xor_c
Xxor_p2 a2_q a2_b b2_q b2_b p2 VDD GND xor_c
Xxor_p3 a3_q a3_b b3_q b3_b p3 VDD GND xor_c
Xxor_p4 a4_q a4_b b4_q b4_b p4 VDD GND xor_c
Xxor_p5 a5_q a5_b b5_q b5_b p5 VDD GND xor_c
Xxor_p6 a6_q a6_b b6_q b6_b p6 VDD GND xor_c
Xxor_p7 a7_q a7_b b7_q b7_b p7 VDD GND xor_c
Xxor_s0_c p0 p0_b c0_q c0_b s0_c VDD GND xor_c
Xxor_s1_c p1 p1_b c1 c1_b s1_c VDD GND xor_c
Xxor_s2_c p2 p2_b c2 c2_b s2_c VDD GND xor_c
Xxor_s3_c p3 p3_b c3 c3_b s3_c VDD GND xor_c
Xxor_s4_c p4 p4_b c4_c c4_c_b s4_c VDD GND xor_c
Xxor_s5_c p5 p5_b c5 c5_b s5_c VDD GND xor_c
Xxor_s6_c p6 p6_b c6 c6_b s6_c VDD GND xor_c
Xxor_s7_c p7 p7_b c7 c7_b s7_c VDD GND xor_c
Xdff_a0_q a0 clk a0_q VDD GND dff_c
Xdff_a1_q a1 clk a1_q VDD GND dff_c
Xdff_a2_q a2 clk a2_q VDD GND dff_c
Xdff_a3_q a3 clk a3_q VDD GND dff_c
Xdff_a4_q a4 clk a4_q VDD GND dff_c
Xdff_a5_q a5 clk a5_q VDD GND dff_c
Xdff_a6_q a6 clk a6_q VDD GND dff_c
Xdff_a7_q a7 clk a7_q VDD GND dff_c
Xdff_b0_q b0 clk b0_q VDD GND dff_c
Xdff_b1_q b1 clk b1_q VDD GND dff_c
Xdff_b2_q b2 clk b2_q VDD GND dff_c
Xdff_b3_q b3 clk b3_q VDD GND dff_c
Xdff_b4_q b4 clk b4_q VDD GND dff_c
Xdff_b5_q b5 clk b5_q VDD GND dff_c
Xdff_b6_q b6 clk b6_q VDD GND dff_c
Xdff_b7_q b7 clk b7_q VDD GND dff_c
Xdff_c0_q c0 clk c0_q VDD GND dff_c
Xdff_c4 c4_c clk c4 VDD GND dff_c
Xdff_c8 c8_c clk c8 VDD GND dff_c
Xdff_s0 s0_c clk s0 VDD GND dff_c
Xdff_s1 s1_c clk s1 VDD GND dff_c
Xdff_s2 s2_c clk s2 VDD GND dff_c
Xdff_s3 s3_c clk s3 VDD GND dff_c
Xdff_s4 s4_c clk s4 VDD GND dff_c
Xdff_s5 s5_c clk s5 VDD GND dff_c
Xdff_s6 s6_c clk s6 VDD GND dff_c
Xdff_s7 s7_c clk s7 VDD GND dff_c
.ends base8_clk

