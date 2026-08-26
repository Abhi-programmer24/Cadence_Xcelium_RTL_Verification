`timescale 1ns/1ps
module t_ff(input clk ,input rstn,output reg q);
always @(negedge clk or negedge rstn) begin
	if(!rstn)
		q<=1'b0; //resets to 0
	else
		q <= ~q; //toggle output
end
endmodule

module asynch_counter(input clk , input rstn ,output [2:0] count);

t_ff ff0(.clk(clk),.rstn(rstn),.q(count[0]));

t_ff ff1(.clk(count[o]),.rstn(rstn),.q(count[1]));

t_ff ff2(.clk(count[1]),.rstn(rstn),.q(count[2]));

endmodule

