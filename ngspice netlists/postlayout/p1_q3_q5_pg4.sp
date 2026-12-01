* p1_q3_q5_pg4.sp
* Sraddha 2025102045 - Part I Q3/Q5: propagate/generate block pg4 (p=a xor b, g=a.b)
* POSTLAYOUT netlist

.include models.sp
.include pg4.spice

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
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2975p 0
+ 3025p 1.8  3475p 1.8  3525p 0  3975p 0  4025p 1.8  4475p 1.8
+ 4525p 0  8975p 0  9025p 1.8  9975p 1.8  10025p 0  10975p 0
+ 11025p 1.8  11475p 1.8  11525p 0  12475p 0  12525p 1.8  12975p 1.8
+ 13025p 0  14975p 0  15025p 1.8  15475p 1.8  15525p 0  16475p 0
+ 16525p 1.8  16975p 1.8  17025p 0  17475p 0  17525p 1.8  17975p 1.8
+ 18025p 0  18475p 0  18525p 1.8  19475p 1.8  19525p 0  20975p 0
+ 21025p 1.8  21475p 1.8  21525p 0  21975p 0  22025p 1.8  22475p 1.8
+ 22525p 0  23475p 0  23525p 1.8  23975p 1.8  24025p 0  24475p 0
+ 24525p 1.8  24975p 1.8  25025p 0  25475p 0  25525p 1.8  26475p 1.8
+ 26525p 0  26975p 0  27025p 1.8  27475p 1.8  27525p 0
+ )
Va1 a1 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  8975p 1.8  9025p 0  9975p 0
+ 10025p 1.8  10475p 1.8  10525p 0  11475p 0  11525p 1.8  11975p 1.8
+ 12025p 0  12975p 0  13025p 1.8  13475p 1.8  13525p 0  13975p 0
+ 14025p 1.8  14975p 1.8  15025p 0  15975p 0  16025p 1.8  16475p 1.8
+ 16525p 0  17475p 0  17525p 1.8  17975p 1.8  18025p 0  18475p 0
+ 18525p 1.8  19475p 1.8  19525p 0  20475p 0  20525p 1.8  20975p 1.8
+ 21025p 0  22475p 0  22525p 1.8  23475p 1.8  23525p 0  24475p 0
+ 24525p 1.8  24975p 1.8  25025p 0  25475p 0  25525p 1.8  25975p 1.8
+ 26025p 0  26475p 0  26525p 1.8  26975p 1.8  27025p 0  27475p 0
+ 27525p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  10975p 1.8  11025p 0  11475p 0
+ 11525p 1.8  11975p 1.8  12025p 0  12975p 0  13025p 1.8  13475p 1.8
+ 13525p 0  14475p 0  14525p 1.8  14975p 1.8  15025p 0  15975p 0
+ 16025p 1.8  16975p 1.8  17025p 0  17475p 0  17525p 1.8  17975p 1.8
+ 18025p 0  19475p 0  19525p 1.8  19975p 1.8  20025p 0  20475p 0
+ 20525p 1.8  20975p 1.8  21025p 0  21475p 0  21525p 1.8  22975p 1.8
+ 23025p 0  24475p 0  24525p 1.8  24975p 1.8  25025p 0  25475p 0
+ 25525p 1.8  26475p 1.8  26525p 0  26975p 0  27025p 1.8  27475p 1.8
+ 27525p 0
+ )
Va3 a3 0 PWL(
+ 0p 0  5475p 0  5525p 1.8  5975p 1.8  6025p 0  6975p 0
+ 7025p 1.8  7475p 1.8  7525p 0  7975p 0  8025p 1.8  8975p 1.8
+ 9025p 0  9975p 0  10025p 1.8  10475p 1.8  10525p 0  11475p 0
+ 11525p 1.8  11975p 1.8  12025p 0  13975p 0  14025p 1.8  14475p 1.8
+ 14525p 0  14975p 0  15025p 1.8  15475p 1.8  15525p 0  15975p 0
+ 16025p 1.8  17475p 1.8  17525p 0  19475p 0  19525p 1.8  19975p 1.8
+ 20025p 0  21475p 0  21525p 1.8  22475p 1.8  22525p 0  22975p 0
+ 23025p 1.8  23975p 1.8  24025p 0  24475p 0  24525p 1.8  24975p 1.8
+ 25025p 0  25475p 0  25525p 1.8  25975p 1.8  26025p 0  26475p 0
+ 26525p 1.8  26975p 1.8  27025p 0  27475p 0  27525p 1.8
+ )
Vb0 b0 0 PWL(
+ 0p 0  2475p 0  2525p 1.8  4975p 1.8  5025p 0  8975p 0
+ 9025p 1.8  10475p 1.8  10525p 0  11475p 0  11525p 1.8  11975p 1.8
+ 12025p 0  12475p 0  12525p 1.8  13475p 1.8  13525p 0  14475p 0
+ 14525p 1.8  15475p 1.8  15525p 0  17475p 0  17525p 1.8  17975p 1.8
+ 18025p 0  18975p 0  19025p 1.8  19475p 1.8  19525p 0  20975p 0
+ 21025p 1.8  21475p 1.8  21525p 0  24975p 0  25025p 1.8  25975p 1.8
+ 26025p 0  26475p 0  26525p 1.8  27475p 1.8  27525p 0
+ )
Vb1 b1 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  9975p 1.8  10025p 0  10475p 0
+ 10525p 1.8  10975p 1.8  11025p 0  11975p 0  12025p 1.8  12475p 1.8
+ 12525p 0  12975p 0  13025p 1.8  15975p 1.8  16025p 0  16475p 0
+ 16525p 1.8  17475p 1.8  17525p 0  17975p 0  18025p 1.8  18475p 1.8
+ 18525p 0  19475p 0  19525p 1.8  19975p 1.8  20025p 0  20475p 0
+ 20525p 1.8  21475p 1.8  21525p 0  21975p 0  22025p 1.8  22475p 1.8
+ 22525p 0  22975p 0  23025p 1.8  23975p 1.8  24025p 0  24975p 0
+ 25025p 1.8  26475p 1.8  26525p 0  27475p 0  27525p 1.8
+ )
Vb2 b2 0 PWL(
+ 0p 0  7975p 0  8025p 1.8  9475p 1.8  9525p 0  10975p 0
+ 11025p 1.8  11975p 1.8  12025p 0  12975p 0  13025p 1.8  15475p 1.8
+ 15525p 0  18475p 0  18525p 1.8  18975p 1.8  19025p 0  20475p 0
+ 20525p 1.8  21975p 1.8  22025p 0  24975p 0  25025p 1.8  25975p 1.8
+ 26025p 0  26475p 0  26525p 1.8  27475p 1.8  27525p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  6475p 0  6525p 1.8  8475p 1.8  8525p 0  8975p 0
+ 9025p 1.8  9475p 1.8  9525p 0  9975p 0  10025p 1.8  10475p 1.8
+ 10525p 0  10975p 0  11025p 1.8  11475p 1.8  11525p 0  13475p 0
+ 13525p 1.8  14475p 1.8  14525p 0  14975p 0  15025p 1.8  15475p 1.8
+ 15525p 0  15975p 0  16025p 1.8  16475p 1.8  16525p 0  16975p 0
+ 17025p 1.8  17975p 1.8  18025p 0  18475p 0  18525p 1.8  19475p 1.8
+ 19525p 0  20975p 0  21025p 1.8  21975p 1.8  22025p 0  22475p 0
+ 22525p 1.8  22975p 1.8  23025p 0  23475p 0  23525p 1.8  23975p 1.8
+ 24025p 0  24975p 0  25025p 1.8  26475p 1.8  26525p 0  27475p 0
+ 27525p 1.8
+ )
Xdut a0 a1 a2 a3 b0 b1 b2 b3 g0 g1 g2 g3 p0 p1 p2 p3 vdd 0 pg4
Xld_p0 p0 vddl tb_loadinv
Xld_p1 p1 vddl tb_loadinv
Xld_p2 p2 vddl tb_loadinv
Xld_p3 p3 vddl tb_loadinv
Xld_g0 g0 vddl tb_loadinv
Xld_g1 g1 vddl tb_loadinv
Xld_g2 g2 vddl tb_loadinv
Xld_g3 g3 vddl tb_loadinv
Vstrb_pg4 strb_pg4 0 PWL(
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
+ 26475p 0  26900p 0  26905p 1  26970p 1  26975p 0  27400p 0
+ 27405p 1  27470p 1  27475p 0  27900p 0  27905p 1  27970p 1
+ 27975p 0
+ )
Vexp_p0 exp_p0 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  2880p 0
+ 2881p 1.8  3380p 1.8  3381p 0  3880p 0  3881p 1.8  4380p 1.8
+ 4381p 0  4880p 0  4881p 1.8  5380p 1.8  5381p 0  10380p 0
+ 10381p 1.8  10880p 1.8  10881p 0  11380p 0  11381p 1.8  12380p 1.8
+ 12381p 0  13380p 0  13381p 1.8  13880p 1.8  13881p 0  14880p 0
+ 14881p 1.8  15380p 1.8  15381p 0  16880p 0  16881p 1.8  17380p 1.8
+ 17381p 0  18880p 0  18881p 1.8  19380p 1.8  19381p 0  22380p 0
+ 22381p 1.8  22880p 1.8  22881p 0  23880p 0  23881p 1.8  24380p 1.8
+ 24381p 0  24880p 0  24881p 1.8  25880p 1.8  25881p 0  26380p 0
+ 26381p 1.8  27380p 1.8  27381p 0
+ )
Bchk_p0 chk_p0 0 V = v(strb_pg4) * u(abs(v(p0) - v(exp_p0)) - 0.9)
Vexp_p1 exp_p1 0 PWL(
+ 0p 0  9380p 0  9381p 1.8  11380p 1.8  11381p 0  11880p 0
+ 11881p 1.8  12880p 1.8  12881p 0  13880p 0  13881p 1.8  14380p 1.8
+ 14381p 0  15380p 0  15381p 1.8  20380p 1.8  20381p 0  21380p 0
+ 21381p 1.8  21880p 1.8  21881p 0  22380p 0  22381p 1.8  23380p 1.8
+ 23381p 0  23880p 0  23881p 1.8  24380p 1.8  24381p 0  24880p 0
+ 24881p 1.8  25880p 1.8  25881p 0  26380p 0  26381p 1.8  27380p 1.8
+ 27381p 0
+ )
Bchk_p1 chk_p1 0 V = v(strb_pg4) * u(abs(v(p1) - v(exp_p1)) - 0.9)
Vexp_p2 exp_p2 0 PWL(
+ 0p 0  9880p 0  9881p 1.8  11880p 1.8  11881p 0  13880p 0
+ 13881p 1.8  14880p 1.8  14881p 0  15380p 0  15381p 1.8  15880p 1.8
+ 15881p 0  16380p 0  16381p 1.8  17380p 1.8  17381p 0  17880p 0
+ 17881p 1.8  18380p 1.8  18381p 0  18880p 0  18881p 1.8  19380p 1.8
+ 19381p 0  19880p 0  19881p 1.8  20380p 1.8  20381p 0  21380p 0
+ 21381p 1.8  21880p 1.8  21881p 0  22380p 0  22381p 1.8  23380p 1.8
+ 23381p 0  24880p 0  24881p 1.8  25880p 1.8  25881p 0  26380p 0
+ 26381p 1.8  27380p 1.8  27381p 0
+ )
Bchk_p2 chk_p2 0 V = v(strb_pg4) * u(abs(v(p2) - v(exp_p2)) - 0.9)
Vexp_p3 exp_p3 0 PWL(
+ 0p 0  5880p 0  5881p 1.8  6380p 1.8  6381p 0  6880p 0
+ 6881p 1.8  7380p 1.8  7381p 0  7880p 0  7881p 1.8  8380p 1.8
+ 8381p 0  8880p 0  8881p 1.8  9880p 1.8  9881p 0  11380p 0
+ 11381p 1.8  12380p 1.8  12381p 0  13880p 0  13881p 1.8  14380p 1.8
+ 14381p 0  16880p 0  16881p 1.8  17380p 1.8  17381p 0  17880p 0
+ 17881p 1.8  18380p 1.8  18381p 0  18880p 0  18881p 1.8  20380p 1.8
+ 20381p 0  21380p 0  21381p 1.8  21880p 1.8  21881p 0  22380p 0
+ 22381p 1.8  23880p 1.8  23881p 0  24880p 0  24881p 1.8  25880p 1.8
+ 25881p 0  26380p 0  26381p 1.8  27380p 1.8  27381p 0
+ )
Bchk_p3 chk_p3 0 V = v(strb_pg4) * u(abs(v(p3) - v(exp_p3)) - 0.9)
Vexp_g0 exp_g0 0 PWL(
+ 0p 0  3380p 0  3381p 1.8  3880p 1.8  3881p 0  4380p 0
+ 4381p 1.8  4880p 1.8  4881p 0  9380p 0  9381p 1.8  10380p 1.8
+ 10381p 0  12880p 0  12881p 1.8  13380p 1.8  13381p 0  15380p 0
+ 15381p 1.8  15880p 1.8  15881p 0  17880p 0  17881p 1.8  18380p 1.8
+ 18381p 0  19380p 0  19381p 1.8  19880p 1.8  19881p 0  21380p 0
+ 21381p 1.8  21880p 1.8  21881p 0  25880p 0  25881p 1.8  26380p 1.8
+ 26381p 0  27380p 0  27381p 1.8  27880p 1.8  27881p 0
+ )
Bchk_g0 chk_g0 0 V = v(strb_pg4) * u(abs(v(g0) - v(exp_g0)) - 0.9)
Vexp_g1 exp_g1 0 PWL(
+ 0p 0  8380p 0  8381p 1.8  9380p 1.8  9381p 0  13380p 0
+ 13381p 1.8  13880p 1.8  13881p 0  14380p 0  14381p 1.8  15380p 1.8
+ 15381p 0  20880p 0  20881p 1.8  21380p 1.8  21381p 0  23380p 0
+ 23381p 1.8  23880p 1.8  23881p 0  25880p 0  25881p 1.8  26380p 1.8
+ 26381p 0  27880p 0  27881p 1.8
+ )
Bchk_g1 chk_g1 0 V = v(strb_pg4) * u(abs(v(g1) - v(exp_g1)) - 0.9)
Vexp_g2 exp_g2 0 PWL(
+ 0p 0  8380p 0  8381p 1.8  9880p 1.8  9881p 0  11880p 0
+ 11881p 1.8  12380p 1.8  12381p 0  13380p 0  13381p 1.8  13880p 1.8
+ 13881p 0  14880p 0  14881p 1.8  15380p 1.8  15381p 0  20880p 0
+ 20881p 1.8  21380p 1.8  21381p 0  21880p 0  21881p 1.8  22380p 1.8
+ 22381p 0  25880p 0  25881p 1.8  26380p 1.8  26381p 0  27380p 0
+ 27381p 1.8  27880p 1.8  27881p 0
+ )
Bchk_g2 chk_g2 0 V = v(strb_pg4) * u(abs(v(g2) - v(exp_g2)) - 0.9)
Vexp_g3 exp_g3 0 PWL(
+ 0p 0  7380p 0  7381p 1.8  7880p 1.8  7881p 0  8380p 0
+ 8381p 1.8  8880p 1.8  8881p 0  10380p 0  10381p 1.8  10880p 1.8
+ 10881p 0  14380p 0  14381p 1.8  14880p 1.8  14881p 0  15380p 0
+ 15381p 1.8  15880p 1.8  15881p 0  16380p 0  16381p 1.8  16880p 1.8
+ 16881p 0  17380p 0  17381p 1.8  17880p 1.8  17881p 0  21880p 0
+ 21881p 1.8  22380p 1.8  22381p 0  23880p 0  23881p 1.8  24380p 1.8
+ 24381p 0  25880p 0  25881p 1.8  26380p 1.8  26381p 0  27880p 0
+ 27881p 1.8
+ )
Bchk_g3 chk_g3 0 V = v(strb_pg4) * u(abs(v(g3) - v(exp_g3)) - 0.9)

