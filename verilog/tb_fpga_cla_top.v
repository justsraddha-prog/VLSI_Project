`timescale 1ns/1ps
module tb_fpga_cla_top;

    reg clk = 0;
    always #5 clk = ~clk;

    reg         btn_rst = 1;
    reg  [15:0] sw      = 16'h0000;
    wire [15:0] led;
    wire [7:0]  ja, seg0, seg1;
    wire [3:0]  an0, an1;

    fpga_cla_top #(.DIV_FAST(1), .DIV_SLOW(2)) dut (
        .clk(clk), .btn_rst(btn_rst), .sw(sw), .led(led), .ja(ja),
        .an0(an0), .seg0(seg0), .an1(an1), .seg1(seg1)
    );

    integer fails = 0, i;
    reg [4:0] e;

    task reset;
        begin
            btn_rst = 1;
            repeat (20) @(posedge clk);
            btn_rst = 0;
        end
    endtask

    // auto mode: sc = scenario, sl = slow clock
    task auto_run(input [2:0] sc, input sl, input integer ncyc);
        begin
            sw = {1'b0, sl, 1'b0, 1'b0, sc, 9'b0};
            reset;
            repeat ((sl ? 4 : 2) * ncyc) @(posedge clk);
            if (led[15]) begin
                fails = fails + 1;
                $display("FAIL  auto scenario %0d  slow=%0d", sc, sl);
            end else
                $display("PASS  auto scenario %0d  slow=%0d", sc, sl);
        end
    endtask

    initial begin
        $dumpfile("fpga_cla_top.vcd");
        $dumpvars(0, tb_fpga_cla_top);

        auto_run(3'd0, 1'b0, 64);
        auto_run(3'd1, 1'b0, 64);
        auto_run(3'd2, 1'b0, 64);
        auto_run(3'd3, 1'b0, 64);
        auto_run(3'd4, 1'b0, 522);
        auto_run(3'd0, 1'b1, 64);

        // manual mode: all 512 inputs from the switches
        sw = 16'h8000;
        reset;
        for (i = 0; i < 512; i = i + 1) begin
            sw = {1'b1, 6'b0, i[8:0]};
            repeat (20) @(posedge clk);
            e = i[3:0] + i[7:4] + i[8];
            if (led[4:0] !== e) begin
                fails = fails + 1;
                $display("FAIL  manual A=%h B=%h Cin=%b : got %h expected %h",
                         i[3:0], i[7:4], i[8], led[4:0], e);
            end
        end
        if (led[15]) fails = fails + 1;
        $display("Manual mode: 512 inputs checked");

        if (fails == 0) $display("ALL CLA FPGA TESTS PASSED");
        else            $display("%0d TEST(S) FAILED", fails);
        $finish;
    end

endmodule