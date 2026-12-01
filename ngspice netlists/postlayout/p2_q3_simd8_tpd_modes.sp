* p2_q3_simd8_tpd_modes.sp
* Sraddha 2025102045 - Part II Q3: worst-case tpd of simd8 in SIMD_MODE=0 and SIMD_MODE=1 (all outputs drive 20/10 loads)
* POSTLAYOUT netlist

.include models.sp
.include simd8.spice

Vsup vdd 0 DC 1.8        ; supply of the circuit under test (power is measured here)
Vload vddl 0 DC 1.8      ; separate supply for testbench load / helper inverters

* testbench load: inverter Wp/Wn = 20/10 lambda (1.8u/0.9u), L = 2 lambda
.subckt tb_loadinv in vl
Mp out in vl vl CMOSP W=1.8u L=0.18u
Mn out in 0 0 CMOSN W=0.9u L=0.18u
.ends tb_loadinv
.subckt tb_inv in out vl
Mp out in vl vl CMOSP W=1.8u L=0.18u
Mn out in 0 0 CMOSN W=0.9u L=0.18u
.ends tb_inv

Vm0_a0 m0_a0 0 DC 1.8
Vm0_a1 m0_a1 0 DC 1.8
Vm0_a2 m0_a2 0 DC 1.8
Vm0_a3 m0_a3 0 DC 1.8
Vm0_a4 m0_a4 0 DC 1.8
Vm0_a5 m0_a5 0 DC 1.8
Vm0_a6 m0_a6 0 DC 1.8
Vm0_a7 m0_a7 0 DC 1.8
Vm0_b0 m0_b0 0 DC 0
Vm0_b1 m0_b1 0 DC 0
Vm0_b2 m0_b2 0 DC 0
Vm0_b3 m0_b3 0 DC 0
Vm0_b4 m0_b4 0 DC 0
Vm0_b5 m0_b5 0 DC 0
Vm0_b6 m0_b6 0 DC 0
Vm0_b7 m0_b7 0 DC 0
Vm0_c0 m0_c0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Vm0_simd_mode m0_simd_mode 0 DC 0
Xdut_m0 m0_a0 m0_a1 m0_a2 m0_a3 m0_b0 m0_b1 m0_b2 m0_b3 m0_c0 m0_a4 m0_a5 m0_a6 m0_a7 m0_b4 m0_b5 m0_b6 m0_b7 m0_simd_mode m0_s0 m0_s1 m0_s2 m0_s3 m0_c4 m0_s4 m0_s5 m0_s6 m0_s7 m0_c8 vdd 0 simd8
Xld_m0_c4 m0_c4 vddl tb_loadinv
Xld_m0_c8 m0_c8 vddl tb_loadinv
Vm0b_a0 m0b_a0 0 DC 1.8
Vm0b_a1 m0b_a1 0 DC 1.8
Vm0b_a2 m0b_a2 0 DC 1.8
Vm0b_a3 m0b_a3 0 DC 1.8
Vm0b_a4 m0b_a4 0 DC 1.8
Vm0b_a5 m0b_a5 0 DC 1.8
Vm0b_a6 m0b_a6 0 DC 1.8
Vm0b_a7 m0b_a7 0 DC 1.8
Vm0b_b1 m0b_b1 0 DC 0
Vm0b_b2 m0b_b2 0 DC 0
Vm0b_b3 m0b_b3 0 DC 0
Vm0b_b4 m0b_b4 0 DC 0
Vm0b_b5 m0b_b5 0 DC 0
Vm0b_b6 m0b_b6 0 DC 0
Vm0b_b7 m0b_b7 0 DC 0
Vm0b_c0 m0b_c0 0 DC 0
Vm0b_b0 m0b_b0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Vm0b_simd_mode m0b_simd_mode 0 DC 0
Xdut_m0b m0b_a0 m0b_a1 m0b_a2 m0b_a3 m0b_b0 m0b_b1 m0b_b2 m0b_b3 m0b_c0 m0b_a4 m0b_a5 m0b_a6 m0b_a7 m0b_b4 m0b_b5 m0b_b6 m0b_b7 m0b_simd_mode m0b_s0 m0b_s1 m0b_s2 m0b_s3 m0b_c4 m0b_s4 m0b_s5 m0b_s6 m0b_s7 m0b_c8 vdd 0 simd8
Xld_m0b_c4 m0b_c4 vddl tb_loadinv
Xld_m0b_c8 m0b_c8 vddl tb_loadinv
Vm1_a0 m1_a0 0 DC 1.8
Vm1_a1 m1_a1 0 DC 1.8
Vm1_a2 m1_a2 0 DC 1.8
Vm1_a3 m1_a3 0 DC 1.8
Vm1_a4 m1_a4 0 DC 1.8
Vm1_a5 m1_a5 0 DC 1.8
Vm1_a6 m1_a6 0 DC 1.8
Vm1_a7 m1_a7 0 DC 1.8
Vm1_b0 m1_b0 0 DC 0
Vm1_b1 m1_b1 0 DC 0
Vm1_b2 m1_b2 0 DC 0
Vm1_b3 m1_b3 0 DC 0
Vm1_b4 m1_b4 0 DC 0
Vm1_b5 m1_b5 0 DC 0
Vm1_b6 m1_b6 0 DC 0
Vm1_b7 m1_b7 0 DC 0
Vm1_c0 m1_c0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Vm1_simd_mode m1_simd_mode 0 DC 1.8
Xdut_m1 m1_a0 m1_a1 m1_a2 m1_a3 m1_b0 m1_b1 m1_b2 m1_b3 m1_c0 m1_a4 m1_a5 m1_a6 m1_a7 m1_b4 m1_b5 m1_b6 m1_b7 m1_simd_mode m1_s0 m1_s1 m1_s2 m1_s3 m1_c4 m1_s4 m1_s5 m1_s6 m1_s7 m1_c8 vdd 0 simd8
Xld_m1_c4 m1_c4 vddl tb_loadinv
Xld_m1_c8 m1_c8 vddl tb_loadinv
Vm1b_a0 m1b_a0 0 DC 1.8
Vm1b_a1 m1b_a1 0 DC 1.8
Vm1b_a2 m1b_a2 0 DC 1.8
Vm1b_a3 m1b_a3 0 DC 1.8
Vm1b_a4 m1b_a4 0 DC 1.8
Vm1b_a5 m1b_a5 0 DC 1.8
Vm1b_a6 m1b_a6 0 DC 1.8
Vm1b_a7 m1b_a7 0 DC 1.8
Vm1b_b0 m1b_b0 0 DC 0
Vm1b_b1 m1b_b1 0 DC 0
Vm1b_b2 m1b_b2 0 DC 0
Vm1b_b3 m1b_b3 0 DC 0
Vm1b_b5 m1b_b5 0 DC 0
Vm1b_b6 m1b_b6 0 DC 0
Vm1b_b7 m1b_b7 0 DC 0
Vm1b_c0 m1b_c0 0 DC 0
Vm1b_b4 m1b_b4 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Vm1b_simd_mode m1b_simd_mode 0 DC 1.8
Xdut_m1b m1b_a0 m1b_a1 m1b_a2 m1b_a3 m1b_b0 m1b_b1 m1b_b2 m1b_b3 m1b_c0 m1b_a4 m1b_a5 m1b_a6 m1b_a7 m1b_b4 m1b_b5 m1b_b6 m1b_b7 m1b_simd_mode m1b_s0 m1b_s1 m1b_s2 m1b_s3 m1b_c4 m1b_s4 m1b_s5 m1b_s6 m1b_s7 m1b_c8 vdd 0 simd8
Xld_m1b_c4 m1b_c4 vddl tb_loadinv
Xld_m1b_c8 m1b_c8 vddl tb_loadinv

