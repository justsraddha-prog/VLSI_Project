* p1_q9_cla4_tpd.sp
* Sraddha 2025102045 - Part I Q6 (pre) / Q9 (post): worst-case delay of the 4-bit CLA, A=1111 B=0000 C0 toggling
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

Va0 a0 0 DC 1.8
Va1 a1 0 DC 1.8
Va2 a2 0 DC 1.8
Va3 a3 0 DC 1.8
Vb0 b0 0 DC 0
Vb1 b1 0 DC 0
Vb2 b2 0 DC 0
Vb3 b3 0 DC 0
Vc0 c0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  5975p 1.8  6025p 0
+ )
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 s0 s1 s2 s3 c4 vdd 0 cla4
Xld_c4 c4 vddl tb_loadinv
Vxa0 x_a0 0 DC 1.8
Vxa1 x_a1 0 DC 1.8
Vxa2 x_a2 0 DC 1.8
Vxa3 x_a3 0 DC 1.8
Vxb1 x_b1 0 DC 0
Vxb2 x_b2 0 DC 0
Vxb3 x_b3 0 DC 0
Vxc0 x_c0 0 DC 0
Vx_b0 x_b0 0 PWL(
+ 0p 0  1975p 0  2025p 1.8  5975p 1.8  6025p 0
+ )
Xdutx x_a0 x_a1 x_a2 x_a3 x_b0 x_b1 x_b2 x_b3 x_c0 x_s0 x_s1 x_s2 x_s3 x_c4 vdd 0 cla4
Xld_x_c4 x_c4 vddl tb_loadinv

