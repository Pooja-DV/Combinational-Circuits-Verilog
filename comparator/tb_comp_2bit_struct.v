`include "comp_1bit_behav.v"
`include "comp_2bit_struct.v"
module tb;
  reg [1:0]a,b;
  wire gt,eq,lt;
  comp_2bit dut(a,b,gt,eq,lt);
  initial begin
  repeat (5) begin
  {a,b}=$random;
  #1;
  $display("a[1]=%b,a[0]=%b,b[1]=%b,b[0]=%b,gt=%b,eq=%b,lt=%b",a[1],a[0],b[1],b[0],gt,eq,lt);
  end
  end
endmodule


//a[1]=0,a[0]=1,b[1]=0,b[0]=0,gt=1,eq=0,lt=0
//# a[1]=0,a[0]=0,b[1]=0,b[0]=1,gt=0,eq=0,lt=1
//# a[1]=1,a[0]=0,b[1]=0,b[0]=1,gt=1,eq=0,lt=0
//# a[1]=0,a[0]=0,b[1]=1,b[0]=1,gt=0,eq=0,lt=1
//# a[1]=1,a[0]=1,b[1]=0,b[0]=1,gt=1,eq=0,lt=0


