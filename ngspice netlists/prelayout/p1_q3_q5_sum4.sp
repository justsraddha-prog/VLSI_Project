* p1_q3_q5_sum4.sp
* Sraddha 2025102045 - Part I Q3/Q5: sum block sum4 (s=p xor c, each s drives its 20/10 load inverter inside the block)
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

Vp0 p0 0 PWL(
+ 0p 0  2475p 0  2525p 1.8  4475p 1.8  4525p 0  7975p 0
+ 8025p 1.8  8975p 1.8  9025p 0  9475p 0  9525p 1.8  9975p 1.8
+ 10025p 0  10475p 0  10525p 1.8  10975p 1.8  11025p 0  11475p 0
+ 11525p 1.8  11975p 1.8  12025p 0  12475p 0  12525p 1.8  12975p 1.8
+ 13025p 0  14475p 0  14525p 1.8  15975p 1.8  16025p 0  16475p 0
+ 16525p 1.8  17475p 1.8  17525p 0  17975p 0  18025p 1.8  18475p 1.8
+ 18525p 0  19975p 0  20025p 1.8  20975p 1.8  21025p 0  21975p 0
+ 22025p 1.8  22475p 1.8  22525p 0  22975p 0  23025p 1.8  23475p 1.8
+ 23525p 0  24475p 0  24525p 1.8  24975p 1.8  25025p 0  25475p 0
+ 25525p 1.8  26475p 1.8  26525p 0
+ )
Vp1 p1 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  8975p 1.8  9025p 0  9475p 0
+ 9525p 1.8  9975p 1.8  10025p 0  10475p 0  10525p 1.8  10975p 1.8
+ 11025p 0  11475p 0  11525p 1.8  12475p 1.8  12525p 0  12975p 0
+ 13025p 1.8  13475p 1.8  13525p 0  14475p 0  14525p 1.8  14975p 1.8
+ 15025p 0  15475p 0  15525p 1.8  15975p 1.8  16025p 0  17975p 0
+ 18025p 1.8  18475p 1.8  18525p 0  18975p 0  19025p 1.8  19475p 1.8
+ 19525p 0  19975p 0  20025p 1.8  20475p 1.8  20525p 0  21475p 0
+ 21525p 1.8  22475p 1.8  22525p 0  24475p 0  24525p 1.8  24975p 1.8
+ 25025p 0  25475p 0  25525p 1.8  25975p 1.8  26025p 0  26475p 0
+ 26525p 1.8
+ )
Vp2 p2 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  8475p 1.8  8525p 0  8975p 0
+ 9025p 1.8  9475p 1.8  9525p 0  10475p 0  10525p 1.8  11475p 1.8
+ 11525p 0  13475p 0  13525p 1.8  13975p 1.8  14025p 0  14475p 0
+ 14525p 1.8  15475p 1.8  15525p 0  15975p 0  16025p 1.8  18975p 1.8
+ 19025p 0  22975p 0  23025p 1.8  23475p 1.8  23525p 0  24475p 0
+ 24525p 1.8  24975p 1.8  25025p 0  25475p 0  25525p 1.8  26475p 1.8
+ 26525p 0
+ )
Vp3 p3 0 PWL(
+ 0p 0  6475p 0  6525p 1.8  10475p 1.8  10525p 0  11475p 0
+ 11525p 1.8  12475p 1.8  12525p 0  13475p 0  13525p 1.8  13975p 1.8
+ 14025p 0  14975p 0  15025p 1.8  15475p 1.8  15525p 0  17475p 0
+ 17525p 1.8  18975p 1.8  19025p 0  19475p 0  19525p 1.8  22475p 1.8
+ 22525p 0  22975p 0  23025p 1.8  23475p 1.8  23525p 0  24475p 0
+ 24525p 1.8  24975p 1.8  25025p 0  25475p 0  25525p 1.8  25975p 1.8
+ 26025p 0  26475p 0  26525p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2975p 0
+ 3025p 1.8  3475p 1.8  3525p 0  3975p 0  4025p 1.8  4975p 1.8
+ 5025p 0  9475p 0  9525p 1.8  9975p 1.8  10025p 0  11475p 0
+ 11525p 1.8  11975p 1.8  12025p 0  13975p 0  14025p 1.8  14475p 1.8
+ 14525p 0  15475p 0  15525p 1.8  15975p 1.8  16025p 0  16475p 0
+ 16525p 1.8  16975p 1.8  17025p 0  17475p 0  17525p 1.8  18475p 1.8
+ 18525p 0  19475p 0  19525p 1.8  19975p 1.8  20025p 0  20475p 0
+ 20525p 1.8  22475p 1.8  22525p 0  22975p 0  23025p 1.8  23975p 1.8
+ 24025p 0  24975p 0  25025p 1.8  25975p 1.8  26025p 0  26475p 0
+ 26525p 1.8
+ )
Vc1 c1 0 PWL(
+ 0p 0  9475p 0  9525p 1.8  10475p 1.8  10525p 0  10975p 0
+ 11025p 1.8  11475p 1.8  11525p 0  11975p 0  12025p 1.8  13975p 1.8
+ 14025p 0  14475p 0  14525p 1.8  15475p 1.8  15525p 0  15975p 0
+ 16025p 1.8  16475p 1.8  16525p 0  16975p 0  17025p 1.8  17475p 1.8
+ 17525p 0  17975p 0  18025p 1.8  18475p 1.8  18525p 0  18975p 0
+ 19025p 1.8  19975p 1.8  20025p 0  20475p 0  20525p 1.8  21975p 1.8
+ 22025p 0  23475p 0  23525p 1.8  23975p 1.8  24025p 0  24975p 0
+ 25025p 1.8  26475p 1.8  26525p 0
+ )
Vc2 c2 0 PWL(
+ 0p 0  8475p 0  8525p 1.8  8975p 1.8  9025p 0  9475p 0
+ 9525p 1.8  10475p 1.8  10525p 0  10975p 0  11025p 1.8  12975p 1.8
+ 13025p 0  14975p 0  15025p 1.8  15975p 1.8  16025p 0  17475p 0
+ 17525p 1.8  18475p 1.8  18525p 0  18975p 0  19025p 1.8  19475p 1.8
+ 19525p 0  19975p 0  20025p 1.8  20475p 1.8  20525p 0  20975p 0
+ 21025p 1.8  21475p 1.8  21525p 0  21975p 0  22025p 1.8  22975p 1.8
+ 23025p 0  23475p 0  23525p 1.8  23975p 1.8  24025p 0  24975p 0
+ 25025p 1.8  25975p 1.8  26025p 0  26475p 0  26525p 1.8
+ )
Vc3 c3 0 PWL(
+ 0p 0  5475p 0  5525p 1.8  5975p 1.8  6025p 0  6975p 0
+ 7025p 1.8  7475p 1.8  7525p 0  7975p 0  8025p 1.8  8475p 1.8
+ 8525p 0  9475p 0  9525p 1.8  10475p 1.8  10525p 0  10975p 0
+ 11025p 1.8  11475p 1.8  11525p 0  12975p 0  13025p 1.8  13475p 1.8
+ 13525p 0  14975p 0  15025p 1.8  16475p 1.8  16525p 0  17475p 0
+ 17525p 1.8  18475p 1.8  18525p 0  19475p 0  19525p 1.8  20475p 1.8
+ 20525p 0  21475p 0  21525p 1.8  21975p 1.8  22025p 0  22475p 0
+ 22525p 1.8  22975p 1.8  23025p 0  24975p 0  25025p 1.8  26475p 1.8
+ 26525p 0
+ )
Xdut p0 p1 p2 p3 c0 c1 c2 c3 s0 s1 s2 s3 vdd 0 sum4
Xld_s0 s0 vddl tb_loadinv
Xld_s1 s1 vddl tb_loadinv
Xld_s2 s2 vddl tb_loadinv
Xld_s3 s3 vddl tb_loadinv
Vstrb_sum4 strb_sum4 0 PWL(
+ 0p 0  1400p 0  1405p 1  1470p 1  1475p 0  1900p 0
+ 1905p 1  1970p 1  1975p 0  2400p 0  2405p 1  2470p 1
+ 2475p 0  2900p 0  2905p 1  2970p 1  2975p 0  3400p 0
+ 3405p 1  3470p 1  3475p 0  3900p 0  3905p 1  3970p 1
+ 3975p 0  4400p 0  4405p 1  4470p 1  4475p 0  4900p 0
+ 4905p 1  4970p 1  4975p 0  5400p 0  5405p 1  5470p 1
+ 5475p 0  5900p 0  5905p 1  5970p 1  5975p 0  6400p 0
+ 6405p 1  6470p 1  6475p 0  6900p 0  6905p 1  6970p 1
+ 6975p 0  7400p 0  7405p 1  7470p 1  7475p 0  7900p 0
+ 7905p 1  7970p 1  7975p 0  8400p 0  8405p 1  8470p 1
+ 8475p 0  8900p 0  8905p 1  8970p 1  8975p 0  9400p 0
+ 9405p 1  9470p 1  9475p 0  9900p 0  9905p 1  9970p 1
+ 9975p 0  10400p 0  10405p 1  10470p 1  10475p 0  10900p 0
+ 10905p 1  10970p 1  10975p 0  11400p 0  11405p 1  11470p 1
+ 11475p 0  11900p 0  11905p 1  11970p 1  11975p 0  12400p 0
+ 12405p 1  12470p 1  12475p 0  12900p 0  12905p 1  12970p 1
+ 12975p 0  13400p 0  13405p 1  13470p 1  13475p 0  13900p 0
+ 13905p 1  13970p 1  13975p 0  14400p 0  14405p 1  14470p 1
+ 14475p 0  14900p 0  14905p 1  14970p 1  14975p 0  15400p 0
+ 15405p 1  15470p 1  15475p 0  15900p 0  15905p 1  15970p 1
+ 15975p 0  16400p 0  16405p 1  16470p 1  16475p 0  16900p 0
+ 16905p 1  16970p 1  16975p 0  17400p 0  17405p 1  17470p 1
+ 17475p 0  17900p 0  17905p 1  17970p 1  17975p 0  18400p 0
+ 18405p 1  18470p 1  18475p 0  18900p 0  18905p 1  18970p 1
+ 18975p 0  19400p 0  19405p 1  19470p 1  19475p 0  19900p 0
+ 19905p 1  19970p 1  19975p 0  20400p 0  20405p 1  20470p 1
+ 20475p 0  20900p 0  20905p 1  20970p 1  20975p 0  21400p 0
+ 21405p 1  21470p 1  21475p 0  21900p 0  21905p 1  21970p 1
+ 21975p 0  22400p 0  22405p 1  22470p 1  22475p 0  22900p 0
+ 22905p 1  22970p 1  22975p 0  23400p 0  23405p 1  23470p 1
+ 23475p 0  23900p 0  23905p 1  23970p 1  23975p 0  24400p 0
+ 24405p 1  24470p 1  24475p 0  24900p 0  24905p 1  24970p 1
+ 24975p 0  25400p 0  25405p 1  25470p 1  25475p 0  25900p 0
+ 25905p 1  25970p 1  25975p 0  26400p 0  26405p 1  26470p 1
+ 26475p 0  26900p 0  26905p 1  26970p 1  26975p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 0  1530p 0  1531p 1.8  2030p 1.8  2031p 0  2530p 0
+ 2531p 1.8  3030p 1.8  3031p 0  3530p 0  3531p 1.8  4030p 1.8
+ 4031p 0  4530p 0  4531p 1.8  5030p 1.8  5031p 0  8030p 0
+ 8031p 1.8  9030p 1.8  9031p 0  10530p 0  10531p 1.8  11030p 1.8
+ 11031p 0  12530p 0  12531p 1.8  13030p 1.8  13031p 0  14030p 0
+ 14031p 1.8  15530p 1.8  15531p 0  17030p 0  17031p 1.8  18030p 1.8
+ 18031p 0  19530p 0  19531p 1.8  20530p 1.8  20531p 0  21030p 0
+ 21031p 1.8  22030p 1.8  22031p 0  23530p 0  23531p 1.8  24030p 1.8
+ 24031p 0  24530p 0  24531p 1.8  25530p 1.8  25531p 0  26030p 0
+ 26031p 1.8
+ )
Bchk_s0 chk_s0 0 V = v(strb_sum4) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 0  8030p 0  8031p 1.8  9030p 1.8  9031p 0  10030p 0
+ 10031p 1.8  12030p 1.8  12031p 0  12530p 0  12531p 1.8  13030p 1.8
+ 13031p 0  13530p 0  13531p 1.8  14030p 1.8  14031p 0  15030p 0
+ 15031p 1.8  16530p 1.8  16531p 0  17030p 0  17031p 1.8  17530p 1.8
+ 17531p 0  19530p 0  19531p 1.8  21530p 1.8  21531p 0  22030p 0
+ 22031p 1.8  22530p 1.8  22531p 0  23530p 0  23531p 1.8  24030p 1.8
+ 24031p 0  24530p 0  24531p 1.8  25530p 1.8  25531p 0  26030p 0
+ 26031p 1.8
+ )
Bchk_s1 chk_s1 0 V = v(strb_sum4) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 0  8030p 0  8031p 1.8  11030p 1.8  11031p 0  11530p 0
+ 11531p 1.8  13030p 1.8  13031p 0  13530p 0  13531p 1.8  14030p 1.8
+ 14031p 0  14530p 0  14531p 1.8  15030p 1.8  15031p 0  15530p 0
+ 15531p 1.8  17530p 1.8  17531p 0  18530p 0  18531p 1.8  19530p 1.8
+ 19531p 0  20030p 0  20031p 1.8  20530p 1.8  20531p 0  21030p 0
+ 21031p 1.8  21530p 1.8  21531p 0  22030p 0  22031p 1.8  24030p 1.8
+ 24031p 0  24530p 0  24531p 1.8  25530p 1.8  25531p 0  26030p 0
+ 26031p 1.8
+ )
Bchk_s2 chk_s2 0 V = v(strb_sum4) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 0  5530p 0  5531p 1.8  6030p 1.8  6031p 0  6530p 0
+ 6531p 1.8  7030p 1.8  7031p 0  7530p 0  7531p 1.8  8030p 1.8
+ 8031p 0  8530p 0  8531p 1.8  9530p 1.8  9531p 0  11030p 0
+ 11031p 1.8  12530p 1.8  12531p 0  13030p 0  13031p 1.8  14030p 1.8
+ 14031p 0  15530p 0  15531p 1.8  16530p 1.8  16531p 0  18530p 0
+ 18531p 1.8  19030p 1.8  19031p 0  20530p 0  20531p 1.8  21530p 1.8
+ 21531p 0  22030p 0  22031p 1.8  23530p 1.8  23531p 0  24530p 0
+ 24531p 1.8  25530p 1.8  25531p 0  26030p 0  26031p 1.8
+ )
Bchk_s3 chk_s3 0 V = v(strb_sum4) * u(abs(v(s3) - v(exp_s3)) - 0.9)

