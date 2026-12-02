`include "encoder_4x2struct.v"
module tb;
 reg d3,d2,d1,d0;
 wire y1,y0,in_valid;
 encoder_4x2 dut(d3,d2,d1,d0,y1,y0,in_valid);
 initial begin
  $monitor("d3=%b,d2=%b,d1=%b,d0=%b,y1=%b,y0=%b,in_valid=%b",d3,d2,d1,d0,y1,y0,in_valid);
 repeat (10) begin
 {d3,d2,d1,d0}=$random;
 #1;
 //$display("d1=%b,d0=%b,y=%b",d1,d0,y);
 end 
 end
 endmodule



//# d3=0,d2=1,d1=0,d0=0,y1=1,y0=0,in_valid=0
//# d3=0,d2=0,d1=0,d0=1,y1=0,y0=0,in_valid=0
//# d3=1,d2=0,d1=0,d0=1,y1=x,y0=x,in_valid=1
//# d3=0,d2=0,d1=1,d0=1,y1=x,y0=x,in_valid=1
//# d3=1,d2=1,d1=0,d0=1,y1=x,y0=x,in_valid=1
//# d3=0,d2=1,d1=0,d0=1,y1=x,y0=x,in_valid=1
//# d3=0,d2=0,d1=1,d0=0,y1=0,y0=1,in_valid=0
//# d3=0,d2=0,d1=0,d0=1,y1=0,y0=0,in_valid=0
//# d3=1,d2=1,d1=0,d0=1,y1=x,y0=x,in_valid=1
