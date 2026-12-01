* p1_q4_dff_setup_hold.sp
* Sraddha 2025102045 - Part I Q4: DFF setup and hold time (parallel copies, 10 ps steps, 10% tcq push-out criterion)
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
Vd_su1_00 d_su1_00 0 PWL(
+ 0p 0  2375p 0  2425p 1.8
+ )
Xff_su1_00 0 vdd clk d_su1_00 q_su1_00 dff
Xld_q_su1_00 q_su1_00 vddl tb_loadinv
Vd_su1_01 d_su1_01 0 PWL(
+ 0p 0  2775p 0  2825p 1.8
+ )
Xff_su1_01 0 vdd clk d_su1_01 q_su1_01 dff
Xld_q_su1_01 q_su1_01 vddl tb_loadinv
Vd_su1_02 d_su1_02 0 PWL(
+ 0p 0  2785p 0  2835p 1.8
+ )
Xff_su1_02 0 vdd clk d_su1_02 q_su1_02 dff
Xld_q_su1_02 q_su1_02 vddl tb_loadinv
Vd_su1_03 d_su1_03 0 PWL(
+ 0p 0  2795p 0  2845p 1.8
+ )
Xff_su1_03 0 vdd clk d_su1_03 q_su1_03 dff
Xld_q_su1_03 q_su1_03 vddl tb_loadinv
Vd_su1_04 d_su1_04 0 PWL(
+ 0p 0  2805p 0  2855p 1.8
+ )
Xff_su1_04 0 vdd clk d_su1_04 q_su1_04 dff
Xld_q_su1_04 q_su1_04 vddl tb_loadinv
Vd_su1_05 d_su1_05 0 PWL(
+ 0p 0  2815p 0  2865p 1.8
+ )
Xff_su1_05 0 vdd clk d_su1_05 q_su1_05 dff
Xld_q_su1_05 q_su1_05 vddl tb_loadinv
Vd_su1_06 d_su1_06 0 PWL(
+ 0p 0  2825p 0  2875p 1.8
+ )
Xff_su1_06 0 vdd clk d_su1_06 q_su1_06 dff
Xld_q_su1_06 q_su1_06 vddl tb_loadinv
Vd_su1_07 d_su1_07 0 PWL(
+ 0p 0  2835p 0  2885p 1.8
+ )
Xff_su1_07 0 vdd clk d_su1_07 q_su1_07 dff
Xld_q_su1_07 q_su1_07 vddl tb_loadinv
Vd_su1_08 d_su1_08 0 PWL(
+ 0p 0  2845p 0  2895p 1.8
+ )
Xff_su1_08 0 vdd clk d_su1_08 q_su1_08 dff
Xld_q_su1_08 q_su1_08 vddl tb_loadinv
Vd_su1_09 d_su1_09 0 PWL(
+ 0p 0  2855p 0  2905p 1.8
+ )
Xff_su1_09 0 vdd clk d_su1_09 q_su1_09 dff
Xld_q_su1_09 q_su1_09 vddl tb_loadinv
Vd_su1_10 d_su1_10 0 PWL(
+ 0p 0  2865p 0  2915p 1.8
+ )
Xff_su1_10 0 vdd clk d_su1_10 q_su1_10 dff
Xld_q_su1_10 q_su1_10 vddl tb_loadinv
Vd_su1_11 d_su1_11 0 PWL(
+ 0p 0  2875p 0  2925p 1.8
+ )
Xff_su1_11 0 vdd clk d_su1_11 q_su1_11 dff
Xld_q_su1_11 q_su1_11 vddl tb_loadinv
Vd_su1_12 d_su1_12 0 PWL(
+ 0p 0  2885p 0  2935p 1.8
+ )
Xff_su1_12 0 vdd clk d_su1_12 q_su1_12 dff
Xld_q_su1_12 q_su1_12 vddl tb_loadinv
Vd_su1_13 d_su1_13 0 PWL(
+ 0p 0  2895p 0  2945p 1.8
+ )
Xff_su1_13 0 vdd clk d_su1_13 q_su1_13 dff
Xld_q_su1_13 q_su1_13 vddl tb_loadinv
Vd_su1_14 d_su1_14 0 PWL(
+ 0p 0  2905p 0  2955p 1.8
+ )
Xff_su1_14 0 vdd clk d_su1_14 q_su1_14 dff
Xld_q_su1_14 q_su1_14 vddl tb_loadinv
Vd_su1_15 d_su1_15 0 PWL(
+ 0p 0  2915p 0  2965p 1.8
+ )
Xff_su1_15 0 vdd clk d_su1_15 q_su1_15 dff
Xld_q_su1_15 q_su1_15 vddl tb_loadinv
Vd_su1_16 d_su1_16 0 PWL(
+ 0p 0  2925p 0  2975p 1.8
+ )
Xff_su1_16 0 vdd clk d_su1_16 q_su1_16 dff
Xld_q_su1_16 q_su1_16 vddl tb_loadinv
Vd_su1_17 d_su1_17 0 PWL(
+ 0p 0  2935p 0  2985p 1.8
+ )
Xff_su1_17 0 vdd clk d_su1_17 q_su1_17 dff
Xld_q_su1_17 q_su1_17 vddl tb_loadinv
Vd_su1_18 d_su1_18 0 PWL(
+ 0p 0  2945p 0  2995p 1.8
+ )
Xff_su1_18 0 vdd clk d_su1_18 q_su1_18 dff
Xld_q_su1_18 q_su1_18 vddl tb_loadinv
Vd_su1_19 d_su1_19 0 PWL(
+ 0p 0  2955p 0  3005p 1.8
+ )
Xff_su1_19 0 vdd clk d_su1_19 q_su1_19 dff
Xld_q_su1_19 q_su1_19 vddl tb_loadinv
Vd_su1_20 d_su1_20 0 PWL(
+ 0p 0  2965p 0  3015p 1.8
+ )
Xff_su1_20 0 vdd clk d_su1_20 q_su1_20 dff
Xld_q_su1_20 q_su1_20 vddl tb_loadinv
Vd_su1_21 d_su1_21 0 PWL(
+ 0p 0  2975p 0  3025p 1.8
+ )
Xff_su1_21 0 vdd clk d_su1_21 q_su1_21 dff
Xld_q_su1_21 q_su1_21 vddl tb_loadinv
Vd_su1_22 d_su1_22 0 PWL(
+ 0p 0  2985p 0  3035p 1.8
+ )
Xff_su1_22 0 vdd clk d_su1_22 q_su1_22 dff
Xld_q_su1_22 q_su1_22 vddl tb_loadinv
Vd_su1_23 d_su1_23 0 PWL(
+ 0p 0  2995p 0  3045p 1.8
+ )
Xff_su1_23 0 vdd clk d_su1_23 q_su1_23 dff
Xld_q_su1_23 q_su1_23 vddl tb_loadinv
Vd_su1_24 d_su1_24 0 PWL(
+ 0p 0  3005p 0  3055p 1.8
+ )
Xff_su1_24 0 vdd clk d_su1_24 q_su1_24 dff
Xld_q_su1_24 q_su1_24 vddl tb_loadinv
Vd_su1_25 d_su1_25 0 PWL(
+ 0p 0  3015p 0  3065p 1.8
+ )
Xff_su1_25 0 vdd clk d_su1_25 q_su1_25 dff
Xld_q_su1_25 q_su1_25 vddl tb_loadinv
Vd_su1_26 d_su1_26 0 PWL(
+ 0p 0  3025p 0  3075p 1.8
+ )
Xff_su1_26 0 vdd clk d_su1_26 q_su1_26 dff
Xld_q_su1_26 q_su1_26 vddl tb_loadinv
Vd_su1_27 d_su1_27 0 PWL(
+ 0p 0  3035p 0  3085p 1.8
+ )
Xff_su1_27 0 vdd clk d_su1_27 q_su1_27 dff
Xld_q_su1_27 q_su1_27 vddl tb_loadinv
Vd_su0_00 d_su0_00 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0
+ )
Xff_su0_00 0 vdd clk d_su0_00 q_su0_00 dff
Xld_q_su0_00 q_su0_00 vddl tb_loadinv
Vd_su0_01 d_su0_01 0 PWL(
+ 0p 1.8  2775p 1.8  2825p 0
+ )
Xff_su0_01 0 vdd clk d_su0_01 q_su0_01 dff
Xld_q_su0_01 q_su0_01 vddl tb_loadinv
Vd_su0_02 d_su0_02 0 PWL(
+ 0p 1.8  2785p 1.8  2835p 0
+ )
Xff_su0_02 0 vdd clk d_su0_02 q_su0_02 dff
Xld_q_su0_02 q_su0_02 vddl tb_loadinv
Vd_su0_03 d_su0_03 0 PWL(
+ 0p 1.8  2795p 1.8  2845p 0
+ )
Xff_su0_03 0 vdd clk d_su0_03 q_su0_03 dff
Xld_q_su0_03 q_su0_03 vddl tb_loadinv
Vd_su0_04 d_su0_04 0 PWL(
+ 0p 1.8  2805p 1.8  2855p 0
+ )
Xff_su0_04 0 vdd clk d_su0_04 q_su0_04 dff
Xld_q_su0_04 q_su0_04 vddl tb_loadinv
Vd_su0_05 d_su0_05 0 PWL(
+ 0p 1.8  2815p 1.8  2865p 0
+ )
Xff_su0_05 0 vdd clk d_su0_05 q_su0_05 dff
Xld_q_su0_05 q_su0_05 vddl tb_loadinv
Vd_su0_06 d_su0_06 0 PWL(
+ 0p 1.8  2825p 1.8  2875p 0
+ )
Xff_su0_06 0 vdd clk d_su0_06 q_su0_06 dff
Xld_q_su0_06 q_su0_06 vddl tb_loadinv
Vd_su0_07 d_su0_07 0 PWL(
+ 0p 1.8  2835p 1.8  2885p 0
+ )
Xff_su0_07 0 vdd clk d_su0_07 q_su0_07 dff
Xld_q_su0_07 q_su0_07 vddl tb_loadinv
Vd_su0_08 d_su0_08 0 PWL(
+ 0p 1.8  2845p 1.8  2895p 0
+ )
Xff_su0_08 0 vdd clk d_su0_08 q_su0_08 dff
Xld_q_su0_08 q_su0_08 vddl tb_loadinv
Vd_su0_09 d_su0_09 0 PWL(
+ 0p 1.8  2855p 1.8  2905p 0
+ )
Xff_su0_09 0 vdd clk d_su0_09 q_su0_09 dff
Xld_q_su0_09 q_su0_09 vddl tb_loadinv
Vd_su0_10 d_su0_10 0 PWL(
+ 0p 1.8  2865p 1.8  2915p 0
+ )
Xff_su0_10 0 vdd clk d_su0_10 q_su0_10 dff
Xld_q_su0_10 q_su0_10 vddl tb_loadinv
Vd_su0_11 d_su0_11 0 PWL(
+ 0p 1.8  2875p 1.8  2925p 0
+ )
Xff_su0_11 0 vdd clk d_su0_11 q_su0_11 dff
Xld_q_su0_11 q_su0_11 vddl tb_loadinv
Vd_su0_12 d_su0_12 0 PWL(
+ 0p 1.8  2885p 1.8  2935p 0
+ )
Xff_su0_12 0 vdd clk d_su0_12 q_su0_12 dff
Xld_q_su0_12 q_su0_12 vddl tb_loadinv
Vd_su0_13 d_su0_13 0 PWL(
+ 0p 1.8  2895p 1.8  2945p 0
+ )
Xff_su0_13 0 vdd clk d_su0_13 q_su0_13 dff
Xld_q_su0_13 q_su0_13 vddl tb_loadinv
Vd_su0_14 d_su0_14 0 PWL(
+ 0p 1.8  2905p 1.8  2955p 0
+ )
Xff_su0_14 0 vdd clk d_su0_14 q_su0_14 dff
Xld_q_su0_14 q_su0_14 vddl tb_loadinv
Vd_su0_15 d_su0_15 0 PWL(
+ 0p 1.8  2915p 1.8  2965p 0
+ )
Xff_su0_15 0 vdd clk d_su0_15 q_su0_15 dff
Xld_q_su0_15 q_su0_15 vddl tb_loadinv
Vd_su0_16 d_su0_16 0 PWL(
+ 0p 1.8  2925p 1.8  2975p 0
+ )
Xff_su0_16 0 vdd clk d_su0_16 q_su0_16 dff
Xld_q_su0_16 q_su0_16 vddl tb_loadinv
Vd_su0_17 d_su0_17 0 PWL(
+ 0p 1.8  2935p 1.8  2985p 0
+ )
Xff_su0_17 0 vdd clk d_su0_17 q_su0_17 dff
Xld_q_su0_17 q_su0_17 vddl tb_loadinv
Vd_su0_18 d_su0_18 0 PWL(
+ 0p 1.8  2945p 1.8  2995p 0
+ )
Xff_su0_18 0 vdd clk d_su0_18 q_su0_18 dff
Xld_q_su0_18 q_su0_18 vddl tb_loadinv
Vd_su0_19 d_su0_19 0 PWL(
+ 0p 1.8  2955p 1.8  3005p 0
+ )
Xff_su0_19 0 vdd clk d_su0_19 q_su0_19 dff
Xld_q_su0_19 q_su0_19 vddl tb_loadinv
Vd_su0_20 d_su0_20 0 PWL(
+ 0p 1.8  2965p 1.8  3015p 0
+ )
Xff_su0_20 0 vdd clk d_su0_20 q_su0_20 dff
Xld_q_su0_20 q_su0_20 vddl tb_loadinv
Vd_su0_21 d_su0_21 0 PWL(
+ 0p 1.8  2975p 1.8  3025p 0
+ )
Xff_su0_21 0 vdd clk d_su0_21 q_su0_21 dff
Xld_q_su0_21 q_su0_21 vddl tb_loadinv
Vd_su0_22 d_su0_22 0 PWL(
+ 0p 1.8  2985p 1.8  3035p 0
+ )
Xff_su0_22 0 vdd clk d_su0_22 q_su0_22 dff
Xld_q_su0_22 q_su0_22 vddl tb_loadinv
Vd_su0_23 d_su0_23 0 PWL(
+ 0p 1.8  2995p 1.8  3045p 0
+ )
Xff_su0_23 0 vdd clk d_su0_23 q_su0_23 dff
Xld_q_su0_23 q_su0_23 vddl tb_loadinv
Vd_su0_24 d_su0_24 0 PWL(
+ 0p 1.8  3005p 1.8  3055p 0
+ )
Xff_su0_24 0 vdd clk d_su0_24 q_su0_24 dff
Xld_q_su0_24 q_su0_24 vddl tb_loadinv
Vd_su0_25 d_su0_25 0 PWL(
+ 0p 1.8  3015p 1.8  3065p 0
+ )
Xff_su0_25 0 vdd clk d_su0_25 q_su0_25 dff
Xld_q_su0_25 q_su0_25 vddl tb_loadinv
Vd_su0_26 d_su0_26 0 PWL(
+ 0p 1.8  3025p 1.8  3075p 0
+ )
Xff_su0_26 0 vdd clk d_su0_26 q_su0_26 dff
Xld_q_su0_26 q_su0_26 vddl tb_loadinv
Vd_su0_27 d_su0_27 0 PWL(
+ 0p 1.8  3035p 1.8  3085p 0
+ )
Xff_su0_27 0 vdd clk d_su0_27 q_su0_27 dff
Xld_q_su0_27 q_su0_27 vddl tb_loadinv
Vd_ho1_00 d_ho1_00 0 PWL(
+ 0p 0  2375p 0  2425p 1.8
+ )
Xff_ho1_00 0 vdd clk d_ho1_00 q_ho1_00 dff
Xld_q_ho1_00 q_ho1_00 vddl tb_loadinv
Vd_ho1_01 d_ho1_01 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3175p 1.8  3225p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_01 0 vdd clk d_ho1_01 q_ho1_01 dff
Xld_q_ho1_01 q_ho1_01 vddl tb_loadinv
Vd_ho1_02 d_ho1_02 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3165p 1.8  3215p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_02 0 vdd clk d_ho1_02 q_ho1_02 dff
Xld_q_ho1_02 q_ho1_02 vddl tb_loadinv
Vd_ho1_03 d_ho1_03 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3155p 1.8  3205p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_03 0 vdd clk d_ho1_03 q_ho1_03 dff
Xld_q_ho1_03 q_ho1_03 vddl tb_loadinv
Vd_ho1_04 d_ho1_04 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3145p 1.8  3195p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_04 0 vdd clk d_ho1_04 q_ho1_04 dff
Xld_q_ho1_04 q_ho1_04 vddl tb_loadinv
Vd_ho1_05 d_ho1_05 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3135p 1.8  3185p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_05 0 vdd clk d_ho1_05 q_ho1_05 dff
Xld_q_ho1_05 q_ho1_05 vddl tb_loadinv
Vd_ho1_06 d_ho1_06 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3125p 1.8  3175p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_06 0 vdd clk d_ho1_06 q_ho1_06 dff
Xld_q_ho1_06 q_ho1_06 vddl tb_loadinv
Vd_ho1_07 d_ho1_07 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3115p 1.8  3165p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_07 0 vdd clk d_ho1_07 q_ho1_07 dff
Xld_q_ho1_07 q_ho1_07 vddl tb_loadinv
Vd_ho1_08 d_ho1_08 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3105p 1.8  3155p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_08 0 vdd clk d_ho1_08 q_ho1_08 dff
Xld_q_ho1_08 q_ho1_08 vddl tb_loadinv
Vd_ho1_09 d_ho1_09 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3095p 1.8  3145p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_09 0 vdd clk d_ho1_09 q_ho1_09 dff
Xld_q_ho1_09 q_ho1_09 vddl tb_loadinv
Vd_ho1_10 d_ho1_10 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3085p 1.8  3135p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_10 0 vdd clk d_ho1_10 q_ho1_10 dff
Xld_q_ho1_10 q_ho1_10 vddl tb_loadinv
Vd_ho1_11 d_ho1_11 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3075p 1.8  3125p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_11 0 vdd clk d_ho1_11 q_ho1_11 dff
Xld_q_ho1_11 q_ho1_11 vddl tb_loadinv
Vd_ho1_12 d_ho1_12 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3065p 1.8  3115p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_12 0 vdd clk d_ho1_12 q_ho1_12 dff
Xld_q_ho1_12 q_ho1_12 vddl tb_loadinv
Vd_ho1_13 d_ho1_13 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3055p 1.8  3105p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_13 0 vdd clk d_ho1_13 q_ho1_13 dff
Xld_q_ho1_13 q_ho1_13 vddl tb_loadinv
Vd_ho1_14 d_ho1_14 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3045p 1.8  3095p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_14 0 vdd clk d_ho1_14 q_ho1_14 dff
Xld_q_ho1_14 q_ho1_14 vddl tb_loadinv
Vd_ho1_15 d_ho1_15 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3035p 1.8  3085p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_15 0 vdd clk d_ho1_15 q_ho1_15 dff
Xld_q_ho1_15 q_ho1_15 vddl tb_loadinv
Vd_ho1_16 d_ho1_16 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3025p 1.8  3075p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_16 0 vdd clk d_ho1_16 q_ho1_16 dff
Xld_q_ho1_16 q_ho1_16 vddl tb_loadinv
Vd_ho1_17 d_ho1_17 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3015p 1.8  3065p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_17 0 vdd clk d_ho1_17 q_ho1_17 dff
Xld_q_ho1_17 q_ho1_17 vddl tb_loadinv
Vd_ho1_18 d_ho1_18 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  3005p 1.8  3055p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_18 0 vdd clk d_ho1_18 q_ho1_18 dff
Xld_q_ho1_18 q_ho1_18 vddl tb_loadinv
Vd_ho1_19 d_ho1_19 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2995p 1.8  3045p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_19 0 vdd clk d_ho1_19 q_ho1_19 dff
Xld_q_ho1_19 q_ho1_19 vddl tb_loadinv
Vd_ho1_20 d_ho1_20 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2985p 1.8  3035p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_20 0 vdd clk d_ho1_20 q_ho1_20 dff
Xld_q_ho1_20 q_ho1_20 vddl tb_loadinv
Vd_ho1_21 d_ho1_21 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2975p 1.8  3025p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_21 0 vdd clk d_ho1_21 q_ho1_21 dff
Xld_q_ho1_21 q_ho1_21 vddl tb_loadinv
Vd_ho1_22 d_ho1_22 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2965p 1.8  3015p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_22 0 vdd clk d_ho1_22 q_ho1_22 dff
Xld_q_ho1_22 q_ho1_22 vddl tb_loadinv
Vd_ho1_23 d_ho1_23 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2955p 1.8  3005p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_23 0 vdd clk d_ho1_23 q_ho1_23 dff
Xld_q_ho1_23 q_ho1_23 vddl tb_loadinv
Vd_ho1_24 d_ho1_24 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2945p 1.8  2995p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_24 0 vdd clk d_ho1_24 q_ho1_24 dff
Xld_q_ho1_24 q_ho1_24 vddl tb_loadinv
Vd_ho1_25 d_ho1_25 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2935p 1.8  2985p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_25 0 vdd clk d_ho1_25 q_ho1_25 dff
Xld_q_ho1_25 q_ho1_25 vddl tb_loadinv
Vd_ho1_26 d_ho1_26 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2925p 1.8  2975p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_26 0 vdd clk d_ho1_26 q_ho1_26 dff
Xld_q_ho1_26 q_ho1_26 vddl tb_loadinv
Vd_ho1_27 d_ho1_27 0 PWL(
+ 0p 0  2375p 0  2425p 1.8  2915p 1.8  2965p 0  4375p 0
+ 4425p 1.8
+ )
Xff_ho1_27 0 vdd clk d_ho1_27 q_ho1_27 dff
Xld_q_ho1_27 q_ho1_27 vddl tb_loadinv
Vd_ho0_00 d_ho0_00 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0
+ )
Xff_ho0_00 0 vdd clk d_ho0_00 q_ho0_00 dff
Xld_q_ho0_00 q_ho0_00 vddl tb_loadinv
Vd_ho0_01 d_ho0_01 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3175p 0  3225p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_01 0 vdd clk d_ho0_01 q_ho0_01 dff
Xld_q_ho0_01 q_ho0_01 vddl tb_loadinv
Vd_ho0_02 d_ho0_02 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3165p 0  3215p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_02 0 vdd clk d_ho0_02 q_ho0_02 dff
Xld_q_ho0_02 q_ho0_02 vddl tb_loadinv
Vd_ho0_03 d_ho0_03 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3155p 0  3205p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_03 0 vdd clk d_ho0_03 q_ho0_03 dff
Xld_q_ho0_03 q_ho0_03 vddl tb_loadinv
Vd_ho0_04 d_ho0_04 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3145p 0  3195p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_04 0 vdd clk d_ho0_04 q_ho0_04 dff
Xld_q_ho0_04 q_ho0_04 vddl tb_loadinv
Vd_ho0_05 d_ho0_05 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3135p 0  3185p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_05 0 vdd clk d_ho0_05 q_ho0_05 dff
Xld_q_ho0_05 q_ho0_05 vddl tb_loadinv
Vd_ho0_06 d_ho0_06 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3125p 0  3175p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_06 0 vdd clk d_ho0_06 q_ho0_06 dff
Xld_q_ho0_06 q_ho0_06 vddl tb_loadinv
Vd_ho0_07 d_ho0_07 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3115p 0  3165p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_07 0 vdd clk d_ho0_07 q_ho0_07 dff
Xld_q_ho0_07 q_ho0_07 vddl tb_loadinv
Vd_ho0_08 d_ho0_08 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3105p 0  3155p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_08 0 vdd clk d_ho0_08 q_ho0_08 dff
Xld_q_ho0_08 q_ho0_08 vddl tb_loadinv
Vd_ho0_09 d_ho0_09 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3095p 0  3145p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_09 0 vdd clk d_ho0_09 q_ho0_09 dff
Xld_q_ho0_09 q_ho0_09 vddl tb_loadinv
Vd_ho0_10 d_ho0_10 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3085p 0  3135p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_10 0 vdd clk d_ho0_10 q_ho0_10 dff
Xld_q_ho0_10 q_ho0_10 vddl tb_loadinv
Vd_ho0_11 d_ho0_11 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3075p 0  3125p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_11 0 vdd clk d_ho0_11 q_ho0_11 dff
Xld_q_ho0_11 q_ho0_11 vddl tb_loadinv
Vd_ho0_12 d_ho0_12 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3065p 0  3115p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_12 0 vdd clk d_ho0_12 q_ho0_12 dff
Xld_q_ho0_12 q_ho0_12 vddl tb_loadinv
Vd_ho0_13 d_ho0_13 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3055p 0  3105p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_13 0 vdd clk d_ho0_13 q_ho0_13 dff
Xld_q_ho0_13 q_ho0_13 vddl tb_loadinv
Vd_ho0_14 d_ho0_14 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3045p 0  3095p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_14 0 vdd clk d_ho0_14 q_ho0_14 dff
Xld_q_ho0_14 q_ho0_14 vddl tb_loadinv
Vd_ho0_15 d_ho0_15 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3035p 0  3085p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_15 0 vdd clk d_ho0_15 q_ho0_15 dff
Xld_q_ho0_15 q_ho0_15 vddl tb_loadinv
Vd_ho0_16 d_ho0_16 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3025p 0  3075p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_16 0 vdd clk d_ho0_16 q_ho0_16 dff
Xld_q_ho0_16 q_ho0_16 vddl tb_loadinv
Vd_ho0_17 d_ho0_17 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3015p 0  3065p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_17 0 vdd clk d_ho0_17 q_ho0_17 dff
Xld_q_ho0_17 q_ho0_17 vddl tb_loadinv
Vd_ho0_18 d_ho0_18 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  3005p 0  3055p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_18 0 vdd clk d_ho0_18 q_ho0_18 dff
Xld_q_ho0_18 q_ho0_18 vddl tb_loadinv
Vd_ho0_19 d_ho0_19 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2995p 0  3045p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_19 0 vdd clk d_ho0_19 q_ho0_19 dff
Xld_q_ho0_19 q_ho0_19 vddl tb_loadinv
Vd_ho0_20 d_ho0_20 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2985p 0  3035p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_20 0 vdd clk d_ho0_20 q_ho0_20 dff
Xld_q_ho0_20 q_ho0_20 vddl tb_loadinv
Vd_ho0_21 d_ho0_21 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2975p 0  3025p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_21 0 vdd clk d_ho0_21 q_ho0_21 dff
Xld_q_ho0_21 q_ho0_21 vddl tb_loadinv
Vd_ho0_22 d_ho0_22 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2965p 0  3015p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_22 0 vdd clk d_ho0_22 q_ho0_22 dff
Xld_q_ho0_22 q_ho0_22 vddl tb_loadinv
Vd_ho0_23 d_ho0_23 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2955p 0  3005p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_23 0 vdd clk d_ho0_23 q_ho0_23 dff
Xld_q_ho0_23 q_ho0_23 vddl tb_loadinv
Vd_ho0_24 d_ho0_24 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2945p 0  2995p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_24 0 vdd clk d_ho0_24 q_ho0_24 dff
Xld_q_ho0_24 q_ho0_24 vddl tb_loadinv
Vd_ho0_25 d_ho0_25 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2935p 0  2985p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_25 0 vdd clk d_ho0_25 q_ho0_25 dff
Xld_q_ho0_25 q_ho0_25 vddl tb_loadinv
Vd_ho0_26 d_ho0_26 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2925p 0  2975p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_26 0 vdd clk d_ho0_26 q_ho0_26 dff
Xld_q_ho0_26 q_ho0_26 vddl tb_loadinv
Vd_ho0_27 d_ho0_27 0 PWL(
+ 0p 1.8  2375p 1.8  2425p 0  2915p 0  2965p 1.8  4375p 1.8
+ 4425p 0
+ )
Xff_ho0_27 0 vdd clk d_ho0_27 q_ho0_27 dff
Xld_q_ho0_27 q_ho0_27 vddl tb_loadinv

