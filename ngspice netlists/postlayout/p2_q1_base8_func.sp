* p2_q1_base8_func.sp
* Sraddha 2025102045 - Part II Q1: base8 combinational, 40 vectors (8-bit mode)
* POSTLAYOUT netlist

.include models.sp
.include base8.spice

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
+ 0p 1.8  13475p 1.8  13525p 0  20975p 0  21025p 1.8  23475p 1.8
+ 23525p 0  28475p 0  28525p 1.8  30975p 1.8  31025p 0  38475p 0
+ 38525p 1.8  58475p 1.8  58525p 0  63475p 0  63525p 1.8  68475p 1.8
+ 68525p 0  70975p 0  71025p 1.8  75975p 1.8  76025p 0  83475p 0
+ 83525p 1.8  85975p 1.8  86025p 0  88475p 0  88525p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  10975p 1.8  11025p 0  20975p 0  21025p 1.8  23475p 1.8
+ 23525p 0  30975p 0  31025p 1.8  35975p 1.8  36025p 0  38475p 0
+ 38525p 1.8  43475p 1.8  43525p 0  48475p 0  48525p 1.8  53475p 1.8
+ 53525p 0  75975p 0  76025p 1.8  78475p 1.8  78525p 0  80975p 0
+ 81025p 1.8  90975p 1.8  91025p 0  93475p 0  93525p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 1.8  13475p 1.8  13525p 0  20975p 0  21025p 1.8  23475p 1.8
+ 23525p 0  33475p 0  33525p 1.8  35975p 1.8  36025p 0  38475p 0
+ 38525p 1.8  40975p 1.8  41025p 0  43475p 0  43525p 1.8  58475p 1.8
+ 58525p 0  70975p 0  71025p 1.8  75975p 1.8  76025p 0  88475p 0
+ 88525p 1.8  98475p 1.8  98525p 0
+ )
Va3 a3 0 PWL(
+ 0p 1.8  10975p 1.8  11025p 0  13475p 0  13525p 1.8  15975p 1.8
+ 16025p 0  20975p 0  21025p 1.8  23475p 1.8  23525p 0  25975p 0
+ 26025p 1.8  30975p 1.8  31025p 0  33475p 0  33525p 1.8  35975p 1.8
+ 36025p 0  38475p 0  38525p 1.8  40975p 1.8  41025p 0  45975p 0
+ 46025p 1.8  53475p 1.8  53525p 0  55975p 0  56025p 1.8  58475p 1.8
+ 58525p 0  60975p 0  61025p 1.8  78475p 1.8  78525p 0  80975p 0
+ 81025p 1.8  93475p 1.8  93525p 0  98475p 0  98525p 1.8
+ )
Va4 a4 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  10975p 1.8  11025p 0  20975p 0
+ 21025p 1.8  25975p 1.8  26025p 0  30975p 0  31025p 1.8  35975p 1.8
+ 36025p 0  43475p 0  43525p 1.8  45975p 1.8  46025p 0  48475p 0
+ 48525p 1.8  50975p 1.8  51025p 0  53475p 0  53525p 1.8  63475p 1.8
+ 63525p 0  73475p 0  73525p 1.8  75975p 1.8  76025p 0  78475p 0
+ 78525p 1.8  80975p 1.8  81025p 0  95975p 0  96025p 1.8  98475p 1.8
+ 98525p 0
+ )
Va5 a5 0 PWL(
+ 0p 0  3475p 0  3525p 1.8  13475p 1.8  13525p 0  20975p 0
+ 21025p 1.8  25975p 1.8  26025p 0  33475p 0  33525p 1.8  35975p 1.8
+ 36025p 0  48475p 0  48525p 1.8  50975p 1.8  51025p 0  55975p 0
+ 56025p 1.8  58475p 1.8  58525p 0  60975p 0  61025p 1.8  63475p 1.8
+ 63525p 0  83475p 0  83525p 1.8  88475p 1.8  88525p 0  90975p 0
+ 91025p 1.8  93475p 1.8  93525p 0  95975p 0  96025p 1.8
+ )
Va6 a6 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  10975p 1.8  11025p 0  20975p 0
+ 21025p 1.8  25975p 1.8  26025p 0  33475p 0  33525p 1.8  35975p 1.8
+ 36025p 0  40975p 0  41025p 1.8  45975p 1.8  46025p 0  48475p 0
+ 48525p 1.8  55975p 1.8  56025p 0  65975p 0  66025p 1.8  68475p 1.8
+ 68525p 0  75975p 0  76025p 1.8  83475p 1.8  83525p 0  85975p 0
+ 86025p 1.8  88475p 1.8  88525p 0  90975p 0  91025p 1.8  95975p 1.8
+ 96025p 0
+ )
Va7 a7 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  15975p 1.8  16025p 0  23475p 0
+ 23525p 1.8  25975p 1.8  26025p 0  33475p 0  33525p 1.8  38475p 1.8
+ 38525p 0  40975p 0  41025p 1.8  43475p 1.8  43525p 0  45975p 0
+ 46025p 1.8  48475p 1.8  48525p 0  58475p 0  58525p 1.8  63475p 1.8
+ 63525p 0  68475p 0  68525p 1.8  70975p 1.8  71025p 0  78475p 0
+ 78525p 1.8  83475p 1.8  83525p 0  85975p 0  86025p 1.8  93475p 1.8
+ 93525p 0
+ )
Vb0 b0 0 PWL(
+ 0p 1.8  5975p 1.8  6025p 0  20975p 0  21025p 1.8  23475p 1.8
+ 23525p 0  28475p 0  28525p 1.8  30975p 1.8  31025p 0  33475p 0
+ 33525p 1.8  35975p 1.8  36025p 0  38475p 0  38525p 1.8  40975p 1.8
+ 41025p 0  43475p 0  43525p 1.8  45975p 1.8  46025p 0  48475p 0
+ 48525p 1.8  50975p 1.8  51025p 0  53475p 0  53525p 1.8  55975p 1.8
+ 56025p 0  60975p 0  61025p 1.8  68475p 1.8  68525p 0  70975p 0
+ 71025p 1.8  73475p 1.8  73525p 0  78475p 0  78525p 1.8  88475p 1.8
+ 88525p 0  93475p 0  93525p 1.8  98475p 1.8  98525p 0
+ )
Vb1 b1 0 PWL(
+ 0p 0  3475p 0  3525p 1.8  5975p 1.8  6025p 0  10975p 0
+ 11025p 1.8  13475p 1.8  13525p 0  28475p 0  28525p 1.8  30975p 1.8
+ 31025p 0  38475p 0  38525p 1.8  43475p 1.8  43525p 0  53475p 0
+ 53525p 1.8  55975p 1.8  56025p 0  58475p 0  58525p 1.8  70975p 1.8
+ 71025p 0  73475p 0  73525p 1.8  80975p 1.8  81025p 0  88475p 0
+ 88525p 1.8  90975p 1.8  91025p 0  98475p 0  98525p 1.8
+ )
Vb2 b2 0 PWL(
+ 0p 0  28475p 0  28525p 1.8  33475p 1.8  33525p 0  38475p 0
+ 38525p 1.8  40975p 1.8  41025p 0  43475p 0  43525p 1.8  48475p 1.8
+ 48525p 0  50975p 0  51025p 1.8  53475p 1.8  53525p 0  58475p 0
+ 58525p 1.8  60975p 1.8  61025p 0  63475p 0  63525p 1.8  65975p 1.8
+ 66025p 0  70975p 0  71025p 1.8  73475p 1.8  73525p 0  75975p 0
+ 76025p 1.8  78475p 1.8  78525p 0  80975p 0  81025p 1.8  93475p 1.8
+ 93525p 0  98475p 0  98525p 1.8
+ )
Vb3 b3 0 PWL(
+ 0p 0  10975p 0  11025p 1.8  15975p 1.8  16025p 0  25975p 0
+ 26025p 1.8  28475p 1.8  28525p 0  38475p 0  38525p 1.8  43475p 1.8
+ 43525p 0  48475p 0  48525p 1.8  53475p 1.8  53525p 0  58475p 0
+ 58525p 1.8  60975p 1.8  61025p 0  63475p 0  63525p 1.8  68475p 1.8
+ 68525p 0  70975p 0  71025p 1.8  75975p 1.8  76025p 0  78475p 0
+ 78525p 1.8  80975p 1.8  81025p 0  85975p 0  86025p 1.8  90975p 1.8
+ 91025p 0
+ )
Vb4 b4 0 PWL(
+ 0p 0  3475p 0  3525p 1.8  5975p 1.8  6025p 0  10975p 0
+ 11025p 1.8  13475p 1.8  13525p 0  23475p 0  23525p 1.8  25975p 1.8
+ 26025p 0  30975p 0  31025p 1.8  33475p 1.8  33525p 0  55975p 0
+ 56025p 1.8  58475p 1.8  58525p 0  60975p 0  61025p 1.8  68475p 1.8
+ 68525p 0  70975p 0  71025p 1.8  78475p 1.8  78525p 0  80975p 0
+ 81025p 1.8  83475p 1.8  83525p 0  98475p 0  98525p 1.8
+ )
Vb5 b5 0 PWL(
+ 0p 0  30975p 0  31025p 1.8  33475p 1.8  33525p 0  40975p 0
+ 41025p 1.8  43475p 1.8  43525p 0  58475p 0  58525p 1.8  65975p 1.8
+ 66025p 0  68475p 0  68525p 1.8  70975p 1.8  71025p 0  75975p 0
+ 76025p 1.8  78475p 1.8  78525p 0  80975p 0  81025p 1.8  83475p 1.8
+ 83525p 0  90975p 0  91025p 1.8  95975p 1.8  96025p 0
+ )
Vb6 b6 0 PWL(
+ 0p 0  10975p 0  11025p 1.8  13475p 1.8  13525p 0  43475p 0
+ 43525p 1.8  48475p 1.8  48525p 0  50975p 0  51025p 1.8  53475p 1.8
+ 53525p 0  58475p 0  58525p 1.8  63475p 1.8  63525p 0  65975p 0
+ 66025p 1.8  68475p 1.8  68525p 0  70975p 0  71025p 1.8  73475p 1.8
+ 73525p 0  80975p 0  81025p 1.8  88475p 1.8  88525p 0  95975p 0
+ 96025p 1.8
+ )
Vb7 b7 0 PWL(
+ 0p 0  13475p 0  13525p 1.8  15975p 1.8  16025p 0  35975p 0
+ 36025p 1.8  38475p 1.8  38525p 0  40975p 0  41025p 1.8  48475p 1.8
+ 48525p 0  53475p 0  53525p 1.8  55975p 1.8  56025p 0  60975p 0
+ 61025p 1.8  63475p 1.8  63525p 0  68475p 0  68525p 1.8  70975p 1.8
+ 71025p 0  73475p 0  73525p 1.8  75975p 1.8  76025p 0  85975p 0
+ 86025p 1.8  88475p 1.8  88525p 0  90975p 0  91025p 1.8  93475p 1.8
+ 93525p 0  98475p 0  98525p 1.8
+ )
Vc0 c0 0 PWL(
+ 0p 0  5975p 0  6025p 1.8  8475p 1.8  8525p 0  10975p 0
+ 11025p 1.8  13475p 1.8  13525p 0  18475p 0  18525p 1.8  20975p 1.8
+ 21025p 0  30975p 0  31025p 1.8  40975p 1.8  41025p 0  43475p 0
+ 43525p 1.8  45975p 1.8  46025p 0  48475p 0  48525p 1.8  53475p 1.8
+ 53525p 0  55975p 0  56025p 1.8  58475p 1.8  58525p 0  70975p 0
+ 71025p 1.8  75975p 1.8  76025p 0  78475p 0  78525p 1.8  80975p 1.8
+ 81025p 0  85975p 0  86025p 1.8  88475p 1.8  88525p 0  95975p 0
+ 96025p 1.8  98475p 1.8  98525p 0
+ )
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 a4 a5 a6 a7 b4 b5 b6 b7 s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 vdd 0 base8
Xld_c4 c4 vddl tb_loadinv
Xld_c8 c8 vddl tb_loadinv
Vstrb_base8 strb_base8 0 PWL(
+ 0p 0  3000p 0  3005p 1  3370p 1  3375p 0  5500p 0
+ 5505p 1  5870p 1  5875p 0  8000p 0  8005p 1  8370p 1
+ 8375p 0  10500p 0  10505p 1  10870p 1  10875p 0  13000p 0
+ 13005p 1  13370p 1  13375p 0  15500p 0  15505p 1  15870p 1
+ 15875p 0  18000p 0  18005p 1  18370p 1  18375p 0  20500p 0
+ 20505p 1  20870p 1  20875p 0  23000p 0  23005p 1  23370p 1
+ 23375p 0  25500p 0  25505p 1  25870p 1  25875p 0  28000p 0
+ 28005p 1  28370p 1  28375p 0  30500p 0  30505p 1  30870p 1
+ 30875p 0  33000p 0  33005p 1  33370p 1  33375p 0  35500p 0
+ 35505p 1  35870p 1  35875p 0  38000p 0  38005p 1  38370p 1
+ 38375p 0  40500p 0  40505p 1  40870p 1  40875p 0  43000p 0
+ 43005p 1  43370p 1  43375p 0  45500p 0  45505p 1  45870p 1
+ 45875p 0  48000p 0  48005p 1  48370p 1  48375p 0  50500p 0
+ 50505p 1  50870p 1  50875p 0  53000p 0  53005p 1  53370p 1
+ 53375p 0  55500p 0  55505p 1  55870p 1  55875p 0  58000p 0
+ 58005p 1  58370p 1  58375p 0  60500p 0  60505p 1  60870p 1
+ 60875p 0  63000p 0  63005p 1  63370p 1  63375p 0  65500p 0
+ 65505p 1  65870p 1  65875p 0  68000p 0  68005p 1  68370p 1
+ 68375p 0  70500p 0  70505p 1  70870p 1  70875p 0  73000p 0
+ 73005p 1  73370p 1  73375p 0  75500p 0  75505p 1  75870p 1
+ 75875p 0  78000p 0  78005p 1  78370p 1  78375p 0  80500p 0
+ 80505p 1  80870p 1  80875p 0  83000p 0  83005p 1  83370p 1
+ 83375p 0  85500p 0  85505p 1  85870p 1  85875p 0  88000p 0
+ 88005p 1  88370p 1  88375p 0  90500p 0  90505p 1  90870p 1
+ 90875p 0  93000p 0  93005p 1  93370p 1  93375p 0  95500p 0
+ 95505p 1  95870p 1  95875p 0  98000p 0  98005p 1  98370p 1
+ 98375p 0  100500p 0  100505p 1  100870p 1  100875p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 0  8530p 0  8531p 1.8  11030p 1.8  11031p 0  18530p 0
+ 18531p 1.8  21030p 1.8  21031p 0  31030p 0  31031p 1.8  33530p 1.8
+ 33531p 0  36030p 0  36031p 1.8  51030p 1.8  51031p 0  61030p 0
+ 61031p 1.8  63530p 1.8  63531p 0  71030p 0  71031p 1.8  73530p 1.8
+ 73531p 0  81030p 0  81031p 1.8  83530p 1.8  83531p 0  88530p 0
+ 88531p 1.8  93530p 1.8  93531p 0  96030p 0  96031p 1.8
+ )
Bchk_s0 chk_s0 0 V = v(strb_base8) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 0  3530p 0  3531p 1.8  6030p 1.8  6031p 0  8530p 0
+ 8531p 1.8  11030p 1.8  11031p 0  31030p 0  31031p 1.8  33530p 1.8
+ 33531p 0  38530p 0  38531p 1.8  41030p 1.8  41031p 0  43530p 0
+ 43531p 1.8  46030p 1.8  46031p 0  56030p 0  56031p 1.8  63530p 1.8
+ 63531p 0  68530p 0  68531p 1.8  73530p 1.8  73531p 0  81030p 0
+ 81031p 1.8  83530p 1.8  83531p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_base8) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 0  8530p 0  8531p 1.8  11030p 1.8  11031p 0  31030p 0
+ 31031p 1.8  33530p 1.8  33531p 0  38530p 0  38531p 1.8  43530p 1.8
+ 43531p 0  51030p 0  51031p 1.8  53530p 1.8  53531p 0  56030p 0
+ 56031p 1.8  61030p 1.8  61031p 0  66030p 0  66031p 1.8  68530p 1.8
+ 68531p 0  78530p 0  78531p 1.8  83530p 1.8  83531p 0  88530p 0
+ 88531p 1.8  91030p 1.8  91031p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_base8) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 0  8530p 0  8531p 1.8  11030p 1.8  11031p 0  38530p 0
+ 38531p 1.8  46030p 1.8  46031p 0  48530p 0  48531p 1.8  66030p 1.8
+ 66031p 0  68530p 0  68531p 1.8  76030p 1.8  76031p 0  78530p 0
+ 78531p 1.8  83530p 1.8  83531p 0  86030p 0  86031p 1.8  91030p 1.8
+ 91031p 0  93530p 0  93531p 1.8  98530p 1.8  98531p 0
+ )
Bchk_s3 chk_s3 0 V = v(strb_base8) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 1.8  8530p 1.8  8531p 0  11030p 0  11031p 1.8  16030p 1.8
+ 16031p 0  21030p 0  21031p 1.8  23530p 1.8  23531p 0  26030p 0
+ 26031p 1.8  31030p 1.8  31031p 0  33530p 0  33531p 1.8  36030p 1.8
+ 36031p 0  38530p 0  38531p 1.8  41030p 1.8  41031p 0  46030p 0
+ 46031p 1.8  53530p 1.8  53531p 0  63530p 0  63531p 1.8  68530p 1.8
+ 68531p 0  71030p 0  71031p 1.8  78530p 1.8  78531p 0  83530p 0
+ 83531p 1.8  93530p 1.8  93531p 0  98530p 0  98531p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_base8) * u(abs(v(c4) - v(exp_c4)) - 0.9)
Vexp_s4 exp_s4 0 PWL(
+ 0p 1.8  3530p 1.8  3531p 0  8530p 0  8531p 1.8  11030p 1.8
+ 11031p 0  13530p 0  13531p 1.8  16030p 1.8  16031p 0  26030p 0
+ 26031p 1.8  31030p 1.8  31031p 0  38530p 0  38531p 1.8  41030p 1.8
+ 41031p 0  43530p 0  43531p 1.8  48530p 1.8  48531p 0  51030p 0
+ 51031p 1.8  56030p 1.8  56031p 0  58530p 0  58531p 1.8  61030p 1.8
+ 61031p 0  73530p 0  73531p 1.8  76030p 1.8  76031p 0  78530p 0
+ 78531p 1.8  93530p 1.8  93531p 0  96030p 0  96031p 1.8  98530p 1.8
+ 98531p 0
+ )
Bchk_s4 chk_s4 0 V = v(strb_base8) * u(abs(v(s4) - v(exp_s4)) - 0.9)
Vexp_s5 exp_s5 0 PWL(
+ 0p 0  8530p 0  8531p 1.8  11030p 1.8  11031p 0  41030p 0
+ 41031p 1.8  43530p 1.8  43531p 0  58530p 0  58531p 1.8  63530p 1.8
+ 63531p 0  66030p 0  66031p 1.8  76030p 1.8  76031p 0  81030p 0
+ 81031p 1.8  88530p 1.8  88531p 0  93530p 0  93531p 1.8  98530p 1.8
+ 98531p 0
+ )
Bchk_s5 chk_s5 0 V = v(strb_base8) * u(abs(v(s5) - v(exp_s5)) - 0.9)
Vexp_s6 exp_s6 0 PWL(
+ 0p 0  3530p 0  3531p 1.8  6030p 1.8  6031p 0  8530p 0
+ 8531p 1.8  11030p 1.8  11031p 0  31030p 0  31031p 1.8  33530p 1.8
+ 33531p 0  41030p 0  41031p 1.8  43530p 1.8  43531p 0  46030p 0
+ 46031p 1.8  48530p 1.8  48531p 0  53530p 0  53531p 1.8  61030p 1.8
+ 61031p 0  63530p 0  63531p 1.8  66030p 1.8  66031p 0  71030p 0
+ 71031p 1.8  73530p 1.8  73531p 0  78530p 0  78531p 1.8  81030p 1.8
+ 81031p 0  83530p 0  83531p 1.8  86030p 1.8  86031p 0  93530p 0
+ 93531p 1.8  98530p 1.8  98531p 0
+ )
Bchk_s6 chk_s6 0 V = v(strb_base8) * u(abs(v(s6) - v(exp_s6)) - 0.9)
Vexp_s7 exp_s7 0 PWL(
+ 0p 0  8530p 0  8531p 1.8  11030p 1.8  11031p 0  21030p 0
+ 21031p 1.8  23530p 1.8  23531p 0  48530p 0  48531p 1.8  56030p 1.8
+ 56031p 0  58530p 0  58531p 1.8  63530p 1.8  63531p 0  66030p 0
+ 66031p 1.8  68530p 1.8  68531p 0  73530p 0  73531p 1.8  81030p 1.8
+ 81031p 0  86030p 0  86031p 1.8  93530p 1.8  93531p 0
+ )
Bchk_s7 chk_s7 0 V = v(strb_base8) * u(abs(v(s7) - v(exp_s7)) - 0.9)
Vexp_c8 exp_c8 0 PWL(
+ 0p 0  6030p 0  6031p 1.8  8530p 1.8  8531p 0  11030p 0
+ 11031p 1.8  16030p 1.8  16031p 0  23530p 0  23531p 1.8  26030p 1.8
+ 26031p 0  33530p 0  33531p 1.8  38530p 1.8  38531p 0  41030p 0
+ 41031p 1.8  48530p 1.8  48531p 0  61030p 0  61031p 1.8  63530p 1.8
+ 63531p 0  68530p 0  68531p 1.8  71030p 1.8  71031p 0  81030p 0
+ 81031p 1.8  83530p 1.8  83531p 0  86030p 0  86031p 1.8  88530p 1.8
+ 88531p 0  91030p 0  91031p 1.8  93530p 1.8  93531p 0  98530p 0
+ 98531p 1.8
+ )
Bchk_c8 chk_c8 0 V = v(strb_base8) * u(abs(v(c8) - v(exp_c8)) - 0.9)