.tran 1p 28200p

.control
set hcopydevtype=postscript
set hcopypscolor=1
set color0=white
set color1=black
save v(a0) v(a1) v(a2) v(a3) v(b0) v(b1) v(b2) v(b3)
save v(chk_g0) v(chk_g1) v(chk_g2) v(chk_g3) v(chk_p0) v(chk_p1) v(chk_p2) v(chk_p3)
save v(exp_g0) v(exp_g1) v(exp_g2) v(exp_g3) v(exp_p0) v(exp_p1) v(exp_p2) v(exp_p3)
save v(g0) v(g1) v(g2) v(g3) v(p0) v(p1) v(p2) v(p3)
save v(strb_pg4) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran err_p0 MAX v(chk_p0)
meas tran int_p0 INTEG v(chk_p0)
meas tran err_p1 MAX v(chk_p1)
meas tran int_p1 INTEG v(chk_p1)
meas tran err_p2 MAX v(chk_p2)
meas tran int_p2 INTEG v(chk_p2)
meas tran err_p3 MAX v(chk_p3)
meas tran int_p3 INTEG v(chk_p3)
meas tran err_g0 MAX v(chk_g0)
meas tran int_g0 INTEG v(chk_g0)
meas tran err_g1 MAX v(chk_g1)
meas tran int_g1 INTEG v(chk_g1)
meas tran err_g2 MAX v(chk_g2)
meas tran int_g2 INTEG v(chk_g2)
meas tran err_g3 MAX v(chk_g3)
meas tran int_g3 INTEG v(chk_g3)
meas tran tp_a0_p0_lh TRIG v(a0) VAL=0.9 RISE=1 TD=1400p TARG v(p0) VAL=0.9 RISE=1 TD=1400p
meas tran tp_a0_p0_hl TRIG v(a0) VAL=0.9 FALL=1 TD=1900p TARG v(p0) VAL=0.9 FALL=1 TD=1900p
meas tran tp_b0_p0_lh TRIG v(b0) VAL=0.9 RISE=1 TD=2400p TARG v(p0) VAL=0.9 RISE=1 TD=2400p
meas tran tp_a0_p0_hl_4 TRIG v(a0) VAL=0.9 RISE=1 TD=2900p TARG v(p0) VAL=0.9 FALL=1 TD=2900p
meas tran tp_a0_g0_lh TRIG v(a0) VAL=0.9 RISE=1 TD=2900p TARG v(g0) VAL=0.9 RISE=1 TD=2900p
meas tran tp_a0_p0_lh_5 TRIG v(a0) VAL=0.9 FALL=1 TD=3400p TARG v(p0) VAL=0.9 RISE=1 TD=3400p
meas tran tp_a0_g0_hl TRIG v(a0) VAL=0.9 FALL=1 TD=3400p TARG v(g0) VAL=0.9 FALL=1 TD=3400p
meas tran tp_a0_p0_hl_6 TRIG v(a0) VAL=0.9 RISE=1 TD=3900p TARG v(p0) VAL=0.9 FALL=1 TD=3900p
meas tran tp_a0_g0_lh_6 TRIG v(a0) VAL=0.9 RISE=1 TD=3900p TARG v(g0) VAL=0.9 RISE=1 TD=3900p
meas tran tp_a0_p0_lh_7 TRIG v(a0) VAL=0.9 FALL=1 TD=4400p TARG v(p0) VAL=0.9 RISE=1 TD=4400p
meas tran tp_a0_g0_hl_7 TRIG v(a0) VAL=0.9 FALL=1 TD=4400p TARG v(g0) VAL=0.9 FALL=1 TD=4400p
meas tran tp_b0_p0_hl TRIG v(b0) VAL=0.9 FALL=1 TD=4900p TARG v(p0) VAL=0.9 FALL=1 TD=4900p
meas tran tp_a3_p3_lh TRIG v(a3) VAL=0.9 RISE=1 TD=5400p TARG v(p3) VAL=0.9 RISE=1 TD=5400p
meas tran tp_a3_p3_hl TRIG v(a3) VAL=0.9 FALL=1 TD=5900p TARG v(p3) VAL=0.9 FALL=1 TD=5900p
meas tran tp_b3_p3_lh TRIG v(b3) VAL=0.9 RISE=1 TD=6400p TARG v(p3) VAL=0.9 RISE=1 TD=6400p
meas tran tp_a3_p3_hl_12 TRIG v(a3) VAL=0.9 RISE=1 TD=6900p TARG v(p3) VAL=0.9 FALL=1 TD=6900p
meas tran tp_a3_g3_lh TRIG v(a3) VAL=0.9 RISE=1 TD=6900p TARG v(g3) VAL=0.9 RISE=1 TD=6900p
meas tran tp_a3_p3_lh_13 TRIG v(a3) VAL=0.9 FALL=1 TD=7400p TARG v(p3) VAL=0.9 RISE=1 TD=7400p
meas tran tp_a3_g3_hl TRIG v(a3) VAL=0.9 FALL=1 TD=7400p TARG v(g3) VAL=0.9 FALL=1 TD=7400p
* ---- functional check 'pg4': 54 sampled vectors x 8 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_pg4 = 99
let nfail_pg4 = (err_p0 gt 0.5) + (err_p1 gt 0.5) + (err_p2 gt 0.5) + (err_p3 gt 0.5) + (err_g0 gt 0.5) + (err_g1 gt 0.5) + (err_g2 gt 0.5) + (err_g3 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK pg4: 54 vectors, outputs p0 p1 p2 p3 g0 g1 g2 g3"
let nbad_p0 = int_p0 / 7e-11
echo "  p0    : wrong samples = $&nbad_p0"
let nbad_p1 = int_p1 / 7e-11
echo "  p1    : wrong samples = $&nbad_p1"
let nbad_p2 = int_p2 / 7e-11
echo "  p2    : wrong samples = $&nbad_p2"
let nbad_p3 = int_p3 / 7e-11
echo "  p3    : wrong samples = $&nbad_p3"
let nbad_g0 = int_g0 / 7e-11
echo "  g0    : wrong samples = $&nbad_g0"
let nbad_g1 = int_g1 / 7e-11
echo "  g1    : wrong samples = $&nbad_g1"
let nbad_g2 = int_g2 / 7e-11
echo "  g2    : wrong samples = $&nbad_g2"
let nbad_g3 = int_g3 / 7e-11
echo "  g3    : wrong samples = $&nbad_g3"
if nfail_pg4 lt 0.5
  echo "  RESULT pg4: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT pg4: FAIL in $&nfail_pg4 output(s)"
end
echo "================ pg4: delay arcs (single input switching, 50%-50%) ================"
echo "  tp_a0_p0_lh            = $&tp_a0_p0_lh"
echo "  tp_a0_p0_hl            = $&tp_a0_p0_hl"
echo "  tp_b0_p0_lh            = $&tp_b0_p0_lh"
echo "  tp_a0_p0_hl_4          = $&tp_a0_p0_hl_4"
echo "  tp_a0_g0_lh            = $&tp_a0_g0_lh"
echo "  tp_a0_p0_lh_5          = $&tp_a0_p0_lh_5"
echo "  tp_a0_g0_hl            = $&tp_a0_g0_hl"
echo "  tp_a0_p0_hl_6          = $&tp_a0_p0_hl_6"
echo "  tp_a0_g0_lh_6          = $&tp_a0_g0_lh_6"
echo "  tp_a0_p0_lh_7          = $&tp_a0_p0_lh_7"
echo "  tp_a0_g0_hl_7          = $&tp_a0_g0_hl_7"
echo "  tp_b0_p0_hl            = $&tp_b0_p0_hl"
echo "  tp_a3_p3_lh            = $&tp_a3_p3_lh"
echo "  tp_a3_p3_hl            = $&tp_a3_p3_hl"
echo "  tp_b3_p3_lh            = $&tp_b3_p3_lh"
echo "  tp_a3_p3_hl_12         = $&tp_a3_p3_hl_12"
echo "  tp_a3_g3_lh            = $&tp_a3_g3_lh"
echo "  tp_a3_p3_lh_13         = $&tp_a3_p3_lh_13"
echo "  tp_a3_g3_hl            = $&tp_a3_g3_hl"
let tpmax_pg4 = tp_a0_p0_lh
let tpmax_pg4 = (tpmax_pg4 + tp_a0_p0_hl + abs(tpmax_pg4 - tp_a0_p0_hl))/2
let tpmax_pg4 = (tpmax_pg4 + tp_b0_p0_lh + abs(tpmax_pg4 - tp_b0_p0_lh))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_p0_hl_4 + abs(tpmax_pg4 - tp_a0_p0_hl_4))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_g0_lh + abs(tpmax_pg4 - tp_a0_g0_lh))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_p0_lh_5 + abs(tpmax_pg4 - tp_a0_p0_lh_5))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_g0_hl + abs(tpmax_pg4 - tp_a0_g0_hl))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_p0_hl_6 + abs(tpmax_pg4 - tp_a0_p0_hl_6))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_g0_lh_6 + abs(tpmax_pg4 - tp_a0_g0_lh_6))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_p0_lh_7 + abs(tpmax_pg4 - tp_a0_p0_lh_7))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a0_g0_hl_7 + abs(tpmax_pg4 - tp_a0_g0_hl_7))/2
let tpmax_pg4 = (tpmax_pg4 + tp_b0_p0_hl + abs(tpmax_pg4 - tp_b0_p0_hl))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_p3_lh + abs(tpmax_pg4 - tp_a3_p3_lh))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_p3_hl + abs(tpmax_pg4 - tp_a3_p3_hl))/2
let tpmax_pg4 = (tpmax_pg4 + tp_b3_p3_lh + abs(tpmax_pg4 - tp_b3_p3_lh))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_p3_hl_12 + abs(tpmax_pg4 - tp_a3_p3_hl_12))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_g3_lh + abs(tpmax_pg4 - tp_a3_g3_lh))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_p3_lh_13 + abs(tpmax_pg4 - tp_a3_p3_lh_13))/2
let tpmax_pg4 = (tpmax_pg4 + tp_a3_g3_hl + abs(tpmax_pg4 - tp_a3_g3_hl))/2
echo "  == worst arc of pg4: $&tpmax_pg4"
set curplottitle=Sraddha-2025102045-PartI-Q3-pg4-inputs-PostLayout
plot v(a0) v(a1)+2 v(a2)+4 v(a3)+6 v(b0)+8 v(b1)+10 v(b2)+12 v(b3)+14 xlimit 800p 8200p
hardcopy Sraddha_2025102045_PartI_Q3_pg4_inputs_PostLayout.eps v(a0) v(a1)+2 v(a2)+4 v(a3)+6 v(b0)+8 v(b1)+10 v(b2)+12 v(b3)+14 xlimit 800p 8200p
set curplottitle=Sraddha-2025102045-PartI-Q3-pg4-outputs-PostLayout
plot v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(g0)+8 v(g1)+10 v(g2)+12 v(g3)+14 xlimit 800p 8200p
hardcopy Sraddha_2025102045_PartI_Q3_pg4_outputs_PostLayout.eps v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(g0)+8 v(g1)+10 v(g2)+12 v(g3)+14 xlimit 800p 8200p
set curplottitle=Sraddha-2025102045-PartI-Q3-pg4-outputs-all-vectors-PostLayout
plot v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(g0)+8 v(g1)+10 v(g2)+12 v(g3)+14
hardcopy Sraddha_2025102045_PartI_Q3_pg4_outputs_all_vectors_PostLayout.eps v(p0) v(p1)+2 v(p2)+4 v(p3)+6 v(g0)+8 v(g1)+10 v(g2)+12 v(g3)+14
.endc
.end
