`timescale 1ns/1ps

module n_bit_mux #(
    parameter WIDTH = 2
) (
    input  [WIDTH-1:0] in_data,
    input  [$clog2(WIDTH)-1:0] select_line,
    output reg mux_out
);

    always @(*) begin
        mux_out = in_data[select_line];
    end

endmodule
