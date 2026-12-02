module demux1x4(i,s1,s0,d3,d2,d1,d0);
input i,s1,s0;
output d3,d2,d1,d0;

assign d3 = i &  s1 &  s0;
assign d2 = i &  s1 & ~s0;
assign d1 = i & ~s1 &  s0;
assign d0 = i & ~s1 & ~s0;

endmodule
