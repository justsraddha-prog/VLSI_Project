* p2_q4b_power_simd8_clk_mode0.sp
* Sraddha 2025102045 - Part II Q4b/Q4c: Pavg of simd8_clk_mode0 over 10 cycles at Tclk = 1400 ps (same stimulus for all three), EDP = Pavg x tpd^2
* PRELAYOUT netlist

.include models.sp
.include lib_pre.sp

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

Va0 a0 0 PWL(
+ 0p 1.8  11875p 1.8  11925p 0  13275p 0  13325p 1.8  17475p 1.8
+ 17525p 0  18875p 0  18925p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  11875p 1.8  11925p 0  13275p 0  13325p 1.8  14675p 1.8
+ 14725p 0  18875p 0  18925p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 1.8  11875p 1.8  11925p 0  13275p 0  13325p 1.8  17475p 1.8
+ 17525p 0  18875p 0  18925p 1.8
+ )
Va3 a3 0 PWL(
+ 0p 1.8  11875p 1.8  11925p 0  13275p 0  13325p 1.8  14675p 1.8
+ 14725p 0  17475p 0  17525p 1.8
+ )
Va4 a4 0 PWL(
+ 0p 1.8  10475p 1.8  10525p 0  13275p 0  13325p 1.8  17475p 1.8
+ 17525p 0  18875p 0  18925p 1.8
+ )
Va5 a5 0 PWL(
+ 0p 1.8  10475p 1.8  10525p 0  13275p 0  13325p 1.8  14675p 1.8
+ 14725p 0  18875p 0  18925p 1.8
+ )
Va6 a6 0 PWL(
+ 0p 1.8  10475p 1.8  10525p 0  13275p 0  13325p 1.8  17475p 1.8
+ 17525p 0  18875p 0  18925p 1.8
+ )
Va7 a7 0 PWL(
+ 0p 1.8  10475p 1.8  10525p 0  13275p 0  13325p 1.8  14675p 1.8
+ 14725p 0  17475p 0  17525p 1.8  18875p 1.8  18925p 0
+ )
Vb0 b0 0 PWL(
+ 0p 0  6275p 0  6325p 1.8  7675p 1.8  7725p 0  10475p 0
+ 10525p 1.8  11875p 1.8  11925p 0  13275p 0  13325p 1.8  14675p 1.8
+ 14725p 0
+ )
Vb1 b1 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  17475p 1.8  17525p 0
+ )
Vb2 b2 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  14675p 1.8  14725p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  18875p 1.8  18925p 0
+ )
Vb4 b4 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  14675p 1.8  14725p 0
+ )
Vb5 b5 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  17475p 1.8  17525p 0
+ )
Vb6 b6 0 PWL(
+ 0p 0  13275p 0  13325p 1.8  14675p 1.8  14725p 0
+ )
Vb7 b7 0 PWL(
+ 0p 0  13275p 0  13325p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  3475p 0  3525p 1.8  4875p 1.8  4925p 0  9075p 0
+ 9125p 1.8  10475p 1.8  10525p 0  13275p 0  13325p 1.8  16075p 1.8
+ 16125p 0  18875p 0  18925p 1.8
+ )
Vclk clk 0 PULSE(0 1.8 2775p 50p 50p 650p 1400p)
Vsimd_mode simd_mode 0 PWL(
+ 0p 0
+ )
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk a4 a5 a6 a7 b4 b5 b6 b7 simd_mode s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 vdd 0 simd8_clk
Xld_c4 c4 vddl tb_loadinv
Xld_c8 c8 vddl tb_loadinv
Vstrb_pwr strb_pwr 0 PWL(
+ 0p 0  4970p 0  4975p 1  5455p 1  5460p 0  6370p 0
+ 6375p 1  6855p 1  6860p 0  7770p 0  7775p 1  8255p 1
+ 8260p 0  9170p 0  9175p 1  9655p 1  9660p 0  10570p 0
+ 10575p 1  11055p 1  11060p 0  11970p 0  11975p 1  12455p 1
+ 12460p 0  13370p 0  13375p 1  13855p 1  13860p 0  14770p 0
+ 14775p 1  15255p 1  15260p 0  16170p 0  16175p 1  16655p 1
+ 16660p 0  17570p 0  17575p 1  18055p 1  18060p 0  18970p 0
+ 18975p 1  19455p 1  19460p 0  20370p 0  20375p 1  20855p 1
+ 20860p 0  21770p 0  21775p 1  22255p 1  22260p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s0 chk_s0 0 V = v(strb_pwr) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_pwr) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_pwr) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s3 chk_s3 0 V = v(strb_pwr) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 0  5630p 0  5631p 1.8  7030p 1.8  7031p 0  8430p 0
+ 8431p 1.8  9830p 1.8  9831p 0  11230p 0  11231p 1.8  14030p 1.8
+ 14031p 0  15430p 0  15431p 1.8  18230p 1.8  18231p 0  19630p 0
+ 19631p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_pwr) * u(abs(v(c4) - v(exp_c4)) - 0.9)
Vexp_s4 exp_s4 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  12630p 0
+ 12631p 1.8  14030p 1.8  14031p 0  15430p 0  15431p 1.8  16830p 1.8
+ 16831p 0  18230p 0  18231p 1.8  21030p 1.8  21031p 0
+ )
Bchk_s4 chk_s4 0 V = v(strb_pwr) * u(abs(v(s4) - v(exp_s4)) - 0.9)
Vexp_s5 exp_s5 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s5 chk_s5 0 V = v(strb_pwr) * u(abs(v(s5) - v(exp_s5)) - 0.9)
Vexp_s6 exp_s6 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s6 chk_s6 0 V = v(strb_pwr) * u(abs(v(s6) - v(exp_s6)) - 0.9)
Vexp_s7 exp_s7 0 PWL(
+ 0p 1.8  5630p 1.8  5631p 0  7030p 0  7031p 1.8  8430p 1.8
+ 8431p 0  9830p 0  9831p 1.8  11230p 1.8  11231p 0  15430p 0
+ 15431p 1.8  16830p 1.8  16831p 0  18230p 0  18231p 1.8  19630p 1.8
+ 19631p 0
+ )
Bchk_s7 chk_s7 0 V = v(strb_pwr) * u(abs(v(s7) - v(exp_s7)) - 0.9)
Vexp_c8 exp_c8 0 PWL(
+ 0p 0  5630p 0  5631p 1.8  7030p 1.8  7031p 0  8430p 0
+ 8431p 1.8  9830p 1.8  9831p 0  11230p 0  11231p 1.8  12630p 1.8
+ 12631p 0  15430p 0  15431p 1.8  18230p 1.8  18231p 0  19630p 0
+ 19631p 1.8
+ )
Bchk_c8 chk_c8 0 V = v(strb_pwr) * u(abs(v(c8) - v(exp_c8)) - 0.9)

