module decoder_2x4(d1,d0,y3,y2,y1,y0);
   input d1,d0;
   output y3,y2,y1,y0;

   assign {y3,y2,y1,y0}= {d1,d0}==2'b00 ? 4'b0001 :
                         {d1,d0}==2'b01 ? 4'b0010 :
                         {d1,d0}==2'b10 ? 4'b0100 :
                         {d1,d0}==2'b11 ? 4'b1000 : 4'bxxxx;

endmodule

                          

