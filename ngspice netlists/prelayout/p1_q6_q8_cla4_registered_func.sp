* p1_q6_q8_cla4_registered_func.sp
* Sraddha 2025102045 - Part I Q6/Q8: Fig. 1(i) DFF -> CLA4 -> DFF (cla4_clk) at a relaxed clock, 2-cycle latency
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
+ 0p 1.8  14975p 1.8  15025p 0  16975p 0  17025p 1.8  22975p 1.8
+ 23025p 0  24975p 0  25025p 1.8  30975p 1.8  31025p 0  40975p 0
+ 41025p 1.8  42975p 1.8  43025p 0  50975p 0  51025p 1.8  52975p 1.8
+ 53025p 0  54975p 0  55025p 1.8  56975p 1.8  57025p 0  62975p 0
+ 63025p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  14975p 1.8  15025p 0  16975p 0  17025p 1.8  18975p 1.8
+ 19025p 0  24975p 0  25025p 1.8  30975p 1.8  31025p 0  42975p 0
+ 43025p 1.8  46975p 1.8  47025p 0  48975p 0  49025p 1.8  54975p 1.8
+ 55025p 0  60975p 0  61025p 1.8  62975p 1.8  63025p 0
+ )
Va2 a2 0 PWL(
+ 0p 1.8  14975p 1.8  15025p 0  16975p 0  17025p 1.8  22975p 1.8
+ 23025p 0  24975p 0  25025p 1.8  26975p 1.8  27025p 0  28975p 0
+ 29025p 1.8  30975p 1.8  31025p 0  34975p 0  35025p 1.8  40975p 1.8
+ 41025p 0  42975p 0  43025p 1.8  44975p 1.8  45025p 0  46975p 0
+ 47025p 1.8  50975p 1.8  51025p 0  52975p 0  53025p 1.8  54975p 1.8
+ 55025p 0  56975p 0  57025p 1.8
+ )
Va3 a3 0 PWL(
+ 0p 1.8  14975p 1.8  15025p 0  16975p 0  17025p 1.8  18975p 1.8
+ 19025p 0  22975p 0  23025p 1.8  24975p 1.8  25025p 0  28975p 0
+ 29025p 1.8  30975p 1.8  31025p 0  34975p 0  35025p 1.8  36975p 1.8
+ 37025p 0  42975p 0  43025p 1.8  44975p 1.8  45025p 0  46975p 0
+ 47025p 1.8  48975p 1.8  49025p 0  50975p 0  51025p 1.8  52975p 1.8
+ 53025p 0  58975p 0  59025p 1.8
+ )
Vb0 b0 0 PWL(
+ 0p 0  8975p 0  9025p 1.8  10975p 1.8  11025p 0  12975p 0
+ 13025p 1.8  14975p 1.8  15025p 0  16975p 0  17025p 1.8  18975p 1.8
+ 19025p 0  24975p 0  25025p 1.8  26975p 1.8  27025p 0  30975p 0
+ 31025p 1.8  34975p 1.8  35025p 0  36975p 0  37025p 1.8  38975p 1.8
+ 39025p 0  42975p 0  43025p 1.8  46975p 1.8  47025p 0  50975p 0
+ 51025p 1.8  56975p 1.8  57025p 0  62975p 0  63025p 1.8
+ )
Vb1 b1 0 PWL(
+ 0p 0  16975p 0  17025p 1.8  22975p 1.8  23025p 0  30975p 0
+ 31025p 1.8  34975p 1.8  35025p 0  36975p 0  37025p 1.8  38975p 1.8
+ 39025p 0  44975p 0  45025p 1.8  52975p 1.8  53025p 0  56975p 0
+ 57025p 1.8  58975p 1.8  59025p 0  60975p 0  61025p 1.8
+ )
Vb2 b2 0 PWL(
+ 0p 0  16975p 0  17025p 1.8  18975p 1.8  19025p 0  26975p 0
+ 27025p 1.8  28975p 1.8  29025p 0  30975p 0  31025p 1.8  36975p 1.8
+ 37025p 0  38975p 0  39025p 1.8  44975p 1.8  45025p 0  50975p 0
+ 51025p 1.8  58975p 1.8  59025p 0  60975p 0  61025p 1.8  62975p 1.8
+ 63025p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  16975p 0  17025p 1.8  28975p 1.8  29025p 0  30975p 0
+ 31025p 1.8  34975p 1.8  35025p 0  42975p 0  43025p 1.8  44975p 1.8
+ 45025p 0  46975p 0  47025p 1.8  50975p 1.8  51025p 0  52975p 0
+ 53025p 1.8  54975p 1.8  55025p 0  62975p 0  63025p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  4975p 1.8  5025p 0  6975p 0
+ 7025p 1.8  8975p 1.8  9025p 0  14975p 0  15025p 1.8  20975p 1.8
+ 21025p 0  24975p 0  25025p 1.8  26975p 1.8  27025p 0  28975p 0
+ 29025p 1.8  30975p 1.8  31025p 0  48975p 0  49025p 1.8  50975p 1.8
+ 51025p 0  54975p 0  55025p 1.8  56975p 1.8  57025p 0
+ )
Vclk clk 0 PULSE(0 1.8 1975p 50p 50p 950p 2000p)
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk s0 s1 s2 s3 c4 vdd 0 cla4_clk
Xld_c4 c4 vddl tb_loadinv
Vstrb_cla4reg strb_cla4reg 0 PWL(
+ 0p 0  5100p 0  5105p 1  5795p 1  5800p 0  7100p 0
+ 7105p 1  7795p 1  7800p 0  9100p 0  9105p 1  9795p 1
+ 9800p 0  11100p 0  11105p 1  11795p 1  11800p 0  13100p 0
+ 13105p 1  13795p 1  13800p 0  15100p 0  15105p 1  15795p 1
+ 15800p 0  17100p 0  17105p 1  17795p 1  17800p 0  19100p 0
+ 19105p 1  19795p 1  19800p 0  21100p 0  21105p 1  21795p 1
+ 21800p 0  23100p 0  23105p 1  23795p 1  23800p 0  25100p 0
+ 25105p 1  25795p 1  25800p 0  27100p 0  27105p 1  27795p 1
+ 27800p 0  29100p 0  29105p 1  29795p 1  29800p 0  31100p 0
+ 31105p 1  31795p 1  31800p 0  33100p 0  33105p 1  33795p 1
+ 33800p 0  35100p 0  35105p 1  35795p 1  35800p 0  37100p 0
+ 37105p 1  37795p 1  37800p 0  39100p 0  39105p 1  39795p 1
+ 39800p 0  41100p 0  41105p 1  41795p 1  41800p 0  43100p 0
+ 43105p 1  43795p 1  43800p 0  45100p 0  45105p 1  45795p 1
+ 45800p 0  47100p 0  47105p 1  47795p 1  47800p 0  49100p 0
+ 49105p 1  49795p 1  49800p 0  51100p 0  51105p 1  51795p 1
+ 51800p 0  53100p 0  53105p 1  53795p 1  53800p 0  55100p 0
+ 55105p 1  55795p 1  55800p 0  57100p 0  57105p 1  57795p 1
+ 57800p 0  59100p 0  59105p 1  59795p 1  59800p 0  61100p 0
+ 61105p 1  61795p 1  61800p 0  63100p 0  63105p 1  63795p 1
+ 63800p 0  65100p 0  65105p 1  65795p 1  65800p 0  67100p 0
+ 67105p 1  67795p 1  67800p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 1.8  6030p 1.8  6031p 0  8030p 0  8031p 1.8  10030p 1.8
+ 10031p 0  14030p 0  14031p 1.8  16030p 1.8  16031p 0  18030p 0
+ 18031p 1.8  22030p 1.8  22031p 0  24030p 0  24031p 1.8  26030p 1.8
+ 26031p 0  28030p 0  28031p 1.8  32030p 1.8  32031p 0  34030p 0
+ 34031p 1.8  38030p 1.8  38031p 0  40030p 0  40031p 1.8  42030p 1.8
+ 42031p 0  44030p 0  44031p 1.8  50030p 1.8  50031p 0  52030p 0
+ 52031p 1.8  54030p 1.8  54031p 0  56030p 0  56031p 1.8  60030p 1.8
+ 60031p 0
+ )
Bchk_s0 chk_s0 0 V = v(strb_cla4reg) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 1.8  6030p 1.8  6031p 0  8030p 0  8031p 1.8  10030p 1.8
+ 10031p 0  14030p 0  14031p 1.8  16030p 1.8  16031p 0  20030p 0
+ 20031p 1.8  22030p 1.8  22031p 0  24030p 0  24031p 1.8  26030p 1.8
+ 26031p 0  30030p 0  30031p 1.8  32030p 1.8  32031p 0  34030p 0
+ 34031p 1.8  38030p 1.8  38031p 0  40030p 0  40031p 1.8  42030p 1.8
+ 42031p 0  46030p 0  46031p 1.8  48030p 1.8  48031p 0  50030p 0
+ 50031p 1.8  52030p 1.8  52031p 0  54030p 0  54031p 1.8  62030p 1.8
+ 62031p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_cla4reg) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 1.8  6030p 1.8  6031p 0  8030p 0  8031p 1.8  10030p 1.8
+ 10031p 0  14030p 0  14031p 1.8  16030p 1.8  16031p 0  20030p 0
+ 20031p 1.8  22030p 1.8  22031p 0  24030p 0  24031p 1.8  26030p 1.8
+ 26031p 0  30030p 0  30031p 1.8  32030p 1.8  32031p 0  34030p 0
+ 34031p 1.8  38030p 1.8  38031p 0  40030p 0  40031p 1.8  42030p 1.8
+ 42031p 0  44030p 0  44031p 1.8  46030p 1.8  46031p 0  48030p 0
+ 48031p 1.8  52030p 1.8  52031p 0  58030p 0  58031p 1.8  60030p 1.8
+ 60031p 0  62030p 0  62031p 1.8  66030p 1.8  66031p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_cla4reg) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 1.8  6030p 1.8  6031p 0  8030p 0  8031p 1.8  10030p 1.8
+ 10031p 0  14030p 0  14031p 1.8  16030p 1.8  16031p 0  20030p 0
+ 20031p 1.8  22030p 1.8  22031p 0  24030p 0  24031p 1.8  26030p 1.8
+ 26031p 0  30030p 0  30031p 1.8  32030p 1.8  32031p 0  34030p 0
+ 34031p 1.8  38030p 1.8  38031p 0  42030p 0  42031p 1.8  44030p 1.8
+ 44031p 0  46030p 0  46031p 1.8  48030p 1.8  48031p 0  60030p 0
+ 60031p 1.8  64030p 1.8  64031p 0  66030p 0  66031p 1.8
+ )
Bchk_s3 chk_s3 0 V = v(strb_cla4reg) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 0  6030p 0  6031p 1.8  8030p 1.8  8031p 0  10030p 0
+ 10031p 1.8  14030p 1.8  14031p 0  16030p 0  16031p 1.8  18030p 1.8
+ 18031p 0  20030p 0  20031p 1.8  24030p 1.8  24031p 0  26030p 0
+ 26031p 1.8  30030p 1.8  30031p 0  32030p 0  32031p 1.8  34030p 1.8
+ 34031p 0  38030p 0  38031p 1.8  40030p 1.8  40031p 0  46030p 0
+ 46031p 1.8  48030p 1.8  48031p 0  50030p 0  50031p 1.8  58030p 1.8
+ 58031p 0  64030p 0  64031p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_cla4reg) * u(abs(v(c4) - v(exp_c4)) - 0.9)

