module encoder_4x2(d3,d2,d1,d0,y1,y0,in_valid);
  input d3,d2,d1,d0;
  output y1,y0,in_valid;
  wire y0_t,y1_t;

  or g1(y0_t,d1,d3);
  or g2(y1_t,d2,d3);
  assign in_valid=~((~d3&~d2&~d1&d0)|(~d3&~d2&d1&~d0)|(~d3&d2&~d1&~d0)|(d3&~d2&~d1&~d0));
  assign y1= in_valid ? 1'bx : y1_t;
  assign y0= in_valid ? 1'bx : y0_t;


endmodule
