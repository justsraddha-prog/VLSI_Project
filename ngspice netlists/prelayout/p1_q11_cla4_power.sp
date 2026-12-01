* p1_q11_cla4_power.sp
* Sraddha 2025102045 - Part I Q11: average power at fmax (Tclk = 750 ps) over 10 cycles, PDP = Pavg x tpd,max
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
+ 0p 1.8  6350p 1.8  6400p 0  7100p 0  7150p 1.8  9350p 1.8
+ 9400p 0  10100p 0  10150p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  6350p 1.8  6400p 0  7100p 0  7150p 1.8  7850p 1.8
+ 7900p 0  10100p 0  10150p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 1.8  6350p 1.8  6400p 0  7100p 0  7150p 1.8  9350p 1.8
+ 9400p 0  10100p 0  10150p 1.8
+ )
Va3 a3 0 PWL(
+ 0p 1.8  6350p 1.8  6400p 0  7100p 0  7150p 1.8  7850p 1.8
+ 7900p 0  9350p 0  9400p 1.8  10100p 1.8  10150p 0
+ )
Vb0 b0 0 PWL(
+ 0p 0  4100p 0  4150p 1.8  4850p 1.8  4900p 0  5600p 0
+ 5650p 1.8  6350p 1.8  6400p 0  7100p 0  7150p 1.8  7850p 1.8
+ 7900p 0  10100p 0  10150p 1.8
+ )
Vb1 b1 0 PWL(
+ 0p 0  7100p 0  7150p 1.8  9350p 1.8  9400p 0
+ )
Vb2 b2 0 PWL(
+ 0p 0  7100p 0  7150p 1.8  7850p 1.8  7900p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  7100p 0  7150p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  1850p 0  1900p 1.8  2600p 1.8  2650p 0  3350p 0
+ 3400p 1.8  4100p 1.8  4150p 0  6350p 0  6400p 1.8  8600p 1.8
+ 8650p 0  10100p 0  10150p 1.8
+ )
Vclk clk 0 PULSE(0 1.8 1475p 50p 50p 325p 750p)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd 0 cla4_clk
Xld_c4 c4 vddl tb_loadinv
Vstrb_pwr strb_pwr 0 PWL(
+ 0p 0  2662p 0  2667p 1  2920p 1  2925p 0  3412p 0
+ 3417p 1  3670p 1  3675p 0  4162p 0  4167p 1  4420p 1
+ 4425p 0  4912p 0  4917p 1  5170p 1  5175p 0  5662p 0
+ 5667p 1  5920p 1  5925p 0  6412p 0  6417p 1  6670p 1
+ 6675p 0  7162p 0  7167p 1  7420p 1  7425p 0  7912p 0
+ 7917p 1  8170p 1  8175p 0  8662p 0  8667p 1  8920p 1
+ 8925p 0  9412p 0  9417p 1  9670p 1  9675p 0  10162p 0
+ 10167p 1  10420p 1  10425p 0  10912p 0  10917p 1  11170p 1
+ 11175p 0  11662p 0  11667p 1  11920p 1  11925p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 1.8  3030p 1.8  3031p 0  3780p 0  3781p 1.8  4530p 1.8
+ 4531p 0  6030p 0  6031p 1.8  6780p 1.8  6781p 0  7530p 0
+ 7531p 1.8  9030p 1.8  9031p 0  9780p 0  9781p 1.8  10530p 1.8
+ 10531p 0  11280p 0  11281p 1.8
+ )
Bchk_s0 chk_s0 0 V = v(strb_pwr) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 1.8  3030p 1.8  3031p 0  3780p 0  3781p 1.8  4530p 1.8
+ 4531p 0  6030p 0  6031p 1.8  6780p 1.8  6781p 0  8280p 0
+ 8281p 1.8  9030p 1.8  9031p 0  9780p 0  9781p 1.8  10530p 1.8
+ 10531p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_pwr) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 1.8  3030p 1.8  3031p 0  3780p 0  3781p 1.8  4530p 1.8
+ 4531p 0  6030p 0  6031p 1.8  6780p 1.8  6781p 0  8280p 0
+ 8281p 1.8  9030p 1.8  9031p 0  9780p 0  9781p 1.8  10530p 1.8
+ 10531p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_pwr) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 1.8  3030p 1.8  3031p 0  3780p 0  3781p 1.8  4530p 1.8
+ 4531p 0  6030p 0  6031p 1.8  6780p 1.8  6781p 0  8280p 0
+ 8281p 1.8  9030p 1.8  9031p 0  9780p 0  9781p 1.8  10530p 1.8
+ 10531p 0
+ )
Bchk_s3 chk_s3 0 V = v(strb_pwr) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 0  3030p 0  3031p 1.8  3780p 1.8  3781p 0  4530p 0
+ 4531p 1.8  6030p 1.8  6031p 0  6780p 0  6781p 1.8  7530p 1.8
+ 7531p 0  8280p 0  8281p 1.8  9780p 1.8  9781p 0  10530p 0
+ 10531p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_pwr) * u(abs(v(c4) - v(exp_c4)) - 0.9)

.tran 2p 12750p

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
meas tran iavg AVG i(vsup) FROM=2250p TO=9750p
* ---- functional check 'pwr': 13 sampled vectors x 5 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_pwr = 99
let nfail_pwr = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK pwr: 13 vectors, outputs s0 s1 s2 s3 c4"
let nbad_s0 = int_s0 / 2.58e-10
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 2.58e-10
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 2.58e-10
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 2.58e-10
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 2.58e-10
echo "  c4    : wrong samples = $&nbad_c4"
if nfail_pwr lt 0.5
  echo "  RESULT pwr: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT pwr: FAIL in $&nfail_pwr output(s)"
end
let pavg = -1.8*iavg
let tclk = 750e-12
let fclk = 1/tclk
let ecycle = pavg*tclk
let tpd = 506e-12
let pdp = pavg*tpd
echo "================ Q11 power (VDD supply only, clock and input sources are ideal) ================"
echo "  window: 2250 ps to 9750 ps = 10 clock cycles"
echo "  fclk   = $&fclk Hz"
echo "  Iavg   = $&iavg A"
echo "  Pavg   = $&pavg W"
echo "  E/cycle= $&ecycle J"
echo "  tpd,max= $&tpd s (from CONFIG TPD)"
echo "  PDP    = $&pdp J"
let pinst = -1.8*i(vsup)
set curplottitle=Sraddha-2025102045-PartI-Q11-CLA4-supply-power-Tclk750ps-PreLayout
plot pinst xlimit 1500p 10500p
hardcopy Sraddha_2025102045_PartI_Q11_CLA4_supply_power_Tclk750ps_PreLayout.eps pinst xlimit 1500p 10500p
set curplottitle=Sraddha-2025102045-PartI-Q11-CLA4-outputs-Tclk750ps-PreLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 12750p
hardcopy Sraddha_2025102045_PartI_Q11_CLA4_outputs_Tclk750ps_PreLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 12750p
.endc
.end