.tran 1p 10000p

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
save v(c0) v(c4) v(s0) v(s1) v(s2) v(s3) v(x_b0) v(x_c4)
save v(x_s0) v(x_s1) v(x_s2) v(x_s3) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran tphl_c0_s0 TRIG v(c0) VAL=0.9 RISE=1 TD=1900p TARG v(s0) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_c0_s0 TRIG v(c0) VAL=0.9 FALL=1 TD=5900p TARG v(s0) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_b0_s0 TRIG v(x_b0) VAL=0.9 RISE=1 TD=1900p TARG v(x_s0) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_b0_s0 TRIG v(x_b0) VAL=0.9 FALL=1 TD=5900p TARG v(x_s0) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_c0_s1 TRIG v(c0) VAL=0.9 RISE=1 TD=1900p TARG v(s1) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_c0_s1 TRIG v(c0) VAL=0.9 FALL=1 TD=5900p TARG v(s1) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_b0_s1 TRIG v(x_b0) VAL=0.9 RISE=1 TD=1900p TARG v(x_s1) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_b0_s1 TRIG v(x_b0) VAL=0.9 FALL=1 TD=5900p TARG v(x_s1) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_c0_s2 TRIG v(c0) VAL=0.9 RISE=1 TD=1900p TARG v(s2) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_c0_s2 TRIG v(c0) VAL=0.9 FALL=1 TD=5900p TARG v(s2) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_b0_s2 TRIG v(x_b0) VAL=0.9 RISE=1 TD=1900p TARG v(x_s2) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_b0_s2 TRIG v(x_b0) VAL=0.9 FALL=1 TD=5900p TARG v(x_s2) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_c0_s3 TRIG v(c0) VAL=0.9 RISE=1 TD=1900p TARG v(s3) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_c0_s3 TRIG v(c0) VAL=0.9 FALL=1 TD=5900p TARG v(s3) VAL=0.9 RISE=1 TD=5900p
meas tran tphl_b0_s3 TRIG v(x_b0) VAL=0.9 RISE=1 TD=1900p TARG v(x_s3) VAL=0.9 FALL=1 TD=1900p
meas tran tplh_b0_s3 TRIG v(x_b0) VAL=0.9 FALL=1 TD=5900p TARG v(x_s3) VAL=0.9 RISE=1 TD=5900p
meas tran tplh_c0_c4 TRIG v(c0) VAL=0.9 RISE=1 TD=1900p TARG v(c4) VAL=0.9 RISE=1 TD=1900p
meas tran tphl_c0_c4 TRIG v(c0) VAL=0.9 FALL=1 TD=5900p TARG v(c4) VAL=0.9 FALL=1 TD=5900p
meas tran tplh_b0_c4 TRIG v(x_b0) VAL=0.9 RISE=1 TD=1900p TARG v(x_c4) VAL=0.9 RISE=1 TD=1900p
meas tran tphl_b0_c4 TRIG v(x_b0) VAL=0.9 FALL=1 TD=5900p TARG v(x_c4) VAL=0.9 FALL=1 TD=5900p
echo "================ CLA4 worst-case delay, handout vector A=1111 B=0000, C0 toggles ================"
echo "  C0 rise: S 1111 to 0000, C4 0 to 1 ,  C0 fall: S 0000 to 1111, C4 1 to 0"
echo "  tphl_c0_s0   = $&tphl_c0_s0"
echo "  tplh_c0_s0   = $&tplh_c0_s0"
echo "  tphl_c0_s1   = $&tphl_c0_s1"
echo "  tplh_c0_s1   = $&tplh_c0_s1"
echo "  tphl_c0_s2   = $&tphl_c0_s2"
echo "  tplh_c0_s2   = $&tplh_c0_s2"
echo "  tphl_c0_s3   = $&tphl_c0_s3"
echo "  tplh_c0_s3   = $&tplh_c0_s3"
echo "  tplh_c0_c4   = $&tplh_c0_c4"
echo "  tphl_c0_c4   = $&tphl_c0_c4"
let tpd_c0 = tphl_c0_s0
let tpd_c0 = (tpd_c0 + tplh_c0_s0 + abs(tpd_c0 - tplh_c0_s0))/2
let tpd_c0 = (tpd_c0 + tphl_c0_s1 + abs(tpd_c0 - tphl_c0_s1))/2
let tpd_c0 = (tpd_c0 + tplh_c0_s1 + abs(tpd_c0 - tplh_c0_s1))/2
let tpd_c0 = (tpd_c0 + tphl_c0_s2 + abs(tpd_c0 - tphl_c0_s2))/2
let tpd_c0 = (tpd_c0 + tplh_c0_s2 + abs(tpd_c0 - tplh_c0_s2))/2
let tpd_c0 = (tpd_c0 + tphl_c0_s3 + abs(tpd_c0 - tphl_c0_s3))/2
let tpd_c0 = (tpd_c0 + tplh_c0_s3 + abs(tpd_c0 - tplh_c0_s3))/2
let tpd_c0 = (tpd_c0 + tplh_c0_c4 + abs(tpd_c0 - tplh_c0_c4))/2
let tpd_c0 = (tpd_c0 + tphl_c0_c4 + abs(tpd_c0 - tphl_c0_c4))/2
echo "  == tpd,max (handout C0 vector) = $&tpd_c0"
echo "---- second candidate: A=1111 B=000x C0=0, b0 toggles (path through pg4 XOR + carry)"
echo "  tphl_b0_s0   = $&tphl_b0_s0"
echo "  tplh_b0_s0   = $&tplh_b0_s0"
echo "  tphl_b0_s1   = $&tphl_b0_s1"
echo "  tplh_b0_s1   = $&tplh_b0_s1"
echo "  tphl_b0_s2   = $&tphl_b0_s2"
echo "  tplh_b0_s2   = $&tplh_b0_s2"
echo "  tphl_b0_s3   = $&tphl_b0_s3"
echo "  tplh_b0_s3   = $&tplh_b0_s3"
echo "  tplh_b0_c4   = $&tplh_b0_c4"
echo "  tphl_b0_c4   = $&tphl_b0_c4"
let tpd_b0 = tphl_b0_s0
let tpd_b0 = (tpd_b0 + tplh_b0_s0 + abs(tpd_b0 - tplh_b0_s0))/2
let tpd_b0 = (tpd_b0 + tphl_b0_s1 + abs(tpd_b0 - tphl_b0_s1))/2
let tpd_b0 = (tpd_b0 + tplh_b0_s1 + abs(tpd_b0 - tplh_b0_s1))/2
let tpd_b0 = (tpd_b0 + tphl_b0_s2 + abs(tpd_b0 - tphl_b0_s2))/2
let tpd_b0 = (tpd_b0 + tplh_b0_s2 + abs(tpd_b0 - tplh_b0_s2))/2
let tpd_b0 = (tpd_b0 + tphl_b0_s3 + abs(tpd_b0 - tphl_b0_s3))/2
let tpd_b0 = (tpd_b0 + tplh_b0_s3 + abs(tpd_b0 - tplh_b0_s3))/2
let tpd_b0 = (tpd_b0 + tplh_b0_c4 + abs(tpd_b0 - tplh_b0_c4))/2
let tpd_b0 = (tpd_b0 + tphl_b0_c4 + abs(tpd_b0 - tphl_b0_c4))/2
let tpd_max = tpd_c0
let tpd_max = (tpd_max + tpd_b0 + abs(tpd_max - tpd_b0))/2
echo "  == tpd (b0 vector)              = $&tpd_b0"
echo "  == worst of both vectors        = $&tpd_max"
set curplottitle=Sraddha-2025102045-PartI-Q9-CLA4-tpd-C0-toggle-PreLayout
plot v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
hardcopy Sraddha_2025102045_PartI_Q9_CLA4_tpd_C0_toggle_PreLayout.eps v(c0) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10
set curplottitle=Sraddha-2025102045-PartI-Q9-CLA4-tpd-C0-rise-zoom-PreLayout
plot v(c0) v(s0) v(s1) v(s2) v(s3) v(c4) xlimit 1900p 2900p
hardcopy Sraddha_2025102045_PartI_Q9_CLA4_tpd_C0_rise_zoom_PreLayout.eps v(c0) v(s0) v(s1) v(s2) v(s3) v(c4) xlimit 1900p 2900p
set curplottitle=Sraddha-2025102045-PartI-Q9-CLA4-tpd-C0-fall-zoom-PreLayout
plot v(c0) v(s0) v(s1) v(s2) v(s3) v(c4) xlimit 5900p 6900p
hardcopy Sraddha_2025102045_PartI_Q9_CLA4_tpd_C0_fall_zoom_PreLayout.eps v(c0) v(s0) v(s1) v(s2) v(s3) v(c4) xlimit 5900p 6900p
set curplottitle=Sraddha-2025102045-PartI-Q9-CLA4-tpd-b0-toggle-PreLayout
plot v(x_b0) v(x_s0)+2 v(x_s1)+4 v(x_s2)+6 v(x_s3)+8 v(x_c4)+10
hardcopy Sraddha_2025102045_PartI_Q9_CLA4_tpd_b0_toggle_PreLayout.eps v(x_b0) v(x_s0)+2 v(x_s1)+4 v(x_s2)+6 v(x_s3)+8 v(x_c4)+10
.endc
.end
