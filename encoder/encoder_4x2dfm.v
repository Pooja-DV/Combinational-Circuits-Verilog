module encoder_4x2(d3,d2,d1,d0,y1,y0,in_valid);
  input d3,d2,d1,d0;
  output y1,y0,in_valid;
   wire y1_t,y0_t;

  assign y1_t= (~d1&~d0)&(d2^d3);
  assign y0_t= (~d2&~d0)&(d3^d1);
  assign in_valid=~((~d3&~d2&~d1&d0)|(~d3&~d2&d1&~d0)|(~d3&d2&~d1&~d0)|(d3&~d2&~d1&~d0));
  assign y1= in_valid ? 1'bx : y1_t;
  assign y0= in_valid ? 1'bx : y0_t;
 
endmodule
