* p2_q4a_delay_penalty.sp
* Sraddha 2025102045 - Part II Q4a: delay penalty, baseline 8-bit CLA (base8) vs SIMD adder in mode 0 (simd8), A=0xFF B=0x00 Cin0 toggling
* POSTLAYOUT netlist

.include models.sp
.include base8.spice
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

Vbs_a0 bs_a0 0 DC 1.8
Vbs_a1 bs_a1 0 DC 1.8
Vbs_a2 bs_a2 0 DC 1.8
Vbs_a3 bs_a3 0 DC 1.8
Vbs_a4 bs_a4 0 DC 1.8
Vbs_a5 bs_a5 0 DC 1.8
Vbs_a6 bs_a6 0 DC 1.8
Vbs_a7 bs_a7 0 DC 1.8
Vbs_b0 bs_b0 0 DC 0
Vbs_b1 bs_b1 0 DC 0
Vbs_b2 bs_b2 0 DC 0
Vbs_b3 bs_b3 0 DC 0
Vbs_b4 bs_b4 0 DC 0
Vbs_b5 bs_b5 0 DC 0
Vbs_b6 bs_b6 0 DC 0
Vbs_b7 bs_b7 0 DC 0
Vbs_c0 bs_c0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Xdut_bs bs_a0 bs_a1 bs_a2 bs_a3 bs_b0 bs_b1 bs_b2 bs_b3 bs_c0 bs_a4 bs_a5 bs_a6 bs_a7 bs_b4 bs_b5 bs_b6 bs_b7 bs_s0 bs_s1 bs_s2 bs_s3 bs_c4 bs_s4 bs_s5 bs_s6 bs_s7 bs_c8 vdd 0 base8
Xld_bs_c4 bs_c4 vddl tb_loadinv
Xld_bs_c8 bs_c8 vddl tb_loadinv
Vsm_a0 sm_a0 0 DC 1.8
Vsm_a1 sm_a1 0 DC 1.8
Vsm_a2 sm_a2 0 DC 1.8
Vsm_a3 sm_a3 0 DC 1.8
Vsm_a4 sm_a4 0 DC 1.8
Vsm_a5 sm_a5 0 DC 1.8
Vsm_a6 sm_a6 0 DC 1.8
Vsm_a7 sm_a7 0 DC 1.8
Vsm_b0 sm_b0 0 DC 0
Vsm_b1 sm_b1 0 DC 0
Vsm_b2 sm_b2 0 DC 0
Vsm_b3 sm_b3 0 DC 0
Vsm_b4 sm_b4 0 DC 0
Vsm_b5 sm_b5 0 DC 0
Vsm_b6 sm_b6 0 DC 0
Vsm_b7 sm_b7 0 DC 0
Vsm_c0 sm_c0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  7975p 1.8  8025p 0
+ )
Vsm_simd_mode sm_simd_mode 0 DC 0
Xdut_sm sm_a0 sm_a1 sm_a2 sm_a3 sm_b0 sm_b1 sm_b2 sm_b3 sm_c0 sm_a4 sm_a5 sm_a6 sm_a7 sm_b4 sm_b5 sm_b6 sm_b7 sm_simd_mode sm_s0 sm_s1 sm_s2 sm_s3 sm_c4 sm_s4 sm_s5 sm_s6 sm_s7 sm_c8 vdd 0 simd8
Xld_sm_c4 sm_c4 vddl tb_loadinv
Xld_sm_c8 sm_c8 vddl tb_loadinv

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
save v(bs_c0) v(bs_c4) v(bs_c8) v(bs_s0) v(bs_s1) v(bs_s2) v(bs_s3) v(bs_s4)
save v(bs_s5) v(bs_s6) v(bs_s7) v(sm_c0) v(sm_c4) v(sm_c8) v(sm_s0) v(sm_s1)
save v(sm_s2) v(sm_s3) v(sm_s4) v(sm_s5) v(sm_s6) v(sm_s7) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran t_bs_s0_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s0) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s0_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s0) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s1_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s1) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s1_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s1) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s2_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s2) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s2_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s2) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s3_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s3) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s3_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s3) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_c4_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_c4) VAL=0.9 RISE=1 TD=1900p
meas tran t_bs_c4_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_c4) VAL=0.9 FALL=1 TD=7900p
meas tran t_bs_s4_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s4) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s4_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s4) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s5_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s5) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s5_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s5) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s6_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s6) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s6_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s6) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_s7_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_s7) VAL=0.9 FALL=1 TD=1900p
meas tran t_bs_s7_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_s7) VAL=0.9 RISE=1 TD=7900p
meas tran t_bs_c8_r TRIG v(bs_c0) VAL=0.9 RISE=1 TD=1900p TARG v(bs_c8) VAL=0.9 RISE=1 TD=1900p
meas tran t_bs_c8_f TRIG v(bs_c0) VAL=0.9 FALL=1 TD=7900p TARG v(bs_c8) VAL=0.9 FALL=1 TD=7900p
meas tran t_sm_s0_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s0) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s0_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s0) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s1_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s1) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s1_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s1) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s2_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s2) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s2_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s2) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s3_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s3) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s3_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s3) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_c4_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_c4) VAL=0.9 RISE=1 TD=1900p
meas tran t_sm_c4_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_c4) VAL=0.9 FALL=1 TD=7900p
meas tran t_sm_s4_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s4) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s4_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s4) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s5_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s5) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s5_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s5) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s6_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s6) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s6_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s6) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_s7_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_s7) VAL=0.9 FALL=1 TD=1900p
meas tran t_sm_s7_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_s7) VAL=0.9 RISE=1 TD=7900p
meas tran t_sm_c8_r TRIG v(sm_c0) VAL=0.9 RISE=1 TD=1900p TARG v(sm_c8) VAL=0.9 RISE=1 TD=1900p
meas tran t_sm_c8_f TRIG v(sm_c0) VAL=0.9 FALL=1 TD=7900p TARG v(sm_c8) VAL=0.9 FALL=1 TD=7900p
echo "---- BASELINE base8: all Cin0 arcs"
echo "  t_bs_s0_r    = $&t_bs_s0_r"
echo "  t_bs_s0_f    = $&t_bs_s0_f"
echo "  t_bs_s1_r    = $&t_bs_s1_r"
echo "  t_bs_s1_f    = $&t_bs_s1_f"
echo "  t_bs_s2_r    = $&t_bs_s2_r"
echo "  t_bs_s2_f    = $&t_bs_s2_f"
echo "  t_bs_s3_r    = $&t_bs_s3_r"
echo "  t_bs_s3_f    = $&t_bs_s3_f"
echo "  t_bs_c4_r    = $&t_bs_c4_r"
echo "  t_bs_c4_f    = $&t_bs_c4_f"
echo "  t_bs_s4_r    = $&t_bs_s4_r"
echo "  t_bs_s4_f    = $&t_bs_s4_f"
echo "  t_bs_s5_r    = $&t_bs_s5_r"
echo "  t_bs_s5_f    = $&t_bs_s5_f"
echo "  t_bs_s6_r    = $&t_bs_s6_r"
echo "  t_bs_s6_f    = $&t_bs_s6_f"
echo "  t_bs_s7_r    = $&t_bs_s7_r"
echo "  t_bs_s7_f    = $&t_bs_s7_f"
echo "  t_bs_c8_r    = $&t_bs_c8_r"
echo "  t_bs_c8_f    = $&t_bs_c8_f"
let worst_bs = t_bs_s0_r
let worst_bs = (worst_bs + t_bs_s0_f + abs(worst_bs - t_bs_s0_f))/2
let worst_bs = (worst_bs + t_bs_s1_r + abs(worst_bs - t_bs_s1_r))/2
let worst_bs = (worst_bs + t_bs_s1_f + abs(worst_bs - t_bs_s1_f))/2
let worst_bs = (worst_bs + t_bs_s2_r + abs(worst_bs - t_bs_s2_r))/2
let worst_bs = (worst_bs + t_bs_s2_f + abs(worst_bs - t_bs_s2_f))/2
let worst_bs = (worst_bs + t_bs_s3_r + abs(worst_bs - t_bs_s3_r))/2
let worst_bs = (worst_bs + t_bs_s3_f + abs(worst_bs - t_bs_s3_f))/2
let worst_bs = (worst_bs + t_bs_c4_r + abs(worst_bs - t_bs_c4_r))/2
let worst_bs = (worst_bs + t_bs_c4_f + abs(worst_bs - t_bs_c4_f))/2
let worst_bs = (worst_bs + t_bs_s4_r + abs(worst_bs - t_bs_s4_r))/2
let worst_bs = (worst_bs + t_bs_s4_f + abs(worst_bs - t_bs_s4_f))/2
let worst_bs = (worst_bs + t_bs_s5_r + abs(worst_bs - t_bs_s5_r))/2
let worst_bs = (worst_bs + t_bs_s5_f + abs(worst_bs - t_bs_s5_f))/2
let worst_bs = (worst_bs + t_bs_s6_r + abs(worst_bs - t_bs_s6_r))/2
let worst_bs = (worst_bs + t_bs_s6_f + abs(worst_bs - t_bs_s6_f))/2
let worst_bs = (worst_bs + t_bs_s7_r + abs(worst_bs - t_bs_s7_r))/2
let worst_bs = (worst_bs + t_bs_s7_f + abs(worst_bs - t_bs_s7_f))/2
let worst_bs = (worst_bs + t_bs_c8_r + abs(worst_bs - t_bs_c8_r))/2
let worst_bs = (worst_bs + t_bs_c8_f + abs(worst_bs - t_bs_c8_f))/2
echo "---- SIMD simd8, SIMD_MODE=0: all Cin0 arcs"
echo "  t_sm_s0_r    = $&t_sm_s0_r"
echo "  t_sm_s0_f    = $&t_sm_s0_f"
echo "  t_sm_s1_r    = $&t_sm_s1_r"
echo "  t_sm_s1_f    = $&t_sm_s1_f"
echo "  t_sm_s2_r    = $&t_sm_s2_r"
echo "  t_sm_s2_f    = $&t_sm_s2_f"
echo "  t_sm_s3_r    = $&t_sm_s3_r"
echo "  t_sm_s3_f    = $&t_sm_s3_f"
echo "  t_sm_c4_r    = $&t_sm_c4_r"
echo "  t_sm_c4_f    = $&t_sm_c4_f"
echo "  t_sm_s4_r    = $&t_sm_s4_r"
echo "  t_sm_s4_f    = $&t_sm_s4_f"
echo "  t_sm_s5_r    = $&t_sm_s5_r"
echo "  t_sm_s5_f    = $&t_sm_s5_f"
echo "  t_sm_s6_r    = $&t_sm_s6_r"
echo "  t_sm_s6_f    = $&t_sm_s6_f"
echo "  t_sm_s7_r    = $&t_sm_s7_r"
echo "  t_sm_s7_f    = $&t_sm_s7_f"
echo "  t_sm_c8_r    = $&t_sm_c8_r"
echo "  t_sm_c8_f    = $&t_sm_c8_f"
let worst_sm = t_sm_s0_r
let worst_sm = (worst_sm + t_sm_s0_f + abs(worst_sm - t_sm_s0_f))/2
let worst_sm = (worst_sm + t_sm_s1_r + abs(worst_sm - t_sm_s1_r))/2
let worst_sm = (worst_sm + t_sm_s1_f + abs(worst_sm - t_sm_s1_f))/2
let worst_sm = (worst_sm + t_sm_s2_r + abs(worst_sm - t_sm_s2_r))/2
let worst_sm = (worst_sm + t_sm_s2_f + abs(worst_sm - t_sm_s2_f))/2
let worst_sm = (worst_sm + t_sm_s3_r + abs(worst_sm - t_sm_s3_r))/2
let worst_sm = (worst_sm + t_sm_s3_f + abs(worst_sm - t_sm_s3_f))/2
let worst_sm = (worst_sm + t_sm_c4_r + abs(worst_sm - t_sm_c4_r))/2
let worst_sm = (worst_sm + t_sm_c4_f + abs(worst_sm - t_sm_c4_f))/2
let worst_sm = (worst_sm + t_sm_s4_r + abs(worst_sm - t_sm_s4_r))/2
let worst_sm = (worst_sm + t_sm_s4_f + abs(worst_sm - t_sm_s4_f))/2
let worst_sm = (worst_sm + t_sm_s5_r + abs(worst_sm - t_sm_s5_r))/2
let worst_sm = (worst_sm + t_sm_s5_f + abs(worst_sm - t_sm_s5_f))/2
let worst_sm = (worst_sm + t_sm_s6_r + abs(worst_sm - t_sm_s6_r))/2
let worst_sm = (worst_sm + t_sm_s6_f + abs(worst_sm - t_sm_s6_f))/2
let worst_sm = (worst_sm + t_sm_s7_r + abs(worst_sm - t_sm_s7_r))/2
let worst_sm = (worst_sm + t_sm_s7_f + abs(worst_sm - t_sm_s7_f))/2
let worst_sm = (worst_sm + t_sm_c8_r + abs(worst_sm - t_sm_c8_r))/2
let worst_sm = (worst_sm + t_sm_c8_f + abs(worst_sm - t_sm_c8_f))/2
let dtpd = t_sm_s7_r - t_bs_s7_r
let dpct = 100*dtpd/t_bs_s7_r
let dtpd_f = t_sm_s7_f - t_bs_s7_f
let dpct_f = 100*dtpd_f/t_bs_s7_f
let dworst = worst_sm - worst_bs
let dworst_pct = 100*dworst/worst_bs
echo "================ Q4a delay penalty (handout: Cin0 0to1, measured to S7) ================"
echo "  tpd baseline  Cin0 rise to S7 fall = $&t_bs_s7_r"
echo "  tpd SIMD m0   Cin0 rise to S7 fall = $&t_sm_s7_r"
echo "  delay penalty = $&dtpd s  =  $&dpct %"
echo "  (other edge, Cin0 fall to S7 rise: penalty $&dtpd_f s = $&dpct_f %)"
echo "  worst over all outputs: baseline $&worst_bs  SIMD $&worst_sm  to $&dworst s = $&dworst_pct %"
set curplottitle=Sraddha-2025102045-PartII-Q4a-delay-penalty-Cin0-S7-PostLayout
plot v(bs_c0) v(bs_s7) v(sm_s7) v(bs_c4)+2 v(sm_c4)+2 v(bs_c8)+4 v(sm_c8)+4
hardcopy Sraddha_2025102045_PartII_Q4a_delay_penalty_Cin0_S7_PostLayout.eps v(bs_c0) v(bs_s7) v(sm_s7) v(bs_c4)+2 v(sm_c4)+2 v(bs_c8)+4 v(sm_c8)+4
set curplottitle=Sraddha-2025102045-PartII-Q4a-delay-penalty-Cin0-rise-zoom-PostLayout
plot v(bs_c0) v(bs_s7) v(sm_s7) xlimit 1900p 4500p
hardcopy Sraddha_2025102045_PartII_Q4a_delay_penalty_Cin0_rise_zoom_PostLayout.eps v(bs_c0) v(bs_s7) v(sm_s7) xlimit 1900p 4500p
.endc
.end
