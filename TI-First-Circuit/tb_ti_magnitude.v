`timescale 1ns/1ps // this is for time stamp
module tb_ti_magnitude;
    reg signed [15:0] a, b, c, d;
    wire [15:0] average;
    ti_magnitude dut (a, b, c, d, average);

    task check;
        input integer x0, x1, x2, x3, expected;
        begin
            a = x0[15:0]; b = x1[15:0]; c = x2[15:0]; d = x3[15:0];
            #1; // Let the simulated combinational circuit settle.
            if (average !== expected[15:0])
                $fatal(1, "Expected %0d, got %0d", expected, average);
            $display("PASS: (%0d, %0d, %0d, %0d) -> %0d",
                     x0, x1, x2, x3, average);
        end
    endtask

    initial begin
        check(-4, 2, -6, 0, 3);
        check(0, 0, 0, 0, 0);
        check(1, -1, 1, 0, 0); // 3/4 rounds down.
        check(-32768, 32767, 0, 0, 16383);
        check(-32768, -32768, -32768, -32768, 32768);
        $finish;
    end
endmodule
