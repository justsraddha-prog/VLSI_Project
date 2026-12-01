
`timescale 1ns/1ps

module tb_simd8;

    reg [7:0] A, B;
    reg Cin, SIMD_MODE;

    wire [7:0] Sum;
    wire [1:0] Cout;

    wire [7:0] baseSum;
    wire baseCout;

    integer i, j, k, m;
    integer errors = 0;

    reg [8:0] exp8;
    reg [4:0] exp_low, exp_high;

    simd8 dut (
        .A(A),
        .B(B),
        .Cin(Cin),
        .SIMD_MODE(SIMD_MODE),
        .Sum(Sum),
        .Cout(Cout)
    );

    base8 base (
        .A(A),
        .B(B),
        .Cin(Cin),
        .Sum(baseSum),
        .Cout(baseCout)
    );

    initial begin

        $dumpfile("simd8.vcd");
        $dumpvars(0, tb_simd8);

        for (i = 0; i < 256; i = i + 1) begin
            for (j = 0; j < 256; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin
                    for (m = 0; m < 2; m = m + 1) begin

                        A = i;
                        B = j;
                        Cin = k;
                        SIMD_MODE = m;

                        #1;

                        exp_low = {1'b0, A[3:0]} +
                                  {1'b0, B[3:0]} + Cin;

                        exp_high = {1'b0, A[7:4]} +
                                   {1'b0, B[7:4]};

                        exp8 = {1'b0, A} +
                               {1'b0, B} + Cin;

                        if (SIMD_MODE == 0) begin

                            if ({Cout[1], Sum} !== exp8 ||
                                Cout[0] !== exp_low[4] ||
                                {Cout[1], Sum} !==
                                {baseCout, baseSum}) begin

                                errors = errors + 1;

                            end

                        end
                        else begin

                            if ({Cout[0], Sum[3:0]} !== exp_low ||
                                {Cout[1], Sum[7:4]} !== exp_high) begin

                                errors = errors + 1;

                            end

                        end

                    end
                end
            end
        end

        A = 8'hFF;
        B = 8'h00;
        SIMD_MODE = 0;
        Cin = 0;
        #1;

        if ({Cout[1], Sum} !== 9'h0FF ||
            {baseCout, baseSum} !== 9'h0FF)
            errors = errors + 1;

        Cin = 1;
        #1;

        if ({Cout[1], Sum} !== 9'h100 ||
            {baseCout, baseSum} !== 9'h100)
            errors = errors + 1;

        SIMD_MODE = 1;
        Cin = 0;
        #1;

        if (Sum !== 8'hFF || Cout !== 2'b00)
            errors = errors + 1;

        Cin = 1;
        #1;

        if (Sum !== 8'hF0 || Cout !== 2'b01)
            errors = errors + 1;

        SIMD_MODE = 0;
        A = 8'h5A;
        B = 8'hA6;
        Cin = 1;
        #1;

        if ({Cout[1], Sum} !== {baseCout, baseSum})
            errors = errors + 1;

        if (errors == 0)
            $display("ALL SIMD TESTS PASSED");
        else
            $display("SIMD TEST ERRORS = %0d", errors);

        $finish;

    end

endmodule
