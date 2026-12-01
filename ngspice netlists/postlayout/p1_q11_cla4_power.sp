* p1_q11_cla4_power.sp
* Sraddha 2025102045 - Part I Q11: average power at fmax (Tclk = 1100 ps) over 10 cycles, PDP = Pavg x tpd,max
* POSTLAYOUT netlist

.include models.sp
.include cla4_clk.spice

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
+ 0p 1.8  9325p 1.8  9375p 0  10425p 0  10475p 1.8  13725p 1.8
+ 13775p 0  14825p 0  14875p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  9325p 1.8  9375p 0  10425p 0  10475p 1.8  11525p 1.8
+ 11575p 0  14825p 0  14875p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 1.8  9325p 1.8  9375p 0  10425p 0  10475p 1.8  13725p 1.8
+ 13775p 0  14825p 0  14875p 1.8
+ )
Va3 a3 0 PWL(
+ 0p 1.8  9325p 1.8  9375p 0  10425p 0  10475p 1.8  11525p 1.8
+ 11575p 0  13725p 0  13775p 1.8  14825p 1.8  14875p 0
+ )
Vb0 b0 0 PWL(
+ 0p 0  6025p 0  6075p 1.8  7125p 1.8  7175p 0  8225p 0
+ 8275p 1.8  9325p 1.8  9375p 0  10425p 0  10475p 1.8  11525p 1.8
+ 11575p 0  14825p 0  14875p 1.8
+ )
Vb1 b1 0 PWL(
+ 0p 0  10425p 0  10475p 1.8  13725p 1.8  13775p 0
+ )
Vb2 b2 0 PWL(
+ 0p 0  10425p 0  10475p 1.8  11525p 1.8  11575p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  10425p 0  10475p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  2725p 0  2775p 1.8  3825p 1.8  3875p 0  4925p 0
+ 4975p 1.8  6025p 1.8  6075p 0  9325p 0  9375p 1.8  12625p 1.8
+ 12675p 0  14825p 0  14875p 1.8
+ )
Vclk clk 0 PULSE(0 1.8 2175p 50p 50p 500p 1100p)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd 0 cla4_clk
Xld_c4 c4 vddl tb_loadinv
Vstrb_pwr strb_pwr 0 PWL(
+ 0p 0  3905p 0  3910p 1  4285p 1  4290p 0  5005p 0
+ 5010p 1  5385p 1  5390p 0  6105p 0  6110p 1  6485p 1
+ 6490p 0  7205p 0  7210p 1  7585p 1  7590p 0  8305p 0
+ 8310p 1  8685p 1  8690p 0  9405p 0  9410p 1  9785p 1
+ 9790p 0  10505p 0  10510p 1  10885p 1  10890p 0  11605p 0
+ 11610p 1  11985p 1  11990p 0  12705p 0  12710p 1  13085p 1
+ 13090p 0  13805p 0  13810p 1  14185p 1  14190p 0  14905p 0
+ 14910p 1  15285p 1  15290p 0  16005p 0  16010p 1  16385p 1
+ 16390p 0  17105p 0  17110p 1  17485p 1  17490p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 1.8  4430p 1.8  4431p 0  5530p 0  5531p 1.8  6630p 1.8
+ 6631p 0  8830p 0  8831p 1.8  9930p 1.8  9931p 0  11030p 0
+ 11031p 1.8  13230p 1.8  13231p 0  14330p 0  14331p 1.8  15430p 1.8
+ 15431p 0  16530p 0  16531p 1.8
+ )
Bchk_s0 chk_s0 0 V = v(strb_pwr) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 1.8  4430p 1.8  4431p 0  5530p 0  5531p 1.8  6630p 1.8
+ 6631p 0  8830p 0  8831p 1.8  9930p 1.8  9931p 0  12130p 0
+ 12131p 1.8  13230p 1.8  13231p 0  14330p 0  14331p 1.8  15430p 1.8
+ 15431p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_pwr) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 1.8  4430p 1.8  4431p 0  5530p 0  5531p 1.8  6630p 1.8
+ 6631p 0  8830p 0  8831p 1.8  9930p 1.8  9931p 0  12130p 0
+ 12131p 1.8  13230p 1.8  13231p 0  14330p 0  14331p 1.8  15430p 1.8
+ 15431p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_pwr) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 1.8  4430p 1.8  4431p 0  5530p 0  5531p 1.8  6630p 1.8
+ 6631p 0  8830p 0  8831p 1.8  9930p 1.8  9931p 0  12130p 0
+ 12131p 1.8  13230p 1.8  13231p 0  14330p 0  14331p 1.8  15430p 1.8
+ 15431p 0
+ )
Bchk_s3 chk_s3 0 V = v(strb_pwr) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 0  4430p 0  4431p 1.8  5530p 1.8  5531p 0  6630p 0
+ 6631p 1.8  8830p 1.8  8831p 0  9930p 0  9931p 1.8  11030p 1.8
+ 11031p 0  12130p 0  12131p 1.8  14330p 1.8  14331p 0  15430p 0
+ 15431p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_pwr) * u(abs(v(c4) - v(exp_c4)) - 0.9)

.tran 2p 18700p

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
save v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3)
save v(c0) v(c4) v(chk_c4) v(chk_s0) v(chk_s1) v(chk_s2) v(chk_s3) v(clk)
save v(exp_c4) v(exp_s0) v(exp_s1) v(exp_s2) v(exp_s3) v(s0) v(s1) v(s2)
save v(s3) v(strb_pwr) i(vsup)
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
meas tran iavg AVG i(vsup) FROM=3300p TO=14300p
* ---- functional check 'pwr': 13 sampled vectors x 5 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_pwr = 99
let nfail_pwr = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK pwr: 13 vectors, outputs s0 s1 s2 s3 c4"
let nbad_s0 = int_s0 / 3.8e-10
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 3.8e-10
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 3.8e-10
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 3.8e-10
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 3.8e-10
echo "  c4    : wrong samples = $&nbad_c4"
if nfail_pwr lt 0.5
  echo "  RESULT pwr: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT pwr: FAIL in $&nfail_pwr output(s)"
end
let pavg = -1.8*iavg
let tclk = 1100e-12
let fclk = 1/tclk
let ecycle = pavg*tclk
let tpd = 725e-12
let pdp = pavg*tpd
echo "================ Q11 power (VDD supply only, clock and input sources are ideal) ================"
echo "  window: 3300 ps to 14300 ps = 10 clock cycles"
echo "  fclk   = $&fclk Hz"
echo "  Iavg   = $&iavg A"
echo "  Pavg   = $&pavg W"
echo "  E/cycle= $&ecycle J"
echo "  tpd,max= $&tpd s (from CONFIG TPD)"
echo "  PDP    = $&pdp J"
let pinst = -1.8*i(vsup)
set curplottitle=Sraddha-2025102045-PartI-Q11-CLA4-supply-power-Tclk1100ps-PostLayout
plot pinst xlimit 2200p 15400p
hardcopy Sraddha_2025102045_PartI_Q11_CLA4_supply_power_Tclk1100ps_PostLayout.eps pinst xlimit 2200p 15400p
set curplottitle=Sraddha-2025102045-PartI-Q11-CLA4-outputs-Tclk1100ps-PostLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 18700p
hardcopy Sraddha_2025102045_PartI_Q11_CLA4_outputs_Tclk1100ps_PostLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 18700p
.endc
.end
