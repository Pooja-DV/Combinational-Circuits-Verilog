`include "demux1x4_struct.v"
module tb;
reg i,s1,s0;
wire d3,d2,d1,d0;
demux1x4 dut (i,s1,s0,d3,d2,d1,d0);
initial begin
$monitor("i=%b,s=%b,d=%b",i,{s1,s0},{d3,d2,d1,d0});
repeat(5) begin
{i,s1,s0}=$random;
#1;
//$display("i=%b,s=%b,d=%b",i,{s1,s0},{d3,d2,d1,d0});
end
end
endmodule
//
//# i=1,s=00,d=0001
//# i=0,s=01,d=0000
//# i=0,s=11,d=0000
//# i=1,s=01,d=0010
//
