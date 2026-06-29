`timescale 1ns/1ps

module n_bit_mux_tb;
    localparam WIDTH = 2;
    localparam SELECT_WIDTH = $clog2(WIDTH);

    reg [WIDTH-1:0] data_in;
    reg [SELECT_WIDTH-1:0] select_line;
    wire mux_out;

    integer pattern;
    integer index;

    n_bit_mux #(
        .WIDTH(WIDTH)
    ) dut (
        .in_data(data_in),
        .select_line(select_line),
        .mux_out(mux_out)
    );

    initial begin
        $dumpfile("n_bit_mux.vcd");
        $dumpvars(0, n_bit_mux_tb);

        $display("Time | Data | Select | Output");
        $display("-----------------------------");
        $monitor("%0t | %b | %b | %b", $time, data_in, select_line, mux_out);

        for (pattern = 0; pattern < (2 ** WIDTH); pattern = pattern + 1) begin
            data_in = pattern;
            for (index = 0; index < WIDTH; index = index + 1) begin
                select_line = index;
                #5;
            end
        end

        #5 $finish;
    end

endmodule
