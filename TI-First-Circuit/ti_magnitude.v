`timescale 1ns/1ps
// Four signed 16-bit samples in; their mean absolute value out.
// Verilog describes the circuit. There is no CPU or AI model here.
module ti_magnitude (
    input  wire signed [15:0] a, b, c, d,
    output wire        [15:0] average
);
    // Widen before negation: the magnitude of -32768 is +32768.
    function [16:0] magnitude;
        input signed [15:0] sample;
        reg signed [16:0] wide;
        begin
            wide = {sample[15], sample};
            magnitude = wide[16] ? -wide : wide;
        end
    endfunction

    // Worst case is 4 * 32768 = 131072, so the sum needs 18 bits.
    wire [17:0] total = {1'b0, magnitude(a)} + {1'b0, magnitude(b)}
                      + {1'b0, magnitude(c)} + {1'b0, magnitude(d)};
    assign average = total[17:2];  // Divide by 4, round down.
endmodule
