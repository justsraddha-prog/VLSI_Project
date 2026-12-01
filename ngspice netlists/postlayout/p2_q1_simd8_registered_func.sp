* p2_q1_simd8_registered_func.sp
* Sraddha 2025102045 - Part II Q1: registered simd8_clk at a relaxed clock, mode 0 then mode 1
* POSTLAYOUT netlist

.include models.sp
.include simd8_clk.spice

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
+ 0p 1.8  25975p 1.8  26025p 0  37975p 0  38025p 1.8  41975p 1.8
+ 42025p 0  49975p 0  50025p 1.8  53975p 1.8  54025p 0  65975p 0
+ 66025p 1.8  105975p 1.8  106025p 0  117975p 0  118025p 1.8  121975p 1.8
+ 122025p 0  129975p 0  130025p 1.8  133975p 1.8  134025p 0  145975p 0
+ 146025p 1.8
+ )
Va1 a1 0 PWL(
+ 0p 1.8  21975p 1.8  22025p 0  37975p 0  38025p 1.8  41975p 1.8
+ 42025p 0  53975p 0  54025p 1.8  61975p 1.8  62025p 0  65975p 0
+ 66025p 1.8  73975p 1.8  74025p 0  81975p 0  82025p 1.8  101975p 1.8
+ 102025p 0  117975p 0  118025p 1.8  121975p 1.8  122025p 0  133975p 0
+ 134025p 1.8  141975p 1.8  142025p 0  145975p 0  146025p 1.8  153975p 1.8
+ 154025p 0  161975p 0  162025p 1.8
+ )
Va2 a2 0 PWL(
+ 0p 1.8  25975p 1.8  26025p 0  37975p 0  38025p 1.8  41975p 1.8
+ 42025p 0  57975p 0  58025p 1.8  61975p 1.8  62025p 0  65975p 0
+ 66025p 1.8  69975p 1.8  70025p 0  73975p 0  74025p 1.8  105975p 1.8
+ 106025p 0  117975p 0  118025p 1.8  121975p 1.8  122025p 0  137975p 0
+ 138025p 1.8  141975p 1.8  142025p 0  145975p 0  146025p 1.8  149975p 1.8
+ 150025p 0  153975p 0  154025p 1.8
+ )
Va3 a3 0 PWL(
+ 0p 1.8  21975p 1.8  22025p 0  25975p 0  26025p 1.8  29975p 1.8
+ 30025p 0  37975p 0  38025p 1.8  41975p 1.8  42025p 0  45975p 0
+ 46025p 1.8  53975p 1.8  54025p 0  57975p 0  58025p 1.8  61975p 1.8
+ 62025p 0  65975p 0  66025p 1.8  69975p 1.8  70025p 0  77975p 0
+ 78025p 1.8  101975p 1.8  102025p 0  105975p 0  106025p 1.8  109975p 1.8
+ 110025p 0  117975p 0  118025p 1.8  121975p 1.8  122025p 0  125975p 0
+ 126025p 1.8  133975p 1.8  134025p 0  137975p 0  138025p 1.8  141975p 1.8
+ 142025p 0  145975p 0  146025p 1.8  149975p 1.8  150025p 0  157975p 0
+ 158025p 1.8
+ )
Va4 a4 0 PWL(
+ 0p 0  13975p 0  14025p 1.8  21975p 1.8  22025p 0  37975p 0
+ 38025p 1.8  45975p 1.8  46025p 0  53975p 0  54025p 1.8  61975p 1.8
+ 62025p 0  73975p 0  74025p 1.8  77975p 1.8  78025p 0  81975p 0
+ 82025p 1.8  85975p 1.8  86025p 0  93975p 0  94025p 1.8  101975p 1.8
+ 102025p 0  117975p 0  118025p 1.8  125975p 1.8  126025p 0  133975p 0
+ 134025p 1.8  141975p 1.8  142025p 0  153975p 0  154025p 1.8  157975p 1.8
+ 158025p 0  161975p 0  162025p 1.8
+ )
Va5 a5 0 PWL(
+ 0p 0  9975p 0  10025p 1.8  25975p 1.8  26025p 0  37975p 0
+ 38025p 1.8  45975p 1.8  46025p 0  57975p 0  58025p 1.8  61975p 1.8
+ 62025p 0  81975p 0  82025p 1.8  85975p 1.8  86025p 0  89975p 0
+ 90025p 1.8  105975p 1.8  106025p 0  117975p 0  118025p 1.8  125975p 1.8
+ 126025p 0  137975p 0  138025p 1.8  141975p 1.8  142025p 0  161975p 0
+ 162025p 1.8
+ )
Va6 a6 0 PWL(
+ 0p 0  13975p 0  14025p 1.8  21975p 1.8  22025p 0  37975p 0
+ 38025p 1.8  45975p 1.8  46025p 0  57975p 0  58025p 1.8  61975p 1.8
+ 62025p 0  69975p 0  70025p 1.8  77975p 1.8  78025p 0  81975p 0
+ 82025p 1.8  85975p 1.8  86025p 0  93975p 0  94025p 1.8  101975p 1.8
+ 102025p 0  117975p 0  118025p 1.8  125975p 1.8  126025p 0  137975p 0
+ 138025p 1.8  141975p 1.8  142025p 0  149975p 0  150025p 1.8  157975p 1.8
+ 158025p 0  161975p 0  162025p 1.8
+ )
Va7 a7 0 PWL(
+ 0p 0  13975p 0  14025p 1.8  29975p 1.8  30025p 0  41975p 0
+ 42025p 1.8  45975p 1.8  46025p 0  57975p 0  58025p 1.8  65975p 1.8
+ 66025p 0  69975p 0  70025p 1.8  73975p 1.8  74025p 0  77975p 0
+ 78025p 1.8  81975p 1.8  82025p 0  93975p 0  94025p 1.8  109975p 1.8
+ 110025p 0  121975p 0  122025p 1.8  125975p 1.8  126025p 0  137975p 0
+ 138025p 1.8  145975p 1.8  146025p 0  149975p 0  150025p 1.8  153975p 1.8
+ 154025p 0  157975p 0  158025p 1.8  161975p 1.8  162025p 0
+ )
Vb0 b0 0 PWL(
+ 0p 1.8  13975p 1.8  14025p 0  37975p 0  38025p 1.8  41975p 1.8
+ 42025p 0  49975p 0  50025p 1.8  53975p 1.8  54025p 0  57975p 0
+ 58025p 1.8  61975p 1.8  62025p 0  65975p 0  66025p 1.8  69975p 1.8
+ 70025p 0  73975p 0  74025p 1.8  77975p 1.8  78025p 0  81975p 0
+ 82025p 1.8  93975p 1.8  94025p 0  117975p 0  118025p 1.8  121975p 1.8
+ 122025p 0  129975p 0  130025p 1.8  133975p 1.8  134025p 0  137975p 0
+ 138025p 1.8  141975p 1.8  142025p 0  145975p 0  146025p 1.8  149975p 1.8
+ 150025p 0  153975p 0  154025p 1.8  157975p 1.8  158025p 0  161975p 0
+ 162025p 1.8
+ )
Vb1 b1 0 PWL(
+ 0p 0  9975p 0  10025p 1.8  13975p 1.8  14025p 0  21975p 0
+ 22025p 1.8  25975p 1.8  26025p 0  49975p 0  50025p 1.8  53975p 1.8
+ 54025p 0  65975p 0  66025p 1.8  73975p 1.8  74025p 0  89975p 0
+ 90025p 1.8  93975p 1.8  94025p 0  101975p 0  102025p 1.8  105975p 1.8
+ 106025p 0  129975p 0  130025p 1.8  133975p 1.8  134025p 0  145975p 0
+ 146025p 1.8  153975p 1.8  154025p 0
+ )
Vb2 b2 0 PWL(
+ 0p 0  49975p 0  50025p 1.8  57975p 1.8  58025p 0  65975p 0
+ 66025p 1.8  69975p 1.8  70025p 0  73975p 0  74025p 1.8  81975p 1.8
+ 82025p 0  129975p 0  130025p 1.8  137975p 1.8  138025p 0  145975p 0
+ 146025p 1.8  149975p 1.8  150025p 0  153975p 0  154025p 1.8  161975p 1.8
+ 162025p 0
+ )
Vb3 b3 0 PWL(
+ 0p 0  21975p 0  22025p 1.8  29975p 1.8  30025p 0  45975p 0
+ 46025p 1.8  49975p 1.8  50025p 0  65975p 0  66025p 1.8  73975p 1.8
+ 74025p 0  81975p 0  82025p 1.8  85975p 1.8  86025p 0  101975p 0
+ 102025p 1.8  109975p 1.8  110025p 0  125975p 0  126025p 1.8  129975p 1.8
+ 130025p 0  145975p 0  146025p 1.8  153975p 1.8  154025p 0  161975p 0
+ 162025p 1.8
+ )
Vb4 b4 0 PWL(
+ 0p 0  9975p 0  10025p 1.8  13975p 1.8  14025p 0  21975p 0
+ 22025p 1.8  25975p 1.8  26025p 0  41975p 0  42025p 1.8  45975p 1.8
+ 46025p 0  53975p 0  54025p 1.8  57975p 1.8  58025p 0  89975p 0
+ 90025p 1.8  93975p 1.8  94025p 0  101975p 0  102025p 1.8  105975p 1.8
+ 106025p 0  121975p 0  122025p 1.8  125975p 1.8  126025p 0  133975p 0
+ 134025p 1.8  137975p 1.8  138025p 0
+ )
Vb5 b5 0 PWL(
+ 0p 0  53975p 0  54025p 1.8  57975p 1.8  58025p 0  69975p 0
+ 70025p 1.8  73975p 1.8  74025p 0  133975p 0  134025p 1.8  137975p 1.8
+ 138025p 0  149975p 0  150025p 1.8  153975p 1.8  154025p 0
+ )
Vb6 b6 0 PWL(
+ 0p 0  21975p 0  22025p 1.8  25975p 1.8  26025p 0  73975p 0
+ 74025p 1.8  81975p 1.8  82025p 0  101975p 0  102025p 1.8  105975p 1.8
+ 106025p 0  153975p 0  154025p 1.8  161975p 1.8  162025p 0
+ )
Vb7 b7 0 PWL(
+ 0p 0  25975p 0  26025p 1.8  29975p 1.8  30025p 0  61975p 0
+ 62025p 1.8  65975p 1.8  66025p 0  69975p 0  70025p 1.8  81975p 1.8
+ 82025p 0  105975p 0  106025p 1.8  109975p 1.8  110025p 0  141975p 0
+ 142025p 1.8  145975p 1.8  146025p 0  149975p 0  150025p 1.8  161975p 1.8
+ 162025p 0
+ )
Vc0 c0 0 PWL(
+ 0p 0  13975p 0  14025p 1.8  17975p 1.8  18025p 0  21975p 0
+ 22025p 1.8  25975p 1.8  26025p 0  33975p 0  34025p 1.8  37975p 1.8
+ 38025p 0  53975p 0  54025p 1.8  69975p 1.8  70025p 0  73975p 0
+ 74025p 1.8  77975p 1.8  78025p 0  81975p 0  82025p 1.8  85975p 1.8
+ 86025p 0  93975p 0  94025p 1.8  97975p 1.8  98025p 0  101975p 0
+ 102025p 1.8  105975p 1.8  106025p 0  113975p 0  114025p 1.8  117975p 1.8
+ 118025p 0  133975p 0  134025p 1.8  149975p 1.8  150025p 0  153975p 0
+ 154025p 1.8  157975p 1.8  158025p 0  161975p 0  162025p 1.8
+ )
Vclk clk 0 PULSE(0 1.8 7975p 50p 50p 1950p 4000p)
Vsimd_mode simd_mode 0 PWL(
+ 0p 0  85975p 0  86025p 1.8
+ )
Xdut a0 a1 a2 a3 b0 b1 b2 b3 c0 clk a4 a5 a6 a7 b4 b5 b6 b7 simd_mode s0 s1 s2 s3 c4 s4 s5 s6 s7 c8 vdd 0 simd8_clk
Xld_c4 c4 vddl tb_loadinv
Xld_c8 c8 vddl tb_loadinv
Vstrb_simd8_clk strb_simd8_clk 0 PWL(
+ 0p 0  14200p 0  14205p 1  15595p 1  15600p 0  18200p 0
+ 18205p 1  19595p 1  19600p 0  22200p 0  22205p 1  23595p 1
+ 23600p 0  26200p 0  26205p 1  27595p 1  27600p 0  30200p 0
+ 30205p 1  31595p 1  31600p 0  34200p 0  34205p 1  35595p 1
+ 35600p 0  38200p 0  38205p 1  39595p 1  39600p 0  42200p 0
+ 42205p 1  43595p 1  43600p 0  46200p 0  46205p 1  47595p 1
+ 47600p 0  50200p 0  50205p 1  51595p 1  51600p 0  54200p 0
+ 54205p 1  55595p 1  55600p 0  58200p 0  58205p 1  59595p 1
+ 59600p 0  62200p 0  62205p 1  63595p 1  63600p 0  66200p 0
+ 66205p 1  67595p 1  67600p 0  70200p 0  70205p 1  71595p 1
+ 71600p 0  74200p 0  74205p 1  75595p 1  75600p 0  78200p 0
+ 78205p 1  79595p 1  79600p 0  82200p 0  82205p 1  83595p 1
+ 83600p 0  86200p 0  86205p 1  87595p 1  87600p 0  94200p 0
+ 94205p 1  95595p 1  95600p 0  98200p 0  98205p 1  99595p 1
+ 99600p 0  102200p 0  102205p 1  103595p 1  103600p 0  106200p 0
+ 106205p 1  107595p 1  107600p 0  110200p 0  110205p 1  111595p 1
+ 111600p 0  114200p 0  114205p 1  115595p 1  115600p 0  118200p 0
+ 118205p 1  119595p 1  119600p 0  122200p 0  122205p 1  123595p 1
+ 123600p 0  126200p 0  126205p 1  127595p 1  127600p 0  130200p 0
+ 130205p 1  131595p 1  131600p 0  134200p 0  134205p 1  135595p 1
+ 135600p 0  138200p 0  138205p 1  139595p 1  139600p 0  142200p 0
+ 142205p 1  143595p 1  143600p 0  146200p 0  146205p 1  147595p 1
+ 147600p 0  150200p 0  150205p 1  151595p 1  151600p 0  154200p 0
+ 154205p 1  155595p 1  155600p 0  158200p 0  158205p 1  159595p 1
+ 159600p 0  162200p 0  162205p 1  163595p 1  163600p 0  166200p 0
+ 166205p 1  167595p 1  167600p 0  170200p 0  170205p 1  171595p 1
+ 171600p 0
+ )
Vexp_s0 exp_s0 0 PWL(
+ 0p 0  24030p 0  24031p 1.8  28030p 1.8  28031p 0  40030p 0
+ 40031p 1.8  44030p 1.8  44031p 0  60030p 0  60031p 1.8  64030p 1.8
+ 64031p 0  68030p 0  68031p 1.8  92030p 1.8  92031p 0  104030p 0
+ 104031p 1.8  108030p 1.8  108031p 0  120030p 0  120031p 1.8  124030p 1.8
+ 124031p 0  140030p 0  140031p 1.8  144030p 1.8  144031p 0  148030p 0
+ 148031p 1.8
+ )
Bchk_s0 chk_s0 0 V = v(strb_simd8_clk) * u(abs(v(s0) - v(exp_s0)) - 0.9)
Vexp_s1 exp_s1 0 PWL(
+ 0p 0  16030p 0  16031p 1.8  20030p 1.8  20031p 0  24030p 0
+ 24031p 1.8  28030p 1.8  28031p 0  60030p 0  60031p 1.8  64030p 1.8
+ 64031p 0  72030p 0  72031p 1.8  76030p 1.8  76031p 0  80030p 0
+ 80031p 1.8  84030p 1.8  84031p 0  96030p 0  96031p 1.8  100030p 1.8
+ 100031p 0  104030p 0  104031p 1.8  108030p 1.8  108031p 0  140030p 0
+ 140031p 1.8  144030p 1.8  144031p 0  152030p 0  152031p 1.8  156030p 1.8
+ 156031p 0  160030p 0  160031p 1.8  164030p 1.8  164031p 0
+ )
Bchk_s1 chk_s1 0 V = v(strb_simd8_clk) * u(abs(v(s1) - v(exp_s1)) - 0.9)
Vexp_s2 exp_s2 0 PWL(
+ 0p 0  24030p 0  24031p 1.8  28030p 1.8  28031p 0  60030p 0
+ 60031p 1.8  64030p 1.8  64031p 0  72030p 0  72031p 1.8  80030p 1.8
+ 80031p 0  104030p 0  104031p 1.8  108030p 1.8  108031p 0  140030p 0
+ 140031p 1.8  144030p 1.8  144031p 0  152030p 0  152031p 1.8  160030p 1.8
+ 160031p 0
+ )
Bchk_s2 chk_s2 0 V = v(strb_simd8_clk) * u(abs(v(s2) - v(exp_s2)) - 0.9)
Vexp_s3 exp_s3 0 PWL(
+ 0p 0  24030p 0  24031p 1.8  28030p 1.8  28031p 0  72030p 0
+ 72031p 1.8  84030p 1.8  84031p 0  104030p 0  104031p 1.8  108030p 1.8
+ 108031p 0  152030p 0  152031p 1.8  164030p 1.8  164031p 0  168030p 0
+ 168031p 1.8
+ )
Bchk_s3 chk_s3 0 V = v(strb_simd8_clk) * u(abs(v(s3) - v(exp_s3)) - 0.9)
Vexp_c4 exp_c4 0 PWL(
+ 0p 1.8  24030p 1.8  24031p 0  28030p 0  28031p 1.8  36030p 1.8
+ 36031p 0  44030p 0  44031p 1.8  48030p 1.8  48031p 0  52030p 0
+ 52031p 1.8  60030p 1.8  60031p 0  64030p 0  64031p 1.8  68030p 1.8
+ 68031p 0  72030p 0  72031p 1.8  76030p 1.8  76031p 0  84030p 0
+ 84031p 1.8  104030p 1.8  104031p 0  108030p 0  108031p 1.8  116030p 1.8
+ 116031p 0  124030p 0  124031p 1.8  128030p 1.8  128031p 0  132030p 0
+ 132031p 1.8  140030p 1.8  140031p 0  144030p 0  144031p 1.8  148030p 1.8
+ 148031p 0  152030p 0  152031p 1.8  156030p 1.8  156031p 0  164030p 0
+ 164031p 1.8
+ )
Bchk_c4 chk_c4 0 V = v(strb_simd8_clk) * u(abs(v(c4) - v(exp_c4)) - 0.9)
Vexp_s4 exp_s4 0 PWL(
+ 0p 1.8  16030p 1.8  16031p 0  24030p 0  24031p 1.8  28030p 1.8
+ 28031p 0  32030p 0  32031p 1.8  36030p 1.8  36031p 0  52030p 0
+ 52031p 1.8  60030p 1.8  60031p 0  72030p 0  72031p 1.8  76030p 1.8
+ 76031p 0  80030p 0  80031p 1.8  92030p 1.8  92031p 0  96030p 0
+ 96031p 1.8  112030p 1.8  112031p 0  124030p 0  124031p 1.8  128030p 1.8
+ 128031p 0  144030p 0  144031p 1.8  148030p 1.8  148031p 0  160030p 0
+ 160031p 1.8  164030p 1.8  164031p 0  168030p 0  168031p 1.8
+ )
Bchk_s4 chk_s4 0 V = v(strb_simd8_clk) * u(abs(v(s4) - v(exp_s4)) - 0.9)
Vexp_s5 exp_s5 0 PWL(
+ 0p 0  24030p 0  24031p 1.8  28030p 1.8  28031p 0  76030p 0
+ 76031p 1.8  80030p 1.8  80031p 0  96030p 0  96031p 1.8  112030p 1.8
+ 112031p 0  124030p 0  124031p 1.8  128030p 1.8  128031p 0  144030p 0
+ 144031p 1.8  148030p 1.8  148031p 0  156030p 0  156031p 1.8  160030p 1.8
+ 160031p 0  168030p 0  168031p 1.8
+ )
Bchk_s5 chk_s5 0 V = v(strb_simd8_clk) * u(abs(v(s5) - v(exp_s5)) - 0.9)
Vexp_s6 exp_s6 0 PWL(
+ 0p 0  16030p 0  16031p 1.8  20030p 1.8  20031p 0  24030p 0
+ 24031p 1.8  28030p 1.8  28031p 0  60030p 0  60031p 1.8  64030p 1.8
+ 64031p 0  76030p 0  76031p 1.8  80030p 1.8  80031p 0  84030p 0
+ 84031p 1.8  92030p 1.8  92031p 0  100030p 0  100031p 1.8  112030p 1.8
+ 112031p 0  124030p 0  124031p 1.8  128030p 1.8  128031p 0  140030p 0
+ 140031p 1.8  148030p 1.8  148031p 0  156030p 0  156031p 1.8  160030p 1.8
+ 160031p 0  164030p 0  164031p 1.8
+ )
Bchk_s6 chk_s6 0 V = v(strb_simd8_clk) * u(abs(v(s6) - v(exp_s6)) - 0.9)
Vexp_s7 exp_s7 0 PWL(
+ 0p 0  24030p 0  24031p 1.8  28030p 1.8  28031p 0  44030p 0
+ 44031p 1.8  48030p 1.8  48031p 0  100030p 0  100031p 1.8  112030p 1.8
+ 112031p 0  144030p 0  144031p 1.8  148030p 1.8  148031p 0
+ )
Bchk_s7 chk_s7 0 V = v(strb_simd8_clk) * u(abs(v(s7) - v(exp_s7)) - 0.9)
Vexp_c8 exp_c8 0 PWL(
+ 0p 0  20030p 0  20031p 1.8  24030p 1.8  24031p 0  28030p 0
+ 28031p 1.8  36030p 1.8  36031p 0  48030p 0  48031p 1.8  52030p 1.8
+ 52031p 0  64030p 0  64031p 1.8  72030p 1.8  72031p 0  76030p 0
+ 76031p 1.8  92030p 1.8  92031p 0  112030p 0  112031p 1.8  116030p 1.8
+ 116031p 0  128030p 0  128031p 1.8  132030p 1.8  132031p 0  148030p 0
+ 148031p 1.8  152030p 1.8  152031p 0  156030p 0  156031p 1.8  168030p 1.8
+ 168031p 0
+ )
Bchk_c8 chk_c8 0 V = v(strb_simd8_clk) * u(abs(v(c8) - v(exp_c8)) - 0.9)

.tran 5p 176000p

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
save v(chk_s3) v(chk_s4) v(chk_s5) v(chk_s6) v(chk_s7) v(clk) v(exp_c4) v(exp_c8)
save v(exp_s0) v(exp_s1) v(exp_s2) v(exp_s3) v(exp_s4) v(exp_s5) v(exp_s6) v(exp_s7)
save v(s0) v(s1) v(s2) v(s3) v(s4) v(s5) v(s6) v(s7)
save v(simd_mode) v(strb_simd8_clk) i(vsup)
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
* ---- functional check 'simd8_clk': 39 sampled vectors x 10 outputs
* nfail stays 99 (= FAIL) if any check vector is missing
let nfail_simd8_clk = 99
let nfail_simd8_clk = (err_s0 gt 0.5) + (err_s1 gt 0.5) + (err_s2 gt 0.5) + (err_s3 gt 0.5) + (err_c4 gt 0.5) + (err_s4 gt 0.5) + (err_s5 gt 0.5) + (err_s6 gt 0.5) + (err_s7 gt 0.5) + (err_c8 gt 0.5)
echo "----------------------------------------------------------------"
echo "FUNCTIONAL CHECK simd8_clk: 39 vectors, outputs s0 s1 s2 s3 c4 s4 s5 s6 s7 c8"
let nbad_s0 = int_s0 / 1.395e-09
echo "  s0    : wrong samples = $&nbad_s0"
let nbad_s1 = int_s1 / 1.395e-09
echo "  s1    : wrong samples = $&nbad_s1"
let nbad_s2 = int_s2 / 1.395e-09
echo "  s2    : wrong samples = $&nbad_s2"
let nbad_s3 = int_s3 / 1.395e-09
echo "  s3    : wrong samples = $&nbad_s3"
let nbad_c4 = int_c4 / 1.395e-09
echo "  c4    : wrong samples = $&nbad_c4"
let nbad_s4 = int_s4 / 1.395e-09
echo "  s4    : wrong samples = $&nbad_s4"
let nbad_s5 = int_s5 / 1.395e-09
echo "  s5    : wrong samples = $&nbad_s5"
let nbad_s6 = int_s6 / 1.395e-09
echo "  s6    : wrong samples = $&nbad_s6"
let nbad_s7 = int_s7 / 1.395e-09
echo "  s7    : wrong samples = $&nbad_s7"
let nbad_c8 = int_c8 / 1.395e-09
echo "  c8    : wrong samples = $&nbad_c8"
if nfail_simd8_clk lt 0.5
  echo "  RESULT simd8_clk: PASS (all outputs match expected in every sample window)"
else
  echo "  RESULT simd8_clk: FAIL in $&nfail_simd8_clk output(s)"
end
set curplottitle=Sraddha-2025102045-PartII-Q1-simd8_clk-registered-outputs-PostLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20 v(simd_mode)+22
hardcopy Sraddha_2025102045_PartII_Q1_simd8_clk_registered_outputs_PostLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20 v(simd_mode)+22
set curplottitle=Sraddha-2025102045-PartII-Q1-simd8_clk-registered-first-10-cycles-PostLayout
plot v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20 xlimit 0p 48000p
hardcopy Sraddha_2025102045_PartII_Q1_simd8_clk_registered_first_10_cycles_PostLayout.eps v(clk) v(s0)+2 v(s1)+4 v(s2)+6 v(s3)+8 v(c4)+10 v(s4)+12 v(s5)+14 v(s6)+16 v(s7)+18 v(c8)+20 xlimit 0p 48000p
echo "  (the one vector whose evaluation straddles the mode change is not checked: simd_mode is not registered)"
.endc
.end
