`timescale 1ns/1ps
module mux_4_1(
    input wire [3:0] data_in, 
    input wire [1:0] sel, 
    output reg y
);

    always @(*) begin
        case(sel)
            2'b00: y = data_in[0];
            2'b01: y = data_in[1];
            2'b10: y = data_in[2];
            2'b11: y = data_in[3];
            default: y = 1'bx;
        endcase
    end

endmodule

