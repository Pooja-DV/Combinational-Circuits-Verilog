`include "ha.v"
module tb;
   reg a,b;
   wire sum,carry;
   ha dut(a,b,sum,carry);
   initial begin
       repeat(5) begin
	      {a,b}=$random;
		  #1;
		  $display("a=%b,b=%b,sum=%b,carry=%b",a,b,sum,carry);
	   end
   end
endmodule

