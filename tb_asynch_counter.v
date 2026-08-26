`timescale 1ns/1ps

module tb_asynch_counter;

reg clk;
reg rstn;
wire [2:0] count;

asynch_counter uut(.clk(clk), .rstn(rstn),.count(count));

initial begin 
	clk=0;
	forever #5 clk = ~clk;
end

initial begin 
	rstn =0;
	#25
	rstn =1;

	#100;
	
	rstn = 0;
	#15;
	rstn =1;

	#50;

	$finish;
end

initial begin
	$monitor("time =%0t | reset = %b | clk = %b | count = %b (%0d)", $time,rstn,clk,count,count);
end
endmodule

