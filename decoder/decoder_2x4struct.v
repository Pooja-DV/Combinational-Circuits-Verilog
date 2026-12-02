module decoder_2x4(d1,d0,y3,y2,y1,y0);
   input d1,d0;
   output y3,y2,y1,y0;

   and g1(y3,d1,d0);
   and g2(y2,d1,~d0);
   and g3(y1,~d1,d0);
   and g4(y0,~d1,~d0);

endmodule



