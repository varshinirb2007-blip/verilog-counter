`timescale 1ns/1ns
module counter_tb;
reg clk = 0;
reg reset = 1;
wire [3:0] count;
counter uut (.clk(clk), .reset(reset), .count(count));
always #5 clk = ~clk;
initial begin
$monitor("time=%0t reset=%b count=%d", $time, reset, count);
#12 reset = 0;
#200 $finish;
end
endmodule