.tran 1p 27200p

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
save v(c0) v(c1) v(c2) v(c3) v(chk_s0) v(chk_s1) v(chk_s2) v(chk_s3)
save v(exp_s0) v(exp_s1) v(exp_s2) v(exp_s3) v(p0) v(p1) v(p2) v(p3)
save v(s0) v(s1) v(s2) v(s3) v(strb_sum4) i(vsup)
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
meas tran tp_c0_s0_lh TRIG v(c0) VAL=0.9 RISE=1 TD=1400p TARG v(s0) VAL=0.9 RISE=1 TD=1400p
meas tran tp_c0_s0_hl TRIG v(c0) VAL=0.9 FALL=1 TD=1900p TARG v(s0) VAL=0.9 FALL=1 TD=1900p
meas tran tp_p0_s0_lh TRIG v(p0) VAL=0.9 RISE=1 TD=2400p TARG v(s0) VAL=0.9 RISE=1 TD=2400p
meas tran tp_c0_s0_hl_4 TRIG v(c0) VAL=0.9 RISE=1 TD=2900p TARG v(s0) VAL=0.9 FALL=1 TD=2900p
meas tran tp_c0_s0_lh_5 TRIG v(c0) VAL=0.9 FALL=1 TD=3400p TARG v(s0) VAL=0.9 RISE=1 TD=3400p
meas tran tp_c0_s0_hl_6 TRIG v(c0) VAL=0.9 RISE=1 TD=3900p TARG v(s0) VAL=0.9 FALL=1 TD=3900p
meas tran tp_p0_s0_lh_7 TRIG v(p0) VAL=0.9 FALL=1 TD=4400p TARG v(s0) VAL=0.9 RISE=1 TD=4400p
meas tran tp_c0_s0_hl_8 TRIG v(c0) VAL=0.9 FALL=1 TD=4900p TARG v(s0) VAL=0.9 FALL=1 TD=4900p
meas tran tp_c3_s3_lh TRIG v(c3) VAL=0.9 RISE=1 TD=5400p TARG v(s3) VAL=0.9 RISE=1 TD=5400p
meas tran tp_c3_s3_hl TRIG v(c3) VAL=0.9 FALL=1 TD=5900p TARG v(s3) VAL=0.9 FALL=1 TD=5900p
meas tran tp_p3_s3_lh TRIG v(p3) VAL=0.9 RISE=1 TD=6400p TARG v(s3) VAL=0.9 RISE=1 TD=6400p
meas tran tp_c3_s3_hl_12 TRIG v(c3) VAL=0.9 RISE=1 TD=6900p TARG v(s3) VAL=0.9 FALL=1 TD=6900p
meas tran tp_c3_s3_lh_13 TRIG v(c3) VAL=0.9 FALL=1 TD=7400p TARG v(s3) VAL=0.9 RISE=1 TD=7400p
* ---- functional check 'sum4': 52 sampled vectors x 4 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_sum4 = 99
let nfail_sum4 = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK sum4: 52 vectors, outputs s0 s1 s2 s3"
let nbad_s0 = int_s0 / 7e-11
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 7e-11
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 7e-11
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 7e-11
echo "  s3    : wrong samples = $&nbad_s3"
if nfail_sum4 lt 0.5
  echo "  RESULT sum4: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT sum4: FAIL in $&nfail_sum4 output(s)"
