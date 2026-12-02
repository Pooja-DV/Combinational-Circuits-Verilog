 module encoder_4x2(d3,d2,d1,d0,y1,y0);
  input d3,d2,d1,d0;
  output reg y1,y0;

  always @(*) begin
   if ({d3,d2,d1,d0}==4'b0001) {y1,y0}=2'b00;
   else if ({d3,d2,d1,d0}==4'b0010) {y1,y0}=2'b01;
   else if ({d3,d2,d1,d0}==4'b0100) {y1,y0}=2'b10;
   else if ({d3,d2,d1,d0}==4'b1000) {y1,y0}=2'b11;
   else {y1,y0}=2'bxx;
 end
endmodule

//output 
//# d3=0,d2=1,d1=0,d0=0,y1=1,y0=0
//# d3=0,d2=0,d1=0,d0=1,y1=0,y0=0
//# d3=1,d2=0,d1=0,d0=1,y1=x,y0=x
//# d3=1,d2=1,d1=0,d0=1,y1=x,y0=x
//# d3=0,d2=1,d1=0,d0=1,y1=x,y0=x
//# d3=0,d2=0,d1=1,d0=0,y1=0,y0=1
//# d3=0,d2=0,d1=0,d0=1,y1=0,y0=0

