module decoder_2x4(d1,d0,y3,y2,y1,y0);
  input d1,d0;
  output reg y3,y2,y1,y0;

  always @(*) begin
   if ({d1,d0}==2'b00) {y3,y2,y1,y0}=4'b0001;
   else if ({d1,d0}==2'b01) {y3,y2,y1,y0}=4'b0010;
   else if ({d1,d0}==2'b10) {y3,y2,y1,y0}=4'b0100;
   else if ({d1,d0}==2'b11) {y3,y2,y1,y0}=4'b1000;
  end

endmodule

