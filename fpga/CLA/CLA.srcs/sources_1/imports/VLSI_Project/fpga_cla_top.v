`timescale 1ns/1ps
// 4-bit CLA on Boolean board
// SW15 manual, SW14 slow clock, SW13 pin-ID, SW11-9 scenario
// Manual: SW3-0 = A, SW7-4 = B, SW8 = Cin.  BTN0 = reset
module fpga_cla_top #(
    parameter DIV_FAST = 50_000,        // tclk = 1 kHz
    parameter DIV_SLOW = 50_000_000     // tclk = 1 Hz
)(
    input  wire        clk,
    input  wire        btn_rst,
    input  wire [15:0] sw,
    output wire [15:0] led,
    output wire [7:0]  ja,
    output wire [3:0]  an0,
    output wire [7:0]  seg0,
    output wire [3:0]  an1,
    output wire [7:0]  seg1
);

    wire manual = sw[15];
    wire slow   = sw[14];
    wire pinid  = sw[13];
    wire [2:0] scen = sw[11:9];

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
    always @(posedge tclk) rst_s <= {rst_s[0], btn_rst};
    wire rst = rst_s[1];

    reg [15:0] cnt = 0;
    always @(posedge tclk)
        if (rst) cnt <= 0;
        else     cnt <= cnt + 1;

    // inputs: switches (manual) or test generator (auto)
    reg [3:0] A, B;
    reg       Cin;
    always @(*) begin
        if (manual) begin
            A = sw[3:0]; B = sw[7:4]; Cin = sw[8];
        end else case (scen)
            3'd0:    begin A = 4'hF;      B = 4'h0;      Cin = cnt[2]; end
            3'd1:    begin A = 4'h8;      B = 4'h8;      Cin = cnt[2]; end
            3'd2:    begin A = 4'h5;      B = 4'hA;      Cin = cnt[2]; end
            3'd3:    begin A = cnt[3:0];  B = 4'h1;      Cin = 1'b0;   end
            default: begin A = cnt[8:5];  B = cnt[4:1];  Cin = cnt[0]; end
        endcase
    end

    reg [3:0] A_r = 0, B_r = 0;
    reg       Cin_r = 0;
    always @(posedge tclk) begin
        A_r <= A;  B_r <= B;  Cin_r <= Cin;
    end

    // design under test
    wire [3:0] s;
    wire       c4;
    cla4_top u_cla4 (
        .clk(tclk), .a(A_r), .b(B_r), .cin(Cin_r),
        .sum(s), .cout(c4)
    );

    // reference model and inputs aligned with the outputs
    reg [3:0] A_d, B_d, A_e, B_e;
    reg       Cin_d, Cin_e;
    reg [4:0] exp_s;
    always @(posedge tclk) begin
        A_d <= A_r;  B_d <= B_r;  Cin_d <= Cin_r;
        A_e <= A_d;  B_e <= B_d;  Cin_e <= Cin_d;
        exp_s <= A_d + B_d + Cin_d;
    end

    reg [2:0] settle = 3'd4;
    always @(posedge tclk)
        if (rst)              settle <= 3'd4;
        else if (settle != 0) settle <= settle - 1;

    reg err = 0;
    always @(posedge tclk)
        if (rst)                                     err <= 1'b0;
        else if (settle == 0 && {c4, s} != exp_s)    err <= 1'b1;

    // 7-segment: left = A B Cin, right = C4 S
    cla_seg4 u_disp1 (
        .clk(clk), .d3({1'b0, A_e}), .d2({1'b0, B_e}), .d1({4'b0, Cin_e}), .d0(5'h10),
        .an(an1), .seg(seg1)
    );
    cla_seg4 u_disp0 (
        .clk(clk), .d3(5'h10), .d2(5'h10), .d1({4'b0, c4}), .d0({1'b0, s}),
        .an(an0), .seg(seg0)
    );

    // LEDs
    assign led[3:0]  = s;
    assign led[4]    = c4;
    assign led[10:5] = 6'b0;
    assign led[11]   = err;
    assign led[12]   = tclk;
    assign led[13]   = pinid;
    assign led[14]   = slow;
    assign led[15]   = manual;

    // scope header
    assign ja = pinid ? cnt[7:0] : {err, c4, s[3], s[2], s[1], s[0], Cin_r, tclk};

endmodule


// 4-digit hex display, active-low; digit value 5'h10 = blank
module cla_seg4 (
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