.tran 2p 23800p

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
save v(a0) v(a1) v(a2) v(a3) v(a4) v(a5) v(a6) v(a7)
save v(b0) v(b1) v(b2) v(b3) v(b4) v(b5) v(b6) v(b7)
save v(c0) v(c4) v(c8) v(chk_c4) v(chk_c8) v(chk_s0) v(chk_s1) v(chk_s2)
save v(chk_s3) v(chk_s4) v(chk_s5) v(chk_s6) v(chk_s7) v(clk) v(exp_c4) v(exp_c8)
save v(exp_s0) v(exp_s1) v(exp_s2) v(exp_s3) v(exp_s4) v(exp_s5) v(exp_s6) v(exp_s7)
save v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7)
save v(simd_mode) v(strb_pwr) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran err_s0 MAX v(chk_s0)
meas tran int_s0 INTEG v(chk_s0)
meas tran err_s1 MAX v(chk_s1)
meas tran int_s1 INTEG v(chk_s1)
meas tran err_s2 MAX v(chk_s2)
meas tran int_s2 INTEG v(chk_s2)
meas tran err_s3 MAX v(chk_s3)
meas tran int_s3 INTEG v(chk_s3)
meas tran err_c4 MAX v(chk_c4)
meas tran int_c4 INTEG v(chk_c4)
meas tran err_s4 MAX v(chk_s4)
meas tran int_s4 INTEG v(chk_s4)
meas tran err_s5 MAX v(chk_s5)
meas tran int_s5 INTEG v(chk_s5)
meas tran err_s6 MAX v(chk_s6)
meas tran int_s6 INTEG v(chk_s6)
meas tran err_s7 MAX v(chk_s7)
meas tran int_s7 INTEG v(chk_s7)
meas tran err_c8 MAX v(chk_c8)
meas tran int_c8 INTEG v(chk_c8)
meas tran iavg AVG i(vsup) FROM=4200p TO=18200p
* ---- functional check 'pwr': 13 sampled vectors x 10 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_pwr = 99
let nfail_pwr = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5) + (err_s4 gt 0.5) + (err_s5 gt 0.5) + (err_s6 gt 0.5) + (err_s7 gt 0.5) + (err_c8 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK pwr: 13 vectors, outputs s0 s1 s2 s3 c4 s4 s5 s6 s7 c8"
let nbad_s0 = int_s0 / 4.85e-10
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 4.85e-10
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 4.85e-10
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 4.85e-10
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 4.85e-10
echo "  c4    : wrong samples = $&nbad_c4"
let nbad_s4 = int_s4 / 4.85e-10
echo "  s4    : wrong samples = $&nbad_s4"
let nbad_s5 = int_s5 / 4.85e-10
echo "  s5    : wrong samples = $&nbad_s5"
let nbad_s6 = int_s6 / 4.85e-10
echo "  s6    : wrong samples = $&nbad_s6"
let nbad_s7 = int_s7 / 4.85e-10
echo "  s7    : wrong samples = $&nbad_s7"
let nbad_c8 = int_c8 / 4.85e-10
echo "  c8    : wrong samples = $&nbad_c8"
if nfail_pwr lt 0.5
  echo "  RESULT pwr: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT pwr: FAIL in $&nfail_pwr output(s)"
end
let pavg = -1.8*iavg
let tclk = 1400e-12
let tpd = 1057e-12
let edp = pavg*tpd*tpd
let ecycle = pavg*tclk
echo "================ simd8_clk_mode0: power over 10 cycles (4200 ps - 18200 ps) ================"
echo "  Pavg    = $&pavg W"
echo "  E/cycle = $&ecycle J"
echo "  tpd     = $&tpd s (CONFIG)"
echo "  EDP     = $&edp W s^2  (= J s)"
echo "  to copy Pavg and EDP into calc_results.py for the power penalty"
let pinst = -1.8*i(vsup)
set curplottitle=Sraddha-2025102045-PartII-Q4b-simd8_clk_mode0-supply-power-Tclk1400ps-PreLayout
plot pinst xlimit 2800p 19600p
hardcopy Sraddha_2025102045_PartII_Q4b_simd8_clk_mode0_supply_power_Tclk1400ps_PreLayout.eps pinst xlimit 2800p 19600p
set curplottitle=Sraddha-2025102045-PartII-Q4b-simd8_clk_mode0-outputs-Tclk1400ps-PreLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20
hardcopy Sraddha_2025102045_PartII_Q4b_simd8_clk_mode0_outputs_Tclk1400ps_PreLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20
.endc
.end
