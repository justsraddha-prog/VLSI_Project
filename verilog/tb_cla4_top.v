`timescale 1ns/1ps

module tb_cla4_top;

    parameter HOLD = 5;
    parameter N_RAND = 200;

    reg clk = 0;
    reg [3:0] a = 0, b = 0;
    reg cin = 0;

    wire [3:0] sum;
    wire cout;

    integer errors = 0;
    reg crit_ok = 0;

    cla4_top dut (
        .clk(clk),
        .a(a),
        .b(b),
        .cin(cin),
        .sum(sum),
        .cout(cout)
    );

    always #5 clk = ~clk;

    task apply(input [3:0] ta, tb, input tc, input [4:0] texp);
        begin
            @(negedge clk);
            a = ta;
            b = tb;
            cin = tc;
            repeat (HOLD) @(posedge clk);
            #4;

            $display("%t | A=%b B=%b Cin=%b | Exp=%b Act=%b | %s",
                     $time, ta, tb, tc, texp, {cout, sum},
                     ({cout, sum} === texp) ? "OK" : "FAIL");

            if ({cout, sum} !== texp)
                errors = errors + 1;

            if (ta == 4'b1111 && tb == 4'b0000 && tc == 1'b1)
                crit_ok = ({cout, sum} === 5'b10000);
        end
    endtask

    initial begin
        $timeformat(-9, 0, " ns", 8);
        $dumpfile("cla4_top.vcd");
        $dumpvars(0, tb_cla4_top);

        #115;

        apply(4'b0000, 4'b0000, 0, 5'b00000);
        apply(4'b0101, 4'b0011, 0, 5'b01000);
        apply(4'b1111, 4'b1111, 1, 5'b11111);
        apply(4'b1111, 4'b0000, 0, 5'b01111);
        apply(4'b1111, 4'b0000, 1, 5'b10000);
        apply(4'b0001, 4'b0001, 0, 5'b00010);
        apply(4'b1010, 4'b0101, 1, 5'b10000);

        if (errors == 0)
            $display("REGISTERED CLA4 TESTS PASSED");
        else
            $display("Errors = %0d", errors);

        $display("Critical Path Test: %s", crit_ok ? "PASSED" : "FAILED");

        $display("%t | RANDOM ACTIVITY PHASE START", $time);

        repeat (N_RAND) begin
            @(negedge clk);
            a = $random;
            b = $random;
            cin = $random;
        end

        repeat (3) @(posedge clk);

        $finish;
    end

endmodule