`timescale 1ns/1ps
// SIMD 8-bit adder on Boolean board
// SW15 manual, SW14 slow clock, SW13 SIMD_MODE, SW12 Cin (manual), SW11-9 scenario, SW8 pin-ID
// Manual: set SW7-0, press BTN1 to load A, press BTN2 to load B.  BTN0 = reset
module fpga_simd_top #(
    parameter DIV_FAST = 50_000,        // tclk = 1 kHz
    parameter DIV_SLOW = 50_000_000     // tclk = 1 Hz
)(
    input  wire        clk,
    input  wire [3:0]  btn,
    input  wire [15:0] sw,
    output wire [15:0] led,
    output wire [7:0]  ja,
    output wire [3:0]  an0,
    output wire [7:0]  seg0,
    output wire [3:0]  an1,
    output wire [7:0]  seg1
);

    wire manual    = sw[15];
    wire slow      = sw[14];
    wire simd_mode = sw[13];
    wire cin_sw    = sw[12];
    wire [2:0] scen = sw[11:9];
    wire pinid     = sw[8];

    // load A and B from SW7-0 with BTN1 / BTN2
    reg [3:0] b_s1 = 0, b_s2 = 0;
    always @(posedge clk) begin
        b_s1 <= btn;
        b_s2 <= b_s1;
    end

    reg [7:0] A_m = 0, B_m = 0;
    always @(posedge clk) begin
        if (b_s2[1]) A_m <= sw[7:0];
        if (b_s2[2]) B_m <= sw[7:0];
    end

    // test clock
    reg  [31:0] div_cnt = 0;
    reg         tclk    = 0;
    wire [31:0] lim = slow ? DIV_SLOW-1 : DIV_FAST-1;
    always @(posedge clk)
        if (div_cnt >= lim) begin
            div_cnt <= 0;
            tclk    <= ~tclk;
        end else
            div_cnt <= div_cnt + 1;

    reg [1:0] rst_s = 2'b11;
    always @(posedge tclk) rst_s <= {rst_s[0], btn[0]};
    wire rst = rst_s[1];

    reg [16:0] cnt = 0;
    always @(posedge tclk)
        if (rst) cnt <= 0;
        else     cnt <= cnt + 1;

    // inputs: loaded values (manual) or test generator (auto)
    reg [7:0] A, B;
    reg       Cin;
    always @(*) begin
        if (manual) begin
            A = A_m; B = B_m; Cin = cin_sw;
        end else case (scen)
            3'd0:    begin A = 8'hFF;      B = 8'h00;     Cin = cnt[2]; end
            3'd1:    begin A = 8'h0F;      B = 8'h01;     Cin = cnt[2]; end
            3'd2:    begin A = 8'h88;      B = 8'h88;     Cin = cnt[2]; end
            3'd3:    begin A = cnt[7:0];   B = 8'h01;     Cin = 1'b0;   end
            default: begin A = cnt[16:9];  B = cnt[8:1];  Cin = cnt[0]; end
        endcase
    end

    reg [7:0] A_r = 0, B_r = 0;
    reg       Cin_r = 0, mode_r = 0;
    always @(posedge tclk) begin
        A_r <= A;  B_r <= B;  Cin_r <= Cin;  mode_r <= simd_mode;
    end

    // designs under test
    wire [7:0] s;
    wire [1:0] c;                   // [0] = C4, [1] = C8
    simd8_top u_simd (
        .clk(tclk), .A(A_r), .B(B_r), .Cin(Cin_r), .SIMD_MODE(mode_r),
        .Sum(s), .Cout(c)
    );

    wire [7:0] base_s;
    wire       base_c;
    base8_top u_base (
        .clk(tclk), .A(A_r), .B(B_r), .Cin(Cin_r),
        .Sum(base_s), .Cout(base_c)
    );

    // reference model and inputs aligned with the outputs
    reg [7:0] A_d, B_d, A_e, B_e;
    reg       Cin_d, Cin_e, mode_d;
    always @(posedge tclk) begin
        A_d <= A_r;  B_d <= B_r;  Cin_d <= Cin_r;  mode_d <= mode_r;
        A_e <= A_d;  B_e <= B_d;  Cin_e <= Cin_d;
    end

    wire [4:0] lo   = A_d[3:0] + B_d[3:0] + Cin_d;
    wire [4:0] hi_g = A_d[7:4] + B_d[7:4];
    wire [8:0] full = A_d + B_d + Cin_d;

    reg [9:0] exp_simd;
    reg [8:0] exp_base;
    always @(posedge tclk) begin
        exp_base <= full;
        exp_simd <= mode_d ? {hi_g[4], lo[4], hi_g[3:0], lo[3:0]}
                           : {full[8], lo[4], full[7:0]};
    end

    reg [2:0] settle = 3'd4;
    always @(posedge tclk)
        if (rst)              settle <= 3'd4;
        else if (settle != 0) settle <= settle - 1;

    wire bad = ({c[1], c[0], s} != exp_simd) || ({base_c, base_s} != exp_base);

    reg err = 0;
    always @(posedge tclk)
        if (rst)                     err <= 1'b0;
        else if (settle == 0 && bad) err <= 1'b1;

    // 7-segment: left = C8 C4 S[7:4] S[3:0], right = A[7:4] A[3:0] B[7:4] B[3:0]
    simd_seg4 u_disp0 (
        .clk(clk), .d3({4'b0, c[1]}), .d2({4'b0, c[0]}),
                   .d1({1'b0, s[7:4]}), .d0({1'b0, s[3:0]}),
        .an(an0), .seg(seg0)
    );
    simd_seg4 u_disp1 (
        .clk(clk), .d3({1'b0, A_e[7:4]}), .d2({1'b0, A_e[3:0]}),
                   .d1({1'b0, B_e[7:4]}), .d0({1'b0, B_e[3:0]}),
        .an(an1), .seg(seg1)
    );

    // LEDs
    assign led[7:0] = s;
    assign led[8]   = c[0];
    assign led[9]   = c[1];
    assign led[10]  = tclk;
    assign led[11]  = err;
    assign led[12]  = Cin_e;
    assign led[13]  = simd_mode;
    assign led[14]  = slow;
    assign led[15]  = manual;

    // scope header
    assign ja = pinid ? cnt[7:0] : {err, c[1], c[0], s[7], s[4], s[3], Cin_r, tclk};

endmodule


// 4-digit hex display, active-low; digit value 5'h10 = blank
module simd_seg4 (
    input  wire       clk,
    input  wire [4:0] d3, d2, d1, d0,
    output reg  [3:0] an,
    output reg  [7:0] seg
);
    reg [16:0] scan = 0;
    always @(posedge clk) scan <= scan + 1;

    reg [4:0] d;
    always @(*) begin
        case (scan[16:15])
            2'd0:    begin d = d0; an = 4'b1110; end
            2'd1:    begin d = d1; an = 4'b1101; end
            2'd2:    begin d = d2; an = 4'b1011; end
            default: begin d = d3; an = 4'b0111; end
        endcase
        if (d[4]) seg = 8'hFF;
        else case (d[3:0])
            4'h0: seg = ~8'h3F;  4'h1: seg = ~8'h06;  4'h2: seg = ~8'h5B;  4'h3: seg = ~8'h4F;
            4'h4: seg = ~8'h66;  4'h5: seg = ~8'h6D;  4'h6: seg = ~8'h7D;  4'h7: seg = ~8'h07;
            4'h8: seg = ~8'h7F;  4'h9: seg = ~8'h6F;  4'hA: seg = ~8'h77;  4'hB: seg = ~8'h7C;
            4'hC: seg = ~8'h39;  4'hD: seg = ~8'h5E;  4'hE: seg = ~8'h79;  default: seg = ~8'h71;
        endcase
    end
endmodule