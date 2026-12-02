`include "comp_1bit_behav.v"
module tb;
  reg a,b;
  wire gt,eq,lt;
  comp_1bit dut(a,b,gt,eq,lt);
  initial begin
  repeat (5) begin
  {a,b}=$random;
  #1;
  $display("a=%d,b=%d,gt=%b,eq=%b,lt=%b",a,b,gt,eq,lt);
  end
  end
endmodule



// a=0,b=0,gt=0,eq=1,lt=0
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=1,b=1,gt=0,eq=1,lt=0
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=1,b=0,gt=1,eq=0,lt=0
//# a=0,b=1,gt=0,eq=0,lt=1
//# a=0,b=1,gt=0,eq=0,lt=1
