* p1_q3_q4_dff_func_tcq.sp
* Sraddha 2025102045 - Part I Q3/Q4: D flip-flop function, clock-to-Q delay, Q rise/fall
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

Vclk clk 0 PULSE(0 1.8 975p 50p 50p 950p 2000p)
Vd d 0 PWL(
+ 0p 0  2475p 0  2525p 1.8  6475p 1.8  6525p 0  7275p 0
+ 7325p 1.8  7675p 1.8  7725p 0  8475p 0  8525p 1.8  10475p 1.8
+ 10525p 0  14475p 0  14525p 1.8  16475p 1.8  16525p 0  18475p 0
+ 18525p 1.8  22475p 1.8  22525p 0
+ )
Xff 0 vdd clk d q dff
Xld_q q vddl tb_loadinv
Vstrb_dff strb_dff 0 PWL(
+ 0p 0  1600p 0  1605p 1  2795p 1  2800p 0  3600p 0
+ 3605p 1  4795p 1  4800p 0  5600p 0  5605p 1  6795p 1
+ 6800p 0  7600p 0  7605p 1  8795p 1  8800p 0  9600p 0
+ 9605p 1  10795p 1  10800p 0  11600p 0  11605p 1  12795p 1
+ 12800p 0  13600p 0  13605p 1  14795p 1  14800p 0  15600p 0
+ 15605p 1  16795p 1  16800p 0  17600p 0  17605p 1  18795p 1
+ 18800p 0  19600p 0  19605p 1  20795p 1  20800p 0  21600p 0
+ 21605p 1  22795p 1  22800p 0  23600p 0  23605p 1  24795p 1
+ 24800p 0
+ )
Vexp_q exp_q 0 PWL(
+ 0p 0  3030p 0  3031p 1.8  7030p 1.8  7031p 0  9030p 0
+ 9031p 1.8  11030p 1.8  11031p 0  15030p 0  15031p 1.8  17030p 1.8
+ 17031p 0  19030p 0  19031p 1.8  23030p 1.8  23031p 0
+ )
Bchk_q chk_q 0 V = v(strb_dff) * u(abs(v(q) - v(exp_q)) - 0.9)

.tran 1p 25200p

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
save v(chk_q) v(clk) v(d) v(exp_q) v(q) v(strb_dff) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran err_q MAX v(chk_q)
meas tran int_q INTEG v(chk_q)
meas tran tcq_lh TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q) VAL=0.9 RISE=1 TD=2900p
meas tran tcq_hl TRIG v(clk) VAL=0.9 RISE=1 TD=6900p TARG v(q) VAL=0.9 FALL=1 TD=6900p
meas tran q_tr TRIG v(q) VAL=0.18 RISE=1 TD=2900p TARG v(q) VAL=1.62 RISE=1 TD=2900p
meas tran q_tf TRIG v(q) VAL=1.62 FALL=1 TD=6900p TARG v(q) VAL=0.18 FALL=1 TD=6900p
* ---- functional check 'dff': 12 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_dff = 99
let nfail_dff = (err_q gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK dff: 12 vectors, outputs q"
let nbad_q = int_q / 1.195e-09
echo "  q     : wrong samples = $&nbad_q"
if nfail_dff lt 0.5
  echo "  RESULT dff: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT dff: FAIL in $&nfail_dff output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-DFF-function-PreLayout
plot v(clk) v(d)+2 v(q)+4
hardcopy Sraddha_2025102045_PartI_Q3_DFF_function_PreLayout.eps v(clk) v(d)+2 v(q)+4
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-tcq-Q-rise-PreLayout
plot v(clk) v(q) xlimit 2800p 3400p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_tcq_Q_rise_PreLayout.eps v(clk) v(q) xlimit 2800p 3400p
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-tcq-Q-fall-PreLayout
plot v(clk) v(q) xlimit 6800p 7400p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_tcq_Q_fall_PreLayout.eps v(clk) v(q) xlimit 6800p 7400p
let tcq_max = tcq_lh
let tcq_max = (tcq_max + tcq_hl + abs(tcq_max - tcq_hl))/2
echo "================ DFF results ================"
echo "  tcq_lh (CLK 50% to Q rising 50%)  = $&tcq_lh"
echo "  tcq_hl (CLK 50% to Q falling 50%) = $&tcq_hl"
echo "  tcq_max                            = $&tcq_max"
echo "  Q rise time 10-90%                 = $&q_tr"
echo "  Q fall time 90-10%                 = $&q_tf"
echo "  (D pulse while CLK high at 7.3-7.7 ns must NOT appear on Q: positive-edge triggered)"
.endc
.end
