`timescale 1ns/1ps

module pg_gen (
    input [3:0] a, b,
    output [3:0] p, g
);

    assign p = a ^ b;
    assign g = a & b;

endmodule


module cla_logic (
    input [3:0] p, g,
    input c0,
    output [4:1] c
);

    assign c[1] = g[0] | (p[0] & c0);

    assign c[2] = g[1] |
                  (p[1] & g[0]) |
                  (p[1] & p[0] & c0);

    assign c[3] = g[2] |
                  (p[2] & g[1]) |
                  (p[2] & p[1] & g[0]) |
                  (p[2] & p[1] & p[0] & c0);

    assign c[4] = g[3] |
                  (p[3] & g[2]) |
                  (p[3] & p[2] & g[1]) |
                  (p[3] & p[2] & p[1] & g[0]) |
                  (p[3] & p[2] & p[1] & p[0] & c0);

endmodule


module sum_block (
    input [3:0] p,
    input c0,
    input [3:1] c,
    output [3:0] s
);

    assign s = p ^ {c, c0};

endmodule


module cla4_comb (
    input [3:0] a, b,
    input cin,
    output [3:0] sum,
    output cout
);

    wire [3:0] p, g;
    wire [4:1] c;

    pg_gen u_pg (
        .a(a),
        .b(b),
        .p(p),
        .g(g)
    );

    cla_logic u_cla (
        .p(p),
        .g(g),
        .c0(cin),
        .c(c)
    );

    sum_block u_sum (
        .p(p),
        .c0(cin),
        .c(c[3:1]),
        .s(sum)
    );

    assign cout = c[4];

endmodule


module cla4_top (
    input clk,
    input [3:0] a, b,
    input cin,
    output reg [3:0] sum,
    output reg cout
);

    reg [3:0] a_q, b_q;
    reg c0_q;

    wire [3:0] s_w;
    wire co_w;

    always @(posedge clk) begin
        a_q <= a;
        b_q <= b;
        c0_q <= cin;

        sum <= s_w;
        cout <= co_w;
    end

    cla4_comb u_cla (
        .a(a_q),
        .b(b_q),
        .cin(c0_q),
        .sum(s_w),
        .cout(co_w)
    );

endmodule
