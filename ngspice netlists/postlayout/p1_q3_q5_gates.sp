* p1_q3_q5_gates.sp
* Sraddha 2025102045 - Part I Q3/Q5: library gates AND2-5, OR2-5, XOR (truth table + delays)
* POSTLAYOUT netlist

.include models.sp
.include and2.spice
.include and3.spice
.include and4.spice
.include and5.spice
.include or2.spice
.include or3.spice
.include or4.spice
.include or5.spice
.include xor.spice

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

Vand2_a and2_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2475p 0
+ 2525p 1.8  3975p 1.8  4025p 0  4475p 0  4525p 1.8  4975p 1.8
+ 5025p 0  5475p 0  5525p 1.8
+ )
Vand2_b and2_b 0 PWL(
+ 0p 1.8  2475p 1.8  2525p 0  2975p 0  3025p 1.8  3475p 1.8
+ 3525p 0  4975p 0  5025p 1.8
+ )
Xand2 and2_a and2_b and2_y vdd 0 and2
Xld_and2_y and2_y vddl tb_loadinv
Vstrb_and2 strb_and2 0 PWL(
+ 0p 0  1400p 0  1405p 1  1470p 1  1475p 0  1900p 0
+ 1905p 1  1970p 1  1975p 0  2400p 0  2405p 1  2470p 1
+ 2475p 0  2900p 0  2905p 1  2970p 1  2975p 0  3400p 0
+ 3405p 1  3470p 1  3475p 0  3900p 0  3905p 1  3970p 1
+ 3975p 0  4400p 0  4405p 1  4470p 1  4475p 0  4900p 0
+ 4905p 1  4970p 1  4975p 0  5400p 0  5405p 1  5470p 1
+ 5475p 0  5900p 0  5905p 1  5970p 1  5975p 0
+ )
Vexp_and2_y exp_and2_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  5880p 0  5881p 1.8
+ )
Bchk_and2_y chk_and2_y 0 V = v(strb_and2) * u(abs(v(and2_y) - v(exp_and2_y)) - 0.9)
Vand3_a and3_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2475p 0
+ 2525p 1.8  5475p 1.8  5525p 0  5975p 0  6025p 1.8  6475p 1.8
+ 6525p 0  6975p 0  7025p 1.8  7475p 1.8  7525p 0  7975p 0
+ 8025p 1.8  8475p 1.8  8525p 0  8975p 0  9025p 1.8
+ )
Vand3_b and3_b 0 PWL(
+ 0p 1.8  2475p 1.8  2525p 0  2975p 0  3025p 1.8  3475p 1.8
+ 3525p 0  3975p 0  4025p 1.8  5475p 1.8  5525p 0  6475p 0
+ 6525p 1.8  7475p 1.8  7525p 0  8475p 0  8525p 1.8
+ )
Vand3_c and3_c 0 PWL(
+ 0p 1.8  3975p 1.8  4025p 0  4475p 0  4525p 1.8  4975p 1.8
+ 5025p 0  7475p 0  7525p 1.8
+ )
Xand3 and3_a and3_b and3_c and3_y vdd 0 and3
Xld_and3_y and3_y vddl tb_loadinv
Vstrb_and3 strb_and3 0 PWL(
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
+ 9405p 1  9470p 1  9475p 0
+ )
Vexp_and3_y exp_and3_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  9380p 0  9381p 1.8
+ )
Bchk_and3_y chk_and3_y 0 V = v(strb_and3) * u(abs(v(and3_y) - v(exp_and3_y)) - 0.9)
Vand4_a and4_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2475p 0
+ 2525p 1.8  6975p 1.8  7025p 0  7475p 0  7525p 1.8  7975p 1.8
+ 8025p 0  8475p 0  8525p 1.8  8975p 1.8  9025p 0  9475p 0
+ 9525p 1.8  9975p 1.8  10025p 0  10475p 0  10525p 1.8  10975p 1.8
+ 11025p 0  11475p 0  11525p 1.8  11975p 1.8  12025p 0  12475p 0
+ 12525p 1.8  12975p 1.8  13025p 0  13475p 0  13525p 1.8  13975p 1.8
+ 14025p 0  14475p 0  14525p 1.8
+ )
Vand4_b and4_b 0 PWL(
+ 0p 1.8  2475p 1.8  2525p 0  2975p 0  3025p 1.8  3475p 1.8
+ 3525p 0  3975p 0  4025p 1.8  6975p 1.8  7025p 0  7975p 0
+ 8025p 1.8  8975p 1.8  9025p 0  9975p 0  10025p 1.8  10975p 1.8
+ 11025p 0  11975p 0  12025p 1.8  12975p 1.8  13025p 0  13975p 0
+ 14025p 1.8
+ )
Vand4_c and4_c 0 PWL(
+ 0p 1.8  3975p 1.8  4025p 0  4475p 0  4525p 1.8  4975p 1.8
+ 5025p 0  5475p 0  5525p 1.8  6975p 1.8  7025p 0  8975p 0
+ 9025p 1.8  10975p 1.8  11025p 0  12975p 0  13025p 1.8
+ )
Vand4_d and4_d 0 PWL(
+ 0p 1.8  5475p 1.8  5525p 0  5975p 0  6025p 1.8  6475p 1.8
+ 6525p 0  10975p 0  11025p 1.8
+ )
Xand4 and4_a and4_b and4_c and4_d and4_y vdd 0 and4
Xld_and4_y and4_y vddl tb_loadinv
Vstrb_and4 strb_and4 0 PWL(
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
+ 14475p 0  14900p 0  14905p 1  14970p 1  14975p 0
+ )
Vexp_and4_y exp_and4_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  6380p 0  6381p 1.8  6880p 1.8  6881p 0  14880p 0
+ 14881p 1.8
+ )
Bchk_and4_y chk_and4_y 0 V = v(strb_and4) * u(abs(v(and4_y) - v(exp_and4_y)) - 0.9)
Vand5_a and5_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2475p 0
+ 2525p 1.8  8475p 1.8  8525p 0  8975p 0  9025p 1.8  9475p 1.8
+ 9525p 0  9975p 0  10025p 1.8  10475p 1.8  10525p 0  10975p 0
+ 11025p 1.8  11475p 1.8  11525p 0  11975p 0  12025p 1.8  12475p 1.8
+ 12525p 0  12975p 0  13025p 1.8  13475p 1.8  13525p 0  13975p 0
+ 14025p 1.8  14475p 1.8  14525p 0  14975p 0  15025p 1.8  15475p 1.8
+ 15525p 0  15975p 0  16025p 1.8  16475p 1.8  16525p 0  16975p 0
+ 17025p 1.8  17475p 1.8  17525p 0  17975p 0  18025p 1.8  18475p 1.8
+ 18525p 0  18975p 0  19025p 1.8  19475p 1.8  19525p 0  19975p 0
+ 20025p 1.8  20475p 1.8  20525p 0  20975p 0  21025p 1.8  21475p 1.8
+ 21525p 0  21975p 0  22025p 1.8  22475p 1.8  22525p 0  22975p 0
+ 23025p 1.8  23475p 1.8  23525p 0  23975p 0  24025p 1.8
+ )
Vand5_b and5_b 0 PWL(
+ 0p 1.8  2475p 1.8  2525p 0  2975p 0  3025p 1.8  3475p 1.8
+ 3525p 0  3975p 0  4025p 1.8  8475p 1.8  8525p 0  9475p 0
+ 9525p 1.8  10475p 1.8  10525p 0  11475p 0  11525p 1.8  12475p 1.8
+ 12525p 0  13475p 0  13525p 1.8  14475p 1.8  14525p 0  15475p 0
+ 15525p 1.8  16475p 1.8  16525p 0  17475p 0  17525p 1.8  18475p 1.8
+ 18525p 0  19475p 0  19525p 1.8  20475p 1.8  20525p 0  21475p 0
+ 21525p 1.8  22475p 1.8  22525p 0  23475p 0  23525p 1.8
+ )
Vand5_c and5_c 0 PWL(
+ 0p 1.8  3975p 1.8  4025p 0  4475p 0  4525p 1.8  4975p 1.8
+ 5025p 0  5475p 0  5525p 1.8  8475p 1.8  8525p 0  10475p 0
+ 10525p 1.8  12475p 1.8  12525p 0  14475p 0  14525p 1.8  16475p 1.8
+ 16525p 0  18475p 0  18525p 1.8  20475p 1.8  20525p 0  22475p 0
+ 22525p 1.8
+ )
Vand5_d and5_d 0 PWL(
+ 0p 1.8  5475p 1.8  5525p 0  5975p 0  6025p 1.8  6475p 1.8
+ 6525p 0  6975p 0  7025p 1.8  8475p 1.8  8525p 0  12475p 0
+ 12525p 1.8  16475p 1.8  16525p 0  20475p 0  20525p 1.8
+ )
Vand5_e and5_e 0 PWL(
+ 0p 1.8  6975p 1.8  7025p 0  7475p 0  7525p 1.8  7975p 1.8
+ 8025p 0  16475p 0  16525p 1.8
+ )
Xand5 and5_a and5_b and5_c and5_d and5_e and5_y vdd 0 and5
Xld_and5_y and5_y vddl tb_loadinv
Vstrb_and5 strb_and5 0 PWL(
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
+ 24405p 1  24470p 1  24475p 0
+ )
Vexp_and5_y exp_and5_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  6380p 0  6381p 1.8  6880p 1.8  6881p 0  7880p 0
+ 7881p 1.8  8380p 1.8  8381p 0  24380p 0  24381p 1.8
+ )
Bchk_and5_y chk_and5_y 0 V = v(strb_and5) * u(abs(v(and5_y) - v(exp_and5_y)) - 0.9)
Vor2_a or2_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  4475p 0
+ 4525p 1.8  4975p 1.8  5025p 0  5475p 0  5525p 1.8
+ )
Vor2_b or2_b 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  3475p 1.8  3525p 0  4975p 0
+ 5025p 1.8
+ )
Xor2 or2_a or2_b or2_y vdd 0 or2
Xld_or2_y or2_y vddl tb_loadinv
Vstrb_or2 strb_or2 0 PWL(
+ 0p 0  1400p 0  1405p 1  1470p 1  1475p 0  1900p 0
+ 1905p 1  1970p 1  1975p 0  2400p 0  2405p 1  2470p 1
+ 2475p 0  2900p 0  2905p 1  2970p 1  2975p 0  3400p 0
+ 3405p 1  3470p 1  3475p 0  3900p 0  3905p 1  3970p 1
+ 3975p 0  4400p 0  4405p 1  4470p 1  4475p 0  4900p 0
+ 4905p 1  4970p 1  4975p 0  5400p 0  5405p 1  5470p 1
+ 5475p 0  5900p 0  5905p 1  5970p 1  5975p 0
+ )
Vexp_or2_y exp_or2_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8
+ )
Bchk_or2_y chk_or2_y 0 V = v(strb_or2) * u(abs(v(or2_y) - v(exp_or2_y)) - 0.9)
Vor3_a or3_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  5975p 0
+ 6025p 1.8  6475p 1.8  6525p 0  6975p 0  7025p 1.8  7475p 1.8
+ 7525p 0  7975p 0  8025p 1.8  8475p 1.8  8525p 0  8975p 0
+ 9025p 1.8
+ )
Vor3_b or3_b 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  3475p 1.8  3525p 0  6475p 0
+ 6525p 1.8  7475p 1.8  7525p 0  8475p 0  8525p 1.8
+ )
Vor3_c or3_c 0 PWL(
+ 0p 0  4475p 0  4525p 1.8  4975p 1.8  5025p 0  7475p 0
+ 7525p 1.8
+ )
Xor3 or3_a or3_b or3_c or3_y vdd 0 or3
Xld_or3_y or3_y vddl tb_loadinv
Vstrb_or3 strb_or3 0 PWL(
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
+ 9405p 1  9470p 1  9475p 0
+ )
Vexp_or3_y exp_or3_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  6380p 0  6381p 1.8
+ )
Bchk_or3_y chk_or3_y 0 V = v(strb_or3) * u(abs(v(or3_y) - v(exp_or3_y)) - 0.9)
Vor4_a or4_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  7475p 0
+ 7525p 1.8  7975p 1.8  8025p 0  8475p 0  8525p 1.8  8975p 1.8
+ 9025p 0  9475p 0  9525p 1.8  9975p 1.8  10025p 0  10475p 0
+ 10525p 1.8  10975p 1.8  11025p 0  11475p 0  11525p 1.8  11975p 1.8
+ 12025p 0  12475p 0  12525p 1.8  12975p 1.8  13025p 0  13475p 0
+ 13525p 1.8  13975p 1.8  14025p 0  14475p 0  14525p 1.8
+ )
Vor4_b or4_b 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  3475p 1.8  3525p 0  7975p 0
+ 8025p 1.8  8975p 1.8  9025p 0  9975p 0  10025p 1.8  10975p 1.8
+ 11025p 0  11975p 0  12025p 1.8  12975p 1.8  13025p 0  13975p 0
+ 14025p 1.8
+ )
Vor4_c or4_c 0 PWL(
+ 0p 0  4475p 0  4525p 1.8  4975p 1.8  5025p 0  8975p 0
+ 9025p 1.8  10975p 1.8  11025p 0  12975p 0  13025p 1.8
+ )
Vor4_d or4_d 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  6475p 1.8  6525p 0  10975p 0
+ 11025p 1.8
+ )
Xor4 or4_a or4_b or4_c or4_d or4_y vdd 0 or4
Xld_or4_y or4_y vddl tb_loadinv
Vstrb_or4 strb_or4 0 PWL(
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
+ 14475p 0  14900p 0  14905p 1  14970p 1  14975p 0
+ )
Vexp_or4_y exp_or4_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  6380p 0  6381p 1.8  6880p 1.8  6881p 0  7880p 0
+ 7881p 1.8
+ )
Bchk_or4_y chk_or4_y 0 V = v(strb_or4) * u(abs(v(or4_y) - v(exp_or4_y)) - 0.9)
Vor5_a or5_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  8975p 0
+ 9025p 1.8  9475p 1.8  9525p 0  9975p 0  10025p 1.8  10475p 1.8
+ 10525p 0  10975p 0  11025p 1.8  11475p 1.8  11525p 0  11975p 0
+ 12025p 1.8  12475p 1.8  12525p 0  12975p 0  13025p 1.8  13475p 1.8
+ 13525p 0  13975p 0  14025p 1.8  14475p 1.8  14525p 0  14975p 0
+ 15025p 1.8  15475p 1.8  15525p 0  15975p 0  16025p 1.8  16475p 1.8
+ 16525p 0  16975p 0  17025p 1.8  17475p 1.8  17525p 0  17975p 0
+ 18025p 1.8  18475p 1.8  18525p 0  18975p 0  19025p 1.8  19475p 1.8
+ 19525p 0  19975p 0  20025p 1.8  20475p 1.8  20525p 0  20975p 0
+ 21025p 1.8  21475p 1.8  21525p 0  21975p 0  22025p 1.8  22475p 1.8
+ 22525p 0  22975p 0  23025p 1.8  23475p 1.8  23525p 0  23975p 0
+ 24025p 1.8
+ )
Vor5_b or5_b 0 PWL(
+ 0p 0  2975p 0  3025p 1.8  3475p 1.8  3525p 0  9475p 0
+ 9525p 1.8  10475p 1.8  10525p 0  11475p 0  11525p 1.8  12475p 1.8
+ 12525p 0  13475p 0  13525p 1.8  14475p 1.8  14525p 0  15475p 0
+ 15525p 1.8  16475p 1.8  16525p 0  17475p 0  17525p 1.8  18475p 1.8
+ 18525p 0  19475p 0  19525p 1.8  20475p 1.8  20525p 0  21475p 0
+ 21525p 1.8  22475p 1.8  22525p 0  23475p 0  23525p 1.8
+ )
Vor5_c or5_c 0 PWL(
+ 0p 0  4475p 0  4525p 1.8  4975p 1.8  5025p 0  10475p 0
+ 10525p 1.8  12475p 1.8  12525p 0  14475p 0  14525p 1.8  16475p 1.8
+ 16525p 0  18475p 0  18525p 1.8  20475p 1.8  20525p 0  22475p 0
+ 22525p 1.8
+ )
Vor5_d or5_d 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  6475p 1.8  6525p 0  12475p 0
+ 12525p 1.8  16475p 1.8  16525p 0  20475p 0  20525p 1.8
+ )
Vor5_e or5_e 0 PWL(
+ 0p 0  7475p 0  7525p 1.8  7975p 1.8  8025p 0  16475p 0
+ 16525p 1.8
+ )
Xor5 or5_a or5_b or5_c or5_d or5_e or5_y vdd 0 or5
Xld_or5_y or5_y vddl tb_loadinv
Vstrb_or5 strb_or5 0 PWL(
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
+ 24405p 1  24470p 1  24475p 0
+ )
Vexp_or5_y exp_or5_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  3380p 0
+ 3381p 1.8  3880p 1.8  3881p 0  4880p 0  4881p 1.8  5380p 1.8
+ 5381p 0  6380p 0  6381p 1.8  6880p 1.8  6881p 0  7880p 0
+ 7881p 1.8  8380p 1.8  8381p 0  9380p 0  9381p 1.8
+ )
Bchk_or5_y chk_or5_y 0 V = v(strb_or5) * u(abs(v(or5_y) - v(exp_or5_y)) - 0.9)
Vxor_a xor_a 0 PWL(
+ 0p 0  1475p 0  1525p 1.8  1975p 1.8  2025p 0  2975p 0
+ 3025p 1.8  3475p 1.8  3525p 0  3975p 0  4025p 1.8  5475p 1.8
+ 5525p 0
+ )
Vxor_b xor_b 0 PWL(
+ 0p 0  2475p 0  2525p 1.8  4475p 1.8  4525p 0  4975p 0
+ 5025p 1.8  5475p 1.8  5525p 0
+ )
Xinva xor_a xor_abar vddl tb_inv
Xinvb xor_b xor_bbar vddl tb_inv
Xxor vdd 0 xor_a xor_bbar xor_b xor_abar xor_y xor
Xld_xor_y xor_y vddl tb_loadinv
Vstrb_xor strb_xor 0 PWL(
+ 0p 0  1400p 0  1405p 1  1470p 1  1475p 0  1900p 0
+ 1905p 1  1970p 1  1975p 0  2400p 0  2405p 1  2470p 1
+ 2475p 0  2900p 0  2905p 1  2970p 1  2975p 0  3400p 0
+ 3405p 1  3470p 1  3475p 0  3900p 0  3905p 1  3970p 1
+ 3975p 0  4400p 0  4405p 1  4470p 1  4475p 0  4900p 0
+ 4905p 1  4970p 1  4975p 0  5400p 0  5405p 1  5470p 1
+ 5475p 0  5900p 0  5905p 1  5970p 1  5975p 0
+ )
Vexp_xor_y exp_xor_y 0 PWL(
+ 0p 0  1880p 0  1881p 1.8  2380p 1.8  2381p 0  2880p 0
+ 2881p 1.8  3380p 1.8  3381p 0  3880p 0  3881p 1.8  4380p 1.8
+ 4381p 0  4880p 0  4881p 1.8  5380p 1.8  5381p 0
+ )
Bchk_xor_y chk_xor_y 0 V = v(strb_xor) * u(abs(v(xor_y) - v(exp_xor_y)) - 0.9)

