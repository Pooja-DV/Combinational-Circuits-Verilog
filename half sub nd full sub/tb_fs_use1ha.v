`include "half_sub.v"
`include "fs_use1hs.v"
module tb;
  reg a,b,bin;
  wire diff,borrow;
  full_sub dut(a,b,bin,diff,borrow);
  initial begin 
  repeat(5) begin
  {a,b,bin}=$random;
  #1;
  $display("a=%b,b=%b,bin=%b,diff=%b,borrow=%b",a,b,bin,diff,borrow);
  end
  end
endmodule