.tran 5p 70000p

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
save v(s3) v(strb_cla4reg) i(vsup)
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
* ---- functional check 'cla4reg': 32 sampled vectors x 5 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_cla4reg = 99
let nfail_cla4reg = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK cla4reg: 32 vectors, outputs s0 s1 s2 s3 c4"
let nbad_s0 = int_s0 / 6.95e-10
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 6.95e-10
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 6.95e-10
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 6.95e-10
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 6.95e-10
echo "  c4    : wrong samples = $&nbad_c4"
if nfail_cla4reg lt 0.5
  echo "  RESULT cla4reg: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT cla4reg: FAIL in $&nfail_cla4reg output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q6-CLA4-registered-inputs-PreLayout
plot v(clk) v(a0)+2 v(a1)+4 v(a2)+6 v(a3)+8 v(b0)+10 v(b1)+12 v(b2)+14 v(b3)+16 v(c0)+18 xlimit 0p 26000p
hardcopy Sraddha_2025102045_PartI_Q6_CLA4_registered_inputs_PreLayout.eps v(clk) v(a0)+2 v(a1)+4 v(a2)+6 v(a3)+8 v(b0)+10 v(b1)+12 v(b2)+14 v(b3)+16 v(c0)+18 xlimit 0p 26000p
set curplottitle=Sraddha-2025102045-PartI-Q6-CLA4-registered-outputs-PreLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 26000p
hardcopy Sraddha_2025102045_PartI_Q6_CLA4_registered_outputs_PreLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 xlimit 0p 26000p
echo "  vector k is applied T/2 before edge k and must appear on S/C4 after edge k+1 (Fig. 1(iii))"
echo "    k= 0: A=15 B= 0 C0=0 to S=1111 C4=0"
echo "    k= 1: A=15 B= 0 C0=1 to S=0000 C4=1"
echo "    k= 2: A=15 B= 0 C0=0 to S=1111 C4=0"
echo "    k= 3: A=15 B= 0 C0=1 to S=0000 C4=1"
echo "    k= 4: A=15 B= 1 C0=0 to S=0000 C4=1"
echo "    k= 5: A=15 B= 0 C0=0 to S=1111 C4=0"
echo "    k= 6: A=15 B= 1 C0=0 to S=0000 C4=1"
echo "    k= 7: A= 0 B= 0 C0=1 to S=0001 C4=0"
echo "    k= 8: A=15 B=15 C0=1 to S=1111 C4=1"
echo "    k= 9: A= 5 B=10 C0=1 to S=0000 C4=1"
.endc
.end
