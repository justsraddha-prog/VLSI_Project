* p2_q2_carry_gate.sp
* Sraddha 2025102045 - Part II Q2: carry-gating cell cin1 = cout0 AND NOT(simd_mode)
* POSTLAYOUT netlist

.include models.sp
.include carry_gate.spice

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

Vcout0 cout0 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2475p 0
+ 2525p 1.8  4475p 1.8  4525p 0  4975p 0  5025p 1.8  5475p 1.8
+ 5525p 0
+ )
Vsimd_mode simd_mode 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  3475p 1.8  3525p 0  3975p 0
+ 4025p 1.8  5975p 1.8  6025p 0
+ )
Xdut cout0 simd_mode cin1 vdd 0 carry_gate
Xld_cin1 cin1 vddl tb_loadinv
Vstrb_carry_gate strb_carry_gate 0 PWL(
+ 0p 0  1400p 0  1405p 1  1470p 1  1475p 0  1900p 0
+ 1905p 1  1970p 1  1975p 0  2400p 0  2405p 1  2470p 1
+ 2475p 0  2900p 0  2905p 1  2970p 1  2975p 0  3400p 0
+ 3405p 1  3470p 1  3475p 0  3900p 0  3905p 1  3970p 1
+ 3975p 0  4400p 0  4405p 1  4470p 1  4475p 0  4900p 0
+ 4905p 1  4970p 1  4975p 0  5400p 0  5405p 1  5470p 1
+ 5475p 0  5900p 0  5905p 1  5970p 1  5975p 0  6400p 0
+ 6405p 1  6470p 1  6475p 0
+ )
Vexp_cin1 exp_cin1 0 PWL(
+ 0p 0  1530p 0  1531p 1.8  2030p 1.8  2031p 0  2530p 0
+ 2531p 1.8  3030p 1.8  3031p 0  3530p 0  3531p 1.8  4030p 1.8
+ 4031p 0
+ )
Bchk_cin1 chk_cin1 0 V = v(strb_carry_gate) * u(abs(v(cin1) - v(exp_cin1)) - 0.9)

.tran 1p 6700p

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
save v(chk_cin1) v(cin1) v(cout0) v(exp_cin1) v(simd_mode) v(strb_carry_gate) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran err_cin1 MAX v(chk_cin1)
meas tran int_cin1 INTEG v(chk_cin1)
meas tran tp_cout0_cin1_lh TRIG v(cout0) VAL=0.9 RISE=1 TD=1400p TARG v(cin1) VAL=0.9 RISE=1 TD=1400p
meas tran tp_cout0_cin1_hl TRIG v(cout0) VAL=0.9 FALL=1 TD=1900p TARG v(cin1) VAL=0.9 FALL=1 TD=1900p
meas tran tp_cout0_cin1_lh_3 TRIG v(cout0) VAL=0.9 RISE=1 TD=2400p TARG v(cin1) VAL=0.9 RISE=1 TD=2400p
meas tran tp_simd_mode_cin1_hl TRIG v(simd_mode) VAL=0.9 RISE=1 TD=2900p TARG v(cin1) VAL=0.9 FALL=1 TD=2900p
meas tran tp_simd_mode_cin1_lh TRIG v(simd_mode) VAL=0.9 FALL=1 TD=3400p TARG v(cin1) VAL=0.9 RISE=1 TD=3400p
meas tran tp_simd_mode_cin1_hl_6 TRIG v(simd_mode) VAL=0.9 RISE=1 TD=3900p TARG v(cin1) VAL=0.9 FALL=1 TD=3900p
* ---- functional check 'carry_gate': 11 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_carry_gate = 99
let nfail_carry_gate = (err_cin1 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK carry_gate: 11 vectors, outputs cin1"
let nbad_cin1 = int_cin1 / 7e-11
echo "  cin1  : wrong samples = $&nbad_cin1"
if nfail_carry_gate lt 0.5
  echo "  RESULT carry_gate: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT carry_gate: FAIL in $&nfail_carry_gate output(s)"
end
echo "================ carry_gate: delay arcs (single input switching, 50%-50%) ================"
echo "  tp_cout0_cin1_lh       = $&tp_cout0_cin1_lh"
echo "  tp_cout0_cin1_hl       = $&tp_cout0_cin1_hl"
echo "  tp_cout0_cin1_lh_3     = $&tp_cout0_cin1_lh_3"
echo "  tp_simd_mode_cin1_hl   = $&tp_simd_mode_cin1_hl"
echo "  tp_simd_mode_cin1_lh   = $&tp_simd_mode_cin1_lh"
echo "  tp_simd_mode_cin1_hl_6 = $&tp_simd_mode_cin1_hl_6"
let tpmax_carry_gate = tp_cout0_cin1_lh
let tpmax_carry_gate = (tpmax_carry_gate + tp_cout0_cin1_hl + abs(tpmax_carry_gate - tp_cout0_cin1_hl))/2
let tpmax_carry_gate = (tpmax_carry_gate + tp_cout0_cin1_lh_3 + abs(tpmax_carry_gate - tp_cout0_cin1_lh_3))/2
let tpmax_carry_gate = (tpmax_carry_gate + tp_simd_mode_cin1_hl + abs(tpmax_carry_gate - tp_simd_mode_cin1_hl))/2
let tpmax_carry_gate = (tpmax_carry_gate + tp_simd_mode_cin1_lh + abs(tpmax_carry_gate - tp_simd_mode_cin1_lh))/2
let tpmax_carry_gate = (tpmax_carry_gate + tp_simd_mode_cin1_hl_6 + abs(tpmax_carry_gate - tp_simd_mode_cin1_hl_6))/2
echo "  == worst arc of carry_gate: $&tpmax_carry_gate"
set curplottitle=Sraddha-2025102045-PartII-Q2-carry_gate-inputs-PostLayout
plot v(cout0) v(simd_mode)+2 xlimit 800p 6700p
hardcopy Sraddha_2025102045_PartII_Q2_carry_gate_inputs_PostLayout.eps v(cout0) v(simd_mode)+2 xlimit 800p 6700p
set curplottitle=Sraddha-2025102045-PartII-Q2-carry_gate-outputs-PostLayout
plot v(cin1) xlimit 800p 6700p
hardcopy Sraddha_2025102045_PartII_Q2_carry_gate_outputs_PostLayout.eps v(cin1) xlimit 800p 6700p
set curplottitle=Sraddha-2025102045-PartII-Q2-carry_gate-outputs-all-vectors-PostLayout
plot v(cin1)
hardcopy Sraddha_2025102045_PartII_Q2_carry_gate_outputs_all_vectors_PostLayout.eps v(cin1)
.endc
.end
