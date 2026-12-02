`include "decoder_2x4behav.v"
module tb;
  reg d1,d0;
  wire y3,y2,y1,y0;
  decoder_2x4 dut(d1,d0,y3,y2,y1,y0);
  initial begin
  repeat(5) begin
  {d1,d0}=$random;
  #1;
  $display("d1=%b ,d0=%b ,y3=%b ,y2=%b ,y1=%b ,y0=%b ",d1,d0,y3,y2,y1,y0);
  end
  end
endmodule



//# d1=0 ,d0=0 ,y3=0 ,y2=0 ,y1=0 ,y0=1 
//# d1=0 ,d0=1 ,y3=0 ,y2=0 ,y1=1 ,y0=0 
//# d1=0 ,d0=1 ,y3=0 ,y2=0 ,y1=1 ,y0=0 
//# d1=1 ,d0=1 ,y3=1 ,y2=0 ,y1=0 ,y0=0 
//# d1=0 ,d0=1 ,y3=0 ,y2=0 ,y1=1 ,y0=0 