.tran 1p 14000p

.control
set hcopydevtype=postscript
set hcopypscolor=1
set color0=white
set color1=black
set color2=red
set color3=blue
set color4=green
set color5=orange
set color6=magenta
set color7=brown
set color8=violet
set color9=maroon
set color10=turquoise
set color11=sienna
set color12=black
save v(m0_c0) v(m0_c4) v(m0_c8) v(m0_s0) v(m0_s1) v(m0_s2) v(m0_s3) v(m0_s4)
save v(m0_s5) v(m0_s6) v(m0_s7) v(m0b_b0) v(m0b_c4) v(m0b_c8) v(m0b_s0) v(m0b_s1)
save v(m0b_s2) v(m0b_s3) v(m0b_s4) v(m0b_s5) v(m0b_s6) v(m0b_s7) v(m1_c0) v(m1_c4)
save v(m1_c8) v(m1_s0) v(m1_s1) v(m1_s2) v(m1_s3) v(m1_s4) v(m1_s5) v(m1_s6)
save v(m1_s7) v(m1b_b4) v(m1b_c4) v(m1b_c8) v(m1b_s0) v(m1b_s1) v(m1b_s2) v(m1b_s3)
save v(m1b_s4) v(m1b_s5) v(m1b_s6) v(m1b_s7) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran t_m0_s0_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s0) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s0_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s0) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s1_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s1) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s1_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s1) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s2_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s2) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s2_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s2) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s3_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s3) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s3_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s3) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_c4_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_c4) VAL=0.9 RISE=1 TD=1900p
meas tran t_m0_c4_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_c4) VAL=0.9 FALL=1 TD=7900p
meas tran t_m0_s4_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s4) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s4_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s4) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s5_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s5) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s5_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s5) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s6_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s6) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s6_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s6) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_s7_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_s7) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0_s7_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_s7) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0_c8_r TRIG v(m0_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m0_c8) VAL=0.9 RISE=1 TD=1900p
meas tran t_m0_c8_f TRIG v(m0_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m0_c8) VAL=0.9 FALL=1 TD=7900p
meas tran t_m0b_s0_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s0) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s0_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s0) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s1_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s1) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s1_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s1) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s2_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s2) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s2_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s2) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s3_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s3) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s3_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s3) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_c4_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_c4) VAL=0.9 RISE=1 TD=1900p
meas tran t_m0b_c4_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_c4) VAL=0.9 FALL=1 TD=7900p
meas tran t_m0b_s4_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s4) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s4_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s4) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s5_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s5) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s5_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s5) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s6_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s6) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s6_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s6) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_s7_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_s7) VAL=0.9 FALL=1 TD=1900p
meas tran t_m0b_s7_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_s7) VAL=0.9 RISE=1 TD=7900p
meas tran t_m0b_c8_r TRIG v(m0b_b0) VAL=0.9 RISE=1 TD=1900p TARG v(m0b_c8) VAL=0.9 RISE=1 TD=1900p
meas tran t_m0b_c8_f TRIG v(m0b_b0) VAL=0.9 FALL=1 TD=7900p TARG v(m0b_c8) VAL=0.9 FALL=1 TD=7900p
meas tran t_m1_s0_r TRIG v(m1_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m1_s0) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1_s0_f TRIG v(m1_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m1_s0) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1_s1_r TRIG v(m1_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m1_s1) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1_s1_f TRIG v(m1_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m1_s1) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1_s2_r TRIG v(m1_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m1_s2) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1_s2_f TRIG v(m1_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m1_s2) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1_s3_r TRIG v(m1_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m1_s3) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1_s3_f TRIG v(m1_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m1_s3) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1_c4_r TRIG v(m1_c0) VAL=0.9 RISE=1 TD=1900p TARG v(m1_c4) VAL=0.9 RISE=1 TD=1900p
meas tran t_m1_c4_f TRIG v(m1_c0) VAL=0.9 FALL=1 TD=7900p TARG v(m1_c4) VAL=0.9 FALL=1 TD=7900p
meas tran t_m1b_s4_r TRIG v(m1b_b4) VAL=0.9 RISE=1 TD=1900p TARG v(m1b_s4) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1b_s4_f TRIG v(m1b_b4) VAL=0.9 FALL=1 TD=7900p TARG v(m1b_s4) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1b_s5_r TRIG v(m1b_b4) VAL=0.9 RISE=1 TD=1900p TARG v(m1b_s5) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1b_s5_f TRIG v(m1b_b4) VAL=0.9 FALL=1 TD=7900p TARG v(m1b_s5) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1b_s6_r TRIG v(m1b_b4) VAL=0.9 RISE=1 TD=1900p TARG v(m1b_s6) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1b_s6_f TRIG v(m1b_b4) VAL=0.9 FALL=1 TD=7900p TARG v(m1b_s6) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1b_s7_r TRIG v(m1b_b4) VAL=0.9 RISE=1 TD=1900p TARG v(m1b_s7) VAL=0.9 FALL=1 TD=1900p
meas tran t_m1b_s7_f TRIG v(m1b_b4) VAL=0.9 FALL=1 TD=7900p TARG v(m1b_s7) VAL=0.9 RISE=1 TD=7900p
meas tran t_m1b_c8_r TRIG v(m1b_b4) VAL=0.9 RISE=1 TD=1900p TARG v(m1b_c8) VAL=0.9 RISE=1 TD=1900p
meas tran t_m1b_c8_f TRIG v(m1b_b4) VAL=0.9 FALL=1 TD=7900p TARG v(m1b_c8) VAL=0.9 FALL=1 TD=7900p
meas tran iso_s7min MIN v(m1_s7) FROM=2000p TO=14000p
meas tran iso_s4min MIN v(m1_s4) FROM=2000p TO=14000p
meas tran iso_c8max MAX v(m1_c8) FROM=2000p TO=14000p
echo "---- MODE 0 (8-bit), A=0xFF B=0x00, Cin0 toggles  [handout vector]"
echo "  t_m0_s0_r      = $&t_m0_s0_r"
echo "  t_m0_s0_f      = $&t_m0_s0_f"
echo "  t_m0_s1_r      = $&t_m0_s1_r"
echo "  t_m0_s1_f      = $&t_m0_s1_f"
echo "  t_m0_s2_r      = $&t_m0_s2_r"
echo "  t_m0_s2_f      = $&t_m0_s2_f"
echo "  t_m0_s3_r      = $&t_m0_s3_r"
echo "  t_m0_s3_f      = $&t_m0_s3_f"
echo "  t_m0_c4_r      = $&t_m0_c4_r"
echo "  t_m0_c4_f      = $&t_m0_c4_f"
echo "  t_m0_s4_r      = $&t_m0_s4_r"
echo "  t_m0_s4_f      = $&t_m0_s4_f"
echo "  t_m0_s5_r      = $&t_m0_s5_r"
echo "  t_m0_s5_f      = $&t_m0_s5_f"
echo "  t_m0_s6_r      = $&t_m0_s6_r"
echo "  t_m0_s6_f      = $&t_m0_s6_f"
echo "  t_m0_s7_r      = $&t_m0_s7_r"
echo "  t_m0_s7_f      = $&t_m0_s7_f"
echo "  t_m0_c8_r      = $&t_m0_c8_r"
echo "  t_m0_c8_f      = $&t_m0_c8_f"
let tpd_m0 = t_m0_s0_r
let tpd_m0 = (tpd_m0 + t_m0_s0_f + abs(tpd_m0 - t_m0_s0_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s1_r + abs(tpd_m0 - t_m0_s1_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s1_f + abs(tpd_m0 - t_m0_s1_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s2_r + abs(tpd_m0 - t_m0_s2_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s2_f + abs(tpd_m0 - t_m0_s2_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s3_r + abs(tpd_m0 - t_m0_s3_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s3_f + abs(tpd_m0 - t_m0_s3_f))/2
let tpd_m0 = (tpd_m0 + t_m0_c4_r + abs(tpd_m0 - t_m0_c4_r))/2
let tpd_m0 = (tpd_m0 + t_m0_c4_f + abs(tpd_m0 - t_m0_c4_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s4_r + abs(tpd_m0 - t_m0_s4_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s4_f + abs(tpd_m0 - t_m0_s4_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s5_r + abs(tpd_m0 - t_m0_s5_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s5_f + abs(tpd_m0 - t_m0_s5_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s6_r + abs(tpd_m0 - t_m0_s6_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s6_f + abs(tpd_m0 - t_m0_s6_f))/2
let tpd_m0 = (tpd_m0 + t_m0_s7_r + abs(tpd_m0 - t_m0_s7_r))/2
let tpd_m0 = (tpd_m0 + t_m0_s7_f + abs(tpd_m0 - t_m0_s7_f))/2
let tpd_m0 = (tpd_m0 + t_m0_c8_r + abs(tpd_m0 - t_m0_c8_r))/2
let tpd_m0 = (tpd_m0 + t_m0_c8_f + abs(tpd_m0 - t_m0_c8_f))/2
echo "  == worst = $&tpd_m0"
echo "---- MODE 0 (8-bit), A=0xFF B=0x00 Cin0=0, b0 toggles"
echo "  t_m0b_s0_r     = $&t_m0b_s0_r"
echo "  t_m0b_s0_f     = $&t_m0b_s0_f"
echo "  t_m0b_s1_r     = $&t_m0b_s1_r"
echo "  t_m0b_s1_f     = $&t_m0b_s1_f"
echo "  t_m0b_s2_r     = $&t_m0b_s2_r"
echo "  t_m0b_s2_f     = $&t_m0b_s2_f"
echo "  t_m0b_s3_r     = $&t_m0b_s3_r"
echo "  t_m0b_s3_f     = $&t_m0b_s3_f"
echo "  t_m0b_c4_r     = $&t_m0b_c4_r"
echo "  t_m0b_c4_f     = $&t_m0b_c4_f"
echo "  t_m0b_s4_r     = $&t_m0b_s4_r"
echo "  t_m0b_s4_f     = $&t_m0b_s4_f"
echo "  t_m0b_s5_r     = $&t_m0b_s5_r"
echo "  t_m0b_s5_f     = $&t_m0b_s5_f"
echo "  t_m0b_s6_r     = $&t_m0b_s6_r"
echo "  t_m0b_s6_f     = $&t_m0b_s6_f"
echo "  t_m0b_s7_r     = $&t_m0b_s7_r"
echo "  t_m0b_s7_f     = $&t_m0b_s7_f"
echo "  t_m0b_c8_r     = $&t_m0b_c8_r"
echo "  t_m0b_c8_f     = $&t_m0b_c8_f"
let tpd_m0b = t_m0b_s0_r
let tpd_m0b = (tpd_m0b + t_m0b_s0_f + abs(tpd_m0b - t_m0b_s0_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s1_r + abs(tpd_m0b - t_m0b_s1_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s1_f + abs(tpd_m0b - t_m0b_s1_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s2_r + abs(tpd_m0b - t_m0b_s2_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s2_f + abs(tpd_m0b - t_m0b_s2_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s3_r + abs(tpd_m0b - t_m0b_s3_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s3_f + abs(tpd_m0b - t_m0b_s3_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_c4_r + abs(tpd_m0b - t_m0b_c4_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_c4_f + abs(tpd_m0b - t_m0b_c4_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s4_r + abs(tpd_m0b - t_m0b_s4_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s4_f + abs(tpd_m0b - t_m0b_s4_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s5_r + abs(tpd_m0b - t_m0b_s5_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s5_f + abs(tpd_m0b - t_m0b_s5_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s6_r + abs(tpd_m0b - t_m0b_s6_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s6_f + abs(tpd_m0b - t_m0b_s6_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_s7_r + abs(tpd_m0b - t_m0b_s7_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_s7_f + abs(tpd_m0b - t_m0b_s7_f))/2
let tpd_m0b = (tpd_m0b + t_m0b_c8_r + abs(tpd_m0b - t_m0b_c8_r))/2
let tpd_m0b = (tpd_m0b + t_m0b_c8_f + abs(tpd_m0b - t_m0b_c8_f))/2
echo "  == worst = $&tpd_m0b"
echo "---- MODE 1 (2x4-bit), A=0xFF B=0x00, Cin0 toggles  (CLA0 path)"
echo "  t_m1_s0_r      = $&t_m1_s0_r"
echo "  t_m1_s0_f      = $&t_m1_s0_f"
echo "  t_m1_s1_r      = $&t_m1_s1_r"
echo "  t_m1_s1_f      = $&t_m1_s1_f"
echo "  t_m1_s2_r      = $&t_m1_s2_r"
echo "  t_m1_s2_f      = $&t_m1_s2_f"
echo "  t_m1_s3_r      = $&t_m1_s3_r"
echo "  t_m1_s3_f      = $&t_m1_s3_f"
echo "  t_m1_c4_r      = $&t_m1_c4_r"
echo "  t_m1_c4_f      = $&t_m1_c4_f"
let tpd_m1 = t_m1_s0_r
let tpd_m1 = (tpd_m1 + t_m1_s0_f + abs(tpd_m1 - t_m1_s0_f))/2
let tpd_m1 = (tpd_m1 + t_m1_s1_r + abs(tpd_m1 - t_m1_s1_r))/2
let tpd_m1 = (tpd_m1 + t_m1_s1_f + abs(tpd_m1 - t_m1_s1_f))/2
let tpd_m1 = (tpd_m1 + t_m1_s2_r + abs(tpd_m1 - t_m1_s2_r))/2
let tpd_m1 = (tpd_m1 + t_m1_s2_f + abs(tpd_m1 - t_m1_s2_f))/2
let tpd_m1 = (tpd_m1 + t_m1_s3_r + abs(tpd_m1 - t_m1_s3_r))/2
let tpd_m1 = (tpd_m1 + t_m1_s3_f + abs(tpd_m1 - t_m1_s3_f))/2
let tpd_m1 = (tpd_m1 + t_m1_c4_r + abs(tpd_m1 - t_m1_c4_r))/2
let tpd_m1 = (tpd_m1 + t_m1_c4_f + abs(tpd_m1 - t_m1_c4_f))/2
echo "  == worst = $&tpd_m1"
echo "---- MODE 1 (2x4-bit), A=0xFF B=0x00 Cin0=0, b4 toggles (CLA1 path)"
echo "  t_m1b_s4_r     = $&t_m1b_s4_r"
echo "  t_m1b_s4_f     = $&t_m1b_s4_f"
echo "  t_m1b_s5_r     = $&t_m1b_s5_r"
echo "  t_m1b_s5_f     = $&t_m1b_s5_f"
echo "  t_m1b_s6_r     = $&t_m1b_s6_r"
echo "  t_m1b_s6_f     = $&t_m1b_s6_f"
echo "  t_m1b_s7_r     = $&t_m1b_s7_r"
echo "  t_m1b_s7_f     = $&t_m1b_s7_f"
echo "  t_m1b_c8_r     = $&t_m1b_c8_r"
echo "  t_m1b_c8_f     = $&t_m1b_c8_f"
let tpd_m1b = t_m1b_s4_r
let tpd_m1b = (tpd_m1b + t_m1b_s4_f + abs(tpd_m1b - t_m1b_s4_f))/2
let tpd_m1b = (tpd_m1b + t_m1b_s5_r + abs(tpd_m1b - t_m1b_s5_r))/2
let tpd_m1b = (tpd_m1b + t_m1b_s5_f + abs(tpd_m1b - t_m1b_s5_f))/2
let tpd_m1b = (tpd_m1b + t_m1b_s6_r + abs(tpd_m1b - t_m1b_s6_r))/2
let tpd_m1b = (tpd_m1b + t_m1b_s6_f + abs(tpd_m1b - t_m1b_s6_f))/2
let tpd_m1b = (tpd_m1b + t_m1b_s7_r + abs(tpd_m1b - t_m1b_s7_r))/2
let tpd_m1b = (tpd_m1b + t_m1b_s7_f + abs(tpd_m1b - t_m1b_s7_f))/2
let tpd_m1b = (tpd_m1b + t_m1b_c8_r + abs(tpd_m1b - t_m1b_c8_r))/2
let tpd_m1b = (tpd_m1b + t_m1b_c8_f + abs(tpd_m1b - t_m1b_c8_f))/2
echo "  == worst = $&tpd_m1b"
let tpd_mode0 = tpd_m0
let tpd_mode0 = (tpd_mode0 + tpd_m0b + abs(tpd_mode0 - tpd_m0b))/2
let tpd_mode1 = tpd_m1
let tpd_mode1 = (tpd_mode1 + tpd_m1b + abs(tpd_mode1 - tpd_m1b))/2
echo "================ Q3 summary ================"
echo "  tpd SIMD_MODE=0 (handout Cin0 vector) = $&tpd_m0"
echo "  tpd SIMD_MODE=0 (worst of both vectors) = $&tpd_mode0"
echo "  tpd SIMD_MODE=1 (worst of CLA0 / CLA1)  = $&tpd_mode1"
echo "  mode-1 isolation: min v(s7) = $&iso_s7min  min v(s4) = $&iso_s4min  max v(c8) = $&iso_c8max"
echo "  (S4..S7 must stay at 1.8 V and C8 at 0 V while Cin0 toggles in mode 1)"
set curplottitle=Sraddha-2025102045-PartII-Q3-SIMD8-mode0-Cin0-toggle-PostLayout
plot v(m0_c0) v(m0_s0)+2 v(m0_s1)+4 v(m0_s2)+6 v(m0_s3)+8 v(m0_c4)+10 v(m0_s4)+12 v(m0_s5)+14 v(m0_s6)+16 v(m0_s7)+18 v(m0_c8)+20
hardcopy Sraddha_2025102045_PartII_Q3_SIMD8_mode0_Cin0_toggle_PostLayout.eps v(m0_c0) v(m0_s0)+2 v(m0_s1)+4 v(m0_s2)+6 v(m0_s3)+8 v(m0_c4)+10 v(m0_s4)+12 v(m0_s5)+14 v(m0_s6)+16 v(m0_s7)+18 v(m0_c8)+20
set curplottitle=Sraddha-2025102045-PartII-Q3-SIMD8-mode1-Cin0-toggle-isolation-PostLayout
plot v(m1_c0) v(m1_s0)+2 v(m1_s1)+4 v(m1_s2)+6 v(m1_s3)+8 v(m1_c4)+10 v(m1_s4)+12 v(m1_s5)+14 v(m1_s6)+16 v(m1_s7)+18 v(m1_c8)+20
hardcopy Sraddha_2025102045_PartII_Q3_SIMD8_mode1_Cin0_toggle_isolation_PostLayout.eps v(m1_c0) v(m1_s0)+2 v(m1_s1)+4 v(m1_s2)+6 v(m1_s3)+8 v(m1_c4)+10 v(m1_s4)+12 v(m1_s5)+14 v(m1_s6)+16 v(m1_s7)+18 v(m1_c8)+20
set curplottitle=Sraddha-2025102045-PartII-Q3-SIMD8-mode1-b4-toggle-PostLayout
plot v(m1b_b4) v(m1b_s0)+2 v(m1b_s1)+4 v(m1b_s2)+6 v(m1b_s3)+8 v(m1b_c4)+10 v(m1b_s4)+12 v(m1b_s5)+14 v(m1b_s6)+16 v(m1b_s7)+18 v(m1b_c8)+20
hardcopy Sraddha_2025102045_PartII_Q3_SIMD8_mode1_b4_toggle_PostLayout.eps v(m1b_b4) v(m1b_s0)+2 v(m1b_s1)+4 v(m1b_s2)+6 v(m1b_s3)+8 v(m1b_c4)+10 v(m1b_s4)+12 v(m1b_s5)+14 v(m1b_s6)+16 v(m1b_s7)+18 v(m1b_c8)+20
.endc
.end
