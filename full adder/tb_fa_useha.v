`include "ha.v"
`include "fa_useha.v"
module tb;
   reg a,b,cin;
   wire sum,carry;
   fa dut(a,b,cin,sum,carry);
   initial begin
	  $monitor("a=%b,b=%b,cin=%b,sum=%b,carry=%b",a,b,cin,sum,carry);
     repeat(10) begin
	  {a,b,cin}=$random;
	  #1;

     end 
   end
endmodule


