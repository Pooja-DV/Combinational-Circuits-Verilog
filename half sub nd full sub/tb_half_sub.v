`include "half_sub.v"
module tb;
  reg a,b;
  wire diff,borrow;
  half_sub dut(a,b,diff,borrow);
  initial begin  
  repeat (10) begin
  {a,b}=$random;
  #1;
  $display("a=%b,b=%b,diff=%b,borrow=%b",a,b,diff,borrow);
  end
  end
endmodule