.tran 1p 7500p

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
save v(clk) v(d_ho0_00) v(d_ho0_01) v(d_ho0_02) v(d_ho0_03) v(d_ho0_04) v(d_ho0_05) v(d_ho0_06)
save v(d_ho0_07) v(d_ho0_08) v(d_ho0_09) v(d_ho0_10) v(d_ho0_11) v(d_ho0_12) v(d_ho0_13) v(d_ho0_14)
save v(d_ho0_15) v(d_ho0_16) v(d_ho0_17) v(d_ho0_18) v(d_ho0_19) v(d_ho0_20) v(d_ho0_21) v(d_ho0_22)
save v(d_ho0_23) v(d_ho0_24) v(d_ho0_25) v(d_ho0_26) v(d_ho0_27) v(d_ho1_00) v(d_ho1_01) v(d_ho1_02)
save v(d_ho1_03) v(d_ho1_04) v(d_ho1_05) v(d_ho1_06) v(d_ho1_07) v(d_ho1_08) v(d_ho1_09) v(d_ho1_10)
save v(d_ho1_11) v(d_ho1_12) v(d_ho1_13) v(d_ho1_14) v(d_ho1_15) v(d_ho1_16) v(d_ho1_17) v(d_ho1_18)
save v(d_ho1_19) v(d_ho1_20) v(d_ho1_21) v(d_ho1_22) v(d_ho1_23) v(d_ho1_24) v(d_ho1_25) v(d_ho1_26)
save v(d_ho1_27) v(d_su0_00) v(d_su0_01) v(d_su0_02) v(d_su0_03) v(d_su0_04) v(d_su0_05) v(d_su0_06)
save v(d_su0_07) v(d_su0_08) v(d_su0_09) v(d_su0_10) v(d_su0_11) v(d_su0_12) v(d_su0_13) v(d_su0_14)
save v(d_su0_15) v(d_su0_16) v(d_su0_17) v(d_su0_18) v(d_su0_19) v(d_su0_20) v(d_su0_21) v(d_su0_22)
save v(d_su0_23) v(d_su0_24) v(d_su0_25) v(d_su0_26) v(d_su0_27) v(d_su1_00) v(d_su1_01) v(d_su1_02)
save v(d_su1_03) v(d_su1_04) v(d_su1_05) v(d_su1_06) v(d_su1_07) v(d_su1_08) v(d_su1_09) v(d_su1_10)
save v(d_su1_11) v(d_su1_12) v(d_su1_13) v(d_su1_14) v(d_su1_15) v(d_su1_16) v(d_su1_17) v(d_su1_18)
save v(d_su1_19) v(d_su1_20) v(d_su1_21) v(d_su1_22) v(d_su1_23) v(d_su1_24) v(d_su1_25) v(d_su1_26)
save v(d_su1_27) v(q_ho0_00) v(q_ho0_01) v(q_ho0_02) v(q_ho0_03) v(q_ho0_04) v(q_ho0_05) v(q_ho0_06)
save v(q_ho0_07) v(q_ho0_08) v(q_ho0_09) v(q_ho0_10) v(q_ho0_11) v(q_ho0_12) v(q_ho0_13) v(q_ho0_14)
save v(q_ho0_15) v(q_ho0_16) v(q_ho0_17) v(q_ho0_18) v(q_ho0_19) v(q_ho0_20) v(q_ho0_21) v(q_ho0_22)
save v(q_ho0_23) v(q_ho0_24) v(q_ho0_25) v(q_ho0_26) v(q_ho0_27) v(q_ho1_00) v(q_ho1_01) v(q_ho1_02)
save v(q_ho1_03) v(q_ho1_04) v(q_ho1_05) v(q_ho1_06) v(q_ho1_07) v(q_ho1_08) v(q_ho1_09) v(q_ho1_10)
save v(q_ho1_11) v(q_ho1_12) v(q_ho1_13) v(q_ho1_14) v(q_ho1_15) v(q_ho1_16) v(q_ho1_17) v(q_ho1_18)
save v(q_ho1_19) v(q_ho1_20) v(q_ho1_21) v(q_ho1_22) v(q_ho1_23) v(q_ho1_24) v(q_ho1_25) v(q_ho1_26)
save v(q_ho1_27) v(q_su0_00) v(q_su0_01) v(q_su0_02) v(q_su0_03) v(q_su0_04) v(q_su0_05) v(q_su0_06)
save v(q_su0_07) v(q_su0_08) v(q_su0_09) v(q_su0_10) v(q_su0_11) v(q_su0_12) v(q_su0_13) v(q_su0_14)
save v(q_su0_15) v(q_su0_16) v(q_su0_17) v(q_su0_18) v(q_su0_19) v(q_su0_20) v(q_su0_21) v(q_su0_22)
save v(q_su0_23) v(q_su0_24) v(q_su0_25) v(q_su0_26) v(q_su0_27) v(q_su1_00) v(q_su1_01) v(q_su1_02)
save v(q_su1_03) v(q_su1_04) v(q_su1_05) v(q_su1_06) v(q_su1_07) v(q_su1_08) v(q_su1_09) v(q_su1_10)
save v(q_su1_11) v(q_su1_12) v(q_su1_13) v(q_su1_14) v(q_su1_15) v(q_su1_16) v(q_su1_17) v(q_su1_18)
save v(q_su1_19) v(q_su1_20) v(q_su1_21) v(q_su1_22) v(q_su1_23) v(q_su1_24) v(q_su1_25) v(q_su1_26)
save v(q_su1_27) i(vsup)
run
* ---- measurements (inside .control so the results are vectors usable below)
meas tran qs_su1_00 FIND v(q_su1_00) AT=3800p
meas tran tq_su1_00 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_00) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_01 FIND v(q_su1_01) AT=3800p
meas tran tq_su1_01 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_01) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_02 FIND v(q_su1_02) AT=3800p
meas tran tq_su1_02 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_02) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_03 FIND v(q_su1_03) AT=3800p
meas tran tq_su1_03 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_03) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_04 FIND v(q_su1_04) AT=3800p
meas tran tq_su1_04 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_04) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_05 FIND v(q_su1_05) AT=3800p
meas tran tq_su1_05 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_05) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_06 FIND v(q_su1_06) AT=3800p
meas tran tq_su1_06 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_06) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_07 FIND v(q_su1_07) AT=3800p
meas tran tq_su1_07 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_07) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_08 FIND v(q_su1_08) AT=3800p
meas tran tq_su1_08 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_08) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_09 FIND v(q_su1_09) AT=3800p
meas tran tq_su1_09 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_09) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_10 FIND v(q_su1_10) AT=3800p
meas tran tq_su1_10 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_10) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_11 FIND v(q_su1_11) AT=3800p
meas tran tq_su1_11 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_11) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_12 FIND v(q_su1_12) AT=3800p
meas tran tq_su1_12 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_12) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_13 FIND v(q_su1_13) AT=3800p
meas tran tq_su1_13 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_13) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_14 FIND v(q_su1_14) AT=3800p
meas tran tq_su1_14 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_14) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_15 FIND v(q_su1_15) AT=3800p
meas tran tq_su1_15 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_15) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_16 FIND v(q_su1_16) AT=3800p
meas tran tq_su1_16 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_16) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_17 FIND v(q_su1_17) AT=3800p
meas tran tq_su1_17 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_17) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_18 FIND v(q_su1_18) AT=3800p
meas tran tq_su1_18 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_18) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_19 FIND v(q_su1_19) AT=3800p
meas tran tq_su1_19 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_19) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_20 FIND v(q_su1_20) AT=3800p
meas tran tq_su1_20 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_20) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_21 FIND v(q_su1_21) AT=3800p
meas tran tq_su1_21 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_21) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_22 FIND v(q_su1_22) AT=3800p
meas tran tq_su1_22 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_22) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_23 FIND v(q_su1_23) AT=3800p
meas tran tq_su1_23 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_23) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_24 FIND v(q_su1_24) AT=3800p
meas tran tq_su1_24 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_24) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_25 FIND v(q_su1_25) AT=3800p
meas tran tq_su1_25 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_25) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_26 FIND v(q_su1_26) AT=3800p
meas tran tq_su1_26 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_26) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su1_27 FIND v(q_su1_27) AT=3800p
meas tran tq_su1_27 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su1_27) VAL=0.9 RISE=1 TD=2900p
meas tran qs_su0_00 FIND v(q_su0_00) AT=3800p
meas tran tq_su0_00 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_00) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_01 FIND v(q_su0_01) AT=3800p
meas tran tq_su0_01 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_01) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_02 FIND v(q_su0_02) AT=3800p
meas tran tq_su0_02 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_02) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_03 FIND v(q_su0_03) AT=3800p
meas tran tq_su0_03 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_03) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_04 FIND v(q_su0_04) AT=3800p
meas tran tq_su0_04 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_04) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_05 FIND v(q_su0_05) AT=3800p
meas tran tq_su0_05 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_05) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_06 FIND v(q_su0_06) AT=3800p
meas tran tq_su0_06 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_06) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_07 FIND v(q_su0_07) AT=3800p
meas tran tq_su0_07 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_07) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_08 FIND v(q_su0_08) AT=3800p
meas tran tq_su0_08 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_08) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_09 FIND v(q_su0_09) AT=3800p
meas tran tq_su0_09 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_09) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_10 FIND v(q_su0_10) AT=3800p
meas tran tq_su0_10 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_10) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_11 FIND v(q_su0_11) AT=3800p
meas tran tq_su0_11 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_11) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_12 FIND v(q_su0_12) AT=3800p
meas tran tq_su0_12 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_12) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_13 FIND v(q_su0_13) AT=3800p
meas tran tq_su0_13 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_13) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_14 FIND v(q_su0_14) AT=3800p
meas tran tq_su0_14 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_14) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_15 FIND v(q_su0_15) AT=3800p
meas tran tq_su0_15 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_15) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_16 FIND v(q_su0_16) AT=3800p
meas tran tq_su0_16 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_16) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_17 FIND v(q_su0_17) AT=3800p
meas tran tq_su0_17 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_17) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_18 FIND v(q_su0_18) AT=3800p
meas tran tq_su0_18 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_18) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_19 FIND v(q_su0_19) AT=3800p
meas tran tq_su0_19 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_19) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_20 FIND v(q_su0_20) AT=3800p
meas tran tq_su0_20 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_20) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_21 FIND v(q_su0_21) AT=3800p
meas tran tq_su0_21 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_21) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_22 FIND v(q_su0_22) AT=3800p
meas tran tq_su0_22 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_22) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_23 FIND v(q_su0_23) AT=3800p
meas tran tq_su0_23 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_23) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_24 FIND v(q_su0_24) AT=3800p
meas tran tq_su0_24 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_24) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_25 FIND v(q_su0_25) AT=3800p
meas tran tq_su0_25 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_25) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_26 FIND v(q_su0_26) AT=3800p
meas tran tq_su0_26 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_26) VAL=0.9 FALL=1 TD=2900p
meas tran qs_su0_27 FIND v(q_su0_27) AT=3800p
meas tran tq_su0_27 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_su0_27) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho1_00 FIND v(q_ho1_00) AT=3800p
meas tran tq_ho1_00 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_00) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_01 FIND v(q_ho1_01) AT=3800p
meas tran tq_ho1_01 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_01) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_02 FIND v(q_ho1_02) AT=3800p
meas tran tq_ho1_02 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_02) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_03 FIND v(q_ho1_03) AT=3800p
meas tran tq_ho1_03 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_03) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_04 FIND v(q_ho1_04) AT=3800p
meas tran tq_ho1_04 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_04) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_05 FIND v(q_ho1_05) AT=3800p
meas tran tq_ho1_05 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_05) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_06 FIND v(q_ho1_06) AT=3800p
meas tran tq_ho1_06 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_06) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_07 FIND v(q_ho1_07) AT=3800p
meas tran tq_ho1_07 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_07) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_08 FIND v(q_ho1_08) AT=3800p
meas tran tq_ho1_08 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_08) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_09 FIND v(q_ho1_09) AT=3800p
meas tran tq_ho1_09 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_09) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_10 FIND v(q_ho1_10) AT=3800p
meas tran tq_ho1_10 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_10) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_11 FIND v(q_ho1_11) AT=3800p
meas tran tq_ho1_11 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_11) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_12 FIND v(q_ho1_12) AT=3800p
meas tran tq_ho1_12 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_12) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_13 FIND v(q_ho1_13) AT=3800p
meas tran tq_ho1_13 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_13) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_14 FIND v(q_ho1_14) AT=3800p
meas tran tq_ho1_14 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_14) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_15 FIND v(q_ho1_15) AT=3800p
meas tran tq_ho1_15 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_15) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_16 FIND v(q_ho1_16) AT=3800p
meas tran tq_ho1_16 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_16) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_17 FIND v(q_ho1_17) AT=3800p
meas tran tq_ho1_17 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_17) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_18 FIND v(q_ho1_18) AT=3800p
meas tran tq_ho1_18 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_18) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_19 FIND v(q_ho1_19) AT=3800p
meas tran tq_ho1_19 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_19) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_20 FIND v(q_ho1_20) AT=3800p
meas tran tq_ho1_20 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_20) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_21 FIND v(q_ho1_21) AT=3800p
meas tran tq_ho1_21 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_21) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_22 FIND v(q_ho1_22) AT=3800p
meas tran tq_ho1_22 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_22) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_23 FIND v(q_ho1_23) AT=3800p
meas tran tq_ho1_23 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_23) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_24 FIND v(q_ho1_24) AT=3800p
meas tran tq_ho1_24 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_24) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_25 FIND v(q_ho1_25) AT=3800p
meas tran tq_ho1_25 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_25) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_26 FIND v(q_ho1_26) AT=3800p
meas tran tq_ho1_26 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_26) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho1_27 FIND v(q_ho1_27) AT=3800p
meas tran tq_ho1_27 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho1_27) VAL=0.9 RISE=1 TD=2900p
meas tran qs_ho0_00 FIND v(q_ho0_00) AT=3800p
meas tran tq_ho0_00 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_00) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_01 FIND v(q_ho0_01) AT=3800p
meas tran tq_ho0_01 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_01) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_02 FIND v(q_ho0_02) AT=3800p
meas tran tq_ho0_02 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_02) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_03 FIND v(q_ho0_03) AT=3800p
meas tran tq_ho0_03 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_03) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_04 FIND v(q_ho0_04) AT=3800p
meas tran tq_ho0_04 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_04) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_05 FIND v(q_ho0_05) AT=3800p
meas tran tq_ho0_05 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_05) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_06 FIND v(q_ho0_06) AT=3800p
meas tran tq_ho0_06 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_06) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_07 FIND v(q_ho0_07) AT=3800p
meas tran tq_ho0_07 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_07) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_08 FIND v(q_ho0_08) AT=3800p
meas tran tq_ho0_08 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_08) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_09 FIND v(q_ho0_09) AT=3800p
meas tran tq_ho0_09 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_09) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_10 FIND v(q_ho0_10) AT=3800p
meas tran tq_ho0_10 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_10) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_11 FIND v(q_ho0_11) AT=3800p
meas tran tq_ho0_11 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_11) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_12 FIND v(q_ho0_12) AT=3800p
meas tran tq_ho0_12 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_12) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_13 FIND v(q_ho0_13) AT=3800p
meas tran tq_ho0_13 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_13) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_14 FIND v(q_ho0_14) AT=3800p
meas tran tq_ho0_14 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_14) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_15 FIND v(q_ho0_15) AT=3800p
meas tran tq_ho0_15 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_15) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_16 FIND v(q_ho0_16) AT=3800p
meas tran tq_ho0_16 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_16) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_17 FIND v(q_ho0_17) AT=3800p
meas tran tq_ho0_17 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_17) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_18 FIND v(q_ho0_18) AT=3800p
meas tran tq_ho0_18 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_18) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_19 FIND v(q_ho0_19) AT=3800p
meas tran tq_ho0_19 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_19) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_20 FIND v(q_ho0_20) AT=3800p
meas tran tq_ho0_20 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_20) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_21 FIND v(q_ho0_21) AT=3800p
meas tran tq_ho0_21 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_21) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_22 FIND v(q_ho0_22) AT=3800p
meas tran tq_ho0_22 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_22) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_23 FIND v(q_ho0_23) AT=3800p
meas tran tq_ho0_23 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_23) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_24 FIND v(q_ho0_24) AT=3800p
meas tran tq_ho0_24 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_24) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_25 FIND v(q_ho0_25) AT=3800p
meas tran tq_ho0_25 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_25) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_26 FIND v(q_ho0_26) AT=3800p
meas tran tq_ho0_26 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_26) VAL=0.9 FALL=1 TD=2900p
meas tran qs_ho0_27 FIND v(q_ho0_27) AT=3800p
meas tran tq_ho0_27 TRIG v(clk) VAL=0.9 RISE=1 TD=2900p TARG v(q_ho0_27) VAL=0.9 FALL=1 TD=2900p
echo "========== DFF setup / hold sweep  (pass = correct Q AND tcq at most 1.1 x reference tcq) =========="
echo "---- SETUP, capturing 1 (D rising before CLK)"
let tqref_su1 = tq_su1_00
echo "  reference (time = 600 ps): tcq = $&tqref_su1"
let ok_su1 = 1
let t_su1 = 600e-12
let p_su1_01 = (abs(qs_su1_01 - 1.8) lt 0.9) * (tq_su1_01 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_01
let t_su1 = ok_su1*200e-12 + (1-ok_su1)*t_su1
echo "  ts =  200 ps : Q(sample) = $&qs_su1_01  tcq = $&tq_su1_01  pass = $&p_su1_01"
let p_su1_02 = (abs(qs_su1_02 - 1.8) lt 0.9) * (tq_su1_02 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_02
let t_su1 = ok_su1*190e-12 + (1-ok_su1)*t_su1
echo "  ts =  190 ps : Q(sample) = $&qs_su1_02  tcq = $&tq_su1_02  pass = $&p_su1_02"
let p_su1_03 = (abs(qs_su1_03 - 1.8) lt 0.9) * (tq_su1_03 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_03
let t_su1 = ok_su1*180e-12 + (1-ok_su1)*t_su1
echo "  ts =  180 ps : Q(sample) = $&qs_su1_03  tcq = $&tq_su1_03  pass = $&p_su1_03"
let p_su1_04 = (abs(qs_su1_04 - 1.8) lt 0.9) * (tq_su1_04 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_04
let t_su1 = ok_su1*170e-12 + (1-ok_su1)*t_su1
echo "  ts =  170 ps : Q(sample) = $&qs_su1_04  tcq = $&tq_su1_04  pass = $&p_su1_04"
let p_su1_05 = (abs(qs_su1_05 - 1.8) lt 0.9) * (tq_su1_05 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_05
let t_su1 = ok_su1*160e-12 + (1-ok_su1)*t_su1
echo "  ts =  160 ps : Q(sample) = $&qs_su1_05  tcq = $&tq_su1_05  pass = $&p_su1_05"
let p_su1_06 = (abs(qs_su1_06 - 1.8) lt 0.9) * (tq_su1_06 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_06
let t_su1 = ok_su1*150e-12 + (1-ok_su1)*t_su1
echo "  ts =  150 ps : Q(sample) = $&qs_su1_06  tcq = $&tq_su1_06  pass = $&p_su1_06"
let p_su1_07 = (abs(qs_su1_07 - 1.8) lt 0.9) * (tq_su1_07 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_07
let t_su1 = ok_su1*140e-12 + (1-ok_su1)*t_su1
echo "  ts =  140 ps : Q(sample) = $&qs_su1_07  tcq = $&tq_su1_07  pass = $&p_su1_07"
let p_su1_08 = (abs(qs_su1_08 - 1.8) lt 0.9) * (tq_su1_08 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_08
let t_su1 = ok_su1*130e-12 + (1-ok_su1)*t_su1
echo "  ts =  130 ps : Q(sample) = $&qs_su1_08  tcq = $&tq_su1_08  pass = $&p_su1_08"
let p_su1_09 = (abs(qs_su1_09 - 1.8) lt 0.9) * (tq_su1_09 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_09
let t_su1 = ok_su1*120e-12 + (1-ok_su1)*t_su1
echo "  ts =  120 ps : Q(sample) = $&qs_su1_09  tcq = $&tq_su1_09  pass = $&p_su1_09"
let p_su1_10 = (abs(qs_su1_10 - 1.8) lt 0.9) * (tq_su1_10 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_10
let t_su1 = ok_su1*110e-12 + (1-ok_su1)*t_su1
echo "  ts =  110 ps : Q(sample) = $&qs_su1_10  tcq = $&tq_su1_10  pass = $&p_su1_10"
let p_su1_11 = (abs(qs_su1_11 - 1.8) lt 0.9) * (tq_su1_11 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_11
let t_su1 = ok_su1*100e-12 + (1-ok_su1)*t_su1
echo "  ts =  100 ps : Q(sample) = $&qs_su1_11  tcq = $&tq_su1_11  pass = $&p_su1_11"
let p_su1_12 = (abs(qs_su1_12 - 1.8) lt 0.9) * (tq_su1_12 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_12
let t_su1 = ok_su1*90e-12 + (1-ok_su1)*t_su1
echo "  ts =   90 ps : Q(sample) = $&qs_su1_12  tcq = $&tq_su1_12  pass = $&p_su1_12"
let p_su1_13 = (abs(qs_su1_13 - 1.8) lt 0.9) * (tq_su1_13 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_13
let t_su1 = ok_su1*80e-12 + (1-ok_su1)*t_su1
echo "  ts =   80 ps : Q(sample) = $&qs_su1_13  tcq = $&tq_su1_13  pass = $&p_su1_13"
let p_su1_14 = (abs(qs_su1_14 - 1.8) lt 0.9) * (tq_su1_14 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_14
let t_su1 = ok_su1*70e-12 + (1-ok_su1)*t_su1
echo "  ts =   70 ps : Q(sample) = $&qs_su1_14  tcq = $&tq_su1_14  pass = $&p_su1_14"
let p_su1_15 = (abs(qs_su1_15 - 1.8) lt 0.9) * (tq_su1_15 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_15
let t_su1 = ok_su1*60e-12 + (1-ok_su1)*t_su1
echo "  ts =   60 ps : Q(sample) = $&qs_su1_15  tcq = $&tq_su1_15  pass = $&p_su1_15"
let p_su1_16 = (abs(qs_su1_16 - 1.8) lt 0.9) * (tq_su1_16 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_16
let t_su1 = ok_su1*50e-12 + (1-ok_su1)*t_su1
echo "  ts =   50 ps : Q(sample) = $&qs_su1_16  tcq = $&tq_su1_16  pass = $&p_su1_16"
let p_su1_17 = (abs(qs_su1_17 - 1.8) lt 0.9) * (tq_su1_17 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_17
let t_su1 = ok_su1*40e-12 + (1-ok_su1)*t_su1
echo "  ts =   40 ps : Q(sample) = $&qs_su1_17  tcq = $&tq_su1_17  pass = $&p_su1_17"
let p_su1_18 = (abs(qs_su1_18 - 1.8) lt 0.9) * (tq_su1_18 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_18
let t_su1 = ok_su1*30e-12 + (1-ok_su1)*t_su1
echo "  ts =   30 ps : Q(sample) = $&qs_su1_18  tcq = $&tq_su1_18  pass = $&p_su1_18"
let p_su1_19 = (abs(qs_su1_19 - 1.8) lt 0.9) * (tq_su1_19 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_19
let t_su1 = ok_su1*20e-12 + (1-ok_su1)*t_su1
echo "  ts =   20 ps : Q(sample) = $&qs_su1_19  tcq = $&tq_su1_19  pass = $&p_su1_19"
let p_su1_20 = (abs(qs_su1_20 - 1.8) lt 0.9) * (tq_su1_20 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_20
let t_su1 = ok_su1*10e-12 + (1-ok_su1)*t_su1
echo "  ts =   10 ps : Q(sample) = $&qs_su1_20  tcq = $&tq_su1_20  pass = $&p_su1_20"
let p_su1_21 = (abs(qs_su1_21 - 1.8) lt 0.9) * (tq_su1_21 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_21
let t_su1 = ok_su1*0e-12 + (1-ok_su1)*t_su1
echo "  ts =    0 ps : Q(sample) = $&qs_su1_21  tcq = $&tq_su1_21  pass = $&p_su1_21"
let p_su1_22 = (abs(qs_su1_22 - 1.8) lt 0.9) * (tq_su1_22 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_22
let t_su1 = ok_su1*-10e-12 + (1-ok_su1)*t_su1
echo "  ts =  -10 ps : Q(sample) = $&qs_su1_22  tcq = $&tq_su1_22  pass = $&p_su1_22"
let p_su1_23 = (abs(qs_su1_23 - 1.8) lt 0.9) * (tq_su1_23 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_23
let t_su1 = ok_su1*-20e-12 + (1-ok_su1)*t_su1
echo "  ts =  -20 ps : Q(sample) = $&qs_su1_23  tcq = $&tq_su1_23  pass = $&p_su1_23"
let p_su1_24 = (abs(qs_su1_24 - 1.8) lt 0.9) * (tq_su1_24 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_24
let t_su1 = ok_su1*-30e-12 + (1-ok_su1)*t_su1
echo "  ts =  -30 ps : Q(sample) = $&qs_su1_24  tcq = $&tq_su1_24  pass = $&p_su1_24"
let p_su1_25 = (abs(qs_su1_25 - 1.8) lt 0.9) * (tq_su1_25 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_25
let t_su1 = ok_su1*-40e-12 + (1-ok_su1)*t_su1
echo "  ts =  -40 ps : Q(sample) = $&qs_su1_25  tcq = $&tq_su1_25  pass = $&p_su1_25"
let p_su1_26 = (abs(qs_su1_26 - 1.8) lt 0.9) * (tq_su1_26 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_26
let t_su1 = ok_su1*-50e-12 + (1-ok_su1)*t_su1
echo "  ts =  -50 ps : Q(sample) = $&qs_su1_26  tcq = $&tq_su1_26  pass = $&p_su1_26"
let p_su1_27 = (abs(qs_su1_27 - 1.8) lt 0.9) * (tq_su1_27 lt 1.1*tqref_su1)
let ok_su1 = ok_su1 * p_su1_27
let t_su1 = ok_su1*-60e-12 + (1-ok_su1)*t_su1
echo "  ts =  -60 ps : Q(sample) = $&qs_su1_27  tcq = $&tq_su1_27  pass = $&p_su1_27"
echo "  == limit for su1: $&t_su1  (smallest setup time with all larger values passing, 600 ps means the 200 ps point already failed)"
echo "---- SETUP, capturing 0 (D falling before CLK)"
let tqref_su0 = tq_su0_00
echo "  reference (time = 600 ps): tcq = $&tqref_su0"
let ok_su0 = 1
let t_su0 = 600e-12
let p_su0_01 = (abs(qs_su0_01 - 0) lt 0.9) * (tq_su0_01 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_01
let t_su0 = ok_su0*200e-12 + (1-ok_su0)*t_su0
echo "  ts =  200 ps : Q(sample) = $&qs_su0_01  tcq = $&tq_su0_01  pass = $&p_su0_01"
let p_su0_02 = (abs(qs_su0_02 - 0) lt 0.9) * (tq_su0_02 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_02
let t_su0 = ok_su0*190e-12 + (1-ok_su0)*t_su0
echo "  ts =  190 ps : Q(sample) = $&qs_su0_02  tcq = $&tq_su0_02  pass = $&p_su0_02"
let p_su0_03 = (abs(qs_su0_03 - 0) lt 0.9) * (tq_su0_03 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_03
let t_su0 = ok_su0*180e-12 + (1-ok_su0)*t_su0
echo "  ts =  180 ps : Q(sample) = $&qs_su0_03  tcq = $&tq_su0_03  pass = $&p_su0_03"
let p_su0_04 = (abs(qs_su0_04 - 0) lt 0.9) * (tq_su0_04 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_04
let t_su0 = ok_su0*170e-12 + (1-ok_su0)*t_su0
echo "  ts =  170 ps : Q(sample) = $&qs_su0_04  tcq = $&tq_su0_04  pass = $&p_su0_04"
let p_su0_05 = (abs(qs_su0_05 - 0) lt 0.9) * (tq_su0_05 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_05
let t_su0 = ok_su0*160e-12 + (1-ok_su0)*t_su0
echo "  ts =  160 ps : Q(sample) = $&qs_su0_05  tcq = $&tq_su0_05  pass = $&p_su0_05"
let p_su0_06 = (abs(qs_su0_06 - 0) lt 0.9) * (tq_su0_06 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_06
let t_su0 = ok_su0*150e-12 + (1-ok_su0)*t_su0
echo "  ts =  150 ps : Q(sample) = $&qs_su0_06  tcq = $&tq_su0_06  pass = $&p_su0_06"
let p_su0_07 = (abs(qs_su0_07 - 0) lt 0.9) * (tq_su0_07 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_07
let t_su0 = ok_su0*140e-12 + (1-ok_su0)*t_su0
echo "  ts =  140 ps : Q(sample) = $&qs_su0_07  tcq = $&tq_su0_07  pass = $&p_su0_07"
let p_su0_08 = (abs(qs_su0_08 - 0) lt 0.9) * (tq_su0_08 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_08
let t_su0 = ok_su0*130e-12 + (1-ok_su0)*t_su0
echo "  ts =  130 ps : Q(sample) = $&qs_su0_08  tcq = $&tq_su0_08  pass = $&p_su0_08"
let p_su0_09 = (abs(qs_su0_09 - 0) lt 0.9) * (tq_su0_09 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_09
let t_su0 = ok_su0*120e-12 + (1-ok_su0)*t_su0
echo "  ts =  120 ps : Q(sample) = $&qs_su0_09  tcq = $&tq_su0_09  pass = $&p_su0_09"
let p_su0_10 = (abs(qs_su0_10 - 0) lt 0.9) * (tq_su0_10 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_10
let t_su0 = ok_su0*110e-12 + (1-ok_su0)*t_su0
echo "  ts =  110 ps : Q(sample) = $&qs_su0_10  tcq = $&tq_su0_10  pass = $&p_su0_10"
let p_su0_11 = (abs(qs_su0_11 - 0) lt 0.9) * (tq_su0_11 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_11
let t_su0 = ok_su0*100e-12 + (1-ok_su0)*t_su0
echo "  ts =  100 ps : Q(sample) = $&qs_su0_11  tcq = $&tq_su0_11  pass = $&p_su0_11"
let p_su0_12 = (abs(qs_su0_12 - 0) lt 0.9) * (tq_su0_12 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_12
let t_su0 = ok_su0*90e-12 + (1-ok_su0)*t_su0
echo "  ts =   90 ps : Q(sample) = $&qs_su0_12  tcq = $&tq_su0_12  pass = $&p_su0_12"
let p_su0_13 = (abs(qs_su0_13 - 0) lt 0.9) * (tq_su0_13 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_13
let t_su0 = ok_su0*80e-12 + (1-ok_su0)*t_su0
echo "  ts =   80 ps : Q(sample) = $&qs_su0_13  tcq = $&tq_su0_13  pass = $&p_su0_13"
let p_su0_14 = (abs(qs_su0_14 - 0) lt 0.9) * (tq_su0_14 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_14
let t_su0 = ok_su0*70e-12 + (1-ok_su0)*t_su0
echo "  ts =   70 ps : Q(sample) = $&qs_su0_14  tcq = $&tq_su0_14  pass = $&p_su0_14"
let p_su0_15 = (abs(qs_su0_15 - 0) lt 0.9) * (tq_su0_15 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_15
let t_su0 = ok_su0*60e-12 + (1-ok_su0)*t_su0
echo "  ts =   60 ps : Q(sample) = $&qs_su0_15  tcq = $&tq_su0_15  pass = $&p_su0_15"
let p_su0_16 = (abs(qs_su0_16 - 0) lt 0.9) * (tq_su0_16 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_16
let t_su0 = ok_su0*50e-12 + (1-ok_su0)*t_su0
echo "  ts =   50 ps : Q(sample) = $&qs_su0_16  tcq = $&tq_su0_16  pass = $&p_su0_16"
let p_su0_17 = (abs(qs_su0_17 - 0) lt 0.9) * (tq_su0_17 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_17
let t_su0 = ok_su0*40e-12 + (1-ok_su0)*t_su0
echo "  ts =   40 ps : Q(sample) = $&qs_su0_17  tcq = $&tq_su0_17  pass = $&p_su0_17"
let p_su0_18 = (abs(qs_su0_18 - 0) lt 0.9) * (tq_su0_18 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_18
let t_su0 = ok_su0*30e-12 + (1-ok_su0)*t_su0
echo "  ts =   30 ps : Q(sample) = $&qs_su0_18  tcq = $&tq_su0_18  pass = $&p_su0_18"
let p_su0_19 = (abs(qs_su0_19 - 0) lt 0.9) * (tq_su0_19 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_19
let t_su0 = ok_su0*20e-12 + (1-ok_su0)*t_su0
echo "  ts =   20 ps : Q(sample) = $&qs_su0_19  tcq = $&tq_su0_19  pass = $&p_su0_19"
let p_su0_20 = (abs(qs_su0_20 - 0) lt 0.9) * (tq_su0_20 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_20
let t_su0 = ok_su0*10e-12 + (1-ok_su0)*t_su0
echo "  ts =   10 ps : Q(sample) = $&qs_su0_20  tcq = $&tq_su0_20  pass = $&p_su0_20"
let p_su0_21 = (abs(qs_su0_21 - 0) lt 0.9) * (tq_su0_21 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_21
let t_su0 = ok_su0*0e-12 + (1-ok_su0)*t_su0
echo "  ts =    0 ps : Q(sample) = $&qs_su0_21  tcq = $&tq_su0_21  pass = $&p_su0_21"
let p_su0_22 = (abs(qs_su0_22 - 0) lt 0.9) * (tq_su0_22 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_22
let t_su0 = ok_su0*-10e-12 + (1-ok_su0)*t_su0
echo "  ts =  -10 ps : Q(sample) = $&qs_su0_22  tcq = $&tq_su0_22  pass = $&p_su0_22"
let p_su0_23 = (abs(qs_su0_23 - 0) lt 0.9) * (tq_su0_23 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_23
let t_su0 = ok_su0*-20e-12 + (1-ok_su0)*t_su0
echo "  ts =  -20 ps : Q(sample) = $&qs_su0_23  tcq = $&tq_su0_23  pass = $&p_su0_23"
let p_su0_24 = (abs(qs_su0_24 - 0) lt 0.9) * (tq_su0_24 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_24
let t_su0 = ok_su0*-30e-12 + (1-ok_su0)*t_su0
echo "  ts =  -30 ps : Q(sample) = $&qs_su0_24  tcq = $&tq_su0_24  pass = $&p_su0_24"
let p_su0_25 = (abs(qs_su0_25 - 0) lt 0.9) * (tq_su0_25 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_25
let t_su0 = ok_su0*-40e-12 + (1-ok_su0)*t_su0
echo "  ts =  -40 ps : Q(sample) = $&qs_su0_25  tcq = $&tq_su0_25  pass = $&p_su0_25"
let p_su0_26 = (abs(qs_su0_26 - 0) lt 0.9) * (tq_su0_26 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_26
let t_su0 = ok_su0*-50e-12 + (1-ok_su0)*t_su0
echo "  ts =  -50 ps : Q(sample) = $&qs_su0_26  tcq = $&tq_su0_26  pass = $&p_su0_26"
let p_su0_27 = (abs(qs_su0_27 - 0) lt 0.9) * (tq_su0_27 lt 1.1*tqref_su0)
let ok_su0 = ok_su0 * p_su0_27
let t_su0 = ok_su0*-60e-12 + (1-ok_su0)*t_su0
echo "  ts =  -60 ps : Q(sample) = $&qs_su0_27  tcq = $&tq_su0_27  pass = $&p_su0_27"
echo "  == limit for su0: $&t_su0  (smallest setup time with all larger values passing, 600 ps means the 200 ps point already failed)"
echo "---- HOLD, capturing 1 (D falls back after CLK)"
let tqref_ho1 = tq_ho1_00
echo "  reference (time = 600 ps): tcq = $&tqref_ho1"
let ok_ho1 = 1
let t_ho1 = 600e-12
let p_ho1_01 = (abs(qs_ho1_01 - 1.8) lt 0.9) * (tq_ho1_01 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_01
let t_ho1 = ok_ho1*200e-12 + (1-ok_ho1)*t_ho1
echo "  th =  200 ps : Q(sample) = $&qs_ho1_01  tcq = $&tq_ho1_01  pass = $&p_ho1_01"
let p_ho1_02 = (abs(qs_ho1_02 - 1.8) lt 0.9) * (tq_ho1_02 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_02
let t_ho1 = ok_ho1*190e-12 + (1-ok_ho1)*t_ho1
echo "  th =  190 ps : Q(sample) = $&qs_ho1_02  tcq = $&tq_ho1_02  pass = $&p_ho1_02"
let p_ho1_03 = (abs(qs_ho1_03 - 1.8) lt 0.9) * (tq_ho1_03 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_03
let t_ho1 = ok_ho1*180e-12 + (1-ok_ho1)*t_ho1
echo "  th =  180 ps : Q(sample) = $&qs_ho1_03  tcq = $&tq_ho1_03  pass = $&p_ho1_03"
let p_ho1_04 = (abs(qs_ho1_04 - 1.8) lt 0.9) * (tq_ho1_04 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_04
let t_ho1 = ok_ho1*170e-12 + (1-ok_ho1)*t_ho1
echo "  th =  170 ps : Q(sample) = $&qs_ho1_04  tcq = $&tq_ho1_04  pass = $&p_ho1_04"
let p_ho1_05 = (abs(qs_ho1_05 - 1.8) lt 0.9) * (tq_ho1_05 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_05
let t_ho1 = ok_ho1*160e-12 + (1-ok_ho1)*t_ho1
echo "  th =  160 ps : Q(sample) = $&qs_ho1_05  tcq = $&tq_ho1_05  pass = $&p_ho1_05"
let p_ho1_06 = (abs(qs_ho1_06 - 1.8) lt 0.9) * (tq_ho1_06 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_06
let t_ho1 = ok_ho1*150e-12 + (1-ok_ho1)*t_ho1
echo "  th =  150 ps : Q(sample) = $&qs_ho1_06  tcq = $&tq_ho1_06  pass = $&p_ho1_06"
let p_ho1_07 = (abs(qs_ho1_07 - 1.8) lt 0.9) * (tq_ho1_07 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_07
let t_ho1 = ok_ho1*140e-12 + (1-ok_ho1)*t_ho1
echo "  th =  140 ps : Q(sample) = $&qs_ho1_07  tcq = $&tq_ho1_07  pass = $&p_ho1_07"
let p_ho1_08 = (abs(qs_ho1_08 - 1.8) lt 0.9) * (tq_ho1_08 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_08
let t_ho1 = ok_ho1*130e-12 + (1-ok_ho1)*t_ho1
echo "  th =  130 ps : Q(sample) = $&qs_ho1_08  tcq = $&tq_ho1_08  pass = $&p_ho1_08"
let p_ho1_09 = (abs(qs_ho1_09 - 1.8) lt 0.9) * (tq_ho1_09 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_09
let t_ho1 = ok_ho1*120e-12 + (1-ok_ho1)*t_ho1
echo "  th =  120 ps : Q(sample) = $&qs_ho1_09  tcq = $&tq_ho1_09  pass = $&p_ho1_09"
let p_ho1_10 = (abs(qs_ho1_10 - 1.8) lt 0.9) * (tq_ho1_10 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_10
let t_ho1 = ok_ho1*110e-12 + (1-ok_ho1)*t_ho1
echo "  th =  110 ps : Q(sample) = $&qs_ho1_10  tcq = $&tq_ho1_10  pass = $&p_ho1_10"
let p_ho1_11 = (abs(qs_ho1_11 - 1.8) lt 0.9) * (tq_ho1_11 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_11
let t_ho1 = ok_ho1*100e-12 + (1-ok_ho1)*t_ho1
echo "  th =  100 ps : Q(sample) = $&qs_ho1_11  tcq = $&tq_ho1_11  pass = $&p_ho1_11"
let p_ho1_12 = (abs(qs_ho1_12 - 1.8) lt 0.9) * (tq_ho1_12 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_12
let t_ho1 = ok_ho1*90e-12 + (1-ok_ho1)*t_ho1
echo "  th =   90 ps : Q(sample) = $&qs_ho1_12  tcq = $&tq_ho1_12  pass = $&p_ho1_12"
let p_ho1_13 = (abs(qs_ho1_13 - 1.8) lt 0.9) * (tq_ho1_13 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_13
let t_ho1 = ok_ho1*80e-12 + (1-ok_ho1)*t_ho1
echo "  th =   80 ps : Q(sample) = $&qs_ho1_13  tcq = $&tq_ho1_13  pass = $&p_ho1_13"
let p_ho1_14 = (abs(qs_ho1_14 - 1.8) lt 0.9) * (tq_ho1_14 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_14
let t_ho1 = ok_ho1*70e-12 + (1-ok_ho1)*t_ho1
echo "  th =   70 ps : Q(sample) = $&qs_ho1_14  tcq = $&tq_ho1_14  pass = $&p_ho1_14"
let p_ho1_15 = (abs(qs_ho1_15 - 1.8) lt 0.9) * (tq_ho1_15 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_15
let t_ho1 = ok_ho1*60e-12 + (1-ok_ho1)*t_ho1
echo "  th =   60 ps : Q(sample) = $&qs_ho1_15  tcq = $&tq_ho1_15  pass = $&p_ho1_15"
let p_ho1_16 = (abs(qs_ho1_16 - 1.8) lt 0.9) * (tq_ho1_16 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_16
let t_ho1 = ok_ho1*50e-12 + (1-ok_ho1)*t_ho1
echo "  th =   50 ps : Q(sample) = $&qs_ho1_16  tcq = $&tq_ho1_16  pass = $&p_ho1_16"
let p_ho1_17 = (abs(qs_ho1_17 - 1.8) lt 0.9) * (tq_ho1_17 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_17
let t_ho1 = ok_ho1*40e-12 + (1-ok_ho1)*t_ho1
echo "  th =   40 ps : Q(sample) = $&qs_ho1_17  tcq = $&tq_ho1_17  pass = $&p_ho1_17"
let p_ho1_18 = (abs(qs_ho1_18 - 1.8) lt 0.9) * (tq_ho1_18 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_18
let t_ho1 = ok_ho1*30e-12 + (1-ok_ho1)*t_ho1
echo "  th =   30 ps : Q(sample) = $&qs_ho1_18  tcq = $&tq_ho1_18  pass = $&p_ho1_18"
let p_ho1_19 = (abs(qs_ho1_19 - 1.8) lt 0.9) * (tq_ho1_19 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_19
let t_ho1 = ok_ho1*20e-12 + (1-ok_ho1)*t_ho1
echo "  th =   20 ps : Q(sample) = $&qs_ho1_19  tcq = $&tq_ho1_19  pass = $&p_ho1_19"
let p_ho1_20 = (abs(qs_ho1_20 - 1.8) lt 0.9) * (tq_ho1_20 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_20
let t_ho1 = ok_ho1*10e-12 + (1-ok_ho1)*t_ho1
echo "  th =   10 ps : Q(sample) = $&qs_ho1_20  tcq = $&tq_ho1_20  pass = $&p_ho1_20"
let p_ho1_21 = (abs(qs_ho1_21 - 1.8) lt 0.9) * (tq_ho1_21 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_21
let t_ho1 = ok_ho1*0e-12 + (1-ok_ho1)*t_ho1
echo "  th =    0 ps : Q(sample) = $&qs_ho1_21  tcq = $&tq_ho1_21  pass = $&p_ho1_21"
let p_ho1_22 = (abs(qs_ho1_22 - 1.8) lt 0.9) * (tq_ho1_22 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_22
let t_ho1 = ok_ho1*-10e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -10 ps : Q(sample) = $&qs_ho1_22  tcq = $&tq_ho1_22  pass = $&p_ho1_22"
let p_ho1_23 = (abs(qs_ho1_23 - 1.8) lt 0.9) * (tq_ho1_23 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_23
let t_ho1 = ok_ho1*-20e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -20 ps : Q(sample) = $&qs_ho1_23  tcq = $&tq_ho1_23  pass = $&p_ho1_23"
let p_ho1_24 = (abs(qs_ho1_24 - 1.8) lt 0.9) * (tq_ho1_24 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_24
let t_ho1 = ok_ho1*-30e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -30 ps : Q(sample) = $&qs_ho1_24  tcq = $&tq_ho1_24  pass = $&p_ho1_24"
let p_ho1_25 = (abs(qs_ho1_25 - 1.8) lt 0.9) * (tq_ho1_25 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_25
let t_ho1 = ok_ho1*-40e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -40 ps : Q(sample) = $&qs_ho1_25  tcq = $&tq_ho1_25  pass = $&p_ho1_25"
let p_ho1_26 = (abs(qs_ho1_26 - 1.8) lt 0.9) * (tq_ho1_26 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_26
let t_ho1 = ok_ho1*-50e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -50 ps : Q(sample) = $&qs_ho1_26  tcq = $&tq_ho1_26  pass = $&p_ho1_26"
let p_ho1_27 = (abs(qs_ho1_27 - 1.8) lt 0.9) * (tq_ho1_27 lt 1.1*tqref_ho1)
let ok_ho1 = ok_ho1 * p_ho1_27
let t_ho1 = ok_ho1*-60e-12 + (1-ok_ho1)*t_ho1
echo "  th =  -60 ps : Q(sample) = $&qs_ho1_27  tcq = $&tq_ho1_27  pass = $&p_ho1_27"
echo "  == limit for ho1: $&t_ho1  (smallest hold time with all larger values passing, 600 ps means the 200 ps point already failed)"
echo "---- HOLD, capturing 0 (D rises back after CLK)"
let tqref_ho0 = tq_ho0_00
echo "  reference (time = 600 ps): tcq = $&tqref_ho0"
let ok_ho0 = 1
let t_ho0 = 600e-12
let p_ho0_01 = (abs(qs_ho0_01 - 0) lt 0.9) * (tq_ho0_01 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_01
let t_ho0 = ok_ho0*200e-12 + (1-ok_ho0)*t_ho0
echo "  th =  200 ps : Q(sample) = $&qs_ho0_01  tcq = $&tq_ho0_01  pass = $&p_ho0_01"
let p_ho0_02 = (abs(qs_ho0_02 - 0) lt 0.9) * (tq_ho0_02 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_02
let t_ho0 = ok_ho0*190e-12 + (1-ok_ho0)*t_ho0
echo "  th =  190 ps : Q(sample) = $&qs_ho0_02  tcq = $&tq_ho0_02  pass = $&p_ho0_02"
let p_ho0_03 = (abs(qs_ho0_03 - 0) lt 0.9) * (tq_ho0_03 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_03
let t_ho0 = ok_ho0*180e-12 + (1-ok_ho0)*t_ho0
echo "  th =  180 ps : Q(sample) = $&qs_ho0_03  tcq = $&tq_ho0_03  pass = $&p_ho0_03"
let p_ho0_04 = (abs(qs_ho0_04 - 0) lt 0.9) * (tq_ho0_04 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_04
let t_ho0 = ok_ho0*170e-12 + (1-ok_ho0)*t_ho0
echo "  th =  170 ps : Q(sample) = $&qs_ho0_04  tcq = $&tq_ho0_04  pass = $&p_ho0_04"
let p_ho0_05 = (abs(qs_ho0_05 - 0) lt 0.9) * (tq_ho0_05 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_05
let t_ho0 = ok_ho0*160e-12 + (1-ok_ho0)*t_ho0
echo "  th =  160 ps : Q(sample) = $&qs_ho0_05  tcq = $&tq_ho0_05  pass = $&p_ho0_05"
let p_ho0_06 = (abs(qs_ho0_06 - 0) lt 0.9) * (tq_ho0_06 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_06
let t_ho0 = ok_ho0*150e-12 + (1-ok_ho0)*t_ho0
echo "  th =  150 ps : Q(sample) = $&qs_ho0_06  tcq = $&tq_ho0_06  pass = $&p_ho0_06"
let p_ho0_07 = (abs(qs_ho0_07 - 0) lt 0.9) * (tq_ho0_07 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_07
let t_ho0 = ok_ho0*140e-12 + (1-ok_ho0)*t_ho0
echo "  th =  140 ps : Q(sample) = $&qs_ho0_07  tcq = $&tq_ho0_07  pass = $&p_ho0_07"
let p_ho0_08 = (abs(qs_ho0_08 - 0) lt 0.9) * (tq_ho0_08 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_08
let t_ho0 = ok_ho0*130e-12 + (1-ok_ho0)*t_ho0
echo "  th =  130 ps : Q(sample) = $&qs_ho0_08  tcq = $&tq_ho0_08  pass = $&p_ho0_08"
let p_ho0_09 = (abs(qs_ho0_09 - 0) lt 0.9) * (tq_ho0_09 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_09
let t_ho0 = ok_ho0*120e-12 + (1-ok_ho0)*t_ho0
echo "  th =  120 ps : Q(sample) = $&qs_ho0_09  tcq = $&tq_ho0_09  pass = $&p_ho0_09"
let p_ho0_10 = (abs(qs_ho0_10 - 0) lt 0.9) * (tq_ho0_10 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_10
let t_ho0 = ok_ho0*110e-12 + (1-ok_ho0)*t_ho0
echo "  th =  110 ps : Q(sample) = $&qs_ho0_10  tcq = $&tq_ho0_10  pass = $&p_ho0_10"
let p_ho0_11 = (abs(qs_ho0_11 - 0) lt 0.9) * (tq_ho0_11 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_11
let t_ho0 = ok_ho0*100e-12 + (1-ok_ho0)*t_ho0
echo "  th =  100 ps : Q(sample) = $&qs_ho0_11  tcq = $&tq_ho0_11  pass = $&p_ho0_11"
let p_ho0_12 = (abs(qs_ho0_12 - 0) lt 0.9) * (tq_ho0_12 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_12
let t_ho0 = ok_ho0*90e-12 + (1-ok_ho0)*t_ho0
echo "  th =   90 ps : Q(sample) = $&qs_ho0_12  tcq = $&tq_ho0_12  pass = $&p_ho0_12"
let p_ho0_13 = (abs(qs_ho0_13 - 0) lt 0.9) * (tq_ho0_13 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_13
let t_ho0 = ok_ho0*80e-12 + (1-ok_ho0)*t_ho0
echo "  th =   80 ps : Q(sample) = $&qs_ho0_13  tcq = $&tq_ho0_13  pass = $&p_ho0_13"
let p_ho0_14 = (abs(qs_ho0_14 - 0) lt 0.9) * (tq_ho0_14 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_14
let t_ho0 = ok_ho0*70e-12 + (1-ok_ho0)*t_ho0
echo "  th =   70 ps : Q(sample) = $&qs_ho0_14  tcq = $&tq_ho0_14  pass = $&p_ho0_14"
let p_ho0_15 = (abs(qs_ho0_15 - 0) lt 0.9) * (tq_ho0_15 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_15
let t_ho0 = ok_ho0*60e-12 + (1-ok_ho0)*t_ho0
echo "  th =   60 ps : Q(sample) = $&qs_ho0_15  tcq = $&tq_ho0_15  pass = $&p_ho0_15"
let p_ho0_16 = (abs(qs_ho0_16 - 0) lt 0.9) * (tq_ho0_16 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_16
let t_ho0 = ok_ho0*50e-12 + (1-ok_ho0)*t_ho0
echo "  th =   50 ps : Q(sample) = $&qs_ho0_16  tcq = $&tq_ho0_16  pass = $&p_ho0_16"
let p_ho0_17 = (abs(qs_ho0_17 - 0) lt 0.9) * (tq_ho0_17 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_17
let t_ho0 = ok_ho0*40e-12 + (1-ok_ho0)*t_ho0
echo "  th =   40 ps : Q(sample) = $&qs_ho0_17  tcq = $&tq_ho0_17  pass = $&p_ho0_17"
let p_ho0_18 = (abs(qs_ho0_18 - 0) lt 0.9) * (tq_ho0_18 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_18
let t_ho0 = ok_ho0*30e-12 + (1-ok_ho0)*t_ho0
echo "  th =   30 ps : Q(sample) = $&qs_ho0_18  tcq = $&tq_ho0_18  pass = $&p_ho0_18"
let p_ho0_19 = (abs(qs_ho0_19 - 0) lt 0.9) * (tq_ho0_19 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_19
let t_ho0 = ok_ho0*20e-12 + (1-ok_ho0)*t_ho0
echo "  th =   20 ps : Q(sample) = $&qs_ho0_19  tcq = $&tq_ho0_19  pass = $&p_ho0_19"
let p_ho0_20 = (abs(qs_ho0_20 - 0) lt 0.9) * (tq_ho0_20 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_20
let t_ho0 = ok_ho0*10e-12 + (1-ok_ho0)*t_ho0
echo "  th =   10 ps : Q(sample) = $&qs_ho0_20  tcq = $&tq_ho0_20  pass = $&p_ho0_20"
let p_ho0_21 = (abs(qs_ho0_21 - 0) lt 0.9) * (tq_ho0_21 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_21
let t_ho0 = ok_ho0*0e-12 + (1-ok_ho0)*t_ho0
echo "  th =    0 ps : Q(sample) = $&qs_ho0_21  tcq = $&tq_ho0_21  pass = $&p_ho0_21"
let p_ho0_22 = (abs(qs_ho0_22 - 0) lt 0.9) * (tq_ho0_22 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_22
let t_ho0 = ok_ho0*-10e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -10 ps : Q(sample) = $&qs_ho0_22  tcq = $&tq_ho0_22  pass = $&p_ho0_22"
let p_ho0_23 = (abs(qs_ho0_23 - 0) lt 0.9) * (tq_ho0_23 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_23
let t_ho0 = ok_ho0*-20e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -20 ps : Q(sample) = $&qs_ho0_23  tcq = $&tq_ho0_23  pass = $&p_ho0_23"
let p_ho0_24 = (abs(qs_ho0_24 - 0) lt 0.9) * (tq_ho0_24 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_24
let t_ho0 = ok_ho0*-30e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -30 ps : Q(sample) = $&qs_ho0_24  tcq = $&tq_ho0_24  pass = $&p_ho0_24"
let p_ho0_25 = (abs(qs_ho0_25 - 0) lt 0.9) * (tq_ho0_25 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_25
let t_ho0 = ok_ho0*-40e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -40 ps : Q(sample) = $&qs_ho0_25  tcq = $&tq_ho0_25  pass = $&p_ho0_25"
let p_ho0_26 = (abs(qs_ho0_26 - 0) lt 0.9) * (tq_ho0_26 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_26
let t_ho0 = ok_ho0*-50e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -50 ps : Q(sample) = $&qs_ho0_26  tcq = $&tq_ho0_26  pass = $&p_ho0_26"
let p_ho0_27 = (abs(qs_ho0_27 - 0) lt 0.9) * (tq_ho0_27 lt 1.1*tqref_ho0)
let ok_ho0 = ok_ho0 * p_ho0_27
let t_ho0 = ok_ho0*-60e-12 + (1-ok_ho0)*t_ho0
echo "  th =  -60 ps : Q(sample) = $&qs_ho0_27  tcq = $&tq_ho0_27  pass = $&p_ho0_27"
echo "  == limit for ho0: $&t_ho0  (smallest hold time with all larger values passing, 600 ps means the 200 ps point already failed)"
let tsetup = t_su1
let tsetup = (tsetup + t_su0 + abs(tsetup - t_su0))/2
let thold = t_ho1
let thold = (thold + t_ho0 + abs(thold - t_ho0))/2
echo "================================================="
echo "  tsetup (worst of D rising / falling) = $&tsetup"
echo "  thold  (worst of D rising / falling) = $&thold"
echo "  (resolution 10 ps, negative = D may change after the clock edge)"
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-setup-Drise-sweep-PreLayout
plot v(clk) v(q_su1_00) v(q_su1_03) v(q_su1_06) v(q_su1_09) v(q_su1_12) v(q_su1_15) v(q_su1_18) v(q_su1_21) v(q_su1_24) v(q_su1_27) xlimit 2600p 5600p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_setup_Drise_sweep_PreLayout.eps v(clk) v(q_su1_00) v(q_su1_03) v(q_su1_06) v(q_su1_09) v(q_su1_12) v(q_su1_15) v(q_su1_18) v(q_su1_21) v(q_su1_24) v(q_su1_27) xlimit 2600p 5600p
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-setup-Dfall-sweep-PreLayout
plot v(clk) v(q_su0_00) v(q_su0_03) v(q_su0_06) v(q_su0_09) v(q_su0_12) v(q_su0_15) v(q_su0_18) v(q_su0_21) v(q_su0_24) v(q_su0_27) xlimit 2600p 5600p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_setup_Dfall_sweep_PreLayout.eps v(clk) v(q_su0_00) v(q_su0_03) v(q_su0_06) v(q_su0_09) v(q_su0_12) v(q_su0_15) v(q_su0_18) v(q_su0_21) v(q_su0_24) v(q_su0_27) xlimit 2600p 5600p
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-hold-Dfall-sweep-PreLayout
plot v(clk) v(q_ho1_00) v(q_ho1_03) v(q_ho1_06) v(q_ho1_09) v(q_ho1_12) v(q_ho1_15) v(q_ho1_18) v(q_ho1_21) v(q_ho1_24) v(q_ho1_27) xlimit 2600p 5600p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_hold_Dfall_sweep_PreLayout.eps v(clk) v(q_ho1_00) v(q_ho1_03) v(q_ho1_06) v(q_ho1_09) v(q_ho1_12) v(q_ho1_15) v(q_ho1_18) v(q_ho1_21) v(q_ho1_24) v(q_ho1_27) xlimit 2600p 5600p
set curplottitle=Sraddha-2025102045-PartI-Q4-DFF-hold-Drise-sweep-PreLayout
plot v(clk) v(q_ho0_00) v(q_ho0_03) v(q_ho0_06) v(q_ho0_09) v(q_ho0_12) v(q_ho0_15) v(q_ho0_18) v(q_ho0_21) v(q_ho0_24) v(q_ho0_27) xlimit 2600p 5600p
hardcopy Sraddha_2025102045_PartI_Q4_DFF_hold_Drise_sweep_PreLayout.eps v(clk) v(q_ho0_00) v(q_ho0_03) v(q_ho0_06) v(q_ho0_09) v(q_ho0_12) v(q_ho0_15) v(q_ho0_18) v(q_ho0_21) v(q_ho0_24) v(q_ho0_27) xlimit 2600p 5600p
.endc
.end
