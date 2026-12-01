`timescale 1ns/1ps

module tb_cla4_comb;

    reg [3:0] a, b;
    reg cin;

    wire [3:0] sum;
    wire cout;

    integer i, j, k;
    integer errors = 0;

    reg [4:0] exp;

    cla4_comb dut (
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    initial begin

        $dumpfile("cla4_comb.vcd");
        $dumpvars(0, tb_cla4_comb);

        for (i = 0; i < 16; i = i + 1) begin
            for (j = 0; j < 16; j = j + 1) begin
                for (k = 0; k < 2; k = k + 1) begin

                    a = i;
                    b = j;
                    cin = k;

                    exp = {1'b0, a} + {1'b0, b} + cin;

                    #10;

                    if ({cout, sum} !== exp) begin
                        errors = errors + 1;

                        $display(
                            "ERROR: A=%b B=%b Cin=%b Expected=%b Actual=%b",
                            a, b, cin, exp, {cout, sum}
                        );
                    end

                end
            end
        end

        if (errors == 0)
            $display("ALL 512 TESTS PASSED");
        else
            $display("Errors = %0d", errors);

        $finish;

    end

endmodule