module demux1x4(i,s1,s0,d3,d2,d1,d0);
input i,s1,s0;
output d3,d2,d1,d0;

//d3 = i &  s1 &  s0;
//d2 = i &  s1 & ~s0;
//d1 = i & ~s1 &  s0;
//d0 = i & ~s1 & ~s0;
 and g1(d3,i,s1,s0);
 and g2(d2,i,s1,~s0);
 and g3(d1,i,~s1,s0);
 and g4(d0,i,~s1,~s0);

endmodule


