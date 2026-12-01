
`timescale 1ns/1ps

module tb_simd8_top;

    parameter N_RAND = 200;

    reg clk = 0;
    reg [7:0] A, B;
    reg Cin, SIMD_MODE;

    wire [7:0] Sum, bSum;
    wire [1:0] Cout;
    wire bCout;

    integer errors = 0;

    simd8_top dut (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .SIMD_MODE(SIMD_MODE),
        .Sum(Sum),
        .Cout(Cout)
    );

    base8_top base (
        .clk(clk),
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(bSum),
        .Cout(bCout)
    );

    always #5 clk = ~clk;

    task apply(input [7:0] a, b, input c, m);
        begin
            @(negedge clk);

            A = a;
            B = b;
            Cin = c;
            SIMD_MODE = m;

            repeat (2) @(posedge clk);
            #1;
        end
    endtask

    initial begin

        $dumpfile("simd8_top.vcd");
        $dumpvars(0, tb_simd8_top);

        apply(8'hFF, 8'h00, 0, 0);

        if ({Cout[1], Sum} !== 9'h0FF ||
            {bCout, bSum} !== 9'h0FF) begin
            errors = errors + 1;
            $display("FAIL: 8-bit mode, Cin=0");
        end

        apply(8'hFF, 8'h00, 1, 0);

        if ({Cout[1], Sum} !== 9'h100 ||
            {bCout, bSum} !== 9'h100) begin
            errors = errors + 1;
            $display("FAIL: 8-bit mode, Cin=1");
        end

        apply(8'hFF, 8'h00, 0, 1);

        if (Sum !== 8'hFF || Cout !== 2'b00) begin
            errors = errors + 1;
            $display("FAIL: Dual 4-bit mode, Cin=0");
        end

        apply(8'hFF, 8'h00, 1, 1);

        if (Sum !== 8'hF0 || Cout !== 2'b01) begin
            errors = errors + 1;
            $display("FAIL: Dual 4-bit mode, Cin=1");
        end

        apply(8'h5A, 8'hA6, 1, 0);

        if ({Cout[1], Sum} !== {bCout, bSum}) begin
            errors = errors + 1;
            $display("FAIL: Baseline comparison");
        end

        if (errors == 0)
            $display("REGISTERED SIMD TESTS PASSED");
        else
            $display("Errors = %0d", errors);

        $display("RANDOM ACTIVITY PHASE START");

        repeat (N_RAND) begin
            @(negedge clk);
            A = $random;
            B = $random;
            Cin = $random;
            SIMD_MODE = $random;
        end

        repeat (3) @(posedge clk);

        $finish;

    end

endmodule
