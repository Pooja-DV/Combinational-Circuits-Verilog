`include "encoder2_1.v"
module tb;
 reg d1,d0;
 wire y;
 encoder2_1 dut(d1,d0,y);
 initial begin
  $monitor("d1=%b,d0=%b,y=%b",d1,d0,y);
 repeat (10) begin
 {d1,d0}=$random;
 #1;
 //$display("d1=%b,d0=%b,y=%b",d1,d0,y);
 end 
 end
 endmodule



//  d1=0,d0=0,y=x
//# d1=0,d0=1,y=0
//# d1=1,d0=1,y=x
//# d1=0,d0=1,y=0
//# d1=1,d0=0,y=1
//# d1=0,d0=1,y=0
