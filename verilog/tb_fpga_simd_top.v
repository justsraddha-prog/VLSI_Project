`timescale 1ns/1ps
module tb_fpga_simd_top;

    reg clk = 0;
    always #5 clk = ~clk;

    reg  [3:0]  btn = 4'b0001;
    reg  [15:0] sw  = 16'h0000;
    wire [15:0] led;
    wire [7:0]  ja, seg0, seg1;
    wire [3:0]  an0, an1;

    fpga_simd_top #(.DIV_FAST(1), .DIV_SLOW(2)) dut (
        .clk(clk), .btn(btn), .sw(sw), .led(led), .ja(ja),
        .an0(an0), .seg0(seg0), .an1(an1), .seg1(seg1)
    );

    integer fails = 0, i, m, ci;
    reg [7:0] a, b;
    reg [4:0] lo, hi;
    reg [8:0] full;
    reg [9:0] e;            // {C8, C4, S}

    task reset;
        begin
            btn[0] = 1;
            repeat (20) @(posedge clk);
            btn[0] = 0;
        end
    endtask

    // sw[15] manual, [14] slow, [13] SIMD_MODE, [12] Cin, [11:9] scenario
    task auto_run(input [2:0] sc, input md, input sl, input integer ncyc);
        begin
            sw = {1'b0, sl, md, 1'b0, sc, 9'b0};
            reset;
            repeat ((sl ? 4 : 2) * ncyc) @(posedge clk);
            if (led[11]) begin
                fails = fails + 1;
                $display("FAIL  auto scenario %0d  SIMD_MODE=%0d  slow=%0d", sc, md, sl);
            end else
                $display("PASS  auto scenario %0d  SIMD_MODE=%0d  slow=%0d", sc, md, sl);
        end
    endtask

    // manual: load A with BTN1, B with BTN2
    task load(input [7:0] av, input [7:0] bv, input md, input cv);
        begin
            sw = {1'b1, 1'b0, md, cv, 3'b000, 1'b0, av};
            btn[1] = 1;  repeat (5) @(posedge clk);  btn[1] = 0;  repeat (5) @(posedge clk);
            sw[7:0] = bv;
            btn[2] = 1;  repeat (5) @(posedge clk);  btn[2] = 0;  repeat (5) @(posedge clk);
            repeat (20) @(posedge clk);
        end
    endtask

    initial begin
        $dumpfile("fpga_simd_top.vcd");
        $dumpvars(0, tb_fpga_simd_top);

        for (m = 0; m < 2; m = m + 1) begin
            auto_run(3'd0, m[0], 1'b0, 64);
            auto_run(3'd1, m[0], 1'b0, 64);
            auto_run(3'd2, m[0], 1'b0, 64);
            auto_run(3'd3, m[0], 1'b0, 300);
        end
        auto_run(3'd0, 1'b0, 1'b1, 64);

        $dumpoff;
        for (m = 0; m < 2; m = m + 1)
            auto_run(3'd4, m[0], 1'b0, 131072 + 10);

        // manual mode
        sw = 16'h8000;
        reset;
        for (m = 0; m < 2; m = m + 1)
            for (ci = 0; ci < 2; ci = ci + 1) begin
                for (i = 0; i < 2000; i = i + 1) begin
                    if (i < 4) begin
                        a = (i == 0) ? 8'hFF : (i == 1) ? 8'h0F : (i == 2) ? 8'h88 : 8'h3C;
                        b = (i == 0) ? 8'h00 : (i == 1) ? 8'h01 : (i == 2) ? 8'h88 : 8'h45;
                    end else begin
                        a = $random;  b = $random;
                    end
                    load(a, b, m[0], ci[0]);
                    lo   = a[3:0] + b[3:0] + ci[0];
                    hi   = a[7:4] + b[7:4];
                    full = a + b + ci[0];
                    e = m[0] ? {hi[4], lo[4], hi[3:0], lo[3:0]} : {full[8], lo[4], full[7:0]};
                    if ({led[9], led[8], led[7:0]} !== e) begin
                        fails = fails + 1;
                        $display("FAIL  manual mode=%0d A=%h B=%h Cin=%0d : got %h expected %h",
                                 m, a, b, ci, {led[9], led[8], led[7:0]}, e);
                    end
                end
                $display("Manual SIMD_MODE=%0d Cin=%0d: 2000 inputs checked", m, ci);
            end
        if (led[11]) fails = fails + 1;

        if (fails == 0) $display("ALL SIMD FPGA TESTS PASSED");
        else            $display("%0d TEST(S) FAILED", fails);
        $finish;
    end

endmodule