`include "comp_2bit_dfm.v"
module tb;
  reg [1:0]a,b;
  wire gt,eq,lt;
  comp_2bit dut(a,b,gt,eq,lt);
  initial begin
  repeat (5) begin
  {a,b}=$random;
  #1;
  $display("a=%d,b=%d,gt=%b,eq=%b,lt=%b",a,b,gt,eq,lt);
  end
  end
endmodule


//a=1,b=0,gt=1,eq=0,lt=0
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=2,b=1,gt=1,eq=0,lt=0
//# a=0,b=3,gt=0,eq=0,lt=1
//# a=3,b=1,gt=1,eq=0,lt=0
//