.tran 10p 101200p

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
save v(chk_s3) v(chk_s4) v(chk_s5) v(chk_s6) v(chk_s7) v(exp_c4) v(exp_c8) v(exp_s0)
save v(exp_s1) v(exp_s2) v(exp_s3) v(exp_s4) v(exp_s5) v(exp_s6) v(exp_s7) v(s0)
save v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7) v(strb_base8)
save i(vsup)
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
* ---- functional check 'base8': 40 sampled vectors x 10 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_base8 = 99
let nfail_base8 = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5) + (err_s4 gt 0.5) + (err_s5 gt 0.5) + (err_s6 gt 0.5) + (err_s7 gt 0.5) + (err_c8 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK base8: 40 vectors, outputs s0 s1 s2 s3 c4 s4 s5 s6 s7 c8"
let nbad_s0 = int_s0 / 3.7e-10
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 3.7e-10
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 3.7e-10
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 3.7e-10
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 3.7e-10
echo "  c4    : wrong samples = $&nbad_c4"
let nbad_s4 = int_s4 / 3.7e-10
echo "  s4    : wrong samples = $&nbad_s4"
let nbad_s5 = int_s5 / 3.7e-10
echo "  s5    : wrong samples = $&nbad_s5"
let nbad_s6 = int_s6 / 3.7e-10
echo "  s6    : wrong samples = $&nbad_s6"
let nbad_s7 = int_s7 / 3.7e-10
echo "  s7    : wrong samples = $&nbad_s7"
let nbad_c8 = int_c8 / 3.7e-10
echo "  c8    : wrong samples = $&nbad_c8"
if nfail_base8 lt 0.5
  echo "  RESULT base8: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT base8: FAIL in $&nfail_base8 output(s)"
end
let lo_dut = (v(s0) + 2*v(s1) + 4*v(s2) + 8*v(s3) + 16*v(c4))/1.8
let hi_dut = (v(s4) + 2*v(s5) + 4*v(s6) + 8*v(s7) + 16*v(c8))/1.8
let lo_exp = (v(exp_s0) + 2*v(exp_s1) + 4*v(exp_s2) + 8*v(exp_s3) + 16*v(exp_c4))/1.8
let hi_exp = (v(exp_s4) + 2*v(exp_s5) + 4*v(exp_s6) + 8*v(exp_s7) + 16*v(exp_c8))/1.8
set curplottitle=Sraddha-2025102045-PartII-Q1-base8-low-nibble-vs-expected-PostLayout
plot lo_exp lo_dut
hardcopy Sraddha_2025102045_PartII_Q1_base8_low_nibble_vs_expected_PostLayout.eps lo_exp lo_dut
set curplottitle=Sraddha-2025102045-PartII-Q1-base8-high-nibble-vs-expected-PostLayout
plot hi_exp hi_dut
hardcopy Sraddha_2025102045_PartII_Q1_base8_high_nibble_vs_expected_PostLayout.eps hi_exp hi_dut
set curplottitle=Sraddha-2025102045-PartII-Q1-base8-low-nibble-vs-expected-first-8-vectors-PostLayout
plot lo_exp lo_dut xlimit 800p 21000p
hardcopy Sraddha_2025102045_PartII_Q1_base8_low_nibble_vs_expected_first_8_vectors_PostLayout.eps lo_exp lo_dut xlimit 800p 21000p
set curplottitle=Sraddha-2025102045-PartII-Q1-base8-high-nibble-vs-expected-first-8-vectors-PostLayout
plot hi_exp hi_dut xlimit 800p 21000p
hardcopy Sraddha_2025102045_PartII_Q1_base8_high_nibble_vs_expected_first_8_vectors_PostLayout.eps hi_exp hi_dut xlimit 800p 21000p
set curplottitle=Sraddha-2025102045-PartII-Q1-base8-outputs-first-8-vectors-PostLayout
plot v(s0) v(s1)+2 v(s2)+4 v(s3)+6 v(c4)+8 v(s4)+10 v(s5)+12 v(s6)+14 v(s7)+16 v(c8)+18 xlimit 800p 21000p
hardcopy Sraddha_2025102045_PartII_Q1_base8_outputs_first_8_vectors_PostLayout.eps v(s0) v(s1)+2 v(s2)+4 v(s3)+6 v(c4)+8 v(s4)+10 v(s5)+12 v(s6)+14 v(s7)+16 v(c8)+18 xlimit 800p 21000p
echo "  first vectors (A, B, Cin0) to expected, written as C8 S7..S4 C4 S3..S0:"
echo "    mode 0: A=0x0F B=0x01 Cin0=0 to 00001 10000"
echo "    mode 0: A=0x2F B=0x13 Cin0=0 to 00100 10010"
echo "    mode 0: A=0xFF B=0x00 Cin0=1 to 10000 10000"
echo "    mode 0: A=0xFF B=0x00 Cin0=0 to 01111 01111"
echo "    mode 0: A=0xA5 B=0x5A Cin0=1 to 10000 10000"
echo "    mode 0: A=0x88 B=0x88 Cin0=0 to 10001 10000"
echo "    mode 0: A=0x00 B=0x00 Cin0=0 to 00000 00000"
echo "    mode 0: A=0x00 B=0x00 Cin0=1 to 00000 00001"
.endc
.end