.tran 1p 24700p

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
save v(and2_a) v(and2_b) v(and2_y) v(and3_a) v(and3_b) v(and3_c) v(and3_y) v(and4_a)
save v(and4_b) v(and4_c) v(and4_d) v(and4_y) v(and5_a) v(and5_b) v(and5_c) v(and5_d)
save v(and5_e) v(and5_y) v(chk_and2_y) v(chk_and3_y) v(chk_and4_y) v(chk_and5_y) v(chk_or2_y) v(chk_or3_y)
save v(chk_or4_y) v(chk_or5_y) v(chk_xor_y) v(exp_and2_y) v(exp_and3_y) v(exp_and4_y) v(exp_and5_y) v(exp_or2_y)
save v(exp_or3_y) v(exp_or4_y) v(exp_or5_y) v(exp_xor_y) v(or2_a) v(or2_b) v(or2_y) v(or3_a)
save v(or3_b) v(or3_c) v(or3_y) v(or4_a) v(or4_b) v(or4_c) v(or4_d) v(or4_y)
save v(or5_a) v(or5_b) v(or5_c) v(or5_d) v(or5_e) v(or5_y) v(strb_and2) v(strb_and3)
save v(strb_and4) v(strb_and5) v(strb_or2) v(strb_or3) v(strb_or4) v(strb_or5) v(strb_xor) v(xor_a)
save v(xor_b) v(xor_y) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran err_and2_y MAX v(chk_and2_y)
meas tran int_and2_y INTEG v(chk_and2_y)
meas tran tp_and2_a_lh TRIG v(and2_a) VAL=0.9 RISE=1 TD=1400p TARG v(and2_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_and2_a_hl TRIG v(and2_a) VAL=0.9 FALL=1 TD=1900p TARG v(and2_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_and2_b_lh TRIG v(and2_b) VAL=0.9 RISE=1 TD=2900p TARG v(and2_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_and2_b_hl TRIG v(and2_b) VAL=0.9 FALL=1 TD=3400p TARG v(and2_y) VAL=0.9 FALL=1 TD=3400p
meas tran err_and3_y MAX v(chk_and3_y)
meas tran int_and3_y INTEG v(chk_and3_y)
meas tran tp_and3_a_lh TRIG v(and3_a) VAL=0.9 RISE=1 TD=1400p TARG v(and3_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_and3_a_hl TRIG v(and3_a) VAL=0.9 FALL=1 TD=1900p TARG v(and3_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_and3_b_lh TRIG v(and3_b) VAL=0.9 RISE=1 TD=2900p TARG v(and3_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_and3_b_hl TRIG v(and3_b) VAL=0.9 FALL=1 TD=3400p TARG v(and3_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_and3_c_lh TRIG v(and3_c) VAL=0.9 RISE=1 TD=4400p TARG v(and3_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_and3_c_hl TRIG v(and3_c) VAL=0.9 FALL=1 TD=4900p TARG v(and3_y) VAL=0.9 FALL=1 TD=4900p
meas tran err_and4_y MAX v(chk_and4_y)
meas tran int_and4_y INTEG v(chk_and4_y)
meas tran tp_and4_a_lh TRIG v(and4_a) VAL=0.9 RISE=1 TD=1400p TARG v(and4_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_and4_a_hl TRIG v(and4_a) VAL=0.9 FALL=1 TD=1900p TARG v(and4_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_and4_b_lh TRIG v(and4_b) VAL=0.9 RISE=1 TD=2900p TARG v(and4_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_and4_b_hl TRIG v(and4_b) VAL=0.9 FALL=1 TD=3400p TARG v(and4_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_and4_c_lh TRIG v(and4_c) VAL=0.9 RISE=1 TD=4400p TARG v(and4_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_and4_c_hl TRIG v(and4_c) VAL=0.9 FALL=1 TD=4900p TARG v(and4_y) VAL=0.9 FALL=1 TD=4900p
meas tran tp_and4_d_lh TRIG v(and4_d) VAL=0.9 RISE=1 TD=5900p TARG v(and4_y) VAL=0.9 RISE=1 TD=5900p
meas tran tp_and4_d_hl TRIG v(and4_d) VAL=0.9 FALL=1 TD=6400p TARG v(and4_y) VAL=0.9 FALL=1 TD=6400p
meas tran err_and5_y MAX v(chk_and5_y)
meas tran int_and5_y INTEG v(chk_and5_y)
meas tran tp_and5_a_lh TRIG v(and5_a) VAL=0.9 RISE=1 TD=1400p TARG v(and5_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_and5_a_hl TRIG v(and5_a) VAL=0.9 FALL=1 TD=1900p TARG v(and5_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_and5_b_lh TRIG v(and5_b) VAL=0.9 RISE=1 TD=2900p TARG v(and5_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_and5_b_hl TRIG v(and5_b) VAL=0.9 FALL=1 TD=3400p TARG v(and5_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_and5_c_lh TRIG v(and5_c) VAL=0.9 RISE=1 TD=4400p TARG v(and5_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_and5_c_hl TRIG v(and5_c) VAL=0.9 FALL=1 TD=4900p TARG v(and5_y) VAL=0.9 FALL=1 TD=4900p
meas tran tp_and5_d_lh TRIG v(and5_d) VAL=0.9 RISE=1 TD=5900p TARG v(and5_y) VAL=0.9 RISE=1 TD=5900p
meas tran tp_and5_d_hl TRIG v(and5_d) VAL=0.9 FALL=1 TD=6400p TARG v(and5_y) VAL=0.9 FALL=1 TD=6400p
meas tran tp_and5_e_lh TRIG v(and5_e) VAL=0.9 RISE=1 TD=7400p TARG v(and5_y) VAL=0.9 RISE=1 TD=7400p
meas tran tp_and5_e_hl TRIG v(and5_e) VAL=0.9 FALL=1 TD=7900p TARG v(and5_y) VAL=0.9 FALL=1 TD=7900p
meas tran err_or2_y MAX v(chk_or2_y)
meas tran int_or2_y INTEG v(chk_or2_y)
meas tran tp_or2_a_lh TRIG v(or2_a) VAL=0.9 RISE=1 TD=1400p TARG v(or2_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_or2_a_hl TRIG v(or2_a) VAL=0.9 FALL=1 TD=1900p TARG v(or2_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_or2_b_lh TRIG v(or2_b) VAL=0.9 RISE=1 TD=2900p TARG v(or2_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_or2_b_hl TRIG v(or2_b) VAL=0.9 FALL=1 TD=3400p TARG v(or2_y) VAL=0.9 FALL=1 TD=3400p
meas tran err_or3_y MAX v(chk_or3_y)
meas tran int_or3_y INTEG v(chk_or3_y)
meas tran tp_or3_a_lh TRIG v(or3_a) VAL=0.9 RISE=1 TD=1400p TARG v(or3_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_or3_a_hl TRIG v(or3_a) VAL=0.9 FALL=1 TD=1900p TARG v(or3_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_or3_b_lh TRIG v(or3_b) VAL=0.9 RISE=1 TD=2900p TARG v(or3_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_or3_b_hl TRIG v(or3_b) VAL=0.9 FALL=1 TD=3400p TARG v(or3_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_or3_c_lh TRIG v(or3_c) VAL=0.9 RISE=1 TD=4400p TARG v(or3_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_or3_c_hl TRIG v(or3_c) VAL=0.9 FALL=1 TD=4900p TARG v(or3_y) VAL=0.9 FALL=1 TD=4900p
meas tran err_or4_y MAX v(chk_or4_y)
meas tran int_or4_y INTEG v(chk_or4_y)
meas tran tp_or4_a_lh TRIG v(or4_a) VAL=0.9 RISE=1 TD=1400p TARG v(or4_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_or4_a_hl TRIG v(or4_a) VAL=0.9 FALL=1 TD=1900p TARG v(or4_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_or4_b_lh TRIG v(or4_b) VAL=0.9 RISE=1 TD=2900p TARG v(or4_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_or4_b_hl TRIG v(or4_b) VAL=0.9 FALL=1 TD=3400p TARG v(or4_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_or4_c_lh TRIG v(or4_c) VAL=0.9 RISE=1 TD=4400p TARG v(or4_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_or4_c_hl TRIG v(or4_c) VAL=0.9 FALL=1 TD=4900p TARG v(or4_y) VAL=0.9 FALL=1 TD=4900p
meas tran tp_or4_d_lh TRIG v(or4_d) VAL=0.9 RISE=1 TD=5900p TARG v(or4_y) VAL=0.9 RISE=1 TD=5900p
meas tran tp_or4_d_hl TRIG v(or4_d) VAL=0.9 FALL=1 TD=6400p TARG v(or4_y) VAL=0.9 FALL=1 TD=6400p
meas tran err_or5_y MAX v(chk_or5_y)
meas tran int_or5_y INTEG v(chk_or5_y)
meas tran tp_or5_a_lh TRIG v(or5_a) VAL=0.9 RISE=1 TD=1400p TARG v(or5_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_or5_a_hl TRIG v(or5_a) VAL=0.9 FALL=1 TD=1900p TARG v(or5_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_or5_b_lh TRIG v(or5_b) VAL=0.9 RISE=1 TD=2900p TARG v(or5_y) VAL=0.9 RISE=1 TD=2900p
meas tran tp_or5_b_hl TRIG v(or5_b) VAL=0.9 FALL=1 TD=3400p TARG v(or5_y) VAL=0.9 FALL=1 TD=3400p
meas tran tp_or5_c_lh TRIG v(or5_c) VAL=0.9 RISE=1 TD=4400p TARG v(or5_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_or5_c_hl TRIG v(or5_c) VAL=0.9 FALL=1 TD=4900p TARG v(or5_y) VAL=0.9 FALL=1 TD=4900p
meas tran tp_or5_d_lh TRIG v(or5_d) VAL=0.9 RISE=1 TD=5900p TARG v(or5_y) VAL=0.9 RISE=1 TD=5900p
meas tran tp_or5_d_hl TRIG v(or5_d) VAL=0.9 FALL=1 TD=6400p TARG v(or5_y) VAL=0.9 FALL=1 TD=6400p
meas tran tp_or5_e_lh TRIG v(or5_e) VAL=0.9 RISE=1 TD=7400p TARG v(or5_y) VAL=0.9 RISE=1 TD=7400p
meas tran tp_or5_e_hl TRIG v(or5_e) VAL=0.9 FALL=1 TD=7900p TARG v(or5_y) VAL=0.9 FALL=1 TD=7900p
meas tran err_xor_y MAX v(chk_xor_y)
meas tran int_xor_y INTEG v(chk_xor_y)
meas tran tp_xor_a_b0_lh TRIG v(xor_a) VAL=0.9 RISE=1 TD=1400p TARG v(xor_y) VAL=0.9 RISE=1 TD=1400p
meas tran tp_xor_a_b0_hl TRIG v(xor_a) VAL=0.9 FALL=1 TD=1900p TARG v(xor_y) VAL=0.9 FALL=1 TD=1900p
meas tran tp_xor_b_a0_lh TRIG v(xor_b) VAL=0.9 RISE=1 TD=2400p TARG v(xor_y) VAL=0.9 RISE=1 TD=2400p
meas tran tp_xor_a_b1_hl TRIG v(xor_a) VAL=0.9 RISE=1 TD=2900p TARG v(xor_y) VAL=0.9 FALL=1 TD=2900p
meas tran tp_xor_a_b1_lh TRIG v(xor_a) VAL=0.9 FALL=1 TD=3400p TARG v(xor_y) VAL=0.9 RISE=1 TD=3400p
meas tran tp_xor_b_a1_lh TRIG v(xor_b) VAL=0.9 FALL=1 TD=4400p TARG v(xor_y) VAL=0.9 RISE=1 TD=4400p
meas tran tp_xor_b_a1_hl TRIG v(xor_b) VAL=0.9 RISE=1 TD=4900p TARG v(xor_y) VAL=0.9 FALL=1 TD=4900p
* ---- functional check 'and2': 10 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_and2 = 99
let nfail_and2 = (err_and2_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK and2: 10 vectors, outputs and2_y"
let nbad_and2_y = int_and2_y / 7e-11
echo "  and2_y: wrong samples = $&nbad_and2_y"
if nfail_and2 lt 0.5
  echo "  RESULT and2: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT and2: FAIL in $&nfail_and2 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-AND2-truth-table-PostLayout
plot v(and2_a) v(and2_b)+2 v(and2_y)+4
hardcopy Sraddha_2025102045_PartI_Q3_AND2_truth_table_PostLayout.eps v(and2_a) v(and2_b)+2 v(and2_y)+4
* ---- functional check 'and3': 17 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_and3 = 99
let nfail_and3 = (err_and3_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK and3: 17 vectors, outputs and3_y"
let nbad_and3_y = int_and3_y / 7e-11
echo "  and3_y: wrong samples = $&nbad_and3_y"
if nfail_and3 lt 0.5
  echo "  RESULT and3: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT and3: FAIL in $&nfail_and3 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-AND3-truth-table-PostLayout
plot v(and3_a) v(and3_b)+2 v(and3_c)+4 v(and3_y)+6
hardcopy Sraddha_2025102045_PartI_Q3_AND3_truth_table_PostLayout.eps v(and3_a) v(and3_b)+2 v(and3_c)+4 v(and3_y)+6
* ---- functional check 'and4': 28 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_and4 = 99
let nfail_and4 = (err_and4_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK and4: 28 vectors, outputs and4_y"
let nbad_and4_y = int_and4_y / 7e-11
echo "  and4_y: wrong samples = $&nbad_and4_y"
if nfail_and4 lt 0.5
  echo "  RESULT and4: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT and4: FAIL in $&nfail_and4 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-AND4-truth-table-PostLayout
plot v(and4_a) v(and4_b)+2 v(and4_c)+4 v(and4_d)+6 v(and4_y)+8
hardcopy Sraddha_2025102045_PartI_Q3_AND4_truth_table_PostLayout.eps v(and4_a) v(and4_b)+2 v(and4_c)+4 v(and4_d)+6 v(and4_y)+8
* ---- functional check 'and5': 47 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_and5 = 99
let nfail_and5 = (err_and5_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK and5: 47 vectors, outputs and5_y"
let nbad_and5_y = int_and5_y / 7e-11
echo "  and5_y: wrong samples = $&nbad_and5_y"
if nfail_and5 lt 0.5
  echo "  RESULT and5: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT and5: FAIL in $&nfail_and5 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-AND5-truth-table-PostLayout
plot v(and5_a) v(and5_b)+2 v(and5_c)+4 v(and5_d)+6 v(and5_e)+8 v(and5_y)+10
hardcopy Sraddha_2025102045_PartI_Q3_AND5_truth_table_PostLayout.eps v(and5_a) v(and5_b)+2 v(and5_c)+4 v(and5_d)+6 v(and5_e)+8 v(and5_y)+10
* ---- functional check 'or2': 10 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_or2 = 99
let nfail_or2 = (err_or2_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK or2: 10 vectors, outputs or2_y"
let nbad_or2_y = int_or2_y / 7e-11
echo "  or2_y : wrong samples = $&nbad_or2_y"
if nfail_or2 lt 0.5
  echo "  RESULT or2: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT or2: FAIL in $&nfail_or2 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-OR2-truth-table-PostLayout
plot v(or2_a) v(or2_b)+2 v(or2_y)+4
hardcopy Sraddha_2025102045_PartI_Q3_OR2_truth_table_PostLayout.eps v(or2_a) v(or2_b)+2 v(or2_y)+4
* ---- functional check 'or3': 17 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_or3 = 99
let nfail_or3 = (err_or3_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK or3: 17 vectors, outputs or3_y"
let nbad_or3_y = int_or3_y / 7e-11
echo "  or3_y : wrong samples = $&nbad_or3_y"
if nfail_or3 lt 0.5
  echo "  RESULT or3: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT or3: FAIL in $&nfail_or3 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-OR3-truth-table-PostLayout
plot v(or3_a) v(or3_b)+2 v(or3_c)+4 v(or3_y)+6
hardcopy Sraddha_2025102045_PartI_Q3_OR3_truth_table_PostLayout.eps v(or3_a) v(or3_b)+2 v(or3_c)+4 v(or3_y)+6
* ---- functional check 'or4': 28 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_or4 = 99
let nfail_or4 = (err_or4_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK or4: 28 vectors, outputs or4_y"
let nbad_or4_y = int_or4_y / 7e-11
echo "  or4_y : wrong samples = $&nbad_or4_y"
if nfail_or4 lt 0.5
  echo "  RESULT or4: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT or4: FAIL in $&nfail_or4 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-OR4-truth-table-PostLayout
plot v(or4_a) v(or4_b)+2 v(or4_c)+4 v(or4_d)+6 v(or4_y)+8
hardcopy Sraddha_2025102045_PartI_Q3_OR4_truth_table_PostLayout.eps v(or4_a) v(or4_b)+2 v(or4_c)+4 v(or4_d)+6 v(or4_y)+8
* ---- functional check 'or5': 47 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_or5 = 99
let nfail_or5 = (err_or5_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK or5: 47 vectors, outputs or5_y"
let nbad_or5_y = int_or5_y / 7e-11
echo "  or5_y : wrong samples = $&nbad_or5_y"
if nfail_or5 lt 0.5
  echo "  RESULT or5: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT or5: FAIL in $&nfail_or5 output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-OR5-truth-table-PostLayout
plot v(or5_a) v(or5_b)+2 v(or5_c)+4 v(or5_d)+6 v(or5_e)+8 v(or5_y)+10
hardcopy Sraddha_2025102045_PartI_Q3_OR5_truth_table_PostLayout.eps v(or5_a) v(or5_b)+2 v(or5_c)+4 v(or5_d)+6 v(or5_e)+8 v(or5_y)+10
* ---- functional check 'xor': 10 sampled vectors x 1 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_xor = 99
let nfail_xor = (err_xor_y gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK xor: 10 vectors, outputs xor_y"
let nbad_xor_y = int_xor_y / 7e-11
echo "  xor_y : wrong samples = $&nbad_xor_y"
if nfail_xor lt 0.5
  echo "  RESULT xor: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT xor: FAIL in $&nfail_xor output(s)"
end
set curplottitle=Sraddha-2025102045-PartI-Q3-XOR-truth-table-PostLayout
plot v(xor_a) v(xor_b)+2 v(xor_y)+4
hardcopy Sraddha_2025102045_PartI_Q3_XOR_truth_table_PostLayout.eps v(xor_a) v(xor_b)+2 v(xor_y)+4
echo "================ gate delays (50%-50%, each output drives a 20/10 inverter) ================"
echo "  tp_and2_a_lh           = $&tp_and2_a_lh"
echo "  tp_and2_a_hl           = $&tp_and2_a_hl"
echo "  tp_and2_b_lh           = $&tp_and2_b_lh"
echo "  tp_and2_b_hl           = $&tp_and2_b_hl"
let tpmax_and2 = tp_and2_a_lh
let tpmax_and2 = (tpmax_and2 + tp_and2_a_hl + abs(tpmax_and2 - tp_and2_a_hl))/2
let tpmax_and2 = (tpmax_and2 + tp_and2_b_lh + abs(tpmax_and2 - tp_and2_b_lh))/2
let tpmax_and2 = (tpmax_and2 + tp_and2_b_hl + abs(tpmax_and2 - tp_and2_b_hl))/2
echo "  == worst delay and2  tpmax_and2 = $&tpmax_and2"
echo "  tp_and3_a_lh           = $&tp_and3_a_lh"
echo "  tp_and3_a_hl           = $&tp_and3_a_hl"
echo "  tp_and3_b_lh           = $&tp_and3_b_lh"
echo "  tp_and3_b_hl           = $&tp_and3_b_hl"
echo "  tp_and3_c_lh           = $&tp_and3_c_lh"
echo "  tp_and3_c_hl           = $&tp_and3_c_hl"
let tpmax_and3 = tp_and3_a_lh
let tpmax_and3 = (tpmax_and3 + tp_and3_a_hl + abs(tpmax_and3 - tp_and3_a_hl))/2
let tpmax_and3 = (tpmax_and3 + tp_and3_b_lh + abs(tpmax_and3 - tp_and3_b_lh))/2
let tpmax_and3 = (tpmax_and3 + tp_and3_b_hl + abs(tpmax_and3 - tp_and3_b_hl))/2
let tpmax_and3 = (tpmax_and3 + tp_and3_c_lh + abs(tpmax_and3 - tp_and3_c_lh))/2
let tpmax_and3 = (tpmax_and3 + tp_and3_c_hl + abs(tpmax_and3 - tp_and3_c_hl))/2
echo "  == worst delay and3  tpmax_and3 = $&tpmax_and3"
echo "  tp_and4_a_lh           = $&tp_and4_a_lh"
echo "  tp_and4_a_hl           = $&tp_and4_a_hl"
echo "  tp_and4_b_lh           = $&tp_and4_b_lh"
echo "  tp_and4_b_hl           = $&tp_and4_b_hl"
echo "  tp_and4_c_lh           = $&tp_and4_c_lh"
echo "  tp_and4_c_hl           = $&tp_and4_c_hl"
echo "  tp_and4_d_lh           = $&tp_and4_d_lh"
echo "  tp_and4_d_hl           = $&tp_and4_d_hl"
let tpmax_and4 = tp_and4_a_lh
let tpmax_and4 = (tpmax_and4 + tp_and4_a_hl + abs(tpmax_and4 - tp_and4_a_hl))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_b_lh + abs(tpmax_and4 - tp_and4_b_lh))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_b_hl + abs(tpmax_and4 - tp_and4_b_hl))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_c_lh + abs(tpmax_and4 - tp_and4_c_lh))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_c_hl + abs(tpmax_and4 - tp_and4_c_hl))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_d_lh + abs(tpmax_and4 - tp_and4_d_lh))/2
let tpmax_and4 = (tpmax_and4 + tp_and4_d_hl + abs(tpmax_and4 - tp_and4_d_hl))/2
echo "  == worst delay and4  tpmax_and4 = $&tpmax_and4"
echo "  tp_and5_a_lh           = $&tp_and5_a_lh"
echo "  tp_and5_a_hl           = $&tp_and5_a_hl"
echo "  tp_and5_b_lh           = $&tp_and5_b_lh"
echo "  tp_and5_b_hl           = $&tp_and5_b_hl"
echo "  tp_and5_c_lh           = $&tp_and5_c_lh"
echo "  tp_and5_c_hl           = $&tp_and5_c_hl"
echo "  tp_and5_d_lh           = $&tp_and5_d_lh"
echo "  tp_and5_d_hl           = $&tp_and5_d_hl"
echo "  tp_and5_e_lh           = $&tp_and5_e_lh"
echo "  tp_and5_e_hl           = $&tp_and5_e_hl"
let tpmax_and5 = tp_and5_a_lh
let tpmax_and5 = (tpmax_and5 + tp_and5_a_hl + abs(tpmax_and5 - tp_and5_a_hl))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_b_lh + abs(tpmax_and5 - tp_and5_b_lh))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_b_hl + abs(tpmax_and5 - tp_and5_b_hl))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_c_lh + abs(tpmax_and5 - tp_and5_c_lh))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_c_hl + abs(tpmax_and5 - tp_and5_c_hl))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_d_lh + abs(tpmax_and5 - tp_and5_d_lh))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_d_hl + abs(tpmax_and5 - tp_and5_d_hl))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_e_lh + abs(tpmax_and5 - tp_and5_e_lh))/2
let tpmax_and5 = (tpmax_and5 + tp_and5_e_hl + abs(tpmax_and5 - tp_and5_e_hl))/2
echo "  == worst delay and5  tpmax_and5 = $&tpmax_and5"
echo "  tp_or2_a_lh            = $&tp_or2_a_lh"
echo "  tp_or2_a_hl            = $&tp_or2_a_hl"
echo "  tp_or2_b_lh            = $&tp_or2_b_lh"
echo "  tp_or2_b_hl            = $&tp_or2_b_hl"
let tpmax_or2 = tp_or2_a_lh
let tpmax_or2 = (tpmax_or2 + tp_or2_a_hl + abs(tpmax_or2 - tp_or2_a_hl))/2
let tpmax_or2 = (tpmax_or2 + tp_or2_b_lh + abs(tpmax_or2 - tp_or2_b_lh))/2
let tpmax_or2 = (tpmax_or2 + tp_or2_b_hl + abs(tpmax_or2 - tp_or2_b_hl))/2
echo "  == worst delay or2   tpmax_or2 = $&tpmax_or2"
echo "  tp_or3_a_lh            = $&tp_or3_a_lh"
echo "  tp_or3_a_hl            = $&tp_or3_a_hl"
echo "  tp_or3_b_lh            = $&tp_or3_b_lh"
echo "  tp_or3_b_hl            = $&tp_or3_b_hl"
echo "  tp_or3_c_lh            = $&tp_or3_c_lh"
echo "  tp_or3_c_hl            = $&tp_or3_c_hl"
let tpmax_or3 = tp_or3_a_lh
let tpmax_or3 = (tpmax_or3 + tp_or3_a_hl + abs(tpmax_or3 - tp_or3_a_hl))/2
let tpmax_or3 = (tpmax_or3 + tp_or3_b_lh + abs(tpmax_or3 - tp_or3_b_lh))/2
let tpmax_or3 = (tpmax_or3 + tp_or3_b_hl + abs(tpmax_or3 - tp_or3_b_hl))/2
let tpmax_or3 = (tpmax_or3 + tp_or3_c_lh + abs(tpmax_or3 - tp_or3_c_lh))/2
let tpmax_or3 = (tpmax_or3 + tp_or3_c_hl + abs(tpmax_or3 - tp_or3_c_hl))/2
echo "  == worst delay or3   tpmax_or3 = $&tpmax_or3"
echo "  tp_or4_a_lh            = $&tp_or4_a_lh"
echo "  tp_or4_a_hl            = $&tp_or4_a_hl"
echo "  tp_or4_b_lh            = $&tp_or4_b_lh"
echo "  tp_or4_b_hl            = $&tp_or4_b_hl"
echo "  tp_or4_c_lh            = $&tp_or4_c_lh"
echo "  tp_or4_c_hl            = $&tp_or4_c_hl"
echo "  tp_or4_d_lh            = $&tp_or4_d_lh"
echo "  tp_or4_d_hl            = $&tp_or4_d_hl"
let tpmax_or4 = tp_or4_a_lh
let tpmax_or4 = (tpmax_or4 + tp_or4_a_hl + abs(tpmax_or4 - tp_or4_a_hl))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_b_lh + abs(tpmax_or4 - tp_or4_b_lh))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_b_hl + abs(tpmax_or4 - tp_or4_b_hl))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_c_lh + abs(tpmax_or4 - tp_or4_c_lh))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_c_hl + abs(tpmax_or4 - tp_or4_c_hl))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_d_lh + abs(tpmax_or4 - tp_or4_d_lh))/2
let tpmax_or4 = (tpmax_or4 + tp_or4_d_hl + abs(tpmax_or4 - tp_or4_d_hl))/2
echo "  == worst delay or4   tpmax_or4 = $&tpmax_or4"
echo "  tp_or5_a_lh            = $&tp_or5_a_lh"
echo "  tp_or5_a_hl            = $&tp_or5_a_hl"
echo "  tp_or5_b_lh            = $&tp_or5_b_lh"
echo "  tp_or5_b_hl            = $&tp_or5_b_hl"
echo "  tp_or5_c_lh            = $&tp_or5_c_lh"
echo "  tp_or5_c_hl            = $&tp_or5_c_hl"
echo "  tp_or5_d_lh            = $&tp_or5_d_lh"
echo "  tp_or5_d_hl            = $&tp_or5_d_hl"
echo "  tp_or5_e_lh            = $&tp_or5_e_lh"
echo "  tp_or5_e_hl            = $&tp_or5_e_hl"
let tpmax_or5 = tp_or5_a_lh
let tpmax_or5 = (tpmax_or5 + tp_or5_a_hl + abs(tpmax_or5 - tp_or5_a_hl))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_b_lh + abs(tpmax_or5 - tp_or5_b_lh))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_b_hl + abs(tpmax_or5 - tp_or5_b_hl))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_c_lh + abs(tpmax_or5 - tp_or5_c_lh))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_c_hl + abs(tpmax_or5 - tp_or5_c_hl))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_d_lh + abs(tpmax_or5 - tp_or5_d_lh))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_d_hl + abs(tpmax_or5 - tp_or5_d_hl))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_e_lh + abs(tpmax_or5 - tp_or5_e_lh))/2
let tpmax_or5 = (tpmax_or5 + tp_or5_e_hl + abs(tpmax_or5 - tp_or5_e_hl))/2
echo "  == worst delay or5   tpmax_or5 = $&tpmax_or5"
echo "  tp_xor_a_b0_lh         = $&tp_xor_a_b0_lh"
echo "  tp_xor_a_b0_hl         = $&tp_xor_a_b0_hl"
echo "  tp_xor_b_a0_lh         = $&tp_xor_b_a0_lh"
echo "  tp_xor_a_b1_hl         = $&tp_xor_a_b1_hl"
echo "  tp_xor_a_b1_lh         = $&tp_xor_a_b1_lh"
echo "  tp_xor_b_a1_lh         = $&tp_xor_b_a1_lh"
echo "  tp_xor_b_a1_hl         = $&tp_xor_b_a1_hl"
let tpmax_xor = tp_xor_a_b0_lh
let tpmax_xor = (tpmax_xor + tp_xor_a_b0_hl + abs(tpmax_xor - tp_xor_a_b0_hl))/2
let tpmax_xor = (tpmax_xor + tp_xor_b_a0_lh + abs(tpmax_xor - tp_xor_b_a0_lh))/2
let tpmax_xor = (tpmax_xor + tp_xor_a_b1_hl + abs(tpmax_xor - tp_xor_a_b1_hl))/2
let tpmax_xor = (tpmax_xor + tp_xor_a_b1_lh + abs(tpmax_xor - tp_xor_a_b1_lh))/2
let tpmax_xor = (tpmax_xor + tp_xor_b_a1_lh + abs(tpmax_xor - tp_xor_b_a1_lh))/2
let tpmax_xor = (tpmax_xor + tp_xor_b_a1_hl + abs(tpmax_xor - tp_xor_b_a1_hl))/2
echo "  == worst delay xor   tpmax_xor = $&tpmax_xor"
.endc
.end
