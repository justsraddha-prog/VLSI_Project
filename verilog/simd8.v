module simd8 (
    input [7:0] A, B,
    input Cin, SIMD_MODE,
    output [7:0] Sum,
    output [1:0] Cout
);

    wire [3:0] sum0, sum1;
    wire cout0, cout1;
    wire cin1;

    assign cin1 = cout0 & ~SIMD_MODE;

    cla4_comb CLA0 (
        .a(A[3:0]),
        .b(B[3:0]),
        .cin(Cin),
        .sum(sum0),
        .cout(cout0)
    );

    cla4_comb CLA1 (
        .a(A[7:4]),
        .b(B[7:4]),
        .cin(cin1),
        .sum(sum1),
        .cout(cout1)
    );

    assign Sum = {sum1, sum0};

    assign Cout[0] = cout0;
    assign Cout[1] = cout1;

endmodule


module base8 (
    input [7:0] A, B,
    input Cin,
    output [7:0] Sum,
    output Cout
);

    wire c4;

    cla4_comb CLA0 (
        .a(A[3:0]),
        .b(B[3:0]),
        .cin(Cin),
        .sum(Sum[3:0]),
        .cout(c4)
    );

    cla4_comb CLA1 (
        .a(A[7:4]),
        .b(B[7:4]),
        .cin(c4),
        .sum(Sum[7:4]),
        .cout(Cout)
    );

endmodule


module simd8_top (
    input clk,
    input [7:0] A, B,
    input Cin, SIMD_MODE,
    output reg [7:0] Sum,
    output reg [1:0] Cout
);

    reg [7:0] a_q, b_q;
    reg c_q, mode_q;

    wire [7:0] s_w;
    wire [1:0] co_w;

    always @(posedge clk) begin
        a_q <= A;
        b_q <= B;
        c_q <= Cin;
        mode_q <= SIMD_MODE;

        Sum <= s_w;
        Cout <= co_w;
    end

    simd8 u (
        .A(a_q),
        .B(b_q),
        .Cin(c_q),
        .SIMD_MODE(mode_q),
        .Sum(s_w),
        .Cout(co_w)
    );

endmodule


module base8_top (
    input clk,
    input [7:0] A, B,
    input Cin,
    output reg [7:0] Sum,
    output reg Cout
);

    reg [7:0] a_q, b_q;
    reg c_q;

    wire [7:0] s_w;
    wire co_w;

    always @(posedge clk) begin
        a_q <= A;
        b_q <= B;
        c_q <= Cin;

        Sum <= s_w;
        Cout <= co_w;
    end

    base8 u (
        .A(a_q),
        .B(b_q),
        .Cin(c_q),
        .Sum(s_w),
        .Cout(co_w)
    );

endmodule