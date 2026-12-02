`include "half_sub.v"
`include "fs_use1hs.v"
`include "fs3_use1hs.v"
module tb;
  reg [2:0]a,b;
  reg bi;
  wire [2:0]d;
  wire bo;
  fs_3bit dut(a,b,bi,d,bo);
  initial begin 
  repeat (10) begin
  {a,b,bi}=$random;
  #1;
  $display("a[0]=%b,a[1]=%b,a[2]=%b,b[0]=%b,b[1]=%b,b[2]=%b,bin=%b,d[0]=%b,d[1]=%b,d[2]=%b,bo=%b",a[0],a[1],a[2],b[0],b[1],b[2],bi,d[0],d[1],d[2],bo);
  end
  end
endmodule