end
echo "================ sum4: delay arcs (single input switching, 50%-50%) ================"
echo "  tp_c0_s0_lh            = $&tp_c0_s0_lh"
echo "  tp_c0_s0_hl            = $&tp_c0_s0_hl"
echo "  tp_p0_s0_lh            = $&tp_p0_s0_lh"
echo "  tp_c0_s0_hl_4          = $&tp_c0_s0_hl_4"
echo "  tp_c0_s0_lh_5          = $&tp_c0_s0_lh_5"
echo "  tp_c0_s0_hl_6          = $&tp_c0_s0_hl_6"
echo "  tp_p0_s0_lh_7          = $&tp_p0_s0_lh_7"
echo "  tp_c0_s0_hl_8          = $&tp_c0_s0_hl_8"
echo "  tp_c3_s3_lh            = $&tp_c3_s3_lh"
echo "  tp_c3_s3_hl            = $&tp_c3_s3_hl"
echo "  tp_p3_s3_lh            = $&tp_p3_s3_lh"
echo "  tp_c3_s3_hl_12         = $&tp_c3_s3_hl_12"
echo "  tp_c3_s3_lh_13         = $&tp_c3_s3_lh_13"
let tpmax_sum4 = tp_c0_s0_lh
let tpmax_sum4 = (tpmax_sum4 + tp_c0_s0_hl + abs(tpmax_sum4 - tp_c0_s0_hl))/2
let tpmax_sum4 = (tpmax_sum4 + tp_p0_s0_lh + abs(tpmax_sum4 - tp_p0_s0_lh))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c0_s0_hl_4 + abs(tpmax_sum4 - tp_c0_s0_hl_4))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c0_s0_lh_5 + abs(tpmax_sum4 - tp_c0_s0_lh_5))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c0_s0_hl_6 + abs(tpmax_sum4 - tp_c0_s0_hl_6))/2
let tpmax_sum4 = (tpmax_sum4 + tp_p0_s0_lh_7 + abs(tpmax_sum4 - tp_p0_s0_lh_7))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c0_s0_hl_8 + abs(tpmax_sum4 - tp_c0_s0_hl_8))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c3_s3_lh + abs(tpmax_sum4 - tp_c3_s3_lh))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c3_s3_hl + abs(tpmax_sum4 - tp_c3_s3_hl))/2
let tpmax_sum4 = (tpmax_sum4 + tp_p3_s3_lh + abs(tpmax_sum4 - tp_p3_s3_lh))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c3_s3_hl_12 + abs(tpmax_sum4 - tp_c3_s3_hl_12))/2
let tpmax_sum4 = (tpmax_sum4 + tp_c3_s3_lh_13 + abs(tpmax_sum4 - tp_c3_s3_lh_13))/2
echo "  == worst arc of sum4: $&tpmax_sum4"
set curplottitle=Sraddha-2025102045-PartI-Q3-sum4-inputs-PreLayout
plot v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(c0)+8 v(c1)+10 v(c2)+12 v(c3)+14 xlimit 800p 8200p
hardcopy Sraddha_2025102045_PartI_Q3_sum4_inputs_PreLayout.eps v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(c0)+8 v(c1)+10 v(c2)+12 v(c3)+14 xlimit 800p 8200p
set curplottitle=Sraddha-2025102045-PartI-Q3-sum4-outputs-PreLayout
plot v(s0) v(s1)+2 v(s2)+4 v(s3)+6 xlimit 800p 8200p
hardcopy Sraddha_2025102045_PartI_Q3_sum4_outputs_PreLayout.eps v(s0) v(s1)+2 v(s2)+4 v(s3)+6 xlimit 800p 8200p
set curplottitle=Sraddha-2025102045-PartI-Q3-sum4-outputs-all-vectors-PreLayout
plot v(s0) v(s1)+2 v(s2)+4 v(s3)+6
hardcopy Sraddha_2025102045_PartI_Q3_sum4_outputs_all_vectors_PreLayout.eps v(s0) v(s1)+2 v(s2)+4 v(s3)+6
.endc
.end